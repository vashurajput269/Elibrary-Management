<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="adminauthormanagement.aspx.cs" Inherits="Elibrary_Management.adminauthormanagement" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <script type="text/javascript">
        $(document).ready(function () {
            $(".table").prepend($("<thead></thead>").append($(this).find("tr:first"))).dataTable();
        });
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
     <div class="container">
     <div class="row">
         <div class="col-md-5 ">
             <div class="card">
                 <div class="card-body">
                     <div class="row">
                         <div class="col">
                             <center>
                                 <h3>Author Details</h3>
                             </center>
                         </div>
                     </div>
                     <div class="row">
                         <div class="col">
                             <center>
                                 <img src="https://localhost:44377/imgs/writer.png" width="100px" />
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
                         <div class="col-md-4">
                             <label class="form-label">Author ID </label>
                             <div class="mb-3">
                                 <div class="input-group">
                                 <asp:TextBox CssClass="form-control" placeholder="ID" ID="TextBox1" runat="server"></asp:TextBox>
                                 <asp:Button ID="Button4" CssClass="btn btn-secondary btn-md" runat="server" Text="Go" OnClick="Button4_Click" />                             
                                </div>
                             </div>
                         </div>
                         <div class="col-md-8">
                             <label class="form-label">Author Name </label>
                             <div class="mb-3">
                                 <asp:TextBox CssClass="form-control" placeholder="Name" ID="TextBox2" runat="server" ></asp:TextBox>
                             </div>
                         </div>
                     </div>                     
                     <div class="row">
                         <div class="col-4 mx-auto">
                             <div class="mb-3">
                                 <asp:Button ID="Button1" CssClass="btn btn-success w-100 btn-md" runat="server" Text="Add" OnClick="Button1_Click" />
                             </div>
                         </div>
                         <div class="col-4 mx-auto">
                             <div class="mb-3">
                                 <asp:Button ID="Button2" CssClass="btn btn-primary w-100 btn-md" runat="server" Text="Update" OnClick="Button2_Click" />
                             </div>
                         </div>
                         <div class="col-4 mx-auto">
                             <div class="mb-3">
                                 <asp:Button ID="Button3" CssClass="btn btn-danger w-100 btn-md" runat="server" Text="Delete" OnClick="Button3_Click" />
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
                                 <h3>Author List </h3>
                             </center>
                         </div>
                     </div>                                                               
                     <div class="row">
                         <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:elibraryDBConnectionString %>" ProviderName="<%$ ConnectionStrings:elibraryDBConnectionString.ProviderName %>" SelectCommand="SELECT * FROM [author_master_tbl]"></asp:SqlDataSource>
                         <div class="col">
                             <asp:GridView CssClass="table table-striped" ID="GridView1" runat="server" AutoGenerateColumns="False" DataKeyNames="author_id" DataSourceID="SqlDataSource1">
                                 <Columns>
                                     <asp:BoundField DataField="author_id" HeaderText="author_id" ReadOnly="True" SortExpression="author_id" />
                                     <asp:BoundField DataField="author_name" HeaderText="author_name" SortExpression="author_name" />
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
