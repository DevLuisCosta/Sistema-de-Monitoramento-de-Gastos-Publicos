object Form_Principal: TForm_Principal
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = 'Sistema de Monitoramento de Deputados e Gastos P'#250'blico'
  ClientHeight = 740
  ClientWidth = 1106
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  TextHeight = 15
  object Panel_Fundo: TPanel
    Left = 0
    Top = 0
    Width = 1106
    Height = 740
    Align = alClient
    BevelOuter = bvNone
    Color = 8404992
    ParentBackground = False
    TabOrder = 0
    DesignSize = (
      1106
      740)
    object Panel_Linha: TPanel
      Left = 0
      Top = 57
      Width = 1090
      Height = 1
      BevelOuter = bvNone
      Color = clBlack
      ParentBackground = False
      TabOrder = 0
    end
    object Panel_Titulo: TPanel
      Left = 0
      Top = 0
      Width = 1106
      Height = 57
      Align = alTop
      BevelOuter = bvNone
      Color = 8404992
      ParentBackground = False
      TabOrder = 1
      object Label1: TLabel
        Left = 348
        Top = 15
        Width = 441
        Height = 28
        Caption = 'Sistema de Monitoramento de Gastos P'#250'blicos'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -20
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
        Layout = tlCenter
      end
    end
    object Panel_Lateral: TPanel
      Left = 0
      Top = 57
      Width = 15
      Height = 668
      Align = alLeft
      BevelOuter = bvNone
      Color = 8404992
      ParentBackground = False
      TabOrder = 2
    end
    object Panel_Rodape: TPanel
      Left = 0
      Top = 725
      Width = 1106
      Height = 15
      Align = alBottom
      BevelOuter = bvNone
      Color = 8404992
      ParentBackground = False
      TabOrder = 3
    end
    object Panel_Pesquisa: TPanel
      Left = 15
      Top = 68
      Width = 185
      Height = 660
      Anchors = [akLeft, akTop, akBottom]
      BevelOuter = bvNone
      Color = clWhite
      ParentBackground = False
      TabOrder = 4
      object Label_PesquisaDeputado: TLabel
        Left = 30
        Top = 10
        Width = 124
        Height = 17
        Caption = 'Pesquisar Deputado'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 8404992
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label2: TLabel
        Left = 37
        Top = 136
        Width = 113
        Height = 15
        Caption = 'Hist'#243'rico de Pesquisa'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clGray
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
      object Panel1: TPanel
        Left = 14
        Top = 33
        Width = 155
        Height = 1
        BevelOuter = bvNone
        Color = -1
        ParentBackground = False
        TabOrder = 0
      end
      object Edit_NomeDeputado: TEdit
        Left = 16
        Top = 51
        Width = 153
        Height = 25
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        TabOrder = 1
      end
      object btn_Buscar: TPanel
        Left = 16
        Top = 85
        Width = 153
        Height = 24
        Caption = 'Buscar'
        Color = 8404992
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentBackground = False
        ParentFont = False
        TabOrder = 2
        OnClick = btn_BuscarClick
      end
      object Panel3: TPanel
        Left = 14
        Top = 124
        Width = 155
        Height = 1
        BevelOuter = bvNone
        Color = -1
        ParentBackground = False
        TabOrder = 3
      end
      object Btn_Selecionar: TPanel
        Left = 16
        Top = 614
        Width = 153
        Height = 27
        Caption = 'SELECIONAR'
        Color = 8404992
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentBackground = False
        ParentFont = False
        TabOrder = 4
      end
      object memoResultado: TMemo
        Left = 14
        Top = 160
        Width = 155
        Height = 448
        ReadOnly = True
        TabOrder = 5
      end
    end
    object Panel_Principal: TPanel
      Left = 216
      Top = 64
      Width = 874
      Height = 660
      Anchors = [akLeft, akTop, akRight, akBottom]
      BevelOuter = bvNone
      Color = clWhite
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentBackground = False
      ParentFont = False
      TabOrder = 5
      object GroupBox1: TGroupBox
        Left = 9
        Top = 8
        Width = 857
        Height = 137
        TabOrder = 0
        object Image_Foto: TImage
          Left = 10
          Top = 9
          Width = 121
          Height = 121
          Stretch = True
          Transparent = True
        end
        object Label_Nome: TLabel
          Left = 154
          Top = 9
          Width = 71
          Height = 21
          Caption = 'Nome(...)'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label_Partido: TLabel
          Left = 154
          Top = 30
          Width = 59
          Height = 17
          Caption = 'Partido(...)'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = []
          ParentFont = False
        end
        object Label_ID: TLabel
          Left = 154
          Top = 58
          Width = 34
          Height = 21
          Caption = 'ID(...)'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'Segoe UI'
          Font.Style = []
          ParentFont = False
        end
        object Label_Legislatura: TLabel
          Left = 154
          Top = 84
          Width = 95
          Height = 21
          Caption = 'Legislatura(...)'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'Segoe UI'
          Font.Style = []
          ParentFont = False
        end
        object Label_Email: TLabel
          Left = 154
          Top = 109
          Width = 57
          Height = 21
          Caption = 'Email(...)'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'Segoe UI'
          Font.Style = []
          ParentFont = False
        end
        object Panel_Linha2: TPanel
          Left = 154
          Top = 50
          Width = 685
          Height = 2
          Color = -1
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -3
          Font.Name = 'Segoe UI'
          Font.Style = []
          ParentBackground = False
          ParentFont = False
          TabOrder = 0
        end
      end
      object Panel_Gastos: TPanel
        Left = 9
        Top = 160
        Width = 280
        Height = 89
        BevelOuter = bvNone
        Color = 4227072
        ParentBackground = False
        TabOrder = 1
        object Label_Gastos: TLabel
          Left = 11
          Top = 10
          Width = 129
          Height = 17
          Caption = 'Total Gasto em 2025:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label_ValorGastos: TLabel
          Left = 56
          Top = 40
          Width = 100
          Height = 32
          Caption = 'R$ 00,00'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -24
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Panel_Linha3: TPanel
          Left = 11
          Top = 33
          Width = 260
          Height = 1
          BevelOuter = bvNone
          Color = -1
          ParentBackground = False
          TabOrder = 0
        end
      end
      object Panel_Media: TPanel
        Left = 295
        Top = 160
        Width = 280
        Height = 89
        BevelOuter = bvNone
        Color = 12615680
        ParentBackground = False
        TabOrder = 2
        object Label_Media: TLabel
          Left = 11
          Top = 10
          Width = 90
          Height = 17
          Caption = 'M'#233'dia Mensal:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label_ValorMedia: TLabel
          Left = 57
          Top = 42
          Width = 100
          Height = 32
          Caption = 'R$ 00,00'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -24
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Panel_Linha4: TPanel
          Left = 11
          Top = 33
          Width = 260
          Height = 1
          BevelOuter = bvNone
          Color = -1
          ParentBackground = False
          TabOrder = 0
        end
      end
      object Panel_MaiorTipoDespesa: TPanel
        Left = 585
        Top = 160
        Width = 280
        Height = 89
        BevelOuter = bvNone
        Color = 4227327
        ParentBackground = False
        TabOrder = 3
        object Label_MaiorTipoDespesa: TLabel
          Left = 12
          Top = 10
          Width = 106
          Height = 17
          Caption = 'Tipo de Despesa:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label_ValorDespesa: TLabel
          Left = 65
          Top = 38
          Width = 157
          Height = 49
          AutoSize = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ParentFont = False
          WordWrap = True
        end
        object Panel_Linha5: TPanel
          Left = 12
          Top = 33
          Width = 260
          Height = 1
          BevelOuter = bvNone
          Color = -1
          ParentBackground = False
          TabOrder = 0
        end
      end
    end
  end
  object RESTClient: TRESTClient
    Params = <>
    SynchronizedEvents = False
    Left = 1041
    Top = 468
  end
  object RESTRequest: TRESTRequest
    Client = RESTClient
    Params = <>
    Response = RESTResponse
    SynchronizedEvents = False
    Left = 1041
    Top = 524
  end
  object RESTResponse: TRESTResponse
    Left = 1041
    Top = 588
  end
end
