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
    //----------Christian-------------
    function Find(const AComunidad: String): PComunidadNode; //recorrer lista para buscar comunidad
    function Exists(const AComunidad: String): Boolean;      //verificar si ya existe
    function Append(const AComunidad: String): Boolean; //insertar al final si no existe
    procedure Print; // print all communities from head to tail

    
    function UsuarioExisteEnComunidad(const nombreComunidad, nombreUsuario: string): Boolean;
    function AgregarUsuarioAComunidad(const nombreComunidad, nombreUsuario: string): string;  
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

// --- FLUJO DE CREAR COMUNIDAD ---
//
// 1 -> LL.exists() retorna un booleano, comprueba si la comunidad existe, si no existe crearla
// 2 -> LL.append() inserción al final, además, inicializa su lista de usuarios

// --- FLUJO DE CREAR USUARIO ---
//
// 1 -> LL.exists() retorna un booleano, comprueba si la comunidad existe, si no existe retornar error
// 2 -> LU.exists() retorna un booleano, comprueba si el usuario ya existe en la comunidad, si no existe crearlo, si existe retornar error
// 3 -> LU.append() inserción al final del usuario

// ========================
// ===    CHRISTIAN     ===
// ========================

//recorre la lista principal y retorna el puntero a la comunidad si existe
function TListaDeListas.Find(const AComunidad: String): PComunidadNode;
var
  p: PComunidadNode;
begin
  Result := nil;
  p := cabeza;
  while p <> nil do
  begin
    if AnsiCompareText(p^.comunidad, AComunidad) = 0 then
      Exit(p); //encontrada
    p := p^.siguiente;
  end;
end;

//retorna true si la comunidad ya existe
function TListaDeListas.Exists(const AComunidad: String): Boolean;
begin
  Result := Find(AComunidad) <> nil;
end;

//inserta al final si no existe la comunidad
function TListaDeListas.Append(const AComunidad: String): Boolean;
var
  n: PComunidadNode;
begin
  Result := False;

  //validar nombre no vacio
  if Trim(AComunidad) = '' then
  begin
    writeln('Error: el nombre de la comunidad esta vacio.');
    Exit(False);
  end;

  //1) Verificar existencia
  if Exists(AComunidad) then
  begin
    writeln('Error: la comunidad "' + AComunidad + '" ya existe.');
    Exit(False);
  end;

  //2) Crear nuevo nodo de comunidad
  New(n);
  n^.comunidad := AComunidad;
  n^.siguiente := nil;

  //inicializar lista de usuarios vacia para esta comunidad
  New(n^.usuarios);                         //reservar memoria para el puntero
  n^.usuarios^ := TListaDeUsuarios.Create;  //crear la instancia y guardarla

  //3) insertar al final usando tail
  if cabeza = nil then
  begin
    cabeza := n;
    cola := n;
  end
  else
  begin
    cola^.siguiente := n;
    cola := n;
  end;

  Result := True;
end;

procedure TListaDeListas.Print;
var
  p: PComunidadNode;
begin
  p := cabeza;
  while p <> nil do
  begin
    writeln('Comunidad: ', p^.comunidad);
    p := p^.siguiente;
  end;
end;


function TListaDeListas.UsuarioExisteEnComunidad(const nombreComunidad, nombreUsuario: string): Boolean;
var
  comunidadActual: PComunidadNode;
  usuarioActual: PUsuarioNode;
begin
  comunidadActual := Find(nombreComunidad);
  if comunidadActual = nil then
    Exit(False); // La comunidad no existe

  usuarioActual := comunidadActual^.usuarios^.cabeza;
  while usuarioActual <> nil do
  begin
    if usuarioActual^.usuario = nombreUsuario then
      Exit(True); // Usuario encontrado
    usuarioActual := usuarioActual^.siguiente;
  end;

  Exit(False); // Usuario no encontrado
end;

// Método para agregar usuario a una comunidad
function TListaDeListas.AgregarUsuarioAComunidad(const nombreComunidad, nombreUsuario: string): string;
var
  comunidadActual: PComunidadNode;
  nuevoUsuario: PUsuarioNode;
begin
  comunidadActual := Find(nombreComunidad);
  if comunidadActual = nil then
    Exit('Error: La comunidad no existe.');

  if UsuarioExisteEnComunidad(nombreComunidad, nombreUsuario) then
    Exit('Error: El usuario ya existe en la comunidad.');

  // Crear el nuevo usuario
  New(nuevoUsuario);
  nuevoUsuario^.usuario := nombreUsuario;
  nuevoUsuario^.siguiente := nil;

  // Insertar al final de la lista de usuarios
  if comunidadActual^.usuarios^.cabeza = nil then
  begin
    comunidadActual^.usuarios^.cabeza := nuevoUsuario;
    comunidadActual^.usuarios^.cola := nuevoUsuario;
  end
  else
  begin
    comunidadActual^.usuarios^.cola^.siguiente := nuevoUsuario;
    comunidadActual^.usuarios^.cola := nuevoUsuario;
  end;

  Exit('Usuario agregado satisfactoriamente.');
end;
end.

