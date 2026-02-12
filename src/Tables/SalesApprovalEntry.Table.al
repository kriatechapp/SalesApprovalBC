table 50101 "Sales Approval Entry"
{
    fields
    {
        field(1; "Document No."; Code[20]) { }
        field(2; Status; Enum "Approval Status") { }
        field(3; "Requested By"; Code[50]) { }
        field(4; "Approved By"; Code[50]) { }
    }

    keys
    {
        key(PK; "Document No.") { Clustered = true; }
    }
}