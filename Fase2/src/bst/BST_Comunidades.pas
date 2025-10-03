unit BST_Comunidades;

{$mode objfpc}{$H+}

interface

uses
  Classes, SysUtils, Process, StrUtils;

type

  TMensajeComunidad = class
  private
    Autor: String;
    Mensaje: String;
    Fecha: TDateTime;
  public
    constructor Create(_Autor: String; _Mensaje: String; _Fecha: TDateTime);
    property GetAutor: String read Autor;
    property GetMensaje: String read Mensaje;
    property GetFecha: TDateTime read Fecha;
  end;

  TListNode = class
  private
    Mensaje: TMensajeComunidad;
    Next: TListNode;
  public
    constructor Create(_Mensaje: TMensajeComunidad);
  end;

  TArrayOfMensajes = array of TMensajeComunidad;

  TListaMensajes = class
  private
    Head: TListNode;
  public
    constructor Create();
    procedure AddMensaje(Mensaje: TMensajeComunidad);
    function GetMensajes(): TArrayOfMensajes;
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
    function GetMensajes(): TArrayOfMensajes;
  end;

  TArrayOfBSTNodes = array of TBSTNode;

  TBSTree = class
    Root: TBSTNode;
  public
    constructor Create();
    procedure CrearComunidad(NombreComunidad: String);
    function Search(NombreComunidad: String): TBSTNode;
    procedure Insert(NombreComunidad: String; Mensaje: TMensajeComunidad);
    function ToArray(): TArrayOfBSTNodes;
    procedure ToArray(var node: TBSTNode; var arr: TArrayOfBSTNodes; var index: Integer);
    procedure PrintPreOrder();
    procedure PrintPreOrder(node: TBSTNode);

    // Nuevo método para generar el reporte
    procedure GenerarReporte(NombreArchivo: String = 'reporte_comunidades.dot');
  private
    procedure GenerarDot(node: TBSTNode; var f: Text; var nodeId: Integer);
  end;

implementation

constructor TMensajeComunidad.Create(_Autor: String; _Mensaje: String; _Fecha: TDateTime);
begin
  Self.Autor := _Autor;
  Self.Mensaje := _Mensaje;
  Self.Fecha := _Fecha;
end;

constructor TListNode.Create(_Mensaje: TMensajeComunidad);
begin
  Self.Mensaje := _Mensaje;
  Self.Next := nil;
end;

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
    Self.Head := NewNode
  else
  begin
    Temp := Self.Head;
    while Temp.Next <> nil do
      Temp := Temp.Next;
    Temp.Next := NewNode;
  end;
end;

function TListaMensajes.GetMensajes(): TArrayOfMensajes;
var
  arr: TArrayOfMensajes;
  Temp: TListNode;
begin
  SetLength(arr, 0);
  Temp := Head;
  while Temp <> nil do
  begin
    SetLength(arr, Length(arr) + 1);
    arr[High(arr)] := Temp.Mensaje;
    Temp := Temp.Next;
  end;
  Result := arr;
end;

function TListaMensajes.IsEmpty(): Boolean;
begin
  Result := Head = nil;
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

constructor TBSTree.Create();
begin
  Self.Root := nil;
end;

procedure TBSTree.CrearComunidad(NombreComunidad: String);
var
  Cur, Parent: TBSTNode;
  Cmp: Integer;
begin
  if Trim(NombreComunidad) = '' then Exit;
  if Root = nil then
  begin
    Root := TBSTNode.Create;
    Root.Nombre := Trim(NombreComunidad);
    Root.Mensajes := TListaMensajes.Create;
    Root.FechaCreacion := Now;
    Exit;
  end;

  if Search(NombreComunidad) <> nil then
  begin
    WriteLn('La comunidad "', NombreComunidad, '" ya existe.');
    Exit;
  end;

  Cur := Root; Parent := nil;
  while Cur <> nil do
  begin
    Parent := Cur;
    Cmp := AnsiCompareText(Trim(NombreComunidad), Cur.Nombre);
    if Cmp = 0 then Exit
    else if Cmp < 0 then Cur := Cur.Left
    else Cur := Cur.Right;
  end;

  Cur := TBSTNode.Create;
  Cur.Nombre := Trim(NombreComunidad);
  Cur.Mensajes := TListaMensajes.Create;
  Cur.FechaCreacion := Now;
  if AnsiCompareText(Cur.Nombre, Parent.Nombre) < 0 then
    Parent.Left := Cur
  else
    Parent.Right := Cur;
end;

function TBSTree.Search(NombreComunidad: String): TBSTNode;
var
  Cur: TBSTNode;
  Cmp: Integer;
begin
  Cur := Root;
  while Cur <> nil do
  begin
    Cmp := AnsiCompareText(Trim(NombreComunidad), Cur.Nombre);
    if Cmp = 0 then
      Exit(Cur)
    else if Cmp < 0 then
      Cur := Cur.Left
    else
      Cur := Cur.Right;
  end;
  Result := nil;
end;

procedure TBSTree.Insert(NombreComunidad: String; Mensaje: TMensajeComunidad);
var
  Node: TBSTNode;
begin
  if Trim(NombreComunidad) = '' then Exit;
  Node := Search(NombreComunidad);
  if Node = nil then Exit;
  if Node.Mensajes = nil then
    Node.Mensajes := TListaMensajes.Create;
  Node.Mensajes.AddMensaje(Mensaje);
end;

function TBSTree.ToArray(): TArrayOfBSTNodes;
var
  comunidades: TArrayOfBSTNodes;
  index: Integer;
begin
  SetLength(comunidades, 0);
  index := 0;
  ToArray(Root, comunidades, index);
  Result := comunidades;
end;

procedure TBSTree.ToArray(var node: TBSTNode; var arr: TArrayOfBSTNodes; var index: Integer);
begin
  if node = nil then Exit;
  SetLength(arr, index + 1);
  arr[index] := node;
  Inc(index);
  ToArray(node.Left, arr, index);
  ToArray(node.Right, arr, index);
end;

procedure TBSTree.PrintPreOrder();
begin
  PrintPreOrder(Root);
end;

procedure TBSTree.PrintPreOrder(node: TBSTNode);
begin
  if node = nil then Exit;
  WriteLn('Comunidad: ', node.GetInfo());
  PrintPreOrder(node.Left);
  PrintPreOrder(node.Right);
end;

constructor TBSTNode.Create();
begin
  Nombre := '';
  Mensajes := nil;
  FechaCreacion := 0;
  Left := nil;
  Right := nil;
end;

function TBSTNode.GetInfo(): String;
begin
  Result := Nombre;
end;

function TBSTNode.GetMensajes(): TArrayOfMensajes;
begin
  if Mensajes <> nil then
    Result := Mensajes.GetMensajes()
  else
    SetLength(Result, 0);
end;

// Metodo para generar el reporte DOT y SVG
function EscapeLabel(const S: String): String;
begin
  Result := StringReplace(S, '\', '\\', [rfReplaceAll]);
  Result := StringReplace(Result, '"', '\"', [rfReplaceAll]);
  Result := StringReplace(Result, '\n', '\\n', [rfReplaceAll]);
end;

procedure TBSTree.GenerarReporte(NombreArchivo: String = 'reporte_comunidades.dot');
var
  DotFile: Text;
  SVGFile: String;
  Process: TProcess;
  Output: TStringList;
  NodeID: Integer;
begin
  if Self.Root = nil then
  begin
    WriteLn('El árbol está vacío. No se generará reporte.');
    Exit;
  end;

  Assign(DotFile, NombreArchivo);
  Rewrite(DotFile);
  try
    Writeln(DotFile, 'digraph BSTComunidades {');
    Writeln(DotFile, '  node [fontname="Arial", fontsize=12];');
    Writeln(DotFile, '  edge [color=black];');

    NodeID := 0;
    GenerarDot(Self.Root, DotFile, NodeID);

    Writeln(DotFile, '}');
    Close(DotFile);

    // Generar SVG
    SVGFile := ChangeFileExt(NombreArchivo, '.svg');
    Process := TProcess.Create(nil);
    try
      Process.Executable := 'dot'; // Asegúrate de tener Graphviz instalado
      Process.Parameters.Add('-Tsvg');
      Process.Parameters.Add(NombreArchivo);
      Process.Parameters.Add('-o');
      Process.Parameters.Add(SVGFile);
      Process.Options := [poWaitOnExit, poUsePipes];
      Process.Execute;

      Output := TStringList.Create;
      try
        Output.LoadFromStream(Process.Output);
        if Process.ExitCode = 0 then
          WriteLn('Reporte generado correctamente: ', SVGFile)
        else
          WriteLn('Error al generar SVG. Salida de dot:', Output.Text);
      finally
        Output.Free;
      end;

    finally
      Process.Free;
    end;

  except
    on E: Exception do
      WriteLn('Error al escribir el archivo DOT: ', E.Message);
  end;
end;

procedure TBSTree.GenerarDot(node: TBSTNode; var f: Text; var nodeId: Integer);
var
  NodeName: String;
  MensajesCount: Integer;
  FechaStr: String;
begin
  if node = nil then Exit;

  NodeName := 'node' + IntToStr(nodeId);
  Inc(nodeId);

  FechaStr := FormatDateTime('dd/mm/yyyy', node.FechaCreacion);
  if node.Mensajes <> nil then
    MensajesCount := node.Mensajes.GetSize()
  else
    MensajesCount := 0;

  Writeln(f, '  ', NodeName, ' [label="', EscapeLabel(
    node.Nombre + '\nFecha creacion: ' + FechaStr + '\nMensajes publicados: ' + IntToStr(MensajesCount)
  ), '", shape=box, style=rounded, color=orange, fontcolor=black];');

  if node.Left <> nil then
  begin
    Writeln(f, '  ', NodeName, ' -> node', IntToStr(nodeId), ';');
    GenerarDot(node.Left, f, nodeId);
  end;
  if node.Right <> nil then
  begin
    Writeln(f, '  ', NodeName, ' -> node', IntToStr(nodeId), ';');
    GenerarDot(node.Right, f, nodeId);
  end;
end;

end.