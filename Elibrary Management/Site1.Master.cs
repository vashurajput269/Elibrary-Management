using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Elibrary_Management
{
    public partial class Site1 : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            try
            {
                if (Session["role"]==null)
                {
                    linkbutton1.Visible = true;     //User login
                    linkbutton2.Visible = true;     //Signup
                    linkbutton3.Visible = false;    //Logout
                    linkbutton7.Visible = false;    //Hello user

                    linkbutton6.Visible = true;     //Admin login
                    linkbutton11.Visible = false;   //Author management
                    linkbutton12.Visible = false;   //Publiser Management
                    linkbutton8.Visible = false;    //Book Inventory
                    linkbutton9.Visible = false;    //Book Issuing
                    linkbutton10.Visible = false;   //Member Management
                }
                else if(Session["role"].Equals("user")){

                    linkbutton1.Visible = false;     //User login
                    linkbutton2.Visible = false;     //Signup
                    linkbutton3.Visible = true;    //Logout
                    linkbutton7.Visible = true;    //Hello user
                    linkbutton7.Text = "Hello,"+ Session["fullname"].ToString();

                    linkbutton6.Visible = true;     //Admin login
                    linkbutton11.Visible = false;   //Author management
                    linkbutton12.Visible = false;   //Publiser Management
                    linkbutton8.Visible = false;    //Book Inventory
                    linkbutton9.Visible = false;    //Book Issuing
                    linkbutton10.Visible = false;   //Member Management
                }
                else if (Session["role"].Equals("admin"))
                {

                    linkbutton1.Visible = false;     //User login
                    linkbutton2.Visible = false;     //Signup
                    linkbutton3.Visible = true;    //Logout
                    linkbutton7.Visible = true;    //Hello user
                    linkbutton7.Text = "Hello, Admin";

                    linkbutton6.Visible = false;     //Admin login
                    linkbutton11.Visible = true;   //Author management
                    linkbutton12.Visible = true;   //Publiser Management
                    linkbutton8.Visible = true;    //Book Inventory
                    linkbutton9.Visible = true;    //Book Issuing
                    linkbutton10.Visible = true;   //Member Management
                }
            }
            catch(Exception ex)
            {

            }

            
        }

        protected void linkbutton6_Click(object sender, EventArgs e)
        {
            Response.Redirect("adminlogin.aspx");
        }

        protected void linkbutton11_Click(object sender, EventArgs e)
        {
            Response.Redirect("adminauthormanagement.aspx");
        }

        protected void linkbutton12_Click(object sender, EventArgs e)
        {
            Response.Redirect("adminpublishermanagement.aspx");
        }

        protected void linkbutton8_Click(object sender, EventArgs e)
        {
            Response.Redirect("adminbookinventory.aspx");
        }

        protected void linkbutton9_Click(object sender, EventArgs e)
        {
            Response.Redirect("adminbookissue.aspx");
        }

        protected void linkbutton10_Click(object sender, EventArgs e)
        {
            Response.Redirect("adminmembermanagement.aspx");
        }

        protected void linkbutton1_Click(object sender, EventArgs e)
        {
            Response.Redirect("Userlogin.aspx");
        }

        protected void linkbutton2_Click(object sender, EventArgs e)
        {
            Response.Redirect("usersignup.aspx");
        }

        protected void linkbutton3_Click(object sender, EventArgs e)
        {
            Session["username"] = "";
            Session["fullname"] = "";
            Session["role"] = "";
            Session["status"] = "";

            linkbutton1.Visible = true;     //User login
            linkbutton2.Visible = true;     //Signup
            linkbutton3.Visible = false;    //Logout
            linkbutton7.Visible = false;    //Hello user

            linkbutton6.Visible = true;     //Admin login
            linkbutton11.Visible = false;   //Author management
            linkbutton12.Visible = false;   //Publiser Management
            linkbutton8.Visible = false;    //Book Inventory
            linkbutton9.Visible = false;    //Book Issuing
            linkbutton10.Visible = false;   //Member Management

            Response.Redirect("homepage.aspx");
        }

        protected void linkbutton4_Click(object sender, EventArgs e)
        {
            Response.Redirect("viewbooks.aspx");
        }

        protected void linkbutton7_Click(object sender, EventArgs e)
        {
            Response.Redirect("userprofile.aspx");
        }
    }
}