

page 50301 "PREFIX NumeroyCad"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "PREFIX NumeroyCadena";
    CardPageId = "PREFIX NumeroyCadena";

    layout
    {
        area(Content)
        {
            repeater(GroupName)
            {
                field(Numero1; Numero1)
                {
                    ApplicationArea = All;

                }

                field(Cadena1; Cadena1)
                {
                    ApplicationArea = All;
                }
                field(Cadena2; Cadena2)
                {
                    ApplicationArea = All;
                }


            }
        }
    }





    actions
    {
        area(Processing)
        {
            action(PRUEBA)
            {
                ApplicationArea = ALL;
                Caption = 'PRUEBA ADD-IN';

                trigger OnAction()
                var
                    data: Record "PREFIX NumeroyCadena";
                    funcion: DotNet func;
                    resultado: DotNet res;
                    dot: Codeunit "PREFIX Temp1";
                begin
                    dotnet2();
                end;

            }
        }
    }

    var
        GId: Integer;
        GCode: Text;


    procedure dotnet2()
    var

        id: Integer;
        codes: Text;

    begin
        id := 10000 + Numero1;
        GId := id;
        codes := Cadena1 + Cadena2;
        GCode := codes;
        Message('El id es %1 y el código es %2', GId, GCode);

    end;


}
