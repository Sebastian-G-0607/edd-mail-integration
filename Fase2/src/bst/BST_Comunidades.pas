unit AVLTree;

{$mode objfpc}{$H+}

interface

uses
    Classes, SysUtils, Process, Controls, StdCtrls;

type
    TMensajeComunidad = class
    private
        Autor: String;
        Mensaje: String;
        Fecha: TDateTime;
    public
        constructor Create(Autor: String; Mensaje: String; Fecha: TDateTime);
    end;

    TListNode = class
    private
        Mensaje: TMensajeComunidad;
        Next: TListNode;
    public
        constructor Create(Mensaje: TMensajeComunidad);
    end;

    TListaMensajes = class
    private
        Head: TListNode;
    public
        constructor Create();
        procedure AddMensaje(Mensaje: TMensajeComunidad);
        function GetMensajes(): TStringList;
        function IsEmpty(): Boolean;
        function GetSize(): Integer;
    end;

    TBSTNode = class
    private
        Nombre: String;
        Mensajes: TListaMensajes;
        FechaCreacion: TDateTime;
        Left, Right: TBSTNode;
    public
        constructor Create();
        function GetInfo(): String;
        function GetDraft(): TDraft;
    end;


    TBSTree = class
        Root: TBSTNode;
    public
        constructor Create();
        procedure CrearComunidad(NombreComunidad: String);
        function Search(NombreComunidad: String): TBSTNode;
        procedure Insert(NombreComunidad: String; Mensaje: TMensajeComunidad);
    end;

implementation

{ TMensajeComunidad }

constructor TMensajeComunidad.Create(Autor: String; Mensaje: String; Fecha: TDateTime);
begin
    Self.Autor := Autor;
    Self.Mensaje := Mensaje;
    Self.Fecha := Fecha;
end;

{ TListNode }

constructor TListNode.Create(Mensaje: TMensajeComunidad);
begin
    Self.Mensaje := Mensaje;
    Self.Next := nil;
end;

{ TListaMensajes }

constructor TListaMensajes.Create();
begin
    Self.Head := nil;
end;

procedure TListaMensajes.AddMensaje(Mensaje: TMensajeComunidad);
var
    NewNode, Temp: TListNode;
begin
    NewNode := TListNode.Create(Mensaje);
    if Self.Head = nil then
    begin
        Self.Head := NewNode;
    end
    else
    begin
        Temp := Self.Head;
        while Temp.Next <> nil do
        begin
            Temp := Temp.Next;
        end;
        Temp.Next := NewNode;
    end;
end;

function TListaMensajes.GetSize(): Integer;
var
    Temp: TListNode;
    Count: Integer;
begin
    Count := 0;
    Temp := Self.Head;
    while Temp <> nil do
    begin
        Inc(Count);
        Temp := Temp.Next;
    end;
    Result := Count;
end;

{ TBSTNode }

{ TBSTree }

constructor TBSTree.Create();
begin
    Self.Root := nil;
end;

procedure TBSTree.CrearComunidad(NombreComunidad: String);
begin

end;

procedure TBSTree.Insert(NombreComunidad: String; Mensaje: TMensajeComunidad);
begin
    
end;

end.
