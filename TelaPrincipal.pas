unit TelaPrincipal;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls;

type
  TForm1 = class(TForm)
    EdtValor: TEdit;
    EdtDescricao: TEdit;
    LblDescricao: TLabel;
    LblValor: TLabel;
    CbTipo: TComboBox;
    LblTipo: TLabel;
    BtnAdicionar: TButton;
    LbLancamento: TListBox;
    EdtSaldo: TEdit;
    Label1: TLabel;
    procedure BtnAdicionarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;
  Saldo: Double;

implementation

{$R *.dfm}

procedure TForm1.BtnAdicionarClick(Sender: TObject);
var
  descricao: string;
  valor: Double;
  tipo: string;

begin
  if CbTipo.ItemIndex = -1 then
  begin
    ShowMessage('Selecione o tipo (Entrada ou Saída)');
    Exit;
  end;

  descricao := EdtDescricao.Text;
  valor := StrToFloatDef(EdtValor.Text, 0);
  tipo := CbTipo.Text;

  if tipo = 'Entrada' then
    Saldo := Saldo + valor
  else if tipo = 'Saída' then
    Saldo := Saldo - valor;

  LbLancamento.Items.Add('Tipo: ' + tipo);
  LbLancamento.Items.Add('Descrição: ' + descricao);
  LbLancamento.Items.Add('Valor: R$ ' + FormatFloat('0.00', valor));
  LbLancamento.Items.Add('Saldo atual: R$ ' + FormatFloat('0.00', Saldo));
  LbLancamento.Items.Add('-----------------------');

  EdtSaldo.Text := 'Saldo: ' + FormatFloat('0.00', Saldo);
end;


end.
