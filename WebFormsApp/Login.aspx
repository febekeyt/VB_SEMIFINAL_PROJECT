<%@ Page Language="VB" AutoEventWireup="true" CodeBehind="Login.aspx.vb" Inherits="WebFormsApp.Login" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Login - Daisy Theme 🌼</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" />
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(135deg, #fffde7 0%, #fff8e1 50%, #fef3c7 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 40px;
            transform: scale(1.05);
            transform-origin: center;
        }

        .container {
            background: #ffffff;
            padding: 55px 50px;
            border-radius: 30px;
            box-shadow: 0 15px 50px rgba(255, 204, 77, 0.4);
            width: 100%;
            max-width: 520px;
            animation: fadeIn 0.6s ease;
            border: 4px solid #f6d365;
            transition: all 0.3s ease-in-out;
        }

        .container:hover {
            transform: scale(1.02);
            box-shadow: 0 20px 60px rgba(255, 210, 90, 0.45);
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(-25px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .logo-section {
            text-align: center;
            margin-bottom: 35px;
        }

        .logo-icon {
            font-size: 70px;
            color: #f6c90e;
            margin-bottom: 15px;
            text-shadow: 0 2px 10px rgba(255, 240, 100, 0.5);
        }

        h2 {
            text-align: center;
            color: #4e342e;
            margin-bottom: 35px;
            font-size: 30px;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 2px;
        }

        .form-group {
            margin-bottom: 22px;
        }

        .form-group label {
            display: block;
            margin-bottom: 8px;
            color: #5d4037;
            font-weight: 600;
            font-size: 15px;
        }

        .input-wrapper {
            position: relative;
        }

        .input-icon {
            position: absolute;
            left: 15px;
            top: 50%;
            transform: translateY(-50%);
            color: #f6c90e;
            font-size: 17px;
        }

        .form-control {
            width: 100%;
            padding: 14px 18px 14px 50px;
            border: 2px solid #f9e79f;
            border-radius: 15px;
            font-size: 15px;
            background: #fffdf4;
            transition: all 0.3s;
            color: #4e342e;
        }

        .form-control:focus {
            outline: none;
            border-color: #f6c90e;
            box-shadow: 0 0 12px rgba(246, 201, 14, 0.4);
            background: #fffbe6;
        }

        .btn-login {
            width: 100%;
            padding: 15px;
            background: linear-gradient(135deg, #f6d365 0%, #fda085 100%);
            color: #4e342e;
            border: none;
            border-radius: 15px;
            font-size: 17px;
            font-weight: 700;
            cursor: pointer;
            transition: all 0.3s;
            text-transform: uppercase;
            letter-spacing: 1px;
            margin-top: 10px;
        }

        .btn-login:hover {
            background: linear-gradient(135deg, #ffe57f 0%, #fdd835 100%);
            transform: translateY(-3px);
            box-shadow: 0 8px 20px rgba(246, 201, 14, 0.4);
        }

        .link-text {
            text-align: center;
            margin-top: 25px;
            color: #6d4c41;
            font-size: 15px;
        }

        .link-text a {
            color: #f6b93b;
            text-decoration: none;
            font-weight: 700;
        }

        .link-text a:hover {
            text-decoration: underline;
        }

        .alert {
            padding: 12px 15px;
            border-radius: 12px;
            margin-bottom: 20px;
            font-size: 15px;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .alert-success {
            background: #e9f7ef;
            color: #1e8449;
            border: 2px solid #1e8449;
        }

        .alert-danger {
            background: #fdecea;
            color: #c0392b;
            border: 2px solid #c0392b;
        }

        .validator {
            color: #c0392b;
            font-size: 13px;
            margin-top: 5px;
            display: flex;
            align-items: center;
            gap: 5px;
        }

        @media (max-width: 500px) {
            body {
                padding: 20px;
                transform: scale(1);
            }
            .container {
                padding: 35px 25px;
                border-radius: 20px;
            }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <div class="logo-section">
                <div class="logo-icon">
                    <i class="fas fa-seedling"></i>
                </div>
                <h2>Welcome Back</h2>
            </div>

            <asp:Panel ID="pnlMessage" runat="server" Visible="false">
                <div id="divMessage" runat="server" class="alert"></div>
            </asp:Panel>

            <div class="form-group">
                <label for="txtUsername"><i class="fas fa-user"></i> Username</label>
                <div class="input-wrapper">
                    <i class="fas fa-user input-icon"></i>
                    <asp:TextBox ID="txtUsername" runat="server" CssClass="form-control" placeholder="Enter username"></asp:TextBox>
                </div>
                <asp:RequiredFieldValidator ID="rfvUsername" runat="server"
                    ControlToValidate="txtUsername"
                    ErrorMessage="<i class='fas fa-exclamation-circle'></i> Username is required"
                    CssClass="validator"
                    Display="Dynamic">
                </asp:RequiredFieldValidator>
            </div>

            <div class="form-group">
                <label for="txtPassword"><i class="fas fa-lock"></i> Password</label>
                <div class="input-wrapper">
                    <i class="fas fa-lock input-icon"></i>
                    <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" CssClass="form-control" placeholder="Enter password"></asp:TextBox>
                </div>
                <asp:RequiredFieldValidator ID="rfvPassword" runat="server"
                    ControlToValidate="txtPassword"
                    ErrorMessage="<i class='fas fa-exclamation-circle'></i> Password is required"
                    CssClass="validator"
                    Display="Dynamic">
                </asp:RequiredFieldValidator>
            </div>

            <asp:Button ID="btnLogin" runat="server" Text="Login" CssClass="btn-login" OnClick="btnLogin_Click" />

            <div class="link-text">
                No account yet? <a href="Register.aspx"><i class="fas fa-user-plus"></i> Register here</a>
            </div>
        </div>
    </form>
</body>
</html>
