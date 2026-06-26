unit Unit1;

{$mode objfpc}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, ExtCtrls, StdCtrls,
  Buttons;

type

  { TForm1 }

  TForm1 = class(TForm)
    bin_dado: TBitBtn;
    btn_mover: TButton;
    img_tablero: TImage;
    img_jugador: TImage;
    lbl_num: TLabel;
    procedure bin_dadoClick(Sender: TObject);
    procedure btn_moverClick(Sender: TObject);
  private

  public

  end;

var
  Form1: TForm1;
  num, posicion_actual: integer;

implementation

{$R *.lfm}

{ TForm1 }

procedure TForm1.bin_dadoClick(Sender: TObject);
begin
     num:=random(6)+1;
     lbl_num.Caption:=inttostr(num);

     bin_dado.enabled:=false;
     btn_mover.enabled:=true;
end;

procedure TForm1.btn_moverClick(Sender: TObject);
var
  i: integer;
begin
  btn_mover.enabled:=false;
  bin_dado.enabled:=true;

  if (posicion_actual + num <= 14) then
  begin
    for i := 1 to num do
      begin
        posicion_actual := posicion_actual + 1;
        case posicion_actual of
          1: begin img_jugador.Top := 128; img_jugador.Left := 56; end;
          2: begin img_jugador.Top := 190; img_jugador.Left := 56; end;
          3: begin img_jugador.Top := 248; img_jugador.Left := 56; end;
          4: begin img_jugador.Top := 304; img_jugador.Left := 56; end;
          5: begin img_jugador.Top := 360; img_jugador.Left := 56; end;
          6: begin img_jugador.Top := 424; img_jugador.Left := 56; end;
          7: begin img_jugador.Top := 424; img_jugador.Left := 120; end;
          8: begin img_jugador.Top := 424; img_jugador.Left := 184; end;
          9: begin img_jugador.Top := 360; img_jugador.Left := 184; end;
          10: begin img_jugador.Top := 304; img_jugador.Left := 184; end;
          11: begin img_jugador.Top := 248; img_jugador.Left := 184; end;
          12: begin img_jugador.Top := 190; img_jugador.Left := 184; end;
          13: begin img_jugador.Top := 128; img_jugador.Left := 184; end;
          14: begin img_jugador.Top := 64; img_jugador.Left := 184; showmessage('¡Ganaste!'); end;
        end;
      end;
    end;
   case posicion_actual of
          3: begin // Agujero negro: Retrocede 2 (del 3 al 1)
               showmessage('¡Agujero negro! Retrocedés 2');
               posicion_actual := 1;
               img_jugador.Top := 128; img_jugador.Left := 56;
             end;
          5: begin // Saturno: Avanza 1 (del 5 al 6)
               showmessage('¡Saturno! Avanzás 1');
               posicion_actual := 6;
               img_jugador.Top := 424; img_jugador.Left := 56;
             end;
          8: begin // Estrella: Avanza 3 (del 8 al 11)
               showmessage('¡Estrella! Avanzás 3');
               posicion_actual := 11;
               img_jugador.Top := 248; img_jugador.Left := 184;
             end;
          9: begin // Nube: Retrocede 3 (del 9 al 6)
               showmessage('¡Tormenta! Retrocedés 3');
               posicion_actual := 6;
               img_jugador.Top := 424; img_jugador.Left := 56;
             end;
          12: begin // Arcoiris: Final
                showmessage('¡Arcoiris! Vas al final');
                posicion_actual := 14;
                img_jugador.Top := 64; img_jugador.Left := 184; showmessage('¡Ganaste!');
             end;
   end;
  end;
end.

