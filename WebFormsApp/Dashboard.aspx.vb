Public Class Dashboard
    Inherits System.Web.UI.Page

    ' Control declarations
    Protected WithEvents pnlMessage As Panel
    Protected WithEvents divMessage As System.Web.UI.HtmlControls.HtmlGenericControl
    Protected WithEvents lblName As Label
    Protected WithEvents lblUsername As Label
    Protected WithEvents lblFullName As Label
    Protected WithEvents lblEmail As Label
    Protected WithEvents lblLoginTime As Label
    Protected WithEvents btnLogout As Button

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        ' Check if user is logged in
        If Session("IsLoggedIn") Is Nothing OrElse Not Convert.ToBoolean(Session("IsLoggedIn")) Then
            Response.Redirect("Login.aspx")
            Return
        End If

        If Not IsPostBack Then
            ' Display user information
            If Session("Username") IsNot Nothing Then
                lblUsername.Text = Session("Username").ToString()
            End If

            If Session("Name") IsNot Nothing Then
                lblName.Text = Session("Name").ToString()
                lblFullName.Text = Session("Name").ToString()
            End If

            If Session("Email") IsNot Nothing Then
                lblEmail.Text = Session("Email").ToString()
            End If

            ' Display current date and time
            lblLoginTime.Text = DateTime.Now.ToString("MMMM dd, yyyy hh:mm tt")

            ' Show success message if coming from login
            pnlMessage.Visible = True
            divMessage.InnerHtml = "<i class='fas fa-check-circle'></i> Login Successfully!"

        End If
    End Sub

    Protected Sub btnLogout_Click(sender As Object, e As EventArgs)
        ' Clear all session variables
        Session.Clear()
        Session.Abandon()

        ' Set logout message
        Session("LogoutMessage") = "<i class='fas fa-info-circle'></i> You have been logged out successfully."

        ' Redirect to login page
        Response.Redirect("Login.aspx")
    End Sub

End Class