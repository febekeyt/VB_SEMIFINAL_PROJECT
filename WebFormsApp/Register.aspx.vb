Imports System.Configuration
Imports System.Data
Imports System.Security.Cryptography
Imports System.Text
Imports MySql.Data.MySqlClient

Public Class Register
    Inherits System.Web.UI.Page

    Private connectionString As String = ConfigurationManager.ConnectionStrings("usermanagement").ConnectionString



    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        If Not IsPostBack Then
            LoadUsers()
        End If
    End Sub

    Protected Sub btnRegister_Click(sender As Object, e As EventArgs)
        Try
            Dim name As String = txtName.Text.Trim()
            Dim address As String = txtAddress.Text.Trim()
            Dim email As String = txtEmail.Text.Trim()
            Dim contact As String = txtContact.Text.Trim()
            Dim username As String = txtUsername.Text.Trim()
            Dim password As String = txtPassword.Text.Trim()
            Dim confirmPassword As String = txtConfirmPassword.Text.Trim()

            ' ✅ VALIDATION
            If String.IsNullOrEmpty(name) Then
                ShowMessage("<i class='fas fa-exclamation-triangle'></i> Name is required!", "danger")
                Return
            End If
            If String.IsNullOrEmpty(email) Then
                ShowMessage("<i class='fas fa-exclamation-triangle'></i> Email is required!", "danger")
                Return
            End If
            If String.IsNullOrEmpty(username) Then
                ShowMessage("<i class='fas fa-exclamation-triangle'></i> Username is required!", "danger")
                Return
            End If
            If String.IsNullOrEmpty(password) Then
                ShowMessage("<i class='fas fa-exclamation-triangle'></i> Password is required!", "danger")
                Return
            End If
            If password.Length < 4 Then
                ShowMessage("<i class='fas fa-exclamation-triangle'></i> Password must be at least 4 characters!", "danger")
                Return
            End If
            If password <> confirmPassword Then
                ShowMessage("<i class='fas fa-exclamation-triangle'></i> Passwords do not match!", "danger")
                Return
            End If

            ' ✅ CHECK FOR EXISTING USER
            If UsernameExists(username) Then
                ShowMessage("<i class='fas fa-user-times'></i> Username already exists! Choose another.", "danger")
                Return
            End If

            If EmailExists(email) Then
                ShowMessage("<i class='fas fa-envelope'></i> Email already registered! Use another email.", "danger")
                Return
            End If

            ' ✅ HASH PASSWORD
            Dim hashedPassword As String = HashPassword(password)

            ' ✅ REGISTER USER
            If RegisterUser(name, address, email, contact, username, hashedPassword) Then
                ' Show success message + redirect to Login
                Session("RegistrationSuccess") = "Registration successful! User added to the table."
                ClientScript.RegisterStartupScript(Me.GetType(), "regSuccess", "alert('Registration successful! User added to the table.'); window.location='Login.aspx';", True)

                ' Optional local display (before redirect)
                ShowMessage("<i class='fas fa-check-circle'></i> Registration successful! User added to the table.", "success")

                ' Clear form and reload
                ClearForm()
                LoadUsers()
            Else
                ShowMessage("<i class='fas fa-times-circle'></i> Registration failed! Please try again.", "danger")
            End If

        Catch ex As MySqlException
            ShowMessage("<i class='fas fa-database'></i> Database error: " & ex.Message, "danger")

        Catch ex As Exception
            ShowMessage("<i class='fas fa-exclamation-circle'></i> An error occurred: " & ex.Message, "danger")
        End Try
    End Sub

    ' ✅ REGISTER USER INTO DB
    Private Function RegisterUser(name As String, address As String, email As String, contact As String, username As String, passwordHash As String) As Boolean
        Try
            Using conn As New MySqlConnection(connectionString)
                conn.Open()
                Dim query As String = "INSERT INTO users (Name, Address, Email, Contact, Username, PasswordHash) VALUES (@Name, @Address, @Email, @Contact, @Username, @PasswordHash)"
                Using cmd As New MySqlCommand(query, conn)
                    cmd.Parameters.AddWithValue("@Name", name)
                    cmd.Parameters.AddWithValue("@Address", If(String.IsNullOrEmpty(address), DBNull.Value, address))
                    cmd.Parameters.AddWithValue("@Email", email)
                    cmd.Parameters.AddWithValue("@Contact", If(String.IsNullOrEmpty(contact), DBNull.Value, contact))
                    cmd.Parameters.AddWithValue("@Username", username)
                    cmd.Parameters.AddWithValue("@PasswordHash", passwordHash)
                    Return cmd.ExecuteNonQuery() > 0
                End Using
            End Using
        Catch ex As Exception
            Throw New Exception("Error registering user: " & ex.Message)
        End Try
    End Function

    Private Function UsernameExists(username As String) As Boolean
        Using conn As New MySqlConnection(connectionString)
            conn.Open()
            Dim query As String = "SELECT COUNT(*) FROM users WHERE Username = @Username"
            Using cmd As New MySqlCommand(query, conn)
                cmd.Parameters.AddWithValue("@Username", username)
                Return Convert.ToInt32(cmd.ExecuteScalar()) > 0
            End Using
        End Using
    End Function

    Private Function EmailExists(email As String) As Boolean
        Using conn As New MySqlConnection(connectionString)
            conn.Open()
            Dim query As String = "SELECT COUNT(*) FROM users WHERE Email = @Email"
            Using cmd As New MySqlCommand(query, conn)
                cmd.Parameters.AddWithValue("@Email", email)
                Return Convert.ToInt32(cmd.ExecuteScalar()) > 0
            End Using
        End Using
    End Function

    Private Sub LoadUsers()
        Try
            Using conn As New MySqlConnection(connectionString)
                conn.Open()
                Dim query As String = "SELECT Name, Email, Username FROM users ORDER BY CreatedDate DESC"
                Using cmd As New MySqlCommand(query, conn)
                    Using adapter As New MySqlDataAdapter(cmd)
                        Dim dt As New DataTable()
                        adapter.Fill(dt)
                        gvUsers.DataSource = dt
                        gvUsers.DataBind()
                    End Using
                End Using
            End Using
        Catch ex As Exception
            ' Ignore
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

    Private Sub ClearForm()
        txtName.Text = ""
        txtAddress.Text = ""
        txtEmail.Text = ""
        txtContact.Text = ""
        txtUsername.Text = ""
        txtPassword.Text = ""
        txtConfirmPassword.Text = ""
    End Sub

    Private Sub ShowMessage(message As String, messageType As String)
        pnlMessage.Visible = True
        divMessage.InnerHtml = message
        divMessage.Attributes("class") = If(messageType = "success", "alert alert-success", "alert alert-danger")
    End Sub
End Class