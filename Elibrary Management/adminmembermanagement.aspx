<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="adminmembermanagement.aspx.cs" Inherits="Elibrary_Management.adminmembermanagement" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">\
    <div class="container-fluid">
        <div class="row">
            <div class="col-md-5 ">
                <div class="card">
                    <div class="card-body">
                        <div class="row">
                            <div class="col">
                                <center>
                                    <h3>Member Details</h3>
                                </center>
                            </div>
                        </div>
                        <div class="row">
                            <div class="col">
                                <center>
                                    <img src="https://localhost:44377/imgs/generaluser.png" width="100px" />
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
                            <div class="col-md-3">
                                <label class="form-label">Member ID </label>
                                <div class="mb-3">
                                    <div class="input-group">
                                        <asp:TextBox CssClass="form-control" placeholder="ID" ID="TextBox1" runat="server"></asp:TextBox>
                                        <asp:Button ID="Button4" CssClass="btn btn-secondary btn-md" runat="server" Text="Go" OnClick="Button4_Click" />
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-4">
                                <label class="form-label">Full Name </label>
                                <div class="mb-3">
                                    <asp:TextBox CssClass="form-control" placeholder="Name" ID="TextBox2" runat="server" ReadOnly="True"></asp:TextBox>
                                </div>
                            </div>
                            <div class="col-md-5">
                                <label class="form-label">Account Status</label>
                                <div class="mb-3">
                                    <div class="input-group">
                                        <asp:TextBox CssClass="form-control m-1" placeholder="Status" ID="TextBox3" runat="server" ReadOnly="True"></asp:TextBox>
                                        <asp:LinkButton CssClass="btn btn-success btn-sm m-1" ID="LinkButton1" runat="server" OnClick="LinkButton1_Click">
                                            <i class="fa-regular fa-circle-check"></i>
                                        </asp:LinkButton>
                                        <asp:LinkButton CssClass="btn btn-warning btn-sm m-1" ID="LinkButton2" runat="server" OnClick="LinkButton2_Click">
                                            <i class="fa-solid fa-pause"></i>
                                        </asp:LinkButton>
                                        <asp:LinkButton CssClass="btn btn-danger btn-sm m-1" ID="LinkButton3" runat="server" OnClick="LinkButton3_Click">
                                            <i class="fa-regular fa-circle-xmark"></i>
                                        </asp:LinkButton>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="row">
                            <div class="col-md-3">
                                <label class="form-label">DOB </label>
                                <div class="mb-3">
                                    <asp:TextBox CssClass="form-control" placeholder="DOB" ID="TextBox4" runat="server" ReadOnly="True"></asp:TextBox>
                                </div>
                            </div>
                            <div class="col-md-4">
                                <label class="form-label">Contact No </label>
                                <div class="mb-3">
                                    <asp:TextBox CssClass="form-control" placeholder="Number" ID="TextBox5" runat="server" ReadOnly="True"></asp:TextBox>
                                </div>
                            </div>
                            <div class="col-md-5">
                                <label class="form-label">Email ID</label>
                                <div class="mb-3">
                                    <asp:TextBox CssClass="form-control" placeholder="Email" ID="TextBox6" runat="server" ReadOnly="True"></asp:TextBox>                               
                                </div>
                            </div>
                        </div>
                        <div class="row">
                            <div class="col-md-4">
                                <label class="form-label">State </label>
                                <div class="mb-3">
                                    <asp:TextBox CssClass="form-control" placeholder="State" ID="TextBox7" runat="server" ReadOnly="True"></asp:TextBox>
                                </div>
                            </div>
                            <div class="col-md-4">
                                <label class="form-label">City</label>
                                <div class="mb-3">
                                    <asp:TextBox CssClass="form-control" placeholder="City" ID="TextBox8" runat="server" ReadOnly="True"></asp:TextBox>
                                </div>
                            </div>
                            <div class="col-md-4">
                                <label class="form-label">Pin Code</label>
                                <div class="mb-3">
                                    <asp:TextBox CssClass="form-control" placeholder="Pin Code" ID="TextBox9" runat="server" ReadOnly="True"></asp:TextBox>
                                </div>
                            </div>
                        </div>
                        <div class="row">
                            <div class="col-12">
                                <label class="form-label">Full Postal Address </label>
                                <div class="mb-3">
                                    <asp:TextBox CssClass="form-control" placeholder="State" ID="TextBox11" runat="server" ReadOnly="True" TextMode="MultiLine" Rows="2"></asp:TextBox>
                                </div>
                            </div>                            
                        </div>
                        <div class="row">
                            <div class="col-8 mx-auto">
                                <div class="mb-3">
                                    <asp:Button ID="Button1" CssClass="btn btn-danger w-100 btn-md" runat="server" Text="Delete" OnClick="Button1_Click" />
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
            <div class="col-md-7 ">
                <div class="card">
                    <div class="card-body">
                        <div class="row">
                            <div class="col">
                                <center>
                                    <h3>Member List </h3>
                                </center>
                            </div>
                        </div>
                        <div class="col">                            
                            <hr />                            
                        </div>
                        <div class="row">
                            <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:elibraryDBConnectionString %>" SelectCommand="SELECT * FROM [member_master_tbl]"></asp:SqlDataSource>
                            <div class="col">
                                <asp:GridView CssClass="table table-striped table-bordered" ID="GridView1" runat="server" AutoGenerateColumns="False" DataKeyNames="member_id" DataSourceID="SqlDataSource1">
                                    <Columns>
                                        <asp:BoundField DataField="member_id" HeaderText="Member ID" SortExpression="member_id" ReadOnly="True" />
                                        <asp:BoundField DataField="full_name" HeaderText="Name" SortExpression="full_name" />
                                        <asp:BoundField DataField="account_status" HeaderText="Account Status" SortExpression="account_status" />
                                        <asp:BoundField DataField="contact_no" HeaderText="Contact" SortExpression="contact_no" />
                                        <asp:BoundField DataField="email" HeaderText="Email" SortExpression="email" />
                                        <asp:BoundField DataField="state" HeaderText="State" SortExpression="state" />
                                        <asp:BoundField DataField="city" HeaderText="City" SortExpression="city" />
                                    </Columns>
                                </asp:GridView>
                            </div>
                        </div>
                    </div>
                </div>
                <br />
            </div>
        </div>
    </div>
</asp:Content>
