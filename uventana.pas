unit uventana;

{$mode objfpc}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, StdCtrls, Grids,
  ExtCtrls, uvector;

type

  { TForm1 }

  TForm1 = class(TForm)
    Button1: TButton;
    BUSQBIN: TButton;
    BUSQSECU: TButton;
    Button10: TButton;
    Button11: TButton;
    Button12: TButton;
    Button13: TButton;
    Button14: TButton;
    Button15: TButton;
    Button16: TButton;
    COSTRING: TButton;
    ELIREP: TButton;
    ORDFREC: TButton;
    ORDQUSORT: TButton;
    ORDSHELLSORT: TButton;
    ORDBURBUJA: TButton;
    ORDSELEC: TButton;
    ORDINSER: TButton;
    ROTAR: TButton;
    INVERTIR: TButton;
    ORDINTER: TButton;
    Button2: TButton;
    Button3: TButton;
    Button4: TButton;
    Button5: TButton;
    Button6: TButton;
    Button7: TButton;
    Button8: TButton;
    Button9: TButton;
    POS: TEdit;
    ELE: TEdit;
    Label1: TLabel;
    SG: TStringGrid;
    procedure BUSQBINClick(Sender: TObject);
    procedure BUSQSECUClick(Sender: TObject);
    procedure Button10Click(Sender: TObject);
    procedure Button11Click(Sender: TObject);
    procedure Button12Click(Sender: TObject);
    procedure Button13Click(Sender: TObject);
    procedure Button14Click(Sender: TObject);
    procedure Button15Click(Sender: TObject);
    procedure Button16Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure Button4Click(Sender: TObject);
    procedure Button5Click(Sender: TObject);
    procedure Button6Click(Sender: TObject);
    procedure Button7Click(Sender: TObject);
    procedure Button8Click(Sender: TObject);
    procedure Button9Click(Sender: TObject);
    procedure COSTRINGClick(Sender: TObject);
    procedure ELIREPClick(Sender: TObject);
    procedure INVERTIRClick(Sender: TObject);
    procedure ORDBURBUJAClick(Sender: TObject);
    procedure ORDFRECClick(Sender: TObject);
    procedure ORDINSERClick(Sender: TObject);
    procedure ORDINTERClick(Sender: TObject);
    procedure ORDQUSORTClick(Sender: TObject);
    procedure ORDSELECClick(Sender: TObject);
    procedure ORDSHELLSORTClick(Sender: TObject);
    procedure ROTARClick(Sender: TObject);
  private
     V,A,B:TVector;
     procedure updateSG();
  public

  end;

var
  Form1: TForm1;

implementation

{$R *.lfm}

{ TForm1 }

procedure TForm1.Button1Click(Sender: TObject);
begin
  V:=TVector.crear();
  A:=TVector.crear();
  B:=TVector.crear();
  updateSG();
  showMessage('Vector inicializado...');
end;

procedure TForm1.BUSQBINClick(Sender: TObject);
var                                          //boton busqBin
  posE:integer;
begin
  posE:= V.busqBin(StrToInt(ELE.Text));
  POS.Text:=IntToStr(posE);
  ELE.Text:='';
  SG.row:=0;
  SG.Col:=posE-1;
  SG.SetFocus;
end;

procedure TForm1.BUSQSECUClick(Sender: TObject);
var
  posE:integer;
begin
  posE:= V.busqsecu(StrToInt(ELE.Text));
  POS.Text:=IntToStr(posE);
  ELE.Text:='';
  SG.row:=0;
  SG.Col:=posE-1;
  SG.SetFocus;
end;

procedure TForm1.Button10Click(Sender: TObject);
begin                                  //segmentar
  V.dividirParImpar(A,B);
  POS.Text:='A='+A.toString();
  ELE.Text:='B='+B.toString();
end;

procedure TForm1.Button11Click(Sender: TObject);
begin                                  //purgar
  V.purgar();
  updateSG();
end;

procedure TForm1.Button12Click(Sender: TObject);
begin
  V.cargar();
  updateSG();
end;

procedure TForm1.Button13Click(Sender: TObject);
begin
  V.Mostrar();
end;

procedure TForm1.Button14Click(Sender: TObject);
begin
  ELE.Text:=IntToStr(V.corControl());    //corte de cotrol
end;

procedure TForm1.Button15Click(Sender: TObject);
begin
  V.CanElemtos(); //dispercion
end;

procedure TForm1.Button16Click(Sender: TObject);
begin
  A.cargar();
  B.cargar();
  V.intercalar(A,B);
  updateSG();
end;

procedure TForm1.Button2Click(Sender: TObject);
begin
  V.setDim(StrToInt(POS.Text));
  updateSG();
  POS.Text:='';
end;

procedure TForm1.Button3Click(Sender: TObject);
begin
  POS.Text:=IntToStr(V.getDim());
end;

procedure TForm1.Button4Click(Sender: TObject);
begin
  V.setElem(strToInt(POS.Text),StrToInt(ELE.Text));
  updateSG();
  POS.Text:='';
  ELE.Text:='';
end;

procedure TForm1.Button5Click(Sender: TObject);
begin
  ELE.Text:=IntToStr(V.getElem(StrToInt(POS.Text)));
  POS.Text:='';
end;

procedure TForm1.Button6Click(Sender: TObject);
begin
  V.addElem(StrToInt(ELE.Text));
  updateSG();
  ELE.Text:='';
end;

procedure TForm1.Button7Click(Sender: TObject);
begin
  V.insElem(strToInt(POS.Text),StrToInt(ELE.Text));
  updateSG();
  POS.Text:='';
  ELE.Text:='';
end;

procedure TForm1.Button8Click(Sender: TObject);
begin
  V.remElem(StrToInt(POS.Text));
  updateSG();
  POS.Text:='';
end;

procedure TForm1.Button9Click(Sender: TObject);
begin
  close();
end;

procedure TForm1.COSTRINGClick(Sender: TObject);
begin
  showMessage(V.comostring());
end;

procedure TForm1.ELIREPClick(Sender: TObject);
begin
  V.elerep();
  updateSG();
end;

procedure TForm1.INVERTIRClick(Sender: TObject);
begin
  V.invertir();
  updateSG();
end;

procedure TForm1.ORDBURBUJAClick(Sender: TObject);
begin
  V.ord_burbu();
  updateSG();
end;

procedure TForm1.ORDFRECClick(Sender: TObject);
begin
  V.ordfrec();
  updateSG();
end;

procedure TForm1.ORDINSERClick(Sender: TObject);
begin
  V.ord_inser();
  updateSG();
end;

procedure TForm1.ORDINTERClick(Sender: TObject);
begin
  V.ord_inter();     //boton ordinter
  updateSG();
end;

procedure TForm1.ORDQUSORTClick(Sender: TObject);
begin
  V.ord_quicksort();
  updateSG();
end;

procedure TForm1.ORDSELECClick(Sender: TObject);
begin
  V.ord_selec();
  updateSG();
end;

procedure TForm1.ORDSHELLSORTClick(Sender: TObject);
begin
  V.ord_shellsort();
  updateSG();
end;

procedure TForm1.ROTARClick(Sender: TObject);
begin
  V.rotar();
  updateSG();
end;

procedure TForm1.updateSG();
var
  des:integer;
begin
  SG.ColCount:=V.getDim();
  for des:=1 to V.getDim() do
     SG.Cells[des-1,0]:=IntToStr(V.getElem(des));
end;

end.

