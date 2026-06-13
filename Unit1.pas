unit Unit1;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls, VclTee.TeeGDIPlus, 
  VCLTee.TeEngine, VCLTee.Series, VCLTee.TeeProcs, VCLTee.Chart, Vcl.ComCtrls;

type
  TForm2 = class(TForm)
    GroupBox1: TGroupBox;
    OpenDialog1: TOpenDialog;
    GroupBox2: TGroupBox;
    LoadDataButton: TButton;
    ProcessButton: TButton;
    ClearButton: TButton;
    OutputListbox: TListBox;
    DataListBox: TListBox;
    CombinationListbox: TListBox;
    ORFListBox: TListBox;
    edtWindowSize: TEdit;
    memoMotifs: TMemo;
    Chart1: TChart;
    Series1: TLineSeries;
    Series2: TLineSeries;
    Label2: TLabel;
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    TabSheet2: TTabSheet;
    procedure LoadDataButtonClick(Sender: TObject);
    procedure ProcessButtonClick(Sender: TObject);
    procedure ClearButtonClick(Sender: TObject);
  private
    { Private declarations }
    procedure AnalyzeMotifs(WindowSize: Integer); 
  public
    { Public declarations }
  end;

var

  Form2: TForm2;

implementation

{$R *.dfm}

var
  GenomeSequence: string;
  Annotation: string;

procedure TForm2.LoadDataButtonClick(Sender: TObject);
var
  FileLines: TStringList;
  i: Integer;
begin
  if OpenDialog1.Execute then
  begin
    FileLines := TStringList.Create;
    try
      FileLines.LoadFromFile(OpenDialog1.FileName);

      if FileLines.Count > 0 then
      begin
        DataListBox.Items.Clear;

        if Pos('>', FileLines[0]) = 1 then
        begin
          Annotation := FileLines[0];
          Delete(Annotation, 1, 1);
          DataListBox.Items.Add('Annotation: ' + Trim(Annotation));
        end;

        GenomeSequence := '';
        for i := 1 to FileLines.Count - 1 do
          GenomeSequence := GenomeSequence + UpperCase(Trim(FileLines[i]));

        DataListBox.Items.Add('Sequence Loaded. Length: ' + IntToStr(Length(GenomeSequence)) + ' bp');
      end;
    finally
      FileLines.Free;
    end;
  end;
end;

procedure TForm2.AnalyzeMotifs(WindowSize: Integer);
var
  i, j, StepSize: Integer;
  SubSeq: string;
  CountCG, CountAT: Integer;
  FreqCG, FreqAT: Double;
begin
  Chart1.Series[0].Clear; 
  Chart1.Series[1].Clear; 
  memoMotifs.Lines.Clear;
  
  memoMotifs.Lines.Add('Sliding Window');
  memoMotifs.Lines.Add('Window Width: ' + IntToStr(WindowSize) + ' bp');

  if WindowSize < 100 then StepSize := 1 else StepSize := 10;

  i := 1;
  while (i <= Length(GenomeSequence) - WindowSize) do
  begin
    SubSeq := Copy(GenomeSequence, i, WindowSize);
    CountCG := 0;
    CountAT := 0;

    for j := 1 to Length(SubSeq) - 1 do
    begin
      if (SubSeq[j] = 'C') and (SubSeq[j+1] = 'G') then Inc(CountCG);
      if (SubSeq[j] = 'A') and (SubSeq[j+1] = 'T') then Inc(CountAT);
    end;
    FreqCG := (CountCG / (WindowSize - 1)) * 100;
    FreqAT := (CountAT / (WindowSize - 1)) * 100;

    Chart1.Series[0].AddXY(i, FreqCG); // CG)
    Chart1.Series[1].AddXY(i, FreqAT); // AT

    if FreqCG > 12.0 then
    begin
      memoMotifs.Lines.Add(Format('Unusual CG Motif found at location: %d bp (Freq: %.2f%%)', [i, FreqCG]));
    end;

    i := i + StepSize;
  end;
end;

procedure TForm2.ProcessButtonClick(Sender: TObject);
const
  MAX_DISPLAY = 2500;
var
  i, f, TotalBP, CurrentLimit: Integer;
  CountA, CountC, CountG, CountT: Integer;
  Codon, FrameLine: string;
  UserWindowSize: Integer;
begin
  if GenomeSequence = '' then
  begin
    ShowMessage('Please load a FASTA file first!');
    Exit;
  end;

  TotalBP := Length(GenomeSequence);
  CountA := 0; CountC := 0; CountG := 0; CountT := 0;

  for i := 1 to TotalBP do
  begin
    case GenomeSequence[i] of
      'A': Inc(CountA);
      'C': Inc(CountC);
      'G': Inc(CountG);
      'T': Inc(CountT);
    end;
  end;

  OutputListbox.Items.Clear;
  OutputListbox.Items.Add('');
  OutputListbox.Items.Add('Total Base Pairs: ' + IntToStr(TotalBP) + ' bp');
  OutputListbox.Items.Add(Format('A Frequency: %d (%.2f%%)', [CountA, (CountA / TotalBP) * 100]));
  OutputListbox.Items.Add(Format('C Frequency: %d (%.2f%%)', [CountC, (CountC / TotalBP) * 100]));
  OutputListbox.Items.Add(Format('G Frequency: %d (%.2f%%)', [CountG, (CountG / TotalBP) * 100]));
  OutputListbox.Items.Add(Format('T Frequency: %d (%.2f%%)', [CountT, (CountT / TotalBP) * 100]));
  OutputListbox.Items.Add(Format('Overall GC Content: %.2f%%', [((CountG + CountC) / TotalBP) * 100]));

  CombinationListbox.Items.Clear;
  ORFListBox.Items.Clear;

  if TotalBP < MAX_DISPLAY then CurrentLimit := TotalBP else CurrentLimit := MAX_DISPLAY;

  for f := 0 to 2 do
  begin
    FrameLine := 'Frame ' + IntToStr(f + 1) + ': ';
    ORFListBox.Items.Add('--- FRAME ' + IntToStr(f + 1) + ' ---');
    
    i := f + 1; 
    while (i <= CurrentLimit - 2) do
    begin
      Codon := Copy(GenomeSequence, i, 3);
      ORFListBox.Items.Add(Codon);
      FrameLine := FrameLine + Codon + ' - ';
      i := i + 3;
    end;
    
    if Length(FrameLine) > 3 then 
      Delete(FrameLine, Length(FrameLine) - 2, 3);
      
    CombinationListbox.Items.Add(FrameLine);
    CombinationListbox.Items.Add(''); 
    ORFListBox.Items.Add(''); 
  end;

  UserWindowSize := StrToIntDef(edtWindowSize.Text, 200);
  AnalyzeMotifs(UserWindowSize);
end;

procedure TForm2.ClearButtonClick(Sender: TObject);
begin
  DataListBox.Items.Clear;
  OutputListbox.Items.Clear;
  CombinationListbox.Items.Clear;
  ORFListBox.Items.Clear;
  memoMotifs.Lines.Clear;
  Chart1.Series[0].Clear;
  Chart1.Series[1].Clear;
  GenomeSequence := '';
  Annotation := '';
end;

end.