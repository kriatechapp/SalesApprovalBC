table 50100 "Sales Approval Setup"
{
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Primary Key"; Code[10]) { }
        field(10; "Approval Limit"; Decimal) { }
        field(20; "Integration URL"; Text[250]) { }
    }

    keys
    {
        key(PK; "Primary Key") { Clustered = true; }
    }
}