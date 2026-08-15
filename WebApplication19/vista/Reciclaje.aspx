<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Reciclaje.aspx.cs" Inherits="WebApplication19.vista.Reciclaje" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <title>Registro de Reciclaje</title>

    <style>
        body {
            margin: 0;
            padding: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: #eef4e8;
            color: #2f3b2f;
        }

        .page-wrapper {
            max-width: 1200px;
            margin: 0 auto;
            padding: 35px 25px;
        }

        .top-bar {
            background: #ffffff;
            border-radius: 18px;
            padding: 22px 30px;
            box-shadow: 0 8px 25px rgba(0,0,0,0.08);
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 28px;
        }

        .brand {
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .brand-icon {
            font-size: 38px;
        }

        .brand-title {
            color: #2f6b3f;
            font-size: 26px;
            font-weight: 700;
        }

        .brand-subtitle {
            color: #748174;
            font-size: 13px;
            margin-top: 2px;
        }

        .user-box {
            background: #e0edd5;
            padding: 10px 17px;
            border-radius: 20px;
            color: #31573b;
            font-weight: 600;
        }

        .welcome {
            margin-bottom: 25px;
        }

            .welcome h1 {
                color: #2f6b3f;
                margin: 0 0 7px 0;
                font-size: 31px;
            }

            .welcome p {
                margin: 0;
                color: #657165;
            }

        .main-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 25px;
            margin-bottom: 25px;
        }

        .card {
            background: #fffdf8;
            border-radius: 18px;
            padding: 27px;
            box-shadow: 0 8px 25px rgba(0,0,0,0.08);
        }

        .card-title {
            font-size: 21px;
            font-weight: 700;
            color: #2f6b3f;
            margin-bottom: 6px;
        }

        .card-description {
            font-size: 14px;
            color: #788378;
            margin-bottom: 22px;
            line-height: 1.5;
        }

        .input-label {
            display: block;
            font-size: 14px;
            font-weight: 600;
            color: #344434;
            margin-bottom: 6px;
        }

        .input-control {
            width: 100%;
            box-sizing: border-box;
            padding: 12px 14px;
            border: 1px solid #c7d4c1;
            border-radius: 10px;
            background: white;
            font-size: 15px;
            margin-bottom: 17px;
            outline: none;
        }

            .input-control:focus {
                border-color: #68a357;
                box-shadow: 0 0 0 3px rgba(104,163,87,0.14);
            }

        .btn-register {
            width: 100%;
            background: #5f9c4d;
            color: white;
            border: none;
            border-radius: 11px;
            padding: 13px;
            font-size: 15px;
            font-weight: 700;
            cursor: pointer;
            margin-top: 5px;
        }

            .btn-register:hover {
                background: #4f8840;
            }

        .message-label {
            display: block;
            margin-top: 14px;
            font-weight: 600;
            color: #397447;
            min-height: 20px;
        }

        .report-box {
            background: linear-gradient(180deg, #dcebcf 0%, #cfE3c2 100%);
        }

        .report-icon {
            font-size: 44px;
            margin-bottom: 8px;
        }

        .table-card {
            background: #ffffff;
            border-radius: 18px;
            padding: 27px;
            box-shadow: 0 8px 25px rgba(0,0,0,0.08);
            margin-bottom: 25px;
            overflow-x: auto;
        }

        .data-grid {
            width: 100%;
            border-collapse: collapse;
            margin-top: 15px;
            font-size: 14px;
        }

            .data-grid th {
                background: #5f9c4d;
                color: white;
                padding: 11px 13px;
                text-align: left;
                border: none;
            }

            .data-grid td {
                padding: 11px 13px;
                border-bottom: 1px solid #dfe6db;
                background: #ffffff;
            }

            .data-grid tr:nth-child(even) td {
                background: #f7faf4;
            }

        .footer {
            text-align: center;
            color: #7a857a;
            font-size: 13px;
            padding: 10px 0 20px 0;
        }

        @media screen and (max-width: 800px) {
            .main-grid {
                grid-template-columns: 1fr;
            }

            .top-bar {
                flex-direction: column;
                align-items: flex-start;
                gap: 15px;
            }

            .user-actions {
                display: flex;
                align-items: center;
                gap: 12px;
            }

            .btn-logout {
                background: transparent;
                color: #2f6b3f;
                border: 1px solid #5f9c4d;
                border-radius: 20px;
                padding: 9px 15px;
                font-size: 14px;
                font-weight: 600;
                cursor: pointer;
            }

                .btn-logout:hover {
                    background: #e0edd5;
                }
        }

        .user-actions {
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .btn-logout {
            background: #ffffff;
            color: #2f6b3f;
            border: 1px solid #5f9c4d;
            border-radius: 20px;
            padding: 9px 16px;
            font-size: 14px;
            font-weight: 600;
            cursor: pointer;
        }

            .btn-logout:hover {
                background: #e0edd5;
            }
    </style>
</head>

<body>
    <form id="form1" runat="server">

        <div class="page-wrapper">

            <div class="top-bar">

                <div class="brand">
                    <div class="brand-icon">♻️</div>

                    <div>
                        <div class="brand-title">Comunidad Verde</div>
                        <div class="brand-subtitle">
                            Sistema comunitario de gestión de reciclaje
                        </div>
                    </div>
                </div>

                <div class="user-actions">
                    <div class="user-box">
                        <asp:Label ID="lblusuario" runat="server"></asp:Label>
                    </div>

                    <asp:Button ID="bcerrarsesion" runat="server"
                        Text="Cerrar sesión"
                        CssClass="btn-logout"
                        OnClick="bcerrarsesion_Click" />
                </div>

            </div>

            <div class="welcome">
                <h1>Registro de Reciclaje</h1>
                <p>
                    Cada material reciclado contribuye a construir una comunidad más sostenible.
                </p>
            </div>

            <div class="main-grid">

                <div class="card">

                    <div class="card-title">
                        🌿 Registrar reciclaje
                    </div>

                    <div class="card-description">
                        Ingresa la información correspondiente al reciclaje realizado por la vivienda.
                    </div>

                    <asp:Label ID="Label1" runat="server"
                        AssociatedControlID="txtcasa"
                        CssClass="input-label"
                        Text="Número de casa">
                    </asp:Label>

                    <asp:TextBox ID="txtcasa" runat="server"
                        CssClass="input-control"
                        placeholder="Ejemplo: 200">
                    </asp:TextBox>

                    <asp:Label ID="Label2" runat="server"
                        AssociatedControlID="txtcantidad"
                        CssClass="input-label"
                        Text="Cantidad reciclada (kg)">
                    </asp:Label>

                    <asp:TextBox ID="txtcantidad" runat="server"
                        CssClass="input-control"
                        placeholder="Ejemplo: 2.5">
                    </asp:TextBox>

                    <asp:Label ID="Label3" runat="server"
                        AssociatedControlID="ddlTipo"
                        CssClass="input-label"
                        Text="Tipo de material">
                    </asp:Label>

                    <asp:DropDownList ID="ddlTipo" runat="server"
                        CssClass="input-control">
                    </asp:DropDownList>

                    <asp:Button ID="bagregar" runat="server"
                        Text="Registrar reciclaje"
                        CssClass="btn-register"
                        OnClick="bagregar_Click" />

                    <asp:Label ID="lblmensaje" runat="server"
                        CssClass="message-label">
                    </asp:Label>

                </div>

                <div class="card report-box">

                    <div class="report-icon">📊</div>

                    <div class="card-title">
                        Reporte por material
                    </div>

                    <div class="card-description">
                        Consulta la cantidad total de kilogramos reciclados según el tipo de material.
                    </div>

                    <asp:GridView ID="GridViewReporte"
                        runat="server"
                        AutoGenerateColumns="true"
                        CssClass="data-grid">
                    </asp:GridView>

                </div>

            </div>

            <div class="table-card">

                <div class="card-title">
                    ♻️ Reciclajes registrados
                </div>

                <div class="card-description">
                    Historial de los registros realizados por los usuarios de la comunidad.
                </div>

                <asp:GridView ID="GridView1"
                    runat="server"
                    AutoGenerateColumns="true"
                    CssClass="data-grid">
                </asp:GridView>

            </div>

            <div class="footer">
                Reciclando juntos por nuestra comunidad 🌱
            </div>

        </div>

    </form>
</body>
</html>
