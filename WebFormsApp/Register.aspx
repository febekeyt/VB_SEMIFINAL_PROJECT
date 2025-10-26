<%@ Page Language="VB" AutoEventWireup="true" CodeBehind="Register.aspx.vb" Inherits="WebFormsApp.Register" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Register - Daisy Theme</title>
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
            padding: 20px;
        }

        .container {
            background: #ffffff;
            padding: 40px;
            border-radius: 25px;
            box-shadow: 0 10px 40px rgba(255, 204, 77, 0.3);
            width: 100%;
            max-width: 650px;
            animation: fadeIn 0.6s ease;
            border: 3px solid #f6d365;
            margin: 20px auto;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(-25px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .logo-section {
            text-align: center;
            margin-bottom: 25px;
        }

        .logo-icon {
            font-size: 60px;
            color: #f6c90e;
            margin-bottom: 10px;
        }

        h2 {
            text-align: center;
            color: #4e342e;
            margin-bottom: 30px;
            font-size: 28px;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 2px;
        }

        .form-group {
            margin-bottom: 18px;
        }

        .form-group label {
            display: block;
            margin-bottom: 8px;
            color: #5d4037;
            font-weight: 600;
            font-size: 14px;
        }

        .form-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 15px;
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
            font-size: 16px;
        }

        .form-control {
            width: 100%;
            padding: 12px 15px 12px 45px;
            border: 2px solid #f9e79f;
            border-radius: 12px;
            font-size: 14px;
            background: #fffdf4;
            color: #4e342e;
            transition: all 0.3s;
        }

        .form-control:focus {
            outline: none;
            border-color: #f6c90e;
            box-shadow: 0 0 10px rgba(246, 201, 14, 0.3);
            background: #fffbe6;
        }

        .button-group {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 15px;
            margin-top: 25px;
        }

        .btn-register {
            padding: 14px;
            background: linear-gradient(135deg, #f6d365 0%, #fda085 100%);
            color: #4e342e;
            border: none;
            border-radius: 12px;
            font-size: 16px;
            font-weight: 700;
            cursor: pointer;
            transition: all 0.3s;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        .btn-register:hover {
            background: linear-gradient(135deg, #ffe57f 0%, #fdd835 100%);
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(246, 201, 14, 0.4);
        }

        .btn-cancel {
            padding: 14px;
            background: linear-gradient(135deg, #d1d1d1 0%, #bdbdbd 100%);
            color: #4e342e;
            border: none;
            border-radius: 12px;
            font-size: 16px;
            font-weight: 700;
            cursor: pointer;
            transition: all 0.3s;
            text-transform: uppercase;
            text-align: center;
            text-decoration: none;
        }

        .btn-cancel:hover {
            background: linear-gradient(135deg, #f0f0f0 0%, #cccccc 100%);
            transform: translateY(-2px);
        }

        .section-title {
            color: #6d4c41;
            font-size: 18px;
            font-weight: 700;
            margin: 30px 0 15px 0;
            padding-bottom: 10px;
            border-bottom: 2px solid #f6c90e;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            background: white;
            border-radius: 12px;
            overflow: hidden;
            box-shadow: 0 3px 10px rgba(0,0,0,0.05);
        }

        th {
            background: linear-gradient(135deg, #f6d365 0%, #fda085 100%);
            color: #4e342e;
            padding: 12px;
            text-align: left;
            font-weight: 700;
            font-size: 14px;
        }

        td {
            padding: 12px;
            border-bottom: 1px solid #f9e79f;
            font-size: 14px;
            color: #5d4037;
        }

        tr:hover {
            background: #fffde7;
        }

        .link-text {
            text-align: center;
            margin-top: 20px;
            color: #6d4c41;
            font-size: 14px;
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
            border-radius: 10px;
            margin-bottom: 20px;
            font-size: 14px;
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
            font-size: 12px;
            margin-top: 5px;
            display: flex;
            align-items: center;
            gap: 5px;
        }

        @media (max-width: 600px) {
            .form-row, .button-group {
                grid-template-columns: 1fr;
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
                <h2>Registration</h2>
            </div>

            <asp:Panel ID="pnlMessage" runat="server" Visible="false">
                <div id="divMessage" runat="server" class="alert"></div>
            </asp:Panel>

            <div class="form-group">
                <label><i class="fas fa-id-card"></i> Full Name *</label>
                <div class="input-wrapper">
                    <i class="fas fa-id-card input-icon"></i>
                    <asp:TextBox ID="txtName" runat="server" CssClass="form-control" placeholder="Enter full name"></asp:TextBox>
                </div>
                <asp:RequiredFieldValidator ID="rfvName" runat="server" 
                    ControlToValidate="txtName" 
                    ErrorMessage="<i class='fas fa-exclamation-circle'></i> Name is required" 
                    CssClass="validator" Display="Dynamic">
                </asp:RequiredFieldValidator>
            </div>

            <div class="form-group">
                <label><i class="fas fa-map-marker-alt"></i> Address</label>
                <div class="input-wrapper">
                    <i class="fas fa-map-marker-alt input-icon"></i>
                    <asp:TextBox ID="txtAddress" runat="server" CssClass="form-control" placeholder="Enter address"></asp:TextBox>
                </div>
            </div>

            <div class="form-row">
                <div class="form-group">
                    <label><i class="fas fa-envelope"></i> Email *</label>
                    <div class="input-wrapper">
                        <i class="fas fa-envelope input-icon"></i>
                        <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" placeholder="Enter email" TextMode="Email"></asp:TextBox>
                    </div>
                    <asp:RequiredFieldValidator ID="rfvEmail" runat="server" 
                        ControlToValidate="txtEmail" 
                        ErrorMessage="<i class='fas fa-exclamation-circle'></i> Email is required" 
                        CssClass="validator" Display="Dynamic">
                    </asp:RequiredFieldValidator>
                    <asp:RegularExpressionValidator ID="revEmail" runat="server" 
                        ControlToValidate="txtEmail" 
                        ErrorMessage="<i class='fas fa-exclamation-circle'></i> Invalid email format" 
                        ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"
                        CssClass="validator" Display="Dynamic">
                    </asp:RegularExpressionValidator>
                </div>

                <div class="form-group">
                    <label><i class="fas fa-phone"></i> Contact</label>
                    <div class="input-wrapper">
                        <i class="fas fa-phone input-icon"></i>
                        <asp:TextBox ID="txtContact" runat="server" CssClass="form-control" placeholder="Contact number"></asp:TextBox>
                    </div>
                </div>
            </div>

            <div class="form-group">
                <label><i class="fas fa-user"></i> Username *</label>
                <div class="input-wrapper">
                    <i class="fas fa-user input-icon"></i>
                    <asp:TextBox ID="txtUsername" runat="server" CssClass="form-control" placeholder="Choose username"></asp:TextBox>
                </div>
                <asp:RequiredFieldValidator ID="rfvUsername" runat="server" 
                    ControlToValidate="txtUsername" 
                    ErrorMessage="<i class='fas fa-exclamation-circle'></i> Username is required" 
                    CssClass="validator" Display="Dynamic">
                </asp:RequiredFieldValidator>
            </div>

            <div class="form-row">
                <div class="form-group">
                    <label><i class="fas fa-lock"></i> Password *</label>
                    <div class="input-wrapper">
                        <i class="fas fa-lock input-icon"></i>
                        <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" CssClass="form-control" placeholder="Choose password"></asp:TextBox>
                    </div>
                    <asp:RequiredFieldValidator ID="rfvPassword" runat="server" 
                        ControlToValidate="txtPassword" 
                        ErrorMessage="<i class='fas fa-exclamation-circle'></i> Password is required" 
                        CssClass="validator" Display="Dynamic">
                    </asp:RequiredFieldValidator>
                </div>

                <div class="form-group">
                    <label><i class="fas fa-check-circle"></i> Confirm *</label>
                    <div class="input-wrapper">
                        <i class="fas fa-check-circle input-icon"></i>
                        <asp:TextBox ID="txtConfirmPassword" runat="server" TextMode="Password" CssClass="form-control" placeholder="Re-enter password"></asp:TextBox>
                    </div>
                    <asp:RequiredFieldValidator ID="rfvConfirmPassword" runat="server" 
                        ControlToValidate="txtConfirmPassword" 
                        ErrorMessage="<i class='fas fa-exclamation-circle'></i> Confirm password" 
                        CssClass="validator" Display="Dynamic">
                    </asp:RequiredFieldValidator>
                    <asp:CompareValidator ID="cvPassword" runat="server" 
                        ControlToValidate="txtConfirmPassword" 
                        ControlToCompare="txtPassword"
                        ErrorMessage="<i class='fas fa-exclamation-circle'></i> Passwords do not match" 
                        CssClass="validator" Display="Dynamic">
                    </asp:CompareValidator>
                </div>
            </div>

            <div class="button-group">
                <asp:Button ID="btnRegister" runat="server" Text="Register" CssClass="btn-register" OnClick="btnRegister_Click" />
                <a href="Login.aspx" class="btn-cancel"><i class="fas fa-times"></i> Cancel</a>
            </div>

            <div class="section-title">
                <i class="fas fa-users"></i> Registered Users
            </div>

            <asp:GridView ID="gvUsers" runat="server" AutoGenerateColumns="False" CssClass="users-table" GridLines="None">
                <Columns>
                    <asp:BoundField DataField="Name" HeaderText="Name" />
                    <asp:BoundField DataField="Email" HeaderText="Email" />
                    <asp:BoundField DataField="Username" HeaderText="Username" />
                </Columns>
            </asp:GridView>

            <div class="link-text">
                Already have an account? <a href="Login.aspx"><i class="fas fa-sign-in-alt"></i> Login here</a>
            </div>
        </div>
    </form>
</body>
</html>
