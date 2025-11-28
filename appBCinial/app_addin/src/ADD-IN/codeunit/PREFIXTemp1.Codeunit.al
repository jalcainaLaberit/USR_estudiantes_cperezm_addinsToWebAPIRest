
codeunit 50301 "PREFIX Temp1"
{
    procedure dotnet()
    var
        data: Record "PREFIX NumeroyCadena";
        funcion: DotNet func;
        resultado: DotNet res;

    begin
        funcion := funcion.Functions();
        resultado := resultado.Resultado();

        resultado := funcion.GetResultado(data.Numero1, data.Cadena1, data.Cadena2);

    end;



}

// returnValue: DotNet TestString;
//returnValue := resultado.ToString();

//resultado.Id := 10000 + data.Numero1;
//resultado.Code := data.Cadena1 + data.Cadena2;