program test;

{$mode ObjFPC}{$H+}


uses
    Classes, SysUtils, ListaDeListas;

var
    list: PListaDeListas;

begin
    //probar los métodos aquí:
    New(list);
    list^ := TListaDeListas.Create;
    writeln('Una inserción');
    list^.Append('España');
    list^.Print;
    list^.Append('Guatemala');
    list^.Append('Villa Nueva');
    writeln('Tres Inserciones');
    list^.Print;

    writeln('Fallo al insertar repetido');
    list^.Append('Guatemala');
    list^.Append('España');
end.