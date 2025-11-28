page 50308 "PREFIX PageTesteo"
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Administration;


    layout
    {
        area(Content)
        {
            group(GroupName)
            {


                field(IdAddIn; GIdAddIn)
                {
                    Caption = 'Id AddIn';
                    ApplicationArea = All;

                }
                field(CodigoAddIn; GCodigoAddIn)
                {
                    Caption = 'Código AddIn';
                    ApplicationArea = All;

                }


            }
        }
    }

    actions
    {
        area(Processing)
        {

            action(Mensaje)
            {
                ApplicationArea = All;
                Caption = 'TEST MESSAGE';
                ToolTip = ' TEST';

                trigger OnAction()

                begin
#pragma warning disable AA0005
                    if (GIdAPi = GIdAddIn) <> (GIdAPi = GIdAddIn) then begin
                        Message('Los resultados no son iguales');

                    end else begin
#pragma warning restore AA0005
                        Message('Los resultados son iguales');
                    end;
                    ;

                end;
            }
            action("Api_Demo")
            {
                ApplicationArea = All;
                Caption = 'API REST y ADD-IN';
                ToolTip = 'Prueba el API y del ADD-IN';

                trigger OnAction()
                var
                    addin: Codeunit "PREFIX Temp1";
                    api: Codeunit "PREFIX APICode";

                begin
                    api.apiPost();
                    GIdAddIn := '10010';
                    GCodigoAddIn := 'holacaracola';


                end;
            }
        }
    }

    var
        GIdAPi: Text;
        GCodigoAPi: Text;


        GIdAddIn: Text;
        GCodigoAddIn: Text;




}