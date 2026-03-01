unit uPrincipal;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Data.DB, Vcl.Grids, Vcl.DBGrids, REST.Types, REST.Client,
  Data.Bind.Components, Data.Bind.ObjectScope, System.Net.HttpClient, system.JSON, System.Net.URLClient, System.Net.HttpClientComponent;

type
  TForm_Principal = class(TForm)
    Panel_Fundo: TPanel;
    Panel_Linha: TPanel;
    Panel_Titulo: TPanel;
    Panel_Lateral: TPanel;
    Panel_Rodape: TPanel;
    Panel_Pesquisa: TPanel;
    Panel_Principal: TPanel;
    Label1: TLabel;
    GroupBox1: TGroupBox;
    Image_Foto: TImage;
    Label_Nome: TLabel;
    Label_Partido: TLabel;
    Panel_Linha2: TPanel;
    Label_ID: TLabel;
    Label_Legislatura: TLabel;
    Label_Email: TLabel;
    Panel_Gastos: TPanel;
    Panel_Media: TPanel;
    Panel_MaiorTipoDespesa: TPanel;
    Panel_Linha3: TPanel;
    Panel_Linha4: TPanel;
    Panel_Linha5: TPanel;
    Label_Gastos: TLabel;
    Label_Media: TLabel;
    Label_MaiorTipoDespesa: TLabel;
    Label_ValorGastos: TLabel;
    Label_ValorMedia: TLabel;
    Label_ValorDespesa: TLabel;
    Panel1: TPanel;
    Label_PesquisaDeputado: TLabel;
    Edit_NomeDeputado: TEdit;
    btn_Buscar: TPanel;
    Panel3: TPanel;
    Btn_Selecionar: TPanel;
    RESTClient: TRESTClient;
    RESTRequest: TRESTRequest;
    RESTResponse: TRESTResponse;
    memoResultado: TMemo;
    Label2: TLabel;
    procedure btn_BuscarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form_Principal: TForm_Principal;

implementation

{$R *.dfm}

procedure TForm_Principal.btn_BuscarClick(Sender: TObject);
var
  Nome_Deputados, Foto_Deputado, IdDeputado: String;
  JSONDeputados, JSONDespesas: TJSONObject;
  JSONObject, ObjDespesa: TJSONObject;
  JSONArray, ArrayDespesas: TJSONArray;
  HTTP: TNetHTTPClient;
  Stream: TMemoryStream;
  TotalGastos, MediaMensal, MaiorValor, ValorDespesa: Currency;
  TipoDespesa, MaiorTipo: string;
  i: Integer;
  ListaTipos: TStringList;
  IndexTipo: Integer;
begin
  Nome_Deputados := Trim(Edit_NomeDeputado.Text);

  RestClient.BaseURL         := 'https://dadosabertos.camara.leg.br/api/v2/deputados';
  RestClient.SecureProtocols := [THTTPSecureProtocol.TLS12];
  RESTClient.UserAgent       := 'Mozilla/5.0 (Windows NT 10.0; Win64; x64)';

  RESTRequest.Method := rmGet;
  RESTRequest.Params.Clear;

  RESTRequest.AddParameter('nome', Nome_Deputados, pkGETorPOST);

  RESTRequest.AddParameter(
    'Accept',
    'application/json',
    pkHTTPHEADER,
    [poDoNotEncode]);

  RESTRequest.Execute;

  if RESTResponse.StatusCode <> 200 then
  begin
    ShowMessage('Erro HTTP: ' + RESTResponse.StatusText);
    Exit;
  end;

  JSONDeputados := RESTResponse.JSONValue as TJSONObject;
  JSONArray     := JSONDeputados.GetValue<TJSONArray>('dados');

  //memoResultado.Clear;

  if (JSONArray <> nil) and (JSONArray.Count > 0) then
  begin
    JSONObject := JSONArray.Items[0] as TJSONObject;
    IdDeputado := JSONObject.GetValue<string>('id');

    Label_Nome.Caption        := JSONObject.GetValue<string>('nome');
    memoResultado.Lines.Add(Label_Nome.Caption);
    Label_ID.Caption          := 'ID: ' + IdDeputado;
    Label_Legislatura.Caption := 'Legislatura nº: ' + JSONObject.GetValue<string>('idLegislatura');
    Label_Email.Caption       := 'Email: ' + JSONObject.GetValue<string>('email');
    Label_Partido.Caption     := JSONObject.GetValue<string>('siglaPartido');

    Foto_Deputado := JSONObject.GetValue<string>('urlFoto');

    HTTP := TNetHTTPClient.Create(nil);
    Stream := TMemoryStream.Create;
    try
      HTTP.Get(Foto_Deputado, Stream);
      Stream.Position := 0;
      Image_Foto.Picture.LoadFromStream(Stream);
    finally
      Stream.Free;
      HTTP.Free;
    end;

    RestClient.BaseURL := 'https://dadosabertos.camara.leg.br/api/v2/deputados/' + IdDeputado + '/despesas';

    RESTRequest.Method := rmGet;
    RESTRequest.Params.Clear;

    RESTRequest.AddParameter('ano', '2025', pkGETorPOST);
    RESTRequest.AddParameter('Accept', 'application/json', pkHTTPHEADER, [poDoNotEncode]);

    RESTClient.UserAgent := 'Mozilla/5.0 (Windows NT 10.0; Win64; x64)';

    RESTRequest.Execute;

    if RESTResponse.StatusCode <> 200 then
    begin
      ShowMessage('Erro ao buscar despesas: ' + RESTResponse.StatusText);
      Exit;
    end;

    JSONDespesas  := RESTResponse.JSONValue as TJSONObject;
    ArrayDespesas := JSONDespesas.GetValue<TJSONArray>('dados');

    TotalGastos := 0;
    MaiorValor  := 0;
    MaiorTipo   := '';

    ListaTipos := TStringList.Create;
    try
      for i := 0 to ArrayDespesas.Count - 1 do
      begin
        ObjDespesa   := ArrayDespesas.Items[i] as TJSONObject;

        ValorDespesa := ObjDespesa.GetValue<Double>('valorDocumento');
        TipoDespesa  := ObjDespesa.GetValue<string>('tipoDespesa');

        TotalGastos  := TotalGastos + ValorDespesa;
        IndexTipo    := ListaTipos.IndexOf(TipoDespesa);

        if IndexTipo = -1 then
          ListaTipos.AddObject(TipoDespesa,
            TObject(Pointer(Round(ValorDespesa))))
        else
          ListaTipos.Objects[IndexTipo] :=
            TObject(Pointer(
              Integer(ListaTipos.Objects[IndexTipo]) +
              Round(ValorDespesa)
            ));
      end;

      MediaMensal := TotalGastos / 12;

      Label_ValorGastos.Caption := 'R$ ' + FormatFloat('#,##0.00', TotalGastos);
      Label_ValorMedia.Caption  := 'R$ ' + FormatFloat('#,##0.00', MediaMensal);

      for i := 0 to ListaTipos.Count - 1 do
      begin
        if Currency(Integer(ListaTipos.Objects[i])) > MaiorValor then
        begin
          MaiorValor :=
            Currency(Integer(ListaTipos.Objects[i]));
          MaiorTipo := ListaTipos[i];
        end;
      end;

      Label_ValorDespesa.Caption := MaiorTipo;

    finally
      ListaTipos.Free;
    end;

  end
  else
  begin
    ShowMessage('Deputado não encontrado.');
    Image_Foto.Picture := nil;
  end;
end;

end.
