<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Userlogin.aspx.cs" Inherits="Elibrary_Management.Userlogin" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container">
        <div class="row">
            <div class="col-md-6 mx-auto">
                <div class="card">
                    <div class="card-body">
                        <div class="row">
                            <div class="col">
                                <center>
                                <img src="https://localhost:44377/imgs/generaluser.png" width="150px"/>
                                </center>
                             </div>
                        </div>
                        <div class="row">
                            <div class="col">
                                <center>
                                    <h3>Member Login</h3>
                                </center>
                            </div>
                        </div>
                        <div class="row">
                            <div class="col">
                                <center>
                                    <hr />    
                                </center>
                            </div>
                        </div>
                        <div class="row">
                            <div class="col">
                                <label class="form-label"> Member Id</label>
                                <div class="mb-3">
                                    <asp:TextBox CssClass="form-control" placeholder="Id"  ID="TextBox1" runat="server"></asp:TextBox>
                                </div>
                            </div>
                        </div>
                        <div class="row">
                            <div class="col">
                                <label class="form-label">Member Password</label>
                                <div class="mb-3">
                                    <asp:TextBox CssClass="form-control" placeholder="Password" ID="TextBox2" runat="server" TextMode="Password"></asp:TextBox>
                                </div>
                            </div>
                        </div>
                        <div class="row">
                            <div class="col">
                                <div class="mb-3">                                
                                    <asp:Button CssClass="btn btn-success w-100 btn-lg" ID="Button1" runat="server" Text="Login" OnClick="Button1_Click" />
                                </div>
                                <div class="mb-3">
                                    <a href="usersignup.aspx">
                                        <input id="Button2" class="btn btn-info w-100 btn-lg" type="button" value="Signup" />
                                    </a>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <center>
                    <a href="homepage.aspx">Go back to home</a>
                </center>
                <br />
            </div>
        </div>
    </div>
</asp:Content>
