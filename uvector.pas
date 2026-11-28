unit uvector;

{$mode ObjFPC}{$H+}

interface

uses
  Classes, SysUtils, Dialogs;
const
  MAX_ELEM=1000;
type

    { TVector }

    TVector=class
      private
        elem:array[1..MAX_ELEM] of integer;
        dim:integer;
      public
        constructor crear();
        procedure setElem(pos,ele:integer);
        function getElem(pos:integer):integer;
        procedure setDim(dimen:integer);
        function getDim():integer;
        procedure addElem(ele:integer);
        procedure insElem(pos,ele:integer);
        procedure remElem(pos:integer);
        procedure invertir();
        procedure rotar();
        function busqsecu(ele:integer):integer;
        function busqBin(ele:integer):integer;
        procedure ord_inser();
        procedure ord_selec();
        procedure ord_inter();
        procedure ord_burbu();
        procedure ord_quicksort();
        procedure ord_shellsort();
        procedure elerep();
        procedure ordfrec();
        function comostring():string;
        //Unidad 4
        function corControl():integer;
        function CanElemtos():integer;
        procedure dividirParImpar(var A,B:TVector);
        procedure intercalar(A, B: TVector);
        procedure purgar();
        function toString():string;   //[1, 3, 5]
        procedure cargar();
        procedure mostrar();
      end;
implementation

{ TVector }

constructor TVector.crear();
var
  pos:integer;
begin
  pos:=1;
  while(pos<=MAX_ELEM)do
  begin
    elem[pos]:=0;
    pos:=pos+1;
  end;
  dim:=0;
end;

procedure TVector.setElem(pos, ele: integer);
begin
  if(pos>=1)and(pos<=dim)then
    elem[pos]:=ele
  else
    showMessage('TVector.setElem: Posicion fuera de rango... ');
end;

function TVector.getElem(pos: integer): integer;
begin
  if(pos>=1)and(pos<=dim)then
    result:=elem[pos]
  else
    result:=-999;
end;

procedure TVector.setDim(dimen: integer);
begin
  if(dimen>=0)and(dimen<=MAX_ELEM)then
    dim:=dimen
  else
    showMessage('TVector.setDim: Dimension fuera de rango... ');
end;

function TVector.getDim(): integer;
begin
  result:=dim;
end;

procedure TVector.addElem(ele: integer);
begin
  if(dim<MAX_ELEM)then
    begin
      dim:=dim+1;
      elem[dim]:=ele;
    end
  else
    showMessage('TVector.addElem: Almacenamiento lleno... ');
end;

procedure TVector.insElem(pos, ele: integer);
var
  d:integer;
begin
  if(dim<MAX_ELEM)then
    begin
      if(pos>=1)and(pos<=dim)then
        begin
          d:=dim;
          while(d>=pos)do
          begin
            elem[d+1]:=elem[d];
            d:=d-1;
          end;
          elem[pos]:=ele;
          dim:=dim+1;
        end
        else
          showMessage('TVector.insElem: Posicion fuera de rango...');
    end
    else
      showMessage('TVector.insElem: Almacenamiento lleno...');
end;

procedure TVector.remElem(pos: integer);
var
  d:integer;
begin
  if(pos>=1)and(pos<=dim)then
    begin
      d:=pos;
      while(d<dim)do
      begin
        elem[d]:=elem[d+1];
        d:=d+1;
      end;
      dim:=dim-1;
    end
    else
      showMessage('TVector.remElem: Posicion fuera de rango...');
end;

procedure TVector.invertir();
var
  i,aux:integer;
begin
  for i:=1 to dim div 2  do
    begin
      aux:=elem[i];
      elem[i]:=elem[dim-i+1];
      elem[dim-i+1]:=aux;
    end;
end;

procedure TVector.rotar();
var
  i,aux:integer;
begin
  aux:=elem[dim];
  for i:=dim downto 2 do
    elem[i]:=elem[i-1];
  elem[1]:=aux;
end;

function TVector.busqsecu(ele: integer): integer;
var
  pos:integer;
  sw:boolean;
begin
  pos:=1;
  sw:=false;
  while(pos<=dim)and(not sw)do
    begin
      if(ele=elem[pos])then
        sw:=true
      else
        pos:=pos+1;
    end;
  if(sw)then
    result:=pos
  else
    result:=-1;
end;

function TVector.busqBin(ele: integer): integer;
var
  ini,fin,medio:integer;
  sw:boolean;
begin
  ini:=1;
  fin:=dim;
  sw:=false;
  while(ini<=fin)and (not sw)do
    begin
      medio:=(fin+ini)div 2;
      if(elem[medio]=ele)then
        sw:=true
      else
        if(elem[medio]>ele)then
          fin:=medio-1
        else
          ini:=medio+1;
    end;
  if(sw)then
    result:=medio
  else
    result:=-1;
end;

procedure TVector.ord_inser();
var
  n,p,d:integer;
  aux: array[1..MAX_ELEM]of integer;
begin
  n:=0;
  for p:=1 to dim do
    begin
      d:=n;
      while(d>0)and(elem[p]<aux[d])do
        begin
          aux[d+1]:=aux[d];
          d:=d-1;
        end;
      aux[d+1]:=elem[p];
      n:=n+1;
    end;
  elem:=aux;
end;

procedure TVector.ord_selec();
var
  p,s,d,aux:integer;
begin
  for p:=1 to dim-1 do
    begin
      s:=p;
      for d:=p+1 to dim do
        begin
          if(elem[d]<elem[s])then
            s:=d
        end;
      if(p<>s)then
        begin
          aux:=elem[s];
          elem[s]:=elem[p];
          elem[p]:=aux;
        end;
    end;
end;

procedure TVector.ord_inter();
var
  p,d,aux:integer;
begin
  for p:=1 to dim-1 do
    begin
      for d:=p+1 to dim do
        begin
          if(elem[d]<elem[p])then
            begin
              aux:=elem[d];
              elem[d]:=elem[p];
              elem[p]:=aux;
            end;
        end;
    end;
end;

procedure TVector.ord_burbu();
var
  p,d,aux:integer;
begin
  for p:=dim downto 2 do
    begin
      for d:=1 to p-1 do
        begin
          if(elem[d]>elem[d+1])then
            begin
              aux:=elem[d+1];
              elem[d+1]:=elem[d];
              elem[d]:=aux;
            end;
        end;
    end;
end;
procedure TVector.ord_quicksort();
 procedure quicksort(iz,de:integer);
  var
    aux,i,j,pivote:integer;
  begin
    i:=iz;
    j:=de;
    pivote:=elem[(iz+de)div 2];
    while(i<=j)do
      begin
        while(elem[i]<pivote)do
          i:=i+1;
        while(elem[j]>pivote)do
          j:=j-1;
        if(i<=j)then
          begin
            aux:=elem[i];
            elem[i]:=elem[j];
            elem[j]:=aux;
            i:=i+1;
            j:=j-1;
          end;
      end;
    if(iz<j)then
      quicksort(iz,j);
    if(i<de)then
      quicksort(i,de);
    end;
 begin
   if(dim>1)then
     quicksort(1,dim);
end;
procedure TVector.ord_shellsort();
var
  i,j,k,intervalo,aux:integer;
begin
  intervalo:=dim div 2;
  while(intervalo>=1)do
    begin
      for i:=1 to dim-intervalo do
        begin
          j:=i;
          while(j>=1)do
            begin
              k:=j+intervalo;
              if(elem[j]>elem[k])then
                begin
                  aux:=elem[j];
                  elem[j]:=elem[k];
                  elem[k]:=aux;
                  j:=j-intervalo;
                end
              else
                j:=0;
            end;
        end;
        intervalo:=intervalo div 2;
    end;
end;

procedure TVector.elerep();
var
  i,j,k:integer;
begin
  i:=1;
  while(i<=dim)do
    begin
      j:=i+1;
      while(j<=dim)do
        begin
            if(elem[i]=elem[j])then
              begin
                for k:=j to dim-1 do
                  elem[k]:=elem[k+1];
                dim:=dim-1;
                end
              else
                j:=j+1;
          end;
        i:=i+1;
    end;
end;

procedure TVector.ordfrec();
var
  pos,ma,k,j,i,frec,aux:integer;
begin
  pos:=1;
  while(pos<=dim)do
    begin
      ma:=0;
      k:=pos;
      while(k<=dim)do
        begin
          frec:=0;
          for j:=1 to dim do
            begin
              if(elem[k]=elem[j])then
                frec:=frec+1;
            end;
          if(frec>ma)then
            begin
              ma:=frec;
              i:=k;
            end;
          k:=k+1;
        end;
      aux:=elem[pos];
      elem[pos]:=elem[i];
      elem[i]:=aux;
      pos:=pos+1;
    end;
end;

function TVector.comostring(): string;
var
  i:integer;
  cad:string;
begin
  cad:='';
  for i:=1 to dim do
    begin
      case elem[i] of
        0:cad:=cad+'cero ';
        1:cad:=cad+'uno ';
        2:cad:=cad+'dos ';
        3:cad:=cad+'tres ';
        4:cad:=cad+'cuatro ';
        5:cad:=cad+'cinco ';
        6:cad:=cad+'seis ';
        7:cad:=cad+'siete ';
        8:cad:=cad+'ocho ';
        9:cad:=cad+'nueve ';
      end;
    end;
  result:=Trim(cad);
end;

function TVector.corControl(): integer;
var
  pos,cc:integer;
begin
  pos:=1;
  cc:=0;
  while(pos<=dim-1)do
    begin
      if(elem[pos]<>elem[pos+1])then
        cc:=cc+1;
      pos:=pos+1;
    end;
  result:=cc;
end;

function TVector.CanElemtos(): integer;
var
  pos,ce:integer;
begin
  pos:=1;//posicion
  ce:=1;
  while(pos<=dim-1)do
    begin
      if(elem[pos]<>elem[pos+1])then
        begin
          showMessage(IntToStr(elem[pos])+'=>'+IntToStr(ce));
          ce:=1;
        end
      else
        ce:=ce+1;
      pos:=pos+1;
    end;
  showMessage(IntToStr(elem[pos])+'=>'+IntToStr(ce));
end;

procedure TVector.dividirParImpar(var A, B: TVector);
var
  i:integer;
begin
  i:=1;
  A.setDim(0);
  B.setDim(0);
  while(i<=dim)do
    begin
      if(elem[i] mod 2=0)then//par
        A.addElem(elem[i])
      else
        B.addElem(elem[i]);
      i:=i+1;
    end;
end;

procedure TVector.intercalar(A,B:TVector);
var
  pos1,pos2:integer;
begin
  dim:=0;
  pos1:=1;
  pos2:=1;
  while(pos1<=A.getDim())and(pos2<=B.getDim())do
    begin
      addElem(A.getElem(pos1));
      pos1:=pos1+1;
      addElem(B.getElem(pos2));
      pos2:=pos2+1;
    end;
  while(pos1<=A.getDim())do
    begin
      addElem(A.getElem(pos1));
      pos1:=pos1+1;
    end;
  while(pos2<=B.getDim())do
    begin
      addElem(B.getElem(pos2));
      pos2:=pos2+1;
    end;
end;

procedure TVector.purgar();
var
  pos,des:integer;
begin
  pos:=1;
  while(pos<=dim)do
    begin
      des:=pos+1;
      while(des<=dim)do
        begin
          if(elem[pos]=elem[des])then
            remElem(des)
          else
            des:=des+1;
        end;
      pos:=pos+1;
    end;
end;

function TVector.toString(): string; //[1, 4, 8]
var
  des:integer;
  cad:string;
begin
  cad:='[ ';
  for des:=1 to dim-1 do
    cad:=cad+IntToStr(elem[des])+', ';
  cad:=cad+IntToStr(elem[dim])+' ]';
  result:=cad;
end;

procedure TVector.cargar();
var
  pos:integer;
begin
  dim:=StrToInt(InputBox('Cargar Vector','Dimension: ','0'));
  for pos:=1 to dim do
    elem[pos]:=StrToInt(InputBox('Cargar Vector','V['+IntToStr(pos)+']=','0'));
end;

procedure TVector.mostrar();
begin
  showMessage(toString());
end;

end.

