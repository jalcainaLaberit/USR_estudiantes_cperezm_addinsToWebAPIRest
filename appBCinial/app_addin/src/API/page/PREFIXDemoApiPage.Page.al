page 50307 "PREFIX DemoApiPage"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Administration;


    layout
    {
        area(Content)
        {

            field(Id; GId)
            {
                Caption = 'Id';
                ApplicationArea = All;
            }
            field(Código; GCode)
            {
                Caption = 'Código';
                ApplicationArea = All;
            }


        }

    }



    actions
    {
        area(Processing)
        {
            action("Api_Demo")
            {
                ApplicationArea = All;
                Caption = 'Api Demo';
                ToolTip = 'Prueba el API';

                trigger OnAction()
                begin
                    apiPost();
                end;
            }
        }
    }

    procedure apiPost()
    var
        Client: HttpClient;
        ResponseMessage: HttpResponseMessage;
        Token: JsonToken;
        Object: JsonObject;
        JsonText: Text;
        Url: Text;
        Content: HttpContent;
        Headers: HttpHeaders;
        JBody: JsonObject;
        TBody: Text;
        Jtoken: JsonToken;
        idapi: Text;
        codeapi: Text;

    begin
        //Headers.Remove('Content-Type');
        //Headers.Add('Content-Type', 'application/json');
        Client.DefaultRequestHeaders.Clear();
        Client.DefaultRequestHeaders.Add('Accept', 'application/json');
        Client.DefaultRequestHeaders.Add('Connection', 'Keep-Alive');
        Client.DefaultRequestHeaders.Add('Accept-Encoding', 'deflate');

        JBody.Add('numero', '10');
        JBody.Add('cadena1', 'hola');
        JBody.Add('cadena2', 'caracola');
        JBody.WriteTo(TBody);
        //JsonText := '{"numero": "10", "cadena1":"hola", "cadena2":"bien"}';
        //Content.Clear();
        Content.WriteFrom(TBody);
        Content.GetHeaders(Headers);
        Headers.Clear();
        Headers.Add('Content-Type', 'application/json');


        Url := 'http://localhost:9090/api/Addin';



        if Client.Post(Url, Content, ResponseMessage) then begin
            if ResponseMessage.IsSuccessStatusCode() then begin
                ResponseMessage.Content.ReadAs(JsonText);
                Message(JsonText);
                JBody.ReadFrom(JsonText);

                JBody.Get('Id', Jtoken);
                Jtoken.WriteTo(idapi);
                idapi := idapi.Replace('"', '');
                GId := idapi;

                JBody.Get('Code', Jtoken);
                Jtoken.WriteTo(codeapi);
                codeapi := codeapi.Replace('"', '');
                GCode := codeapi;
            end
            else begin
                ResponseMessage.Content.ReadAs(JsonText);
                Message('Error conectando con el WS Code: %1 Info: %2', ResponseMessage.HttpStatusCode, ResponseMessage.ReasonPhrase);

            end;

        end
        else
            Message(GetLastErrorText());


    end;

    var
        GId: Text;
        GCode: Text;

}