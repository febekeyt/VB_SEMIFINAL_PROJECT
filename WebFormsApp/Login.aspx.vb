Imports System.Configuration
Imports System.Security.Cryptography
Imports System.Text
Imports MySql.Data.MySqlClient
Imports Org.BouncyCastle.Asn1.Cmp

Public Class Login
    Inherits System.Web.UI.Page

    Private connectionString As String = ConfigurationManager.ConnectionStrings("usermanagement").ConnectionString

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        If Not IsPostBack Then
            If Session("RegistrationSuccess") IsNot Nothing Then
                ShowMessage(Session("RegistrationSuccess").ToString(), "success")
                Session("RegistrationSuccess") = Nothing
            End If
            If Session("LogoutMessage") IsNot Nothing Then
                ClientScript.RegisterStartupScript(Me.GetType(), "logoutAlert", $"alert('{Session("LogoutMessage").ToString()}');", True)
                Session("LogoutMessage") = Nothing
            End If

        End If
    End Sub

    Protected Sub btnLogin_Click(sender As Object, e As EventArgs)
        Try
            Dim username As String = txtUsername.Text.Trim()
            Dim password As String = txtPassword.Text.Trim()

            If String.IsNullOrEmpty(username) OrElse String.IsNullOrEmpty(password) Then
                ShowMessage("<i class='fas fa-exclamation-triangle'></i> Please enter both username and password!", "danger")
                Return
            End If

            Dim hashedPassword As String = HashPassword(password)

            If ValidateUser(username, hashedPassword) Then
                Dim user As Dictionary(Of String, String) = GetUserInfo(username)

                Session("UserID") = user("UserID")
                Session("Username") = user("Username")
                Session("Name") = user("Name")
                Session("Email") = user("Email")
                Session("IsLoggedIn") = True

                UpdateLastLogin(Convert.ToInt32(user("UserID")))

                ClientScript.RegisterStartupScript(Me.GetType(), "loginSuccess", "alert('Login Successfully!'); window.location='Dashboard.aspx';", True)

            Else
                ShowMessage("<i class='fas fa-times-circle'></i> Invalid username or password!", "danger")
                txtPassword.Text = ""
                txtUsername.Focus()
            End If

        Catch ex As MySqlException
            ShowMessage("<i class='fas fa-database'></i> Database error: " & ex.Message, "danger")
        Catch ex As Exception
            ShowMessage("<i class='fas fa-exclamation-circle'></i> An error occurred: " & ex.Message, "danger")
        End Try
    End Sub

    Private Function ValidateUser(username As String, passwordHash As String) As Boolean
        Dim isValid As Boolean = False

        Try
            Using conn As New MySqlConnection(connectionString)
                conn.Open()

                Dim query As String = "SELECT COUNT(*) FROM users WHERE Username = @Username AND PasswordHash = @PasswordHash AND IsActive = TRUE"
                Using cmd As New MySqlCommand(query, conn)
                    cmd.Parameters.AddWithValue("@Username", username)
                    cmd.Parameters.AddWithValue("@PasswordHash", passwordHash)

                    Dim count As Integer = Convert.ToInt32(cmd.ExecuteScalar())
                    isValid = (count > 0)
                End Using
            End Using
        Catch ex As Exception
            Throw New Exception("Error validating user: " & ex.Message)
        End Try

        Return isValid
    End Function

    Private Function GetUserInfo(username As String) As Dictionary(Of String, String)
        Dim userInfo As New Dictionary(Of String, String)()

        Try
            Using conn As New MySqlConnection(connectionString)
                conn.Open()

                Dim query As String = "SELECT UserID, Username, Name, Email FROM users WHERE Username = @Username AND IsActive = TRUE"
                Using cmd As New MySqlCommand(query, conn)
                    cmd.Parameters.AddWithValue("@Username", username)

                    Using reader As MySqlDataReader = cmd.ExecuteReader()
                        If reader.Read() Then
                            userInfo("UserID") = reader("UserID").ToString()
                            userInfo("Username") = reader("Username").ToString()
                            userInfo("Name") = reader("Name").ToString()
                            userInfo("Email") = reader("Email").ToString()
                        End If
                    End Using
                End Using
            End Using
        Catch ex As Exception
            Throw New Exception("Error getting user info: " & ex.Message)
        End Try

        Return userInfo
    End Function

    Private Sub UpdateLastLogin(userId As Integer)
        Try
            Using conn As New MySqlConnection(connectionString)
                conn.Open()

                Dim query As String = "UPDATE users SET LastLogin = @LastLogin WHERE UserID = @UserID"
                Using cmd As New MySqlCommand(query, conn)
                    cmd.Parameters.AddWithValue("@LastLogin", DateTime.Now)
                    cmd.Parameters.AddWithValue("@UserID", userId)
                    cmd.ExecuteNonQuery()
                End Using
            End Using
        Catch ex As Exception
            ' Log error but don't throw
        End Try
    End Sub

    Private Function HashPassword(password As String) As String
        Using sha256 As SHA256 = SHA256.Create()
            Dim bytes As Byte() = sha256.ComputeHash(Encoding.UTF8.GetBytes(password))
            Dim builder As New StringBuilder()

            For Each b As Byte In bytes
                builder.Append(b.ToString("x2"))
            Next

            Return builder.ToString()
        End Using
    End Function

    Private Sub ShowMessage(message As String, messageType As String)
        pnlMessage.Visible = True
        divMessage.InnerHtml = message

        If messageType = "success" Then
            divMessage.Attributes("class") = "alert alert-success"
        Else
            divMessage.Attributes("class") = "alert alert-danger"
        End If
    End Sub

End Class