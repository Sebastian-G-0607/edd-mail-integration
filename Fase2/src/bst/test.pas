program test;

{$mode ObjFPC}{$H+}

uses
    Classes, SysUtils, BST_Comunidades;

var
    Tree: TBSTree;
    Mensaje: TMensajeComunidad;
    TestArray: TArrayOfMensajes;
    i: Integer;
begin
    // Código principal aquí
    Tree := TBSTree.Create;
    Tree.CrearComunidad('Lectura');
    Tree.CrearComunidad('Zumba');
    Tree.CrearComunidad('Deportes');
    Tree.CrearComunidad('Música');

    for i := 0 to 3 do
    begin
        Mensaje := TMensajeComunidad.Create('Autor ' + IntToStr(i), 'Mensaje ' + IntToStr(i), Now);
        Tree.Insert('Lectura', Mensaje);
    end;

    for i := 4 to 7 do
    begin
        Mensaje := TMensajeComunidad.Create('Autor ' + IntToStr(i), 'Mensaje ' + IntToStr(i), Now);
        Tree.Insert('Zumba', Mensaje);
    end;

    for i := 0 to 3 do
    begin
        Mensaje := TMensajeComunidad.Create('Autor ' + IntToStr(i), 'Mensaje ' + IntToStr(i), Now);
        Tree.Insert('Deportes', Mensaje);
    end;

    for i := 0 to 3 do
    begin
        Mensaje := TMensajeComunidad.Create('Autor ' + IntToStr(i), 'Mensaje ' + IntToStr(i), Now);
        Tree.Insert('Música', Mensaje);
    end;

    Tree.PrintPreOrder();
    TestArray := Tree.Search('Zumba').GetMensajes();
    
    WriteLn;
    WriteLn('Mensajes en la comunidad "Zumba":');
    for i := 0 to Length(TestArray) - 1 do
    begin
        WriteLn('Autor: ', TestArray[i].GetAutor);
        WriteLn('Mensaje: ', TestArray[i].GetMensaje);
        WriteLn('Fecha: ', DateTimeToStr(TestArray[i].GetFecha));
        WriteLn('-----------------------');
    end;

    WriteLn;
    WriteLn('Generando reporte DOT y SVG...');
    Tree.GenerarReporte();
    WriteLn('Reporte generado.');

    // Liberar memoria
    Tree.Free;
end.