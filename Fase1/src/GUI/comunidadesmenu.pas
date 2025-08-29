unit comunidadesMenu;

{$mode objfpc}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, StdCtrls;

type

  { TcomunidadesForm }

  TcomunidadesForm = class(TForm)
    crearButton: TButton;
    addButton: TButton;
    nombreTextBox: TEdit;
    Label1: TLabel;
    nombreLabel: TLabel;
    comunidadLabel: TLabel;
    correoLabel: TLabel;
    comunidadTextBox: TEdit;
    correoTextBox: TEdit;
    procedure addButtonClick(Sender: TObject);
    procedure crearButtonClick(Sender: TObject);
  private

  public

  end;

var
  comunidadesForm: TcomunidadesForm;

implementation

{$R *.lfm}

{ TcomunidadesForm }

procedure TcomunidadesForm.crearButtonClick(Sender: TObject);
begin

end;

procedure TcomunidadesForm.addButtonClick(Sender: TObject);
begin

end;

end.

