object Form1: TForm1
  Left = 0
  Top = 0
  Caption = 'Form1'
  ClientHeight = 467
  ClientWidth = 624
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  TextHeight = 15
  object LblDescricao: TLabel
    Left = 88
    Top = 59
    Width = 54
    Height = 15
    Caption = 'Descri'#231#227'o:'
  end
  object LblValor: TLabel
    Left = 88
    Top = 115
    Width = 29
    Height = 15
    Caption = 'Valor:'
  end
  object LblTipo: TLabel
    Left = 88
    Top = 171
    Width = 26
    Height = 15
    Caption = 'Tipo:'
  end
  object Label1: TLabel
    Left = 88
    Top = 24
    Width = 104
    Height = 15
    Caption = 'Controle Financeiro'
  end
  object EdtValor: TEdit
    Left = 88
    Top = 136
    Width = 121
    Height = 23
    TabOrder = 0
  end
  object EdtDescricao: TEdit
    Left = 88
    Top = 80
    Width = 121
    Height = 23
    TabOrder = 1
  end
  object CbTipo: TComboBox
    Left = 88
    Top = 192
    Width = 145
    Height = 23
    TabOrder = 2
    Text = 'Escolha o tipo'
    Items.Strings = (
      'Entrada'
      'Sa'#237'da')
  end
  object BtnAdicionar: TButton
    Left = 88
    Top = 232
    Width = 75
    Height = 25
    Caption = 'Adicionar'
    TabOrder = 3
    OnClick = BtnAdicionarClick
  end
  object LbLancamento: TListBox
    Left = 88
    Top = 263
    Width = 273
    Height = 170
    ItemHeight = 15
    TabOrder = 4
  end
  object EdtSaldo: TEdit
    Left = 240
    Top = 234
    Width = 121
    Height = 23
    TabOrder = 5
  end
end
