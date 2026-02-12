codeunit 50101 "Sales Integration"
{
    procedure SendOrder(DocumentNo: Code[20])
    var
        Setup: Record "Sales Approval Setup";
        Client: HttpClient;
        Response: HttpResponseMessage;
        Log: Record "Integration Log";
    begin
        if not Setup.Get('SETUP') then
            exit;

        Client.Post(Setup."Integration URL", '', Response);

        Log.Init();
        Log."Document No." := DocumentNo;
        Log."Date Time" := CurrentDateTime();

        if Response.IsSuccessStatusCode() then begin
            Log.Success := true;
            Log.Message := 'Sent successfully';
        end else begin
            Log.Success := false;
            Log.Message := 'Error';
        end;

        Log.Insert();
    end;
}