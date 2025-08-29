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
    writeln('hola')
end.