<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="WebApplication19.vista.Login" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <title>Inicio de sesión</title>

    <style>
        body {
            margin: 0;
            padding: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: #eef4e8;
            color: #2f3b2f;
        }

        .page-wrapper {
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 30px;
            box-sizing: border-box;
        }

        .login-card {
            width: 950px;
            max-width: 100%;
            background: #ffffff;
            border-radius: 22px;
            box-shadow: 0 12px 35px rgba(0,0,0,0.12);
            display: grid;
            grid-template-columns: 1fr 1fr;
            overflow: hidden;
        }

        .login-left {
            background: linear-gradient(180deg, #dcebcf 0%, #c8e0b8 100%);
            padding: 45px 40px;
            display: flex;
            flex-direction: column;
            justify-content: center;
        }

        .brand {
            font-size: 30px;
            font-weight: 700;
            color: #2f6b3f;
            margin-bottom: 12px;
        }

        .subtitle {
            font-size: 17px;
            line-height: 1.6;
            color: #3e4e3e;
            margin-bottom: 28px;
        }

        .eco-icon {
            font-size: 75px;
            margin-bottom: 18px;
        }

        .feature-box {
            background: rgba(255,255,255,0.55);
            border-radius: 16px;
            padding: 18px 20px;
            margin-top: 18px;
        }

        .feature-box p {
            margin: 8px 0;
            font-size: 15px;
            color: #324132;
        }

        .login-right {
            padding: 45px;
            display: flex;
            flex-direction: column;
            justify-content: center;
            background: #fffdf8;
        }

        .form-title {
            font-size: 31px;
            font-weight: 700;
            color: #2f6b3f;
            margin-bottom: 8px;
        }

        .form-text {
            font-size: 15px;
            color: #5f6d5f;
            margin-bottom: 28px;
            line-height: 1.5;
        }

        .input-label {
            font-weight: 600;
            margin-bottom: 6px;
            display: block;
            color: #314131;
            font-size: 15px;
        }

        .input-control {
            width: 100%;
            padding: 13px 14px;
            border: 1px solid #c7d4c1;
            border-radius: 12px;
            margin-bottom: 18px;
            font-size: 15px;
            background-color: #ffffff;
            box-sizing: border-box;
        }

        .btn-login {
            width: 100%;
            padding: 14px;
            background: #5f9c4d;
            color: white;
            border: none;
            border-radius: 12px;
            font-size: 16px;
            font-weight: 700;
            cursor: pointer;
            margin-top: 8px;
        }

        .message-label {
            display: block;
            margin-top: 15px;
            color: #b63c3c;
            font-weight: 600;
            font-size: 14px;
            min-height: 20px;
        }

        .footer-note {
            margin-top: 24px;
            font-size: 13px;
            color: #778377;
            text-align: center;
        }

        @media screen and (max-width: 850px) {
            .login-card {
                grid-template-columns: 1fr;
            }
        }
    </style>
</head>

<body>
    <form id="form1" runat="server">

        <div class="page-wrapper">
            <div class="login-card">

                <div class="login-left">
                    <div class="eco-icon">♻️</div>

                    <div class="brand">
                        Comunidad Verde
                    </div>

                    <div class="subtitle">
                        Sistema de gestión de reciclaje para la comunidad.
                        Registra materiales reciclables y promueve una cultura ambiental responsable.
                    </div>

                    <div class="feature-box">
                        <p>🌿 Registro sencillo de reciclaje</p>
                        <p>🏡 Registro por vivienda</p>
                        <p>📊 Reporte por tipo de material</p>
                        <p>🤝 Reciclando juntos por nuestra comunidad</p>
                    </div>
                </div>

                <div class="login-right">

                    <div class="form-title">
                        Iniciar sesión
                    </div>

                    <div class="form-text">
                        Ingresa tus credenciales para acceder al sistema y registrar el reciclaje de la comunidad.
                    </div>

                    <asp:Label ID="Label1" runat="server"
                        AssociatedControlID="txtusuario"
                        CssClass="input-label"
                        Text="Usuario">
                    </asp:Label>

                    <asp:TextBox ID="txtusuario" runat="server"
                        CssClass="input-control"
                        placeholder="Ingresa tu usuario">
                    </asp:TextBox>

                    <asp:Label ID="Label2" runat="server"
                        AssociatedControlID="txtclave"
                        CssClass="input-label"
                        Text="Contraseña">
                    </asp:Label>

                    <asp:TextBox ID="txtclave" runat="server"
                        CssClass="input-control"
                        TextMode="Password"
                        placeholder="Ingresa tu contraseña">
                    </asp:TextBox>

                    <asp:Button ID="bingresar" runat="server"
                        Text="Ingresar"
                        CssClass="btn-login"
                        OnClick="bingresar_Click" />

                    <asp:Label ID="lblmensaje" runat="server"
                        CssClass="message-label">
                    </asp:Label>

                    <div class="footer-note">
                        Cada aporte cuenta para construir una comunidad más sostenible.
                    </div>

                </div>

            </div>
        </div>

    </form>
</body>
</html>