<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="adminbookissue.aspx.cs" Inherits="Elibrary_Management.adminbookissue" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <script type="text/javascript">
    $(document).ready(function () {
        $(".table").prepend($("<thead></thead>").append($(this).find("tr:first"))).dataTable();
    });
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container-fluid">
    <div class="row">
        <div class="col-md-5 ">
            <div class="card">
                <div class="card-body">
                    <div class="row">
                        <div class="col">
                            <center>
                                <h3>Book Issuing</h3>
                            </center>
                        </div>
                    </div>
                    <div class="row">
                        <div class="col">
                            <center>
                                <img src="https://localhost:44377/imgs/books.png" width="100px" />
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
                        <div class="col-md-6">
                            <label class="form-label">Member ID </label>
                            <div class="mb-3">
                                
                                <asp:TextBox CssClass="form-control" placeholder="Member ID" ID="TextBox1" runat="server"></asp:TextBox>                      
                            </div>
                        </div>
                        <div class="col-md-6">
                            <label class="form-label">Book ID</label>
                            <div class="mb-3">
                                <div class="input-group">
                                <asp:TextBox CssClass="form-control" placeholder="Book ID" ID="TextBox2" runat="server" ></asp:TextBox>
                                    <asp:Button ID="Button4" CssClass="btn btn-secondary btn-md" runat="server" Text="Go" OnClick="Button4_Click" />                                                            
                                </div>
                            </div>
                        </div>
                    </div>  
                    <div class="row">
                        <div class="col-md-6">
                            <label class="form-label">Member Name </label>
                            <div class="mb-3">

                                <asp:TextBox CssClass="form-control" placeholder="Member ID" ID="TextBox3" runat="server" ReadOnly="True"></asp:TextBox>
                            </div>
                        </div>
                        <div class="col-md-6">
                            <label class="form-label">Book Name</label>
                            <div class="mb-3">

                                <asp:TextBox CssClass="form-control" placeholder="Book ID" ID="TextBox4" runat="server" ReadOnly="True"></asp:TextBox>

                            </div>
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-md-6">
                            <label class="form-label">Start Date </label>
                            <div class="mb-3">

                                <asp:TextBox CssClass="form-control"  ID="TextBox5" runat="server" TextMode="Date"></asp:TextBox>
                            </div>
                        </div>
                        <div class="col-md-6">
                            <label class="form-label">End Date</label>
                            <div class="mb-3">

                                <asp:TextBox CssClass="form-control"  ID="TextBox6" runat="server" TextMode="Date"></asp:TextBox>

                            </div>
                        </div>
                    </div>
                    <div class="row">                        
                        <div class="col-6 mx-auto">
                            <div class="mb-3">
                                <asp:Button ID="Button2" CssClass="btn btn-primary w-100 btn-md" runat="server" Text="Issue" OnClick="Button2_Click" />
                            </div>
                        </div>
                        <div class="col-6 mx-auto">
                            <div class="mb-3">
                                <asp:Button ID="Button3" CssClass="btn btn-success w-100 btn-md" runat="server" Text="Return" OnClick="Button3_Click" />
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
                                <h3>Issued Book List </h3>
                            </center>
                        </div>
                    </div>                                                               
                    <div class="row">
                        <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:elibraryDBConnectionString %>" SelectCommand="SELECT * FROM [book_issue_tbl]"></asp:SqlDataSource>
                        <div class="col">
                            <asp:GridView CssClass="table table-striped table-bordered" ID="GridView1" runat="server" AutoGenerateColumns="False" DataSourceID="SqlDataSource1" OnRowDataBound="GridView1_RowDataBound">
                                <Columns>
                                    <asp:BoundField DataField="member_id" HeaderText="Member ID" SortExpression="member_id" />
                                    <asp:BoundField DataField="member_name" HeaderText="Member Name" SortExpression="member_name" />
                                    <asp:BoundField DataField="book_id" HeaderText="Book ID" SortExpression="book_id" />
                                    <asp:BoundField DataField="book_name" HeaderText="Book Name" SortExpression="book_name" />
                                    <asp:BoundField DataField="issue_date" HeaderText="Issue Date" SortExpression="issue_date" />
                                    <asp:BoundField DataField="due_date" HeaderText="Due Date" SortExpression="due_date" />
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
