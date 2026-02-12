codeunit 50102 "Sales Events"
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Sales Document",
     'OnBeforeReleaseSalesDoc', '', true, true)]
    local procedure CheckApproval(var SalesHeader: Record "Sales Header")
    var
        Entry: Record "Sales Approval Entry";
        Setup: Record "Sales Approval Setup";
    begin
        if not Setup.Get('SETUP') then
            exit;

        if SalesHeader.Amount <= Setup."Approval Limit" then
            exit;

        if not Entry.Get(SalesHeader."No.") then
            Error('Pedido precisa de aprovação.');

        if Entry.Status <> Entry.Status::Approved then
            Error('Pedido ainda não aprovado.');
    end;
}