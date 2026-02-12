codeunit 50100 "Sales Approval Mgt"
{
    procedure RequestApproval(SalesHeader: Record "Sales Header")
    var
        Entry: Record "Sales Approval Entry";
    begin
        Entry.Init();
        Entry."Document No." := SalesHeader."No.";
        Entry.Status := Entry.Status::Pending;
        Entry."Requested By" := UserId;
        Entry.Insert();
    end;
}