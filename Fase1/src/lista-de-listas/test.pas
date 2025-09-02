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

    writeln('--- Pruebas de agregar usuario ---');
    // Caso exitoso: comunidad existe, usuario no existe
    writeln(list^.AgregarUsuarioAComunidad('España', 'usuario1')); // Espera éxito

    // Caso error: usuario ya existe
    writeln(list^.AgregarUsuarioAComunidad('España', 'usuario1')); // Espera error (usuario ya existe)

    // Caso exitoso: comunidad existe, usuario no existe
    writeln(list^.AgregarUsuarioAComunidad('Guatemala', 'usuario2')); // Espera éxito

    // Caso error: comunidad no existe
    writeln(list^.AgregarUsuarioAComunidad('NoExiste', 'usuario3')); // Espera error (comunidad no existe)

    // Imprimir estructura para verificar
    writeln('--- Estructura actual ---');
    list^.Print;
end.