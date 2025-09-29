unit AVLTree;

{$mode ObjFPC}{$H+}

interface

uses
  Classes, SysUtils;

type
  TMensajeComunidad = class
  public
    Autor  : string;
    Texto  : string;
    Fecha  : TDateTime;
    constructor Create(const AAutor, ATexto: string; AFecha: TDateTime);
  end;

  PMsgNode = ^TMsgNode;
  TMsgNode = record
    Msg : TMensajeComunidad;
    Next: PMsgNode;
  end;

  TListaMensajes = class
  private
    FHead : PMsgNode;
    FCount: Integer;
  public
    constructor Create;
    destructor Destroy; override;
    procedure Clear;
    procedure Add(const AMsg: TMensajeComunidad);
    function  IsEmpty: Boolean;
    function  Count: Integer;
    function  ToStringList: TStringList;
  end;


  PBSTNode = ^TBSTNode;
  TBSTNode = record
    Nombre       : string;
    Mensajes     : TListaMensajes;
    FechaCreacion: TDateTime;
    Left, Right  : PBSTNode;
  end;

  TCommunityBST = class
  private
    FRoot: PBSTNode;
    procedure ClearNode(N: PBSTNode);
    function  NewNode(const Nombre: string): PBSTNode;
    function  InsertNode(var R: PBSTNode; const Nombre: string): PBSTNode;
    function  FindNode(R: PBSTNode; const Nombre: string): PBSTNode;
  public
    constructor Create;
    destructor Destroy; override;
    procedure Clear;

    function  Exists(const Nombre: string): Boolean;
    function  CreateCommunity(const Nombre: string): PBSTNode;

    procedure AddMessage(const Nombre, Autor, Texto: string; const Fecha: TDateTime);
    function  GetMessages(const Nombre: string): TStringList;

    function  InOrderToArray: TStringList;
  end;

  TCommunityFeed = class
  public
    procedure Add(const Comunidad, Autor, Texto, FechaStr: string);
  end;

var

  GCommunities   : TCommunityBST;
  GCommunityFeed : TCommunityFeed;

implementation

constructor TMensajeComunidad.Create(const AAutor, ATexto: string; AFecha: TDateTime);
begin
  Autor := AAutor; Texto := ATexto; Fecha := AFecha;
end;

constructor TListaMensajes.Create;
begin
  inherited Create;
  FHead := nil; FCount := 0;
end;

destructor TListaMensajes.Destroy;
begin
  Clear;
  inherited Destroy;
end;

procedure TListaMensajes.Clear;
var n, nx: PMsgNode;
begin
  n := FHead;
  while n <> nil do
  begin
    nx := n^.Next;
    n^.Msg.Free;
    Dispose(n);
    n := nx;
  end;
  FHead := nil; FCount := 0;
end;

procedure TListaMensajes.Add(const AMsg: TMensajeComunidad);
var n, last: PMsgNode;
begin
  New(n); n^.Msg := AMsg; n^.Next := nil;
  if FHead = nil then FHead := n
  else begin
    last := FHead;
    while last^.Next <> nil do last := last^.Next;
    last^.Next := n;
  end;
  Inc(FCount);
end;

function TListaMensajes.IsEmpty: Boolean;
begin
  Result := FHead = nil;
end;

function TListaMensajes.Count: Integer;
begin
  Result := FCount;
end;

function TListaMensajes.ToStringList: TStringList;
var cur: PMsgNode;
begin
  Result := TStringList.Create;
  cur := FHead;
  while cur <> nil do
  begin           atgpt.com/
    Result.Add(Format('%s | %s: %s',
      [FormatDateTime('dd/mm/yyyy hh:nn', cur^.Msg.Fecha),
       cur^.Msg.Autor, cur^.Msg.Texto]));
    cur := cur^.Next;
  end;
end;

constructor TCommunityBST.Create;
begin
  inherited Create;
  FRoot := nil;
end;

destructor TCommunityBST.Destroy;
begin
  Clear;
  inherited Destroy;
end;

procedure TCommunityBST.ClearNode(N: PBSTNode);
begin
  if N=nil then Exit;
  ClearNode(N^.Left);
  ClearNode(N^.Right);
  N^.Mensajes.Free;
  Dispose(N);
end;

procedure TCommunityBST.Clear;
begin
  ClearNode(FRoot);
  FRoot := nil;
end;

function TCommunityBST.NewNode(const Nombre: string): PBSTNode;
begin
  New(Result);
  Result^.Nombre := Nombre;
  Result^.Mensajes := TListaMensajes.Create;
  Result^.FechaCreacion := Now;
  Result^.Left := nil; Result^.Right := nil;
end;

function TCommunityBST.InsertNode(var R: PBSTNode; const Nombre: string): PBSTNode;
var cmp: Integer;
begin
  if R = nil then
  begin
    R := NewNode(Nombre); Exit(R);
  end;
  cmp := AnsiCompareText(Nombre, R^.Nombre);
  if cmp = 0 then Exit(R)
  else if cmp < 0 then Result := InsertNode(R^.Left, Nombre)
                  else Result := InsertNode(R^.Right, Nombre);
end;

function TCommunityBST.FindNode(R: PBSTNode; const Nombre: string): PBSTNode;
var cmp: Integer;
begin
  while R <> nil do
  begin
    cmp := AnsiCompareText(Nombre, R^.Nombre);
    if cmp = 0 then Exit(R)
    else if cmp < 0 then R := R^.Left else R := R^.Right;
  end;
  Result := nil;
end;

function TCommunityBST.Exists(const Nombre: string): Boolean;
begin
  Result := FindNode(FRoot, Trim(Nombre)) <> nil;
end;

function TCommunityBST.CreateCommunity(const Nombre: string): PBSTNode;
begin
  Result := InsertNode(FRoot, Trim(Nombre));
end;

procedure TCommunityBST.AddMessage(const Nombre, Autor, Texto: string; const Fecha: TDateTime);
var N: PBSTNode;
begin
  if Trim(Nombre) = '' then Exit;
  N := FindNode(FRoot, Nombre);
  if N = nil then
    N := InsertNode(FRoot, Nombre);
  N^.Mensajes.Add(TMensajeComunidad.Create(Autor, Texto, Fecha));
end;

function TCommunityBST.GetMessages(const Nombre: string): TStringList;
var N: PBSTNode;
begin
  N := FindNode(FRoot, Nombre);
  if N = nil then Exit(nil);
  Result := N^.Mensajes.ToStringList;
end;

function TCommunityBST.InOrderToArray: TStringList;
  procedure Walk(R: PBSTNode; L: TStrings);
  begin
    if R=nil then Exit;
    Walk(R^.Left, L);
    L.Add(R^.Nombre);
    Walk(R^.Right, L);
  end;
begin
  Result := TStringList.Create;
  Walk(FRoot, Result);
end;


procedure TCommunityFeed.Add(const Comunidad, Autor, Texto, FechaStr: string);
var fs: TFormatSettings; dt: TDateTime;
begin
  fs := DefaultFormatSettings;
  fs.DateSeparator  := '/';
  fs.TimeSeparator  := ':';
  fs.ShortDateFormat := 'dd/mm/yyyy';
  fs.LongTimeFormat  := 'hh:nn';
  if not TryStrToDateTime(FechaStr, dt, fs) then dt := Now;
  if Assigned(GCommunities) then
    GCommunities.AddMessage(Comunidad, Autor, Texto, dt);
end;

initialization
  GCommunities   := TCommunityBST.Create;
  GCommunityFeed := TCommunityFeed.Create;

finalization
  GCommunityFeed.Free;
  GCommunities.Free;

end.

