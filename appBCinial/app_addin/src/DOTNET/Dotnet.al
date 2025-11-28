dotnet
{
    assembly(DemoAddin)
    {
        Culture = 'neutral';
        PublicKeyTOken = null;
        Version = '1.0.0.0';
        type(DemoAddin.Functions; func) { }
        type(DemoAddin.Resultado; res) { }

    }
    assembly(mscorlib)
    {
        type("System.String"; TestString) { }
    }
}





