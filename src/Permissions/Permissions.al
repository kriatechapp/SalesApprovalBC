permissionset 50100 SalesApprovalPerm
{
    Assignable = true;

    Permissions =
        tabledata "Sales Approval Entry" = RIMD,
        tabledata "Integration Log" = RIMD;
}