<%@ Page Language="VB" AutoEventWireup="true" CodeBehind="Dashboard.aspx.vb" Inherits="WebFormsApp.Dashboard" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Daisy Dashboard 🌼</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" />
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(135deg, #fffbea 0%, #fdf7d6 50%, #fff1c1 100%);
            min-height: 100vh;
            padding: 20px;
        }

        .container {
            background: #ffffff;
            padding: 40px;
            border-radius: 25px;
            box-shadow: 0 10px 40px rgba(221, 211, 136, 0.5);
            max-width: 850px;
            margin: 60px auto;
            border: 3px solid #f2e28a;
            animation: fadeIn 0.7s ease;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(-20px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .logo-section {
            text-align: center;
            margin-bottom: 30px;
        }

        .logo-icon {
            font-size: 70px;
            color: #f5d142;
            text-shadow: 0 2px 6px rgba(255, 240, 125, 0.7);
            margin-bottom: 10px;
        }

        .dashboard-header {
            text-align: center;
            border-bottom: 3px solid #f2da63;
            padding-bottom: 20px;
            margin-bottom: 30px;
        }

        .dashboard-header h1 {
            color: #917f20;
            margin-bottom: 10px;
            font-size: 34px;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
        }

        .welcome-text {
            color: #a88b2e;
            font-size: 18px;
        }

        /* Enhanced “table” look */
        .user-info-card {
            background: linear-gradient(145deg, #fffef2, #fffbd6);
            padding: 25px;
            border-radius: 20px;
            margin-bottom: 25px;
            border: 2px solid #f5e18e;
            box-shadow: 0 6px 20px rgba(230, 220, 120, 0.3);
        }

        .user-info-card h3 {
            color: #b59b30;
            margin-bottom: 20px;
            font-size: 22px;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
        }

        th {
            background-color: #fdf4af;
            color: #7a6820;
            text-align: left;
            padding: 12px;
            font-weight: 600;
            border-bottom: 2px solid #f1e199;
        }

        td {
            padding: 12px;
            border-bottom: 1px solid #f1e199;
            color: #5e4e13;
            font-weight: 500;
        }

        tr:last-child td {
            border-bottom: none;
        }

        .btn-logout {
            width: 100%;
            padding: 14px;
            background: linear-gradient(135deg, #f5d142 0%, #fce78c 100%);
            color: #5e4e13;
            border: none;
            border-radius: 12px;
            font-size: 16px;
            font-weight: 700;
            cursor: pointer;
            transition: all 0.3s;
            letter-spacing: 1px;
        }

        .btn-logout:hover {
            background: linear-gradient(135deg, #f9df65 0%, #f7e27c 100%);
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(250, 230, 100, 0.5);
        }

        .alert {
            padding: 12px 15px;
            border-radius: 10px;
            margin-bottom: 20px;
            font-size: 14px;
            display: flex;
            align-items: center;
            gap: 10px;
            animation: fadeIn 0.3s ease;
        }

        .alert-success {
            background: #f2f8d2;
            color: #637220;
            border: 2px solid #cfd88b;
        }

        .flower-divider {
            text-align: center;
            margin: 20px 0;
            font-size: 24px;
            color: #f5d142;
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
            </div>

            <asp:Panel ID="pnlMessage" runat="server" Visible="false">
                <div id="divMessage" runat="server" class="alert alert-success"></div>
            </asp:Panel>

            <div class="dashboard-header">
                <h1><i class="fas fa-sun"></i> Daisy Dashboard</h1>
                <p class="welcome-text">Hello, <strong><asp:Label ID="lblName" runat="server"></asp:Label></strong>! You brighten the day 🌼</p>
            </div>

            <div class="user-info-card">
                <h3><i class="fas fa-user-circle"></i> User Information</h3>
                <table>
                    <tr>
                        <th><i class="fas fa-user"></i> Username</th>
                        <td><asp:Label ID="lblUsername" runat="server"></asp:Label></td>
                    </tr>
                    <tr>
                        <th><i class="fas fa-id-card"></i> Full Name</th>
                        <td><asp:Label ID="lblFullName" runat="server"></asp:Label></td>
                    </tr>
                    <tr>
                        <th><i class="fas fa-envelope"></i> Email</th>
                        <td><asp:Label ID="lblEmail" runat="server"></asp:Label></td>
                    </tr>
                    <tr>
                        <th><i class="fas fa-clock"></i> Login Time</th>
                        <td><asp:Label ID="lblLoginTime" runat="server"></asp:Label></td>
                    </tr>
                </table>
            </div>

            <div class="flower-divider">🌼🌼🌼</div>

            <asp:Button ID="btnLogout" runat="server" Text="Logout" CssClass="btn-logout" OnClick="btnLogout_Click" CausesValidation="false" />
        </div>
    </form>
</body>
</html>
