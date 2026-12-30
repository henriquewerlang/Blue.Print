unit Blue.Print.JSON.Converter;

interface

uses System.Rtti, System.Classes, System.SysUtils, Blue.Print.Serializer;

type
  TBluePrintJSONConverter = class(TInterfacedObject, IBluePrintConverter)
  private
    function AppendProperty(const SerializedObject: TValue; const RttiDataMember: TRttiDataMember; const FieldName: String): TValue;
    function ConvertValue(const SerializedValue: TValue): String;
    function CreateArray: TValue;
    function CreateMainObject(const RttiType: TRttiType): TValue;
    function CreateObject(const RttiType: TRttiType): TValue;
    function CreateValue(const Value: TValue): TValue;
    function GetArrayItems(const SerializedValue: TValue): TArray<TValue>;
    function GetFields(const SerializedObject: TValue): TArray<TFieldInfo>;
    function GetSerializedValueType(const SerializedValue: TValue): TSerializedValueType;
    function LoadFromStream(const Stream: TStream): TValue;
    function SaveToStream(const SerializedObject: TValue): TStream;

    procedure AppendArrayItem(const SerializedArray, ArrayItem: TValue);
    procedure LoadPropertyValue(const SerializedProperty, SerializedValue: TValue);
  end;

implementation

uses System.JSON, REST.Types;

{ TBluePrintJSONConverter }

procedure TBluePrintJSONConverter.AppendArrayItem(const SerializedArray, ArrayItem: TValue);
begin
  SerializedArray.AsType<TJSONArray>.AddElement(ArrayItem.AsType<TJSONValue>);
end;

function TBluePrintJSONConverter.AppendProperty(const SerializedObject: TValue; const RttiDataMember: TRttiDataMember; const FieldName: String): TValue;
begin
  var JSONObject := SerializedObject.AsType<TJSONObject>;
  var JSONPair := TJSONPair.Create(FieldName, nil);
  Result := JSONPair;

  JSONObject.AddPair(JSONPair);
end;

function TBluePrintJSONConverter.ConvertValue(const SerializedValue: TValue): String;
begin
  Result := SerializedValue.AsType<TJSONValue>.Value;
end;

function TBluePrintJSONConverter.CreateArray: TValue;
begin
  Result := TJSONArray.Create;
end;

function TBluePrintJSONConverter.CreateMainObject(const RttiType: TRttiType): TValue;
begin
  Result := CreateObject(RttiType);
end;

function TBluePrintJSONConverter.CreateObject(const RttiType: TRttiType): TValue;
begin
  Result := TJSONObject.Create;
end;

function TBluePrintJSONConverter.CreateValue(const Value: TValue): TValue;
begin
  case Value.Kind of
    tkString, tkUString, tkChar, tkWChar, tkLString, tkWString: Result := TJSONString.Create(Value.AsString);
    tkInteger: Result := TJSONNumber.Create(Value.AsInteger);
    tkInt64: Result := TJSONNumber.Create(Value.AsInt64);
    tkFloat: Result := TJSONNumber.Create(Value.AsExtended);
    else Abort;
  end;
end;

function TBluePrintJSONConverter.GetArrayItems(const SerializedValue: TValue): TArray<TValue>;
begin
  var JSONArray := SerializedValue.AsType<TJSONArray>;
  Result := nil;

  for var ArrayItem in JSONArray do
    Result := Result + [ArrayItem];
end;

function TBluePrintJSONConverter.GetFields(const SerializedObject: TValue): TArray<TFieldInfo>;
begin
  var JSONObject := SerializedObject.AsType<TJSONObject>;
  Result := nil;

  for var Field in JSONObject do
    Result := Result + [TFieldInfo.Create(Field.JsonString.Value, Field.JsonValue)];
end;

function TBluePrintJSONConverter.GetSerializedValueType(const SerializedValue: TValue): TSerializedValueType;
begin
  if SerializedValue.IsType<TJSONObject> then
    Result := TSerializedValueType.Object
  else if SerializedValue.IsType<TJSONArray> then
    Result := TSerializedValueType.List
  else if SerializedValue.IsType<TJSONNull> then
    Result := TSerializedValueType.Empty
  else
    Result := TSerializedValueType.Text;
end;

function TBluePrintJSONConverter.LoadFromStream(const Stream: TStream): TValue;
begin
  var ByteStream: TBytesStream;
  var ByteStreamCreated: TBytesStream := nil;

  if Stream is TBytesStream then
    ByteStream := Stream as TBytesStream
  else
  begin
    ByteStreamCreated := TBytesStream.Create;

    ByteStream := ByteStreamCreated;

    ByteStreamCreated.LoadFromStream(Stream);
  end;

  try
    Result := TJSONValue.ParseJSONValue(ByteStream.Bytes, 0, ByteStream.Size, [TJSONValue.TJSONParseOption.RaiseExc, TJSONValue.TJSONParseOption.IsUTF8]);
  finally
    ByteStreamCreated.Free;
  end;
end;

procedure TBluePrintJSONConverter.LoadPropertyValue(const SerializedProperty, SerializedValue: TValue);
begin
  SerializedProperty.AsType<TJSONPair>.JsonValue := SerializedValue.AsType<TJSONValue>;
end;

function TBluePrintJSONConverter.SaveToStream(const SerializedObject: TValue): TStream;
begin
  Result := TStringStream.Create(SerializedObject.AsType<TJSONValue>.ToString);
end;

initialization
  TBluePrintSerializer.Converters[CONTENTTYPE_APPLICATION_JSON] := TBluePrintJSONConverter.Create;

end.

