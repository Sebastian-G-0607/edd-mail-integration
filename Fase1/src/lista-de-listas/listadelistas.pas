unit ListaDeListas;

{$mode ObjFPC}{$H+}

interface

uses
  Classes, SysUtils;

type
  // list of users node definition
  PUsuarioNode = ^TUsuarioNode;
  TUsuarioNode = record
    usuario: String;
    siguiente: PUsuarioNode;
  end;

  // list of users definition
  PListaDeUsuarios = ^TListaDeUsuarios;
  TListaDeUsuarios = class
  private
    cabeza: PUsuarioNode;
    cola: PUsuarioNode;
  public
    constructor Create;
  end;

  // main list node definition
  PComunidadNode = ^TComunidadNode;
  TComunidadNode = record
    comunidad: String;
    siguiente: PComunidadNode;
    usuarios: PListaDeUsuarios; // list of users in the community
  end;

  // list of lists definition
  PListaDeListas = ^TListaDeListas;
  TListaDeListas = class
  private
    cabeza: PComunidadNode;
    cola: PComunidadNode;
  public
    constructor Create;
  end;

implementation

// TListaDeUsuarios methods
constructor TListaDeUsuarios.Create;
begin
  cabeza := nil;
  cola := nil;
end;

// TListaDeListas methods
constructor TListaDeListas.Create;
begin
  cabeza := nil;
  cola := nil;
end;


end.

// --- FLUJO DE CREAR COMUNIDAD ---

// 1 -> LL.exists() retorna un booleano, comprueba si la comunidad existe, si no existe crearla
// 2 -> LL.append() inserción al final, además, inicializa su lista de usuarios

// --- FLUJO DE CREAR USUARIO ---

// 1 -> LL.exists() retorna un booleano, comprueba si la comunidad existe, si no existe retornar error
// 2 -> LU.exists() retorna un booleano, comprueba si el usuario ya existe en la comunidad, si no existe crearlo, si existe retornar error
// 3 -> LU.append() inserción al final del usuario