<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="StockIssues.aspx.cs" Inherits="InventorySystem.StockIssues" %>
<asp:Content ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="d-flex justify-content-between align-items-center mb-3">
        <div><h1 class="mb-0">Stock Issues</h1><span>Module 3</span></div>
        <a class="btn btnStok" href="StockIssueForm.aspx">Issue Stock</a>
    </div>

    <asp:Label ID="lblMessage" runat="server" EnableViewState="false" CssClass="d-block mb-2 textSuccess" />
    <asp:Panel runat="server" CssClass="row g-2 mb-3 align-items-end" DefaultButton="btnApply">
        <div class="col-md-4">Search<asp:TextBox ID="txtSearch" runat="server" CssClass="formControl" placeholder="Issue number or item" /></div>
        <div class="col-md-3">Department<asp:DropDownList ID="ddlDepartment" runat="server" CssClass="formSelect" /></div>
        <div class="col-md-2">Issued from<asp:TextBox ID="txtForm" runat="server" TextMode="Date" CssClass="formControl" /></div>
        <div class="col-md-2">Issued to<asp:TextBox ID="txtTo" runat="server" TextMode="Date" CssClass="formControl" /></div>
        <div class="col-md-1"><asp:Button ID="btnApply" runat="server" text="Apply" CssClass="btn btnOutlineSecondary w-100" OnClick="btnApply_Click" /></div>
    </asp:Panel>

    <div class="table-responsive card-stok p-0">
        <asp:GridView ID="gvIssues" runat="server" AutoGenerateColumns="false" AllowSorting="true" ShowFooter="true" CssClass="table stok-table mb-0" GridLines="None" EmptyDataText="No stock issues found." OnSorting="gvIssues_Sorting" OnRowCommand="gvIssues_RowCommand">  
            <Columns>
                <asp:BoundField DataField="IssueNo" HeaderText="Issue" SortExpression="IssueNo" />
                <asp:BoundField DataField="ItemName" HeaderText="Item" SortExpression="ItemName" />
                <asp:BoundField DataField="Department" HeaderText="Department" SortExpression="Department" />
                <asp:BoundField DataField="IssueDate" HeaderText="Date" SortExpression="IssueDate" DataFormatString="{0:dd MMM yyyy}" />
                <asp:BoundField DataField="Quantity" HeaderText="Quantity" SortExpression="Quantity" />
                <asp:BoundField DataField="StockUsed" HeaderText="Stock used" SortExpression="StockUsed" DataFormatString="{0:N1}%" />
                <asp:BoundField DataField="IssueValue" HeaderText="Value (RM)" SortExpression="IssueValue" DataFormatString="{0:N2}" />
                <asp:TemplateField HeaderText="Actions">
                    <ItemTemplate>
                        <a href='StockIssueForm.aspx?id<%# Eval("IssueID") %>'>Edit</a>
                        <asp:LinkButton runat="server" CssClass="textDanger ms-2" CommandName="Remove" CommandArgument='<%# Eval("IssueID") %>' OnClientClick="return confirm('Delete this stock issue?');">Delete</asp:LinkButton>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>

        </asp:GridView>
    </div>

    <p class="small mt-3">Stock used = quantity issued / balanced before the issue x 100</p>

</asp:Content>