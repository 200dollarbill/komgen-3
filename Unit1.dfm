object Form2: TForm2
  Left = 0
  Top = 0
  Caption = 'Computational Genomics Tool - Enterobacteria Phage Lambda'
  ClientHeight = 650
  ClientWidth = 1050
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  TextHeight = 15
  object PageControl1: TPageControl
    Left = 8
    Top = 8
    Width = 1034
    Height = 634
    ActivePage = TabSheet2
    TabOrder = 0
    object TabSheet1: TTabSheet
      Caption = 'TabSheet1'
      object OutputListbox: TListBox
        Left = 343
        Top = 10
        Width = 465
        Height = 185
        ItemHeight = 15
        TabOrder = 0
      end
      object GroupBox1: TGroupBox
        Left = 6
        Top = 3
        Width = 320
        Height = 582
        Caption = ' Data Input'
        TabOrder = 1
        object Label2: TLabel
          Left = 312
          Top = 312
          Width = 34
          Height = 15
          Caption = 'Label2'
        end
        object LoadDataButton: TButton
          Left = 16
          Top = 24
          Width = 90
          Height = 30
          Caption = 'Load FASTA'
          TabOrder = 0
          OnClick = LoadDataButtonClick
        end
        object ProcessButton: TButton
          Left = 114
          Top = 24
          Width = 90
          Height = 30
          Caption = 'Process Data'
          TabOrder = 1
          OnClick = ProcessButtonClick
        end
        object ClearButton: TButton
          Left = 212
          Top = 24
          Width = 90
          Height = 30
          Caption = 'Clear All'
          TabOrder = 2
          OnClick = ClearButtonClick
        end
        object DataListBox: TListBox
          Left = 16
          Top = 64
          Width = 286
          Height = 97
          ItemHeight = 15
          TabOrder = 3
        end
        object GroupBox2: TGroupBox
          Left = 20
          Top = 167
          Width = 286
          Height = 402
          Caption = ' Moving Window Configuration '
          TabOrder = 4
          object Label1: TLabel
            Left = 16
            Top = 27
            Width = 95
            Height = 15
            Caption = 'Window Size (bp):'
          end
          object edtWindowSize: TEdit
            Left = 16
            Top = 48
            Width = 121
            Height = 23
            TabOrder = 0
            Text = '200'
          end
          object memoMotifs: TMemo
            Left = 16
            Top = 88
            Width = 253
            Height = 311
            ReadOnly = True
            ScrollBars = ssVertical
            TabOrder = 1
          end
        end
      end
      object ORFListBox: TListBox
        Left = 814
        Top = 10
        Width = 209
        Height = 591
        ItemHeight = 15
        TabOrder = 2
        Visible = False
      end
      object CombinationListbox: TListBox
        Left = 343
        Top = 201
        Width = 465
        Height = 145
        ItemHeight = 15
        TabOrder = 3
      end
    end
    object TabSheet2: TTabSheet
      Caption = 'TabSheet2'
      ImageIndex = 1
      object Chart1: TChart
        Left = 3
        Top = 3
        Width = 1014
        Height = 598
        Title.Text.Strings = (
          'Moving Window Dimer Frequencies')
        BottomAxis.Title.Caption = 'Genome Position (bp)'
        LeftAxis.Title.Caption = 'Frequency (%)'
        View3D = False
        TabOrder = 0
        DefaultCanvas = 'TGDIPlusCanvas'
        ColorPaletteIndex = 13
        object Series1: TLineSeries
          HoverElement = [heCurrent]
          Title = 'CG Dimer'
          Brush.BackColor = clDefault
          LinePen.Color = clRed
          LinePen.Width = 2
          Pointer.InflateMargins = True
          Pointer.Style = psRectangle
          XValues.Name = 'X'
          XValues.Order = loAscending
          YValues.Name = 'Y'
          YValues.Order = loNone
        end
        object Series2: TLineSeries
          HoverElement = [heCurrent]
          Title = 'AT Dimer'
          Brush.BackColor = clDefault
          LinePen.Color = clBlue
          LinePen.Width = 2
          Pointer.InflateMargins = True
          Pointer.Style = psRectangle
          XValues.Name = 'X'
          XValues.Order = loAscending
          YValues.Name = 'Y'
          YValues.Order = loNone
        end
      end
    end
  end
  object OpenDialog1: TOpenDialog
    Filter = 'FASTA files (*.fasta;*.fa)|*.fasta;*.fa|All files (*.*)|*.*'
    Left = 40
    Top = 576
  end
end
