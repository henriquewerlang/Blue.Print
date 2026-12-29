unit Blue.Print.Serializer;

interface

{$SCOPEDENUMS ON}

uses System.Classes, System.SysUtils, System.Rtti, System.TypInfo, System.Generics.Collections, Blue.Print.Types, {$IFDEF PAS2JS}BrowserApi.Web, JSApi.JS{$ELSE}System.JSON, Xml.XMLIntf{$ENDIF};

type
{$IFDEF PAS2JS}
  IXMLDocument = TJSXMLDocument;
  IXMLNode = TJSNode;
  PTypeInfo = TTypeInfo;
  TJSONArray = TJSArray;
  TJSONObject = TJSObject;
  TJSONValue = JSValue;
{$ELSE}
  TJSONValue = System.JSON.TJSONValue;
{$ENDIF}
  JSONKeyType = {$IFDEF PAS2JS}String{$ELSE}TJSONPair{$ENDIF};

  EInvalidXMLDocument = class(Exception)
  public
    constructor Create;
  end;

  EInvalidValue = class(Exception)
  public
    constructor Create(const RttiType: TRttiType; const Value: String);
  end;

  EInvalidContentTypeForConverter = class(Exception)
  public
    constructor Create(const ContentType: String);
  end;

  TFieldInfo = TPair<String, TValue>;
  TSerializedValueType = (Empty, Text, &Object, List);

  IBluePrintConverter = interface
    ['{71A40A0E-BCC9-4ED7-B356-398B6677D10D}']
    function AppendProperty(const SerializedObject: TValue; const DataMember: TRttiDataMember; const FieldName: String): TValue;
    function CreateArray: TValue;
    function CreateMainObject(const RttiType: TRttiType): TValue;
    function CreateObject(const RttiType: TRttiType): TValue;
    function CreateValue(const Value: TValue): TValue;
    function ConvertValue(const SerializedValue: TValue): String;
    function GetArrayItems(const SerializedValue: TValue): TArray<TValue>;
    function GetFields(const SerializedObject: TValue): TArray<TFieldInfo>;
    function GetSerializedValueType(const SerializedValue: TValue): TSerializedValueType;
    function LoadFromStream(const Stream: TStream): TValue;
    function SaveToStream(const SerializedObject: TValue): TStream;

    procedure AppendArrayItem(const SerializedArray, SerializedValue: TValue);
    procedure LoadPropertyValue(const SerializedProperty, SerializedValue: TValue);
  end;

  IBluePrintSerializer = interface
    ['{1BB17FD8-606E-4EE9-9463-6E8D15F1E2DE}']
    function Deserialize(const ContentType: String; const TypeInfo: PTypeInfo; const Stream: TStream): TValue;
    function Serialize(const ContentType: String; const Value: TValue): TStream;
  end;

  TBluePrintSerializer = class(TInterfacedObject, IBluePrintSerializer)
  private class var
    FConverters: TDictionary<String, IBluePrintConverter>;
    FRttiContext: TRttiContext;
  private
    class function GetConverter(const ContentType: String): IBluePrintConverter; static;

    class procedure SetConverter(const ContentType: String; const Value: IBluePrintConverter); static;

    function CreateInstance(const RttiType: TRttiType): TValue;
    function Deserialize(const ContentType: String; const TypeInfo: PTypeInfo; const Stream: TStream): TValue;
    function DeserializeProperties(const Converter: IBluePrintConverter; Instance: TValue; const SerializedObject: TValue; const RttiType: TRttiType): TValue;
    function DeserializeValue(const Converter: IBluePrintConverter; const RttiType: TRttiType; const SerializedValue: TValue): TValue;
    function GetArrayItemType(const RttiType: TRttiType): TRttiType;
    function GetDataMemberType(const RttiDataMember: TRttiDataMember): TRttiType;
    function GetDataMemberValue(const Instance: TValue; const RttiDataMember: TRttiDataMember): TValue;
    function GetEnumeratorNames(const RttiType: TRttiType): TArray<String>;
    function GetFieldNameFromProperty(const RttiDataMember: TRttiDataMember): String;
    function GetInstancePointer(const Instance: TValue): Pointer;
    function GetPublishedDataMembers(const RttiType: TRttiType): TArray<TRttiDataMember>;
    function GetPublishedStoredDataMembers(const Instance: TValue): TArray<TRttiDataMember>;
    function Serialize(const ContentType: String; const Value: TValue): TStream;
    function SerializeValue(const Converter: IBluePrintConverter; const DataMemberValue: TValue): TValue;

    procedure LoadDynamicFields(const DynamicType: TRttiType; var KeyField, ValueField: TRttiField);
    procedure SerializeProperties(const Converter: IBluePrintConverter; const Instance, SerializedObject: TValue; const RttiType: TRttiType);
    procedure SetDataMemberValue(const Instance: TValue; const RttiDataMember: TRttiDataMember; const Value: TValue);
  public
    class constructor Create;

    class destructor Destroy;

    class property Converters[const ContentType: String]: IBluePrintConverter read GetConverter write SetConverter;
    class property RttiContext: TRttiContext read FRttiContext;
  end;

  TBluePrintSerializerOld = class(TInterfacedObject)
  protected
    FContext: TRttiContext;
    FContentType: String;
    FFormatSettings: TFormatSettings;

    function CheckPropertyInstance(const Instance: TValue; const &Property: TRttiProperty): TValue;
    function CreateObject(const RttiType: TRttiInstanceType): TObject; virtual;
    function Deserialize(const Value: String; const TypeInfo: PTypeInfo): TValue;
    function FindPropertyByName(const RttiType: TRttiType; const PropertyName: String): TRttiProperty;
    function GetArrayElementType(const RttiType: TRttiType): TRttiType;
    function GetContentType: String;
    function GetEnumerationNames(const Enumeration: TRttiType): TArray<String>; overload;
    function GetEnumerationNames(const TypeInfo: PTypeInfo): TArray<String>; overload;
    function GetEnumerationValue(const EnumeratorType: TRttiType; const Value: String): TValue;
    function GetFieldName(const RttiObject: TRttiNamedObject): String;
    function GetPublishedProperties(const RttiType: TRttiType): TArray<TRttiProperty>;
    function Serialize(const Value: TValue): String;
    function TryGetEnumeratorValue(const EnumeratorType: TRttiType; const Value: String; var EnumeratorValue: TValue): Boolean;

    procedure SetFormatSettings(const Value: TFormatSettings);
  public
    constructor Create;

    destructor Destroy; override;
  end;

  TBluePrintJSONSerializer = class(TBluePrintSerializerOld, IBluePrintSerializerOld)
  private type
    TFlatType = (Number, Text, Bool, &Array, &Object, Enumerator);
  private
    function CreateInteger(const Value: Integer): TJSONValue;
    function CreateInt64(const Value: Int64): TJSONValue;
    function CreateNumber(const Value: Double): TJSONValue;
    function CreateString(const Value: String): TJSONValue;
    function GetBoolean(const JSONValue: TJSONValue): Boolean;
    function GetNumber(const JSONValue: TJSONValue): Double;
    function GetString(const JSONValue: TJSONValue): String;
    function IsBoolean(const JSONValue: TJSONValue): Boolean;
    function IsNull(const JSONValue: TJSONValue): Boolean;
    function IsNumber(const JSONValue: TJSONValue): Boolean;
  protected
    function Deserialize(const Value: String; const TypeInfo: PTypeInfo): TValue;
    function DeserializeArray(const RttiType: TRttiType; const JSONValue: TJSONValue): TValue;
    function DeserializeClassReference(const RttiType: TRttiType; const JSONValue: TJSONValue): TValue;
    function DeserializeDynamicProperty(const Instance: TValue; const RttiType: TRttiType; const Pair: TJSONPair): TValue;
    function DeserializeFlatType(const RttiType: TRttiType; const JSONValue: TJSONValue): TValue;
    function DeserializeType(const RttiType: TRttiType; const JSONValue: TJSONValue): TValue; virtual;
    function Serialize(const Value: TValue): String;
    function SerializeArray(const RttiType: TRttiType; const Value: TValue): TJSONArray;
    function SerializeFlatObject(const RttiType: TRttiType; const Instance: TValue): TJSONValue;
    function SerializeType(const RttiType: TRttiType; const Value: TValue): TJSONValue; virtual;

    procedure DeserializeFields(const RttiType: TRttiType; const Instance: TValue; const JSONObject: TJSONObject);
    procedure DeserializeProperties(const RttiType: TRttiType; const Instance: TObject; const JSONObject: TJSONObject);
    procedure SerializeDynamicProperty(const RttiType: TRttiType; const Instance: TValue; const JSONObject: TJSONObject);
    procedure SerializeFields(const RttiType: TRttiType; const Instance: TValue; const JSONObject: TJSONObject);
    procedure SerializeProperties(const RttiType: TRttiType; const Instance: TObject; const JSONObject: TJSONObject);
  end;

  TBluePrintXMLSerializer = class(TBluePrintSerializerOld, IBluePrintSerializerOld)
  private
    function GetFormatValue(const RttiMember: TRttiMember): String;
    function GetNamespaceValue(const RttiObject: TRttiObject; const Namespace: String): String;
    function LoadAttributes(const RttiObject: TRttiObject; const Node: IXMLNode): IXMLNode;
    function LoadAttributeValue(const Member: TRttiDataMember; const Instance: Pointer; const Node: IXMLNode): Boolean;
  protected
    function Deserialize(const Value: String; const TypeInfo: PTypeInfo): TValue;
    function DeserializeArray(const RttiType: TRttiType; const Node: IXMLNode): TValue;
    function DeserializeType(const RttiType: TRttiType; const Node: IXMLNode): TValue;
    function Serialize(const Value: TValue): String;

    procedure DeserializeProperties(const RttiType: TRttiType; const Instance: TObject; const Node: IXMLNode);
    procedure SerializeArray(const RttiType: TRttiType; const Value: TValue; const Node: IXMLNode; const Namespace, ValueFormat: String);
    procedure SerializeFields(const RttiType: TRttiType; const Instance: TValue; const Node: IXMLNode; const Namespace: String);
    procedure SerializeFlatObject(const RttiType: TRttiType; const Instance: TValue; const Node: IXMLNode; const Namespace: String);
    procedure SerializeProperties(const RttiType: TRttiType; const Instance: TObject; const Node: IXMLNode; const Namespace: String);
    procedure SerializeType(const RttiType: TRttiType; const Value: TValue; const Node: IXMLNode; const Namespace, ValueFormat: String);
  public
    constructor Create;

    class function GetCurrentTimeZone: String;
  end;

implementation

uses System.DateUtils, {$IFDEF DCC}System.SysConst, System.RegularExpressions, Xml.XMLDoc, REST.Types{$ELSE}System.RTLConsts{$ENDIF};

{$IFDEF PAS2JS}
type
  TJSObjectHelper = class helper for TJSObject
  public
    procedure AddPair(const Name: String; const Value: JSValue);
  end;

  TJArrayHelper = class helper for TJSArray
  public
    procedure AddElement(const Value: JSValue);
  end;

{ TJArrayHelper }

procedure TJArrayHelper.AddElement(const Value: JSValue);
begin
  Self.Push(Value);
end;

{ TJSObjectHelper }

procedure TJSObjectHelper.AddPair(const Name: String; const Value: JSValue);
begin
  Self[Name] := Value;
end;

const
  CONTENTTYPE_APPLICATION_JSON = 'application/json';
  CONTENTTYPE_APPLICATION_XML = 'application/xml';
  CONTENTTYPE_TEXT_PLAIN = 'text/plain';
{$ENDIF}

function CheckRegularExpression(const Value, Pattern: String): Boolean; inline;
begin
{$IFDEF DCC}
  Result := TRegEx.IsMatch(Value, Pattern);
{$ELSE}
  Result := False;
{$ENDIF}
end;

type
  TValueHelper = record helper for TValue
  public
    procedure SetArrayLength(const Value: NativeInt);
  end;

{ TBluePrintSerializerOld }

function TBluePrintSerializerOld.CheckPropertyInstance(const Instance: TValue; const &Property: TRttiProperty): TValue;
begin
  Result := &Property.GetValue(Instance.AsObject);

  if Result.IsEmpty then
  begin
    Result := TValue.From(CreateObject(&Property.PropertyType.AsInstance));

    &Property.SetValue(Instance.AsObject, Result);
  end;
end;

constructor TBluePrintSerializerOld.Create;
begin
  inherited;

  FContext := TRTTIContext.Create;
end;

function TBluePrintSerializerOld.CreateObject(const RttiType: TRttiInstanceType): TObject;
var
  ConstructorMethod: TRttiMethod;

begin
  Result := nil;

  for ConstructorMethod in RttiType.GetMethods('Create') do
    if Length(ConstructorMethod.GetParameters) = 0 then
      Exit(ConstructorMethod.Invoke(RttiType.AsInstance.MetaclassType, []).AsObject);
end;

function TBluePrintSerializerOld.Deserialize(const Value: String; const TypeInfo: PTypeInfo): TValue;
begin
  case TypeInfo.Kind of
{$IFDEF DCC}
    tkLString,
    tkUString,
    tkWChar,
    tkWString,
{$ENDIF}
    tkChar,
    tkString: Result := TValue.From(Value);

{$IFDEF PAS2JS}
    tkBool,
{$ENDIF}
    tkEnumeration: Result := GetEnumerationValue(FContext.GetType(TypeInfo), Value);

{$IFDEF DCC}
    tkInt64,
{$ENDIF}
    tkInteger: Result := TValue.From(StrToInt64(Value));
    else Result := TValue.Empty;
  end;
end;

destructor TBluePrintSerializerOld.Destroy;
begin
  FContext.Free;

  inherited;
end;

function TBluePrintSerializerOld.FindPropertyByName(const RttiType: TRttiType; const PropertyName: String): TRttiProperty;
var
  PatternProperty: PatternPropertyAttribute;
  PropertyRtti: TRttiProperty;

begin
  Result := nil;

  for PropertyRtti in GetPublishedProperties(RttiType) do
  begin
    PatternProperty := PropertyRtti.GetAttribute<PatternPropertyAttribute>;

    if Assigned(PatternProperty) then
    begin
      if CheckRegularExpression(PropertyName, PatternProperty.Regex) then
        Exit(PropertyRtti);
    end
    else if PropertyRtti.PropertyType.IsDynamicProperty then
      Result := PropertyRtti
    else if AnsiSameText(GetFieldName(PropertyRtti), PropertyName) then
      Exit(PropertyRtti);
  end;
end;

function TBluePrintSerializerOld.GetArrayElementType(const RttiType: TRttiType): TRttiType;
begin
{$IFDEF DCC}
  if RttiType is TRttiArrayType then
    Result := TRttiArrayType(RttiType).ElementType
  else
{$ENDIF}
    Result := TRttiDynamicArrayType(RttiType).ElementType;
end;

function TBluePrintSerializerOld.GetContentType: String;
begin
  Result := FContentType;
end;

function TBluePrintSerializerOld.GetEnumerationNames(const TypeInfo: PTypeInfo): TArray<String>;
begin
  Result := GetEnumerationNames(FContext.GetType(TypeInfo));
end;

function TBluePrintSerializerOld.GetEnumerationNames(const Enumeration: TRttiType): TArray<String>;
var
  Attribute: EnumValueAttribute;

begin
  Attribute := Enumeration.GetAttribute<EnumValueAttribute>;

  if Assigned(Attribute) then
    Result := Attribute.Names
  else
    Result := (Enumeration as TRttiEnumerationType).GetNames;
end;

function TBluePrintSerializerOld.GetEnumerationValue(const EnumeratorType: TRttiType; const Value: String): TValue;
begin
  if not TryGetEnumeratorValue(EnumeratorType, Value, Result) then
    raise Exception.CreateFmt('Invalid enumerator value name %s!', [Value]);
end;

function TBluePrintSerializerOld.GetFieldName(const RttiObject: TRttiNamedObject): String;
var
  FieldName: FieldNameAttribute;

begin
  FieldName := RttiObject.GetAttribute<FieldNameAttribute>;

  if Assigned(FieldName) then
    Result := FieldName.Name
  else
    Result := RttiObject.Name;
end;

function TBluePrintSerializerOld.GetPublishedProperties(const RttiType: TRttiType): TArray<TRttiProperty>;
var
  &Property: TRttiProperty;

begin
  Result := nil;

  for &Property in RttiType.GetPropertiesInDeclOrder do
    if &Property.Visibility = mvPublished then
      Result := Result + [&Property];
end;

function TBluePrintSerializerOld.Serialize(const Value: TValue): String;
begin
  FContentType := CONTENTTYPE_TEXT_PLAIN;

  case Value.Kind of
{$IFDEF DCC}
    tkInt64,
    tkLString,
    tkUString,
    tkWChar,
    tkWString,
{$ENDIF}
    tkChar,
    tkFloat,
    tkInteger,
    tkString: Result := Value.ToString(TFormatSettings.Invariant);

{$IFDEF PAS2JS}
    tkBool,
{$ENDIF}
    tkEnumeration:
      begin
        Result := GetEnumerationNames(Value.TypeInfo)[Value.AsOrdinal()];

        if Value.TypeInfo = TypeInfo(Boolean) then
          Result := Result.ToLower;
      end;

    else Result := EmptyStr;
  end;
end;

procedure TBluePrintSerializerOld.SetFormatSettings(const Value: TFormatSettings);
begin
  FFormatSettings := Value;
end;

function TBluePrintSerializerOld.TryGetEnumeratorValue(const EnumeratorType: TRttiType; const Value: String; var EnumeratorValue: TValue): Boolean;
var
  EnumName: String;
  OrdinalValue: Int64;

begin
  OrdinalValue := -1;

  for EnumName in GetEnumerationNames(EnumeratorType) do
  begin
    Inc(OrdinalValue);

    if SameText(EnumName, Value) then
    begin
      EnumeratorValue := TValue.FromOrdinal(EnumeratorType.Handle, OrdinalValue);

      Exit(True);
    end;
  end;

  Result := False;
end;

{ TBluePrintJSONSerializer }

function TBluePrintJSONSerializer.Serialize(const Value: TValue): String;
var
  JSON: TJSONValue;

begin
  JSON := SerializeType(FContext.GetType(Value.TypeInfo), Value);

  FContentType := CONTENTTYPE_APPLICATION_JSON;
  Result := {$IFDEF DCC}JSON.ToJSON{$ELSE}TJSJSON.stringify(JSON){$ENDIF};

{$IFDEF DCC}
  JSON.Free;
{$ENDIF}
end;

function TBluePrintJSONSerializer.SerializeArray(const RttiType: TRttiType; const Value: TValue): TJSONArray;
var
  A: NativeInt;
  ElementValue: TValue;

begin
  Result := TJSONArray.{$IFDEF PAS2JS}New{$ELSE}Create{$ENDIF};

  for A := 0 to Pred(Value.GetArrayLength) do
  begin
    ElementValue := Value.GetArrayElement(A);

    Result.AddElement(SerializeType(FContext.GetType(ElementValue.TypeInfo), ElementValue));
  end;
end;

procedure TBluePrintJSONSerializer.SerializeDynamicProperty(const RttiType: TRttiType; const Instance: TValue; const JSONObject: TJSONObject);
var
  ArrayItem: Pointer;
  Index: Integer;
  KeyField: TRttiField;
  ElementType: TRttiType;
  ValueField: TRttiField;

begin
  ElementType := GetArrayElementType(RttiType);

  KeyField := ElementType.GetField('Key');
  ValueField := ElementType.GetField('Value');

  for Index := 0 to Pred(Instance.GetArrayLength) do
  begin
    ArrayItem := Instance.GetReferenceToRawArrayElement(Index);

    JSONObject.AddPair(KeyField.GetValue(ArrayItem).AsString, SerializeType(ValueField.FieldType, ValueField.GetValue(ArrayItem)));
  end;
end;

procedure TBluePrintJSONSerializer.SerializeFields(const RttiType: TRttiType; const Instance: TValue; const JSONObject: TJSONObject);
var
  Field: TRttiField;

begin
  for Field in RttiType.GetFields do
    if Field.Visibility = mvPublic then
      JSONObject.AddPair(Field.Name, SerializeType(Field.FieldType, Field.GetValue(Instance.GetReferenceToRawData)));
end;

function TBluePrintJSONSerializer.SerializeFlatObject(const RttiType: TRttiType; const Instance: TValue): TJSONValue;
var
  &Property: TRttiProperty;

begin
  Result := nil;

  for &Property in GetPublishedProperties(RttiType) do
    if System.TypInfo.IsStoredProp(Instance.AsObject, TRttiInstanceProperty(&Property).{$IFDEF DCC}PropInfo{$ELSE}PropertyTypeInfo{$ENDIF}) then
      Exit(SerializeType(&Property.PropertyType, &Property.GetValue(Instance.AsObject)));
end;

procedure TBluePrintJSONSerializer.SerializeProperties(const RttiType: TRttiType; const Instance: TObject; const JSONObject: TJSONObject);
var
  PropertyRtti: TRttiProperty;
  PropertyType: TRttiType;
  PropertyValue: TValue;

begin
  for PropertyRtti in GetPublishedProperties(RttiType) do
    if System.TypInfo.IsStoredProp(Instance, TRttiInstanceProperty(PropertyRtti).{$IFDEF DCC}PropInfo{$ELSE}PropertyTypeInfo{$ENDIF}) then
    begin
      PropertyType := PropertyRtti.PropertyType;
      PropertyValue := PropertyRtti.GetValue(Instance);

      if PropertyRtti.HasAttribute<FlatAttribute> then
        SerializeProperties(PropertyType, PropertyValue.AsObject, JSONObject)
      else if PropertyType.IsDynamicProperty then
        SerializeDynamicProperty(PropertyType, PropertyValue, JSONObject)
      else
        JSONObject.AddPair(GetFieldName(PropertyRtti), SerializeType(PropertyType, PropertyValue));
    end;
end;

function TBluePrintJSONSerializer.SerializeType(const RttiType: TRttiType; const Value: TValue): TJSONValue;

  function CreateJSONObject: TJSONObject;
  begin
    Result := TJSONObject.{$IFDEF PAS2JS}New{$ELSE}Create{$ENDIF};
  end;

begin
  Result := nil;

  case RttiType.TypeKind of
{$IFDEF DCC}
    tkLString,
    tkUString,
    tkWChar,
    tkWString,
{$ENDIF}
    tkChar,
    tkString: Result := CreateString(Value.AsString);

{$IFDEF PAS2JS}
    tkBool,
{$ENDIF}
    tkEnumeration:
    begin
      if Value.TypeInfo = TypeInfo(Boolean) then
        Result := {$IFDEF DCC}TJSONBool.Create{$ENDIF}(Value.AsBoolean)
      else
        Result := CreateString(inherited Serialize(Value));
    end;

    tkFloat:
    begin
      if (RttiType.Handle = TypeInfo(TDateTime)) or (RttiType.Handle = TypeInfo(TDate)) or (RttiType.Handle = TypeInfo(TTime)) then
        Result := CreateString(DateToISO8601(Value.AsExtended))
      else
        Result := CreateNumber(Value.AsExtended);
    end;

{$IFDEF DCC}
    tkInt64: Result := CreateInt64(Value.AsInt64);

{$ENDIF}
    tkInteger: Result := CreateInteger(Value.AsInteger);

    tkClassRef: Result := SerializeType(FContext.GetType(TypeInfo(String)), TValue.From(Value.AsClass.QualifiedClassName));

    tkClass:
      if Value.IsEmpty then
        Result := {$IFDEF PAS2JS}NULL{$ELSE}TJSONNull.Create{$ENDIF}
      else if RttiType.HasAttribute<FlatAttribute> then
        Result := SerializeFlatObject(RttiType, Value)
      else
      begin
        Result := CreateJSONObject;

        SerializeProperties(FContext.GetType(Value.TypeInfo), Value.AsObject, TJSONObject(Result));
      end;

    tkArray, tkDynArray: Result := SerializeArray(RttiType, Value);

{$IFDEF DCC}
    tkMRecord,
{$ENDIF}
    tkRecord:
    begin
      if Value.TypeInfo = TypeInfo(TValue) then
        Result := SerializeType(FContext.GetType(Value.AsType<TValue>().TypeInfo), Value.AsType<TValue>())
      else
      begin
        Result := CreateJSONObject;

        SerializeFields(RttiType, Value, TJSONObject(Result));
      end;
    end;
  end;
end;

procedure TBluePrintJSONSerializer.DeserializeProperties(const RttiType: TRttiType; const Instance: TObject; const JSONObject: TJSONObject);
var
  Pair: TJSONPair;
  PropertyRtti: TRttiProperty;

  function GetKey: String;
  begin
    Result := Pair{$IFDEF DCC}.JsonString.Value{$ENDIF};
  end;

  function GetValue: TJSONValue;
  begin
    Result := Pair.{$IFDEF PAS2JS}JSONObject[Key]{$ELSE}JsonValue{$ENDIF};
  end;

  function FindProperty: TRttiProperty;
  begin
    Result := FindPropertyByName(RttiType, GetKey);
  end;

begin
  for Pair in {$IFDEF PAS2JS}TJSObject.Keys{$ENDIF}(JSONObject) do
  begin
    PropertyRtti := FindProperty;

    if Assigned(PropertyRtti) then
    begin
      if PropertyRtti.PropertyType.IsDynamicProperty then
        PropertyRtti.SetValue(Instance, DeserializeDynamicProperty(PropertyRtti.GetValue(Instance), PropertyRtti.PropertyType, Pair))
      else if not IsNull(GetValue) then
        PropertyRtti.SetValue(Instance, DeserializeType(PropertyRtti.PropertyType, GetValue))
    end
    else
      for PropertyRtti in GetPublishedProperties(RttiType) do
        if PropertyRtti.HasAttribute<FlatAttribute> then
        begin
          PropertyRtti.SetValue(Instance, DeserializeType(PropertyRtti.PropertyType, JSONObject));

          Exit;
        end;
  end;
end;

function TBluePrintJSONSerializer.DeserializeType(const RttiType: TRttiType; const JSONValue: TJSONValue): TValue;
begin
  case RttiType.TypeKind of
{$IFDEF DCC}
    tkLString,
    tkUString,
    tkWChar,
    tkWString,
{$ENDIF}
    tkChar,
    tkString: Result := TValue.From(GetString(JSONValue));

{$IFDEF PAS2JS}
    tkBool: Result := TValue.From<Boolean>(JSONValue = True);
{$ENDIF}

    tkEnumeration: Result := GetEnumerationValue(RttiType, {$IFDEF PAS2JS}String(JSONValue){$ELSE}JSONValue.Value{$ENDIF});

    tkFloat:
    begin
      if (RttiType.Handle = TypeInfo(TDateTime)) or (RttiType.Handle = TypeInfo(TDate)) or (RttiType.Handle = TypeInfo(TTime)) then
        Result := TValue.From(ISO8601ToDate(GetString(JSONValue)))
      else if IsNumber(JSONValue) then
        Result := TValue.From(GetNumber(JSONValue));
    end;

{$IFDEF DCC}
    tkInt64: Result := (JSONValue as TJSONNumber).AsInt64;
{$ENDIF}

    tkInteger: Result := TValue.From(Trunc(GetNumber(JSONValue)));

    tkClassRef: Result := DeserializeClassReference(RttiType, JSONValue);

    tkClass:
      if IsNull(JSONValue) then
        TValue.Make(nil, RttiType.Handle, Result)
      else if RttiType.HasAttribute<FlatAttribute> then
        Result := DeserializeFlatType(RttiType, JSONValue)
      else if JSONValue is TJSONObject then
      begin
        Result := TValue.From(CreateObject(RttiType.AsInstance));

        DeserializeProperties(RttiType, Result.AsObject, TJSONObject(JSONValue));
      end
      else
        Result := TValue.Empty;

    tkArray, tkDynArray: Result := DeserializeArray(RttiType, JSONValue);

{$IFDEF DCC}
    tkMRecord,
{$ENDIF}
    tkRecord:
    begin
      if RttiType.Handle = TypeInfo(TValue) then
        if IsNumber(JSONValue) then
          Result := TValue.From(GetNumber(JSONValue))
        else if IsBoolean(JSONValue) then
          Result := TValue.From(GetBoolean(JSONValue))
        else
          Result := TValue.From(GetString(JSONValue))
      else
      begin
        TValue.Make(nil, RttiType.Handle, Result);

        DeserializeFields(RttiType, Result, TJSONObject(JSONValue));
      end;
    end;

    else Result := TValue.Empty;
  end;
end;

function TBluePrintJSONSerializer.GetBoolean(const JSONValue: TJSONValue): Boolean;
begin
{$IFDEF DCC}
  Result := TJSONBool(JSONValue).AsBoolean;
{$ELSE}
  Result := ToBoolean(JSONValue);
{$ENDIF}
end;

function TBluePrintJSONSerializer.GetNumber(const JSONValue: TJSONValue): Double;
begin
{$IFDEF DCC}
  Result := TJSONNumber(JSONValue).AsDouble;
{$ELSE}
  Result := ToNumber(JSONValue);
{$ENDIF}
end;

function TBluePrintJSONSerializer.GetString(const JSONValue: TJSONValue): String;
begin
{$IFDEF DCC}
  Result := TJSONString(JSONValue).Value;
{$ELSE}
  if IsString(JSONValue) then
    Result := String(JSONValue)
  else
    Result := TJSJSON.Stringify(JSONValue);
{$ENDIF}
end;

function TBluePrintJSONSerializer.IsBoolean(const JSONValue: TJSONValue): Boolean;
begin
{$IFDEF DCC}
  Result := JSONValue is TJSONBool;
{$ELSE}
  Result := JSApi.JS.IsBoolean(JSONValue);
{$ENDIF}
end;

function TBluePrintJSONSerializer.IsNull(const JSONValue: TJSONValue): Boolean;
begin
  Result := {$IFDEF PAS2JS}JSONValue = NULL{$ELSE}JSONValue.Null{$ENDIF};
end;

function TBluePrintJSONSerializer.IsNumber(const JSONValue: TJSONValue): Boolean;
begin
{$IFDEF DCC}
  Result := JSONValue is TJSONNumber;
{$ELSE}
  Result := JSApi.JS.IsNumber(JSONValue);
{$ENDIF}
end;

function TBluePrintJSONSerializer.CreateInt64(const Value: Int64): TJSONValue;
begin
{$IFDEF DCC}
  Result := TJSONNumber.Create(Value);
{$ELSE}
  Result := TJSBigInt.New(Value);
{$ENDIF}
end;

function TBluePrintJSONSerializer.CreateInteger(const Value: Integer): TJSONValue;
begin
{$IFDEF DCC}
  Result := TJSONNumber.Create(Value);
{$ELSE}
  Result := TJSNumber.New(Value);
{$ENDIF}
end;

function TBluePrintJSONSerializer.CreateNumber(const Value: Double): TJSONValue;
begin
{$IFDEF DCC}
  Result := TJSONNumber.Create(Value);
{$ELSE}
  Result := TJSNumber.New(Value);
{$ENDIF}
end;

function TBluePrintJSONSerializer.CreateString(const Value: String): TJSONValue;
begin
{$IFDEF DCC}
  Result := TJSONString.Create(Value);
{$ELSE}
  Result := TJSString.New(Value);
{$ENDIF}
end;

function TBluePrintJSONSerializer.Deserialize(const Value: String; const TypeInfo: PTypeInfo): TValue;
var
  JSON: TJSONValue;

begin
  JSON := {$IFDEF PAS2JS}TJSJSON.Parse{$ELSE}TJSONValue.ParseJSONValue{$ENDIF}(Value, False, True);

  try
    Result := DeserializeType(FContext.GetType(TypeInfo), JSON);
  finally
{$IFDEF PAS2JS}
    JSON := nil;
{$ELSE}
    JSON.Free;
{$ENDIF}
  end;
end;

function TBluePrintJSONSerializer.DeserializeArray(const RttiType: TRttiType; const JSONValue: TJSONValue): TValue;
var
  ArrayElementType: TRttiType;
  ArrayItems: TArray<TValue>;
  Count: Integer;
  Index: Integer;
  JSONArray: TJSONArray absolute JSONValue;

begin
  if IsNull(JSONValue) then
    ArrayItems := nil
  else
  begin
    ArrayElementType := GetArrayElementType(RttiType);
    Count := JSONArray.{$IFDEF PAS2JS}Length{$ELSE}Count{$ENDIF};

    SetLength(ArrayItems, Count);

    for Index := 0 to Pred(Count) do
      ArrayItems[Index] := DeserializeType(ArrayElementType, JSONArray[Index]);
  end;

  Result := TValue.FromArray(RttiType.Handle, ArrayItems);
end;

function TBluePrintJSONSerializer.DeserializeClassReference(const RttiType: TRttiType; const JSONValue: TJSONValue): TValue;
var
  ClassReferenceType: TRttiInstanceType;

begin
  ClassReferenceType := FContext.FindType(GetString(JSONValue)) as TRttiInstanceType;

  if Assigned(ClassReferenceType) then
    Result := TValue.From(ClassReferenceType.MetaclassType)
  else
    Result := TValue.Empty;
end;

function TBluePrintJSONSerializer.DeserializeDynamicProperty(const Instance: TValue; const RttiType: TRttiType; const Pair: TJSONPair): TValue;
var
  ArrayItem: TValue;
  ElementeType: TRttiType;
  ItemIndex: NativeInt;
  KeyField: TRttiField;
  ValueField: TRttiField;

begin
  ElementeType := GetArrayElementType(RttiType);
  KeyField := ElementeType.GetField('Key');
  Result := Instance;
  ValueField := ElementeType.GetField('Value');

  ItemIndex := Result.GetArrayLength;

  TValue.Make(nil, ElementeType.Handle, ArrayItem);

  KeyField.SetValue(ArrayItem.GetReferenceToRawData, Pair.JsonString.Value);

  ValueField.SetValue(ArrayItem.GetReferenceToRawData, DeserializeType(ValueField.FieldType, Pair.JsonValue));

  Result.SetArrayLength(Succ(ItemIndex));

  Result.SetArrayElement(ItemIndex, ArrayItem);
end;

procedure TBluePrintJSONSerializer.DeserializeFields(const RttiType: TRttiType; const Instance: TValue; const JSONObject: TJSONObject);
var
  Field: TRttiField;
  Key: JSONKeyType;

begin
  for Key in {$IFDEF PAS2JS}TJSObject.Keys{$ENDIF}(JSONObject) do
  begin
    Field := RttiType.GetField(Key{$IFDEF DCC}.JsonString.Value{$ENDIF});

    if Assigned(Field) then
      Field.SetValue(Instance.GetReferenceToRawData, DeserializeType(Field.FieldType, {$IFDEF PAS2JS}JSONObject[Key]{$ELSE}Key.JsonValue{$ENDIF}));
  end;
end;

function TBluePrintJSONSerializer.DeserializeFlatType(const RttiType: TRttiType; const JSONValue: TJSONValue): TValue;
var
  FlatInfo: FlatAttribute;
  FlatType: TFlatType;

  function IsBooleanValue: Boolean;
  begin
    Result := {$IFDEF DCC}JSONValue is TJSONBool{$ELSE}IsBoolean(JSONValue){$ENDIF};
  end;

  function GetKey(const JSONObject: TJSONObject; const Index: Integer): String;
  begin
{$IFDEF DCC}
    Result := JSONObject.Pairs[Index].JsonString.Value;
{$ELSE}
    Result := TJSObject.Keys(JSONObject)[Index];
{$ENDIF}
  end;

  function GetValue(const JSONObject: TJSONObject; const FieldName: String): String;
  begin
{$IFDEF DCC}
    var JSONPair := JSONObject.Get(FieldName);

    if Assigned(JSONPair) then
      Result := JSONPair.JsonValue.Value
{$ELSE}
    if GetJSONObject.hasOwnProperty(FieldName) then
      Result := GetJSONObject[FieldName]
{$ENDIF}
    else
      Result := EmptyStr;
  end;

  function SameFieldName(const RttiType: TRttiType): Boolean;
  var
    JSONObject: TJSONObject absolute JSONValue;

  begin
    Result := (RttiType.TypeKind = tkClass) and ((JSONObject.Count = 0) or (FindPropertyByName(RttiType, GetKey(JSONObject, 0)) <> nil));
  end;

  function SameEnumeratorName(const RttiType: TRttiType): Boolean;
  var
    JSONObject: TJSONObject absolute JSONValue;
    EnumeratorProperty: TRttiProperty;
    EnumeratorValue: TValue;

  begin
    EnumeratorProperty := FindPropertyByName(RttiType, FlatInfo.EnumeratorPropertyName);

    Result := Assigned(EnumeratorProperty) and TryGetEnumeratorValue(EnumeratorProperty.PropertyType, GetValue(JSONObject, FlatInfo.EnumeratorPropertyName), EnumeratorValue);
  end;

var
  FlatProperty: TRttiProperty;

  function LoadPropertyValue(const Value: TValue): TValue;
  begin
    Result := CreateObject(FlatProperty.Parent.AsInstance);

    FlatProperty.SetValue(Result.AsObject, Value);
  end;

begin
  FlatInfo := RttiType.GetAttribute<FlatAttribute>;

  if not FlatInfo.EnumeratorPropertyName.IsEmpty then
    FlatType := TFlatType.Enumerator
  else if IsNumber(JSONValue) then
    FlatType := TFlatType.Number
  else if IsBooleanValue then
    FlatType := TFlatType.Bool
  else if JSONValue is TJSONArray then
    FlatType := TFlatType.Array
  else if JSONValue is TJSONObject then
    FlatType := TFlatType.Object
  else
    FlatType := TFlatType.Text;

  for FlatProperty in GetPublishedProperties(RttiType) do
    if FlatProperty.PropertyType.HasAttribute<FlatAttribute> then
    begin
      Result := DeserializeFlatType(FlatProperty.PropertyType, JSONValue);

      if not Result.IsEmpty then
        Exit(LoadPropertyValue(Result));
    end
    else if (FlatType = TFlatType.Number) and (FlatProperty.PropertyType.TypeKind in [tkInteger, {$IFDEF DCC}tkInt64, {$ENDIF}tkFloat])
      or (FlatType = TFlatType.Text) and (FlatProperty.PropertyType.TypeKind in [{$IFDEF DCC}tkLString, tkUString, tkWChar, tkWString, {$ENDIF}tkChar, tkString, tkEnumeration])
      or (FlatType = TFlatType.Bool) and (FlatProperty.PropertyType.Handle = TypeInfo(Boolean))
      or (FlatType = TFlatType.Array) and (FlatProperty.PropertyType.TypeKind in [tkArray, tkDynArray])
      or (FlatType = TFlatType.Enumerator) and SameEnumeratorName(FlatProperty.PropertyType)
      or (FlatType = TFlatType.Object) and SameFieldName(FlatProperty.PropertyType) then
      Exit(LoadPropertyValue(DeserializeType(FlatProperty.PropertyType, JSONValue)));

  Result := TValue.Empty;
end;

{ TBluePrintXMLSerializer }

constructor TBluePrintXMLSerializer.Create;
begin
  inherited;

{$IFDEF DCC}
  FFormatSettings := TFormatSettings.Invariant;
  FFormatSettings.DateSeparator := '-';
  FFormatSettings.DecimalSeparator := '.';
  FFormatSettings.ThousandSeparator := #0;
  FFormatSettings.TimeSeparator := ':';
{$ENDIF}
end;

function TBluePrintXMLSerializer.Deserialize(const Value: String; const TypeInfo: PTypeInfo): TValue;
begin
{$IFDEF DCC}
  case TypeInfo.Kind of
    tkArray,
    tkClass,
    tkClassRef,
    tkDynArray,
    tkMRecord,
    tkRecord:
    begin
      var XML := NewXMLDocument;

      XML.LoadFromXML(Value);

      if Assigned(XML.DocumentElement) then
      begin
        var XMLNode := XML.DocumentElement;

        if XMLNode.LocalName = 'Envelope' then
        begin
          XMLNode := XMLNode.ChildNodes.First;

          while XMLNode.LocalName <> 'Body' do
            XMLNode := XMLNode.NextSibling;

          XMLNode := XMLNode.ChildNodes.First;
        end;

        Result := DeserializeType(FContext.GetType(TypeInfo), XMLNode);
      end
      else
        raise EInvalidXMLDocument.Create;
    end;

    else Result := inherited;
  end;
{$ENDIF}
end;

function TBluePrintXMLSerializer.DeserializeArray(const RttiType: TRttiType; const Node: IXMLNode): TValue;
begin
{$IFDEF DCC}
  Result := DeserializeType(GetArrayElementType(RttiType), Node);
{$ENDIF}
end;

procedure TBluePrintXMLSerializer.DeserializeProperties(const RttiType: TRttiType; const Instance: TObject; const Node: IXMLNode);
{$IFDEF DCC}
const
  TEXT_NODE_NAME = '#text';

  function FindPropertyValue: TRttiProperty;
  begin
    Result := nil;

    for var Prop in RttiType.GetProperties do
      if Prop.HasAttribute<XMLValueAttribute> then
        Exit(Prop);
  end;

  procedure LoadPropertyValue(const Node: IXMLNode);
  var
    Prop: TRttiProperty;

  begin
    if Node.NodeName = TEXT_NODE_NAME then
    begin
      Prop := FindPropertyValue;

      Prop.SetValue(Instance, DeserializeType(Prop.PropertyType, Node));
    end
    else
    begin
      Prop := FindPropertyByName(RttiType, Node.LocalName);

      if Assigned(Prop) then
      begin
        var Value := DeserializeType(Prop.PropertyType, Node);

        if (Prop.PropertyType is TRttiArrayType) or (Prop.PropertyType is TRttiDynamicArrayType) then
        begin
          var PropertyValue := Prop.GetValue(Instance);
          var ValueIndex := PropertyValue.GetArrayLength;

          PropertyValue.SetArrayLength(Succ(ValueIndex));

          PropertyValue.SetArrayElement(ValueIndex, Value);

          Value := PropertyValue;
        end;

        Prop.SetValue(Instance, Value);
      end;
    end;
  end;

{$ENDIF}
begin
{$IFDEF DCC}
  var ChildNode := Node.ChildNodes.First;

  while Assigned(ChildNode) do
  begin
    LoadPropertyValue(ChildNode);

    if Assigned(ChildNode) then
      ChildNode := ChildNode.NextSibling;
  end;

  for var A := 0 to Pred(Node.AttributeNodes.Count) do
    LoadPropertyValue(Node.AttributeNodes[A]);
{$ENDIF}
end;

function TBluePrintXMLSerializer.DeserializeType(const RttiType: TRttiType; const Node: IXMLNode): TValue;
begin
{$IFDEF DCC}
  case RttiType.TypeKind of
    tkLString,
    tkUString,
    tkWChar,
    tkWString,
    tkChar,
    tkString: Result := TValue.From(Node.Text);

{$IFDEF PAS2JS}
    tkBool,
{$ENDIF}
    tkEnumeration: Result := GetEnumerationValue(RttiType, Node.Text);

    tkFloat:
    begin
      if RttiType.Handle = TypeInfo(TDateTime) then
        Result := TValue.From(ISO8601ToDate(Node.Text, []))
      else if RttiType.Handle = TypeInfo(TDate) then
        Result := TValue.From(ISO8601ToDate(Node.Text))
      else if RttiType.Handle = TypeInfo(TTime) then
        Result := TValue.From(StrToTime(Node.Text))
      else
        Result := StrToFloat(Node.Text, TFormatSettings.Invariant);
    end;

    tkInt64: Result := StrToInt64(Node.Text);
    tkInteger: Result := StrToInt(Node.Text);

//    tkClassRef: Result := DeserializeClassReference(JSONValue);

    tkClass:
      if Assigned(Node) then
      begin
        Result := TValue.From(CreateObject(RttiType.AsInstance));

        DeserializeProperties(RttiType, Result.AsObject, Node);
      end;

    tkMRecord,
    tkRecord:
    begin
      TValue.Make(nil, RttiType.Handle, Result);

//      DeserializeFields(Result, Node);
    end;
    tkDynArray,
    tkArray: Result := DeserializeArray(RttiType, Node);
    else Result := TValue.Empty;
  end;
{$ENDIF}
end;

class function TBluePrintXMLSerializer.GetCurrentTimeZone: String;
begin
{$IFDEF DCC}
  Result := TTimeZone.Local.Abbreviation.Substring(3);

  if Result.Length < 5 then
    Result := Result + ':00';
{$ENDIF}
end;

function TBluePrintXMLSerializer.GetFormatValue(const RttiMember: TRttiMember): String;
begin
{$IFDEF DCC}
  Result := EmptyStr;

  var FormatAttribute := RttiMember.GetAttribute<TFormatAttribute>;

  if Assigned(FormatAttribute) then
    Result := FormatAttribute.Format;
{$ENDIF}
end;

function TBluePrintXMLSerializer.GetNamespaceValue(const RttiObject: TRttiObject; const Namespace: String): String;
begin
{$IFDEF DCC}
  for var Attribute in RttiObject.GetAttributes do
    if Attribute is XMLNamespaceAttribute then
      Exit((Attribute as XMLNamespaceAttribute).Namespace);

  if Assigned(RttiObject.Parent) then
    Result := GetNamespaceValue(RttiObject.Parent, Namespace)
  else
    Result := Namespace;
{$ENDIF}
end;

function TBluePrintXMLSerializer.LoadAttributes(const RttiObject: TRttiObject; const Node: IXMLNode): IXMLNode;
begin
{$IFDEF DCC}
  Result := Node;

  for var Attribute in RttiObject.GetAttributes do
    if Attribute is XMLAttributeAttribute then
    begin
      var XMLAttribute := Attribute as XMLAttributeAttribute;

      Node.Attributes[XMLAttribute.AttributeName] := XMLAttribute.AttributeValue;
    end;
{$ENDIF}
end;

function TBluePrintXMLSerializer.LoadAttributeValue(const Member: TRttiDataMember; const Instance: Pointer; const Node: IXMLNode): Boolean;
begin
{$IFDEF DCC}
  Result := False;

  for var Attribute in Member.GetAttributes do
    if Attribute is XMLAttributeValueAttribute then
    begin
      Node.Attributes[GetFieldName(Member)] := Serialize(Member.GetValue(Instance));
      Result := True;
    end;
{$ENDIF}
end;

function TBluePrintXMLSerializer.Serialize(const Value: TValue): String;
{$IFDEF DCC}
var
  Namespace: String;
  ValueType: TRttiType;
  XMLDocument: IXMLDocument;

  function GetDocumentName: String;
  var
    DocumentName: DocumentNameAttribute;

  begin
    DocumentName := ValueType.GetAttribute<DocumentNameAttribute>;

    if Assigned(DocumentName) then
      Result := DocumentName.Name
    else
      Result := ValueType.Name;
  end;
{$ENDIF}

begin
{$IFDEF DCC}
  case Value.Kind of
    tkMRecord,
    tkRecord,
    tkClass:
    begin
      ValueType := FContext.GetType(Value.TypeInfo);
      XMLDocument := NewXMLDocument;
      XMLDocument.Encoding := 'UTF-8';
      XMLDocument.Version := '1.0';

      Namespace := GetNamespaceValue(ValueType, EmptyStr);

      SerializeType(ValueType, Value, XMLDocument.AddChild(GetDocumentName, Namespace), GetNamespaceValue(ValueType, Namespace), EmptyStr);

      var XML := TStringStream.Create(Emptystr, TEncoding.UTF8);

      XMLDocument.SaveToStream(XML);

      FContentType := CONTENTTYPE_APPLICATION_XML;
      Result := XML.DataString;

      XML.Free;
    end;
    else Result := inherited;
  end;
{$ENDIF}
end;

procedure TBluePrintXMLSerializer.SerializeArray(const RttiType: TRttiType; const Value: TValue; const Node: IXMLNode; const Namespace, ValueFormat: String);
begin
{$IFDEF DCC}
  var NodeName := Node.NodeName;
  var ParentNode := Node.ParentNode;

  ParentNode.ChildNodes.Remove(Node);

  for var A := 0 to Pred(Value.GetArrayLength) do
  begin
    var ElementValue := Value.GetArrayElement(A);

    SerializeType(FContext.GetType(ElementValue.TypeInfo), ElementValue, ParentNode.AddChild(NodeName, Namespace), Namespace, ValueFormat);
  end;
{$ENDIF}
end;

procedure TBluePrintXMLSerializer.SerializeFields(const RttiType: TRttiType; const Instance: TValue; const Node: IXMLNode; const Namespace: String);
{$IFDEF DCC}
var
  Field: TRttiField;

  function FieldStored: Boolean;
  begin
    var Stored := Field.GetAttribute<StoredAttribute>;

    Result := not Assigned(Stored) or RttiType.GetMethod(Stored.Name).Invoke(Instance, []).AsBoolean;
  end;
{$ENDIF}

begin
{$IFDEF DCC}
  for Field in RttiType.GetFields do
    if not LoadAttributeValue(Field, Instance.GetReferenceToRawData, Node) and (Field.Visibility = mvPublic) and FieldStored then
      SerializeType(Field.FieldType, Field.GetValue(Instance.GetReferenceToRawData), Node.AddChild(GetFieldName(Field)), Namespace, EmptyStr);
{$ENDIF}
end;

procedure TBluePrintXMLSerializer.SerializeFlatObject(const RttiType: TRttiType; const Instance: TValue; const Node: IXMLNode; const Namespace: String);
var
  &Property: TRttiProperty;

begin
  for &Property in GetPublishedProperties(RttiType) do
    if System.TypInfo.IsStoredProp(Instance.AsObject, TRttiInstanceProperty(&Property).{$IFDEF DCC}PropInfo{$ELSE}PropertyTypeInfo{$ENDIF}) then
      SerializeType(&Property.PropertyType, &Property.GetValue(Instance.AsObject), Node, Namespace, EmptyStr);
end;

procedure TBluePrintXMLSerializer.SerializeProperties(const RttiType: TRttiType; const Instance: TObject; const Node: IXMLNode; const Namespace: String);
begin
{$IFDEF DCC}
  for var &Property in GetPublishedProperties(RttiType) do
    if System.TypInfo.IsStoredProp(Instance, TRttiInstanceProperty(&Property).PropInfo) and not LoadAttributeValue(&Property, Instance, Node) then
    begin
      var PropertyValue := &Property.GetValue(Instance);

      if not PropertyValue.IsEmpty then
      begin
        var CurrentNamespace := GetNamespaceValue(&Property, Namespace);
        var NodeValue := Node;

        if not &Property.HasAttribute<XMLValueAttribute> then
          NodeValue := Node.AddChild(GetFieldName(&Property), CurrentNamespace);

        SerializeType(&Property.PropertyType, PropertyValue, LoadAttributes(&Property, NodeValue), CurrentNamespace, GetFormatValue(&Property));
      end;
    end;
{$ENDIF}
end;

procedure TBluePrintXMLSerializer.SerializeType(const RttiType: TRttiType; const Value: TValue; const Node: IXMLNode; const Namespace, ValueFormat: String);
{$IFDEF DCC}
var
  Parameter: TRttiParameter;
  ParentNode: IXMLNode;

  function GetValueFormat: String;
  begin
    Result := ValueFormat;

    if Result.IsEmpty then
      if RttiType.Handle = TypeInfo(TDateTime) then
        Result := 'YYYY-MM-DD"T"HH:NN:SSOOOO'
      else if RttiType.Handle = TypeInfo(TDate) then
        Result := 'YYYY-MM-DD'
      else if RttiType.Handle = TypeInfo(TTime) then
        Result := 'HH:NN:SS';
  end;

{$ENDIF}
begin
{$IFDEF DCC}
  case Value.Kind of
    tkMRecord,
    tkRecord:
    begin
      if Value.TypeInfo = TypeInfo(TSOAPParts) then
      begin
        var SOAPBody := Value.AsType<TSOAPParts>;

        ParentNode := nil;

        for var Part in SOAPBody.Parts do
        begin
          Parameter := Part.Key;

          if not Assigned(ParentNode) then
          begin
            var Method := TRttiMethod(Parameter.Parent);

            if Method.HasAttribute(SOAP_RPCAttribute) then
              ParentNode := Node.AddChild(Method.Name, GetNamespaceValue(Parameter.Parent, Namespace))
            else
              ParentNode := Node;
          end;

          var ParameterNamespace := GetNamespaceValue(Parameter, Namespace);

          SerializeType(FContext.GetType(Parameter.ParamType.Handle), Part.Value, LoadAttributes(Parameter, ParentNode.AddChild(Parameter.Name, ParameterNamespace)), ParameterNamespace, ValueFormat);
        end;
      end
      else if Value.TypeInfo = TypeInfo(TValue) then
        SerializeType(FContext.GetType(Value.AsType<TValue>.TypeInfo), Value.AsType<TValue>, Node, Namespace, ValueFormat)
      else
        SerializeFields(RttiType, Value, LoadAttributes(RttiType, Node), Namespace);
    end;

    tkClass:
    begin
      LoadAttributes(RttiType, Node);

      if not Value.IsEmpty then
        if RttiType.HasAttribute<FlatAttribute> then
          SerializeFlatObject(RttiType, Value, Node, Namespace)
        else
        begin
          var ClassType := FContext.GetType(Value.TypeInfo);

          SerializeProperties(ClassType, Value.AsObject, Node, GetNamespaceValue(ClassType, Namespace));
        end;
    end;

    tkInteger,
    tkInt64,
    tkFloat:
    begin
      if RttiType.Handle = TypeInfo(TDateTime) then
        Node.NodeValue := FormatDateTime(GetValueFormat.Replace('OOOO', Format('"%s"', [GetCurrentTimeZone]), [rfIgnoreCase]), Value.AsExtended, FFormatSettings)
      else if RttiType.Handle = TypeInfo(TDate) then
        Node.NodeValue := FormatDateTime(GetValueFormat, Value.AsExtended, FFormatSettings)
      else if RttiType.Handle = TypeInfo(TTime) then
        Node.NodeValue := FormatDateTime(GetValueFormat, Value.AsExtended, FFormatSettings)
      else
        Node.NodeValue := FormatFloat(GetValueFormat, Value.AsExtended, FFormatSettings);
    end;

    tkDynArray,
    tkArray: SerializeArray(RttiType, Value, Node, Namespace, ValueFormat);

    else
    begin
      var NodeValue := inherited Serialize(Value);

      if not NodeValue.IsEmpty then
        Node.NodeValue := NodeValue;
    end;
  end;
{$ENDIF}
end;

{ EInvalidXMLDocument }

constructor EInvalidXMLDocument.Create;
begin
  inherited Create('The XML is invalid!');
end;

{ TValueHelper }

procedure TValueHelper.SetArrayLength(const Value: NativeInt);
begin
  if TypeInfo{$IFDEF DCC}^{$ENDIF}.Kind <> tkDynArray then
    raise EInvalidCast.{$IFDEF PAS2JS}Create(SErrInvalidTypecast){$ELSE}CreateRes(@SInvalidCast){$ENDIF};

{$IFDEF PAS2JS}
  SetArrayLength(Value);
{$ELSE}
  DynArraySetLength(PPointer(GetReferenceToRawData)^, TypeInfo, 1, @Value);
{$ENDIF}
end;

{ TBluePrintSerializer }

class constructor TBluePrintSerializer.Create;
begin
  FConverters := TDictionary<String, IBluePrintConverter>.Create;
  FRttiContext := TRttiContext.Create;
end;

function TBluePrintSerializer.CreateInstance(const RttiType: TRttiType): TValue;
begin
  if RttiType.IsInstance then
    Result := RttiType.AsInstance.MetaclassType.Create
  else
    TValue.Make(nil, RttiType.Handle, Result);
end;

function TBluePrintSerializer.Deserialize(const ContentType: String; const TypeInfo: PTypeInfo; const Stream: TStream): TValue;
begin
  var Converter := GetConverter(ContentType);
  var RttiType := RttiContext.GetType(TypeInfo);
  var SerializedObject := Converter.LoadFromStream(Stream);

  Result := CreateInstance(RttiType);

  try
    DeserializeProperties(Converter, Result, SerializedObject, RttiType);
  except
    Result.AsObject.Free;

    raise;
  end;

  if SerializedObject.IsObject then
    SerializedObject.AsObject.Free;
end;

function TBluePrintSerializer.DeserializeProperties(const Converter: IBluePrintConverter; Instance: TValue; const SerializedObject: TValue; const RttiType: TRttiType): TValue;
var
  RttiDataMember: TRttiDataMember;
  SerializedField: TFieldInfo;

  function FindProperty(var RttiDataMember: TRttiDataMember): Boolean;

    function CheckDynamicProperty(const RttiDataMember: TRttiDataMember): Boolean;
    begin
      var PatternAttribute := RttiDataMember.GetAttribute<PatternPropertyAttribute>;
      Result := GetDataMemberType(RttiDataMember).IsDynamicProperty and (not Assigned(PatternAttribute) or TRegEx.IsMatch(SerializedField.Key, PatternAttribute.Regex));
    end;

  begin
    for var FindProperty in GetPublishedDataMembers(RttiType) do
      if (GetFieldNameFromProperty(FindProperty) = SerializedField.Key) or CheckDynamicProperty(FindProperty) then
      begin
        RttiDataMember := FindProperty;

        Exit(True);
      end;

    Result := False;
  end;

  function GetInstance: TValue;
  begin
    if Instance.IsEmpty then
      Instance := CreateInstance(RttiType);

    Result := Instance;
  end;

  function DeserializeDynamicPropertyValue: TValue;

    function DeserializeDynamicValue(const DynamicType: TRttiType): TValue;
    begin
      var DynamicValue: TValue;
      var KeyField: TRttiField;
      var ValueField: TRttiField;

      LoadDynamicFields(DynamicType, KeyField, ValueField);

      TValue.Make(nil, DynamicType.Handle, Result);

      SetDataMemberValue(Result, KeyField, SerializedField.Key);

      SetDataMemberValue(Result, ValueField, DeserializeValue(Converter, ValueField.FieldType, SerializedField.Value));
    end;

  begin
    var CurrentPropertyValue := GetDataMemberValue(GetInstance, RttiDataMember);
    var NewPropertyValue: TArray<TValue> := nil;
    var RttiDataMemberType := GetDataMemberType(RttiDataMember);

    for var A := 0 to Pred(CurrentPropertyValue.GetArrayLength) do
      NewPropertyValue := NewPropertyValue + [CurrentPropertyValue.GetArrayElement(A)];

    NewPropertyValue := NewPropertyValue + [DeserializeDynamicValue(GetArrayItemType(RttiDataMemberType))];

    Result := TValue.FromArray(RttiDataMemberType.Handle, NewPropertyValue);
  end;

  function DeserializePropertyValue: TValue;
  begin
    var DataMemberType := GetDataMemberType(RttiDataMember);

    if DataMemberType.IsDynamicProperty then
      Result := DeserializeDynamicPropertyValue
    else
      Result := DeserializeValue(Converter, DataMemberType, SerializedField.Value);
  end;

begin
  for SerializedField in Converter.GetFields(SerializedObject) do
    if not SerializedField.Value.IsEmpty and FindProperty(RttiDataMember) then
      SetDataMemberValue(GetInstance, RttiDataMember, DeserializePropertyValue);

  Result := Instance;
end;

function TBluePrintSerializer.DeserializeValue(const Converter: IBluePrintConverter; const RttiType: TRttiType; const SerializedValue: TValue): TValue;

  function TryConvertToEnumerator(const RttiType: TRttiType; const ConvertedValue: String; var Value: TValue): Boolean;
  begin
    var EnumeratorNames := GetEnumeratorNames(RttiType);

    for var A := Low(EnumeratorNames) to High(EnumeratorNames) do
      if SameText(EnumeratorNames[A], ConvertedValue) then
      begin
        Value := TValue.FromOrdinal(RttiType.Handle, A);

        Exit(True);
      end;

      Result := False;
    end;

  function ConvertToEnumerator(const PropertyType: TRttiType; const ConvertedValue: String): TValue;
  begin
    if not TryConvertToEnumerator(PropertyType, ConvertedValue, Result) then
      raise EInvalidValue.Create(PropertyType, ConvertedValue);
  end;

  function TryConvertToInteger(const ConvertedValue: String; var Value: TValue): Boolean;
  var
    IntegerValue: Int64;

  begin
    Result := TryStrToInt64(ConvertedValue, IntegerValue);

    if Result then
      Value := IntegerValue;
  end;

  function ConvertToInteger(const ConvertedValue: String): TValue;
  begin
    if not TryConvertToInteger(ConvertedValue, Result) then
      raise EInvalidValue.Create(RttiType, ConvertedValue);
  end;

  function TryConvertToFloat(const ConvertedValue: String; var Value: TValue): Boolean;
  var
    FloatValue: Double;

  begin
    Result := TryStrToFloat(ConvertedValue, FloatValue, TFormatSettings.Invariant);

    if Result then
      Value := FloatValue;
  end;

  function ConvertToFloat(const ConvertedValue: String): TValue;
  begin
    if not TryConvertToFloat(ConvertedValue, Result) then
      raise EInvalidValue.Create(RttiType, ConvertedValue);
  end;

  function DeserializeArray(const RttiType: TRttiType): TValue;
  begin
    var ArrayItemType := GetArrayItemType(RttiType);
    var Items: TArray<TValue> := nil;

    for var ArrayItem in Converter.GetArrayItems(SerializedValue) do
      Items := Items + [DeserializeValue(Converter, ArrayItemType, ArrayItem)];

    Result := TValue.FromArray(RttiType.Handle, Items);
  end;

  procedure DeserializeFlatObject(const Intance: TValue);
  var
    PropertyValue: TValue;
    RttiDataMember: TRttiDataMember;

  begin
    PropertyValue := TValue.Empty;
    var ValueType := Converter.GetSerializedValueType(SerializedValue);

    for RttiDataMember in GetPublishedDataMembers(RttiType) do
    begin
      var DataMemberType := GetDataMemberType(RttiDataMember);
      var PropertyKind := DataMemberType.TypeKind;

      if ValueType = TSerializedValueType.Text then
      begin
        var ConvertedValue := Converter.ConvertValue(SerializedValue);

        if (PropertyKind in [tkInteger, tkInt64, tkFloat]) and TryConvertToInteger(ConvertedValue, PropertyValue) then
          SetDataMemberValue(Intance, RttiDataMember, PropertyValue)
        else if (PropertyKind = tkFloat) and TryConvertToFloat(ConvertedValue, PropertyValue) then
          SetDataMemberValue(Intance, RttiDataMember, PropertyValue)
        else if (PropertyKind = tkEnumeration) and TryConvertToEnumerator(DataMemberType, ConvertedValue, PropertyValue) then
          SetDataMemberValue(Intance, RttiDataMember, PropertyValue)
      end
      else if (PropertyKind in [tkArray, tkDynArray]) and (ValueType = TSerializedValueType.List) then
        SetDataMemberValue(Intance, RttiDataMember, DeserializeArray(DataMemberType))
      else if (PropertyKind = tkClass) and (ValueType = TSerializedValueType.Object) then
      begin
        var LoadedObject := DeserializeProperties(Converter, TValue.Empty, SerializedValue, DataMemberType);

        if not LoadedObject.IsEmpty then
          SetDataMemberValue(Intance, RttiDataMember, LoadedObject);
      end;
    end;
  end;

  function DeserializeObject: TValue;
  begin
    Result := CreateInstance(RttiType);

    if RttiType.HasAttribute<FlatAttribute> then
      DeserializeFlatObject(Result)
    else if RttiType.Handle = TypeInfo(TValue) then
      Result := Converter.ConvertValue(SerializedValue)
    else
      DeserializeProperties(Converter, Result, SerializedValue, RttiType);
  end;

begin
  case RttiType.TypeKind of
    tkArray, tkDynArray: Result := DeserializeArray(RttiType);
    tkClass, tkMRecord, tkRecord: Result := DeserializeObject;
    tkEnumeration: Result := ConvertToEnumerator(RttiType, Converter.ConvertValue(SerializedValue));
    tkInteger, tkInt64: Result := ConvertToInteger(Converter.ConvertValue(SerializedValue));
    tkFloat: Result := ConvertToFloat(Converter.ConvertValue(SerializedValue));
    else Result := Converter.ConvertValue(SerializedValue);
  end;
end;

class destructor TBluePrintSerializer.Destroy;
begin
  FConverters.Free;

  FRttiContext.Free;
end;

function TBluePrintSerializer.GetArrayItemType(const RttiType: TRttiType): TRttiType;
begin
  if RttiType is TRttiDynamicArrayType then
    Result := TRttiDynamicArrayType(RttiType).ElementType
  else
    Result := TRttiArrayType(RttiType).ElementType;
end;

class function TBluePrintSerializer.GetConverter(const ContentType: String): IBluePrintConverter;
begin
  if not FConverters.TryGetValue(ContentType, Result) then
    raise EInvalidContentTypeForConverter.Create(ContentType);
end;

function TBluePrintSerializer.GetDataMemberType(const RttiDataMember: TRttiDataMember): TRttiType;
begin
  if RttiDataMember is TRttiInstanceProperty then
    Result := TRttiInstanceProperty(RttiDataMember).PropertyType
  else
    Result := TRttiField(RttiDataMember).FieldType;
end;

function TBluePrintSerializer.GetDataMemberValue(const Instance: TValue; const RttiDataMember: TRttiDataMember): TValue;
begin
  Result := RttiDataMember.GetValue(GetInstancePointer(Instance));
end;

function TBluePrintSerializer.GetEnumeratorNames(const RttiType: TRttiType): TArray<String>;
begin
  var RttiEnumerator := TRttiEnumerationType(RttiType);

  var EnumeratorValuesAttribute := RttiEnumerator.GetAttribute<EnumValueAttribute>;

  if Assigned(EnumeratorValuesAttribute) then
    Result := EnumeratorValuesAttribute.Names
  else
    Result := RttiEnumerator.GetNames;
end;

function TBluePrintSerializer.GetFieldNameFromProperty(const RttiDataMember: TRttiDataMember): String;
begin
  var FieldNameAttribute := RttiDataMember.GetAttribute<FieldNameAttribute>;

  if Assigned(FieldNameAttribute) then
    Result := FieldNameAttribute.Name
  else
    Result := RttiDataMember.Name;
end;

function TBluePrintSerializer.GetInstancePointer(const Instance: TValue): Pointer;
begin
  if Instance.IsObject then
    Result := Instance.AsObject
  else
    Result := Instance.GetReferenceToRawData;
end;

function TBluePrintSerializer.GetPublishedDataMembers(const RttiType: TRttiType): TArray<TRttiDataMember>;
begin
  Result := nil;

  if RttiType.IsInstance then
    for var RttiProperty in RttiType.GetPropertiesInDeclOrder do
      if RttiProperty.Visibility = mvPublished then
        Result := Result + [RttiProperty];

  if not RttiType.IsInstance then
    for var RttiField in RttiType.GetFieldsInDeclOrder do
      if RttiField.Visibility = mvPublic then
        Result := Result + [RttiField];
end;

function TBluePrintSerializer.GetPublishedStoredDataMembers(const Instance: TValue): TArray<TRttiDataMember>;
var
  RttiDataMember: TRttiDataMember;

  function IsDataMemberStored: Boolean;
  begin
    Result := not (RttiDataMember is TRttiProperty) or IsStoredProp(Instance.AsObject, (RttiDataMember as TRttiInstanceProperty).PropInfo);
  end;

begin
  Result := nil;

  if not Instance.IsEmpty then
  begin
    var RttiType := RttiContext.GetType(Instance.TypeInfo);

    for RttiDataMember in GetPublishedDataMembers(RttiType) do
      if IsDataMemberStored then
        Result := Result + [RttiDataMember];
  end;
end;

procedure TBluePrintSerializer.LoadDynamicFields(const DynamicType: TRttiType; var KeyField, ValueField: TRttiField);
begin
  KeyField := DynamicType.GetField('Key');
  ValueField := DynamicType.GetField('Value');
end;

function TBluePrintSerializer.Serialize(const ContentType: String; const Value: TValue): TStream;
begin
  var Converter := GetConverter(ContentType);
  var RttiType := RttiContext.GetType(Value.TypeInfo);
  var SerializedObject := Converter.CreateMainObject(RttiType);

  SerializeProperties(Converter, Value, SerializedObject, RttiType);

  Result := Converter.SaveToStream(SerializedObject);

  if SerializedObject.IsObject then
    SerializedObject.AsObject.Free;
end;

procedure TBluePrintSerializer.SerializeProperties(const Converter: IBluePrintConverter; const Instance, SerializedObject: TValue; const RttiType: TRttiType);
var
  RttiDataMember: TRttiDataMember;
  RttiDataMemberType: TRttiType;
  RttiDataMemberValue: TValue;

  procedure AddProperty(const Name: String; const Value: TValue);
  begin
    var SerializedProperty := Converter.AppendProperty(SerializedObject, RttiDataMember, Name);

    Converter.LoadPropertyValue(SerializedProperty, SerializeValue(Converter, Value));
  end;

  procedure SerializeDynamicProperty;
  begin
    var ElementType := GetArrayItemType(RttiDataMemberType);
    var KeyField: TRttiField;
    var ValueField: TRttiField;

    LoadDynamicFields(ElementType, KeyField, ValueField);

    for var A := 0 to Pred(RttiDataMemberValue.GetArrayLength) do
    begin
      var ArrayItemValue := RttiDataMemberValue.GetArrayElement(A);

      AddProperty(GetDataMemberValue(ArrayItemValue, KeyField).AsString, GetDataMemberValue(ArrayItemValue, ValueField));
    end;
  end;

begin
  for RttiDataMember in GetPublishedStoredDataMembers(Instance) do
  begin
    RttiDataMemberType := GetDataMemberType(RttiDataMember);
    RttiDataMemberValue := GetDataMemberValue(Instance, RttiDataMember);

    if RttiDataMemberType.IsDynamicProperty then
      SerializeDynamicProperty
    else
      AddProperty(GetFieldNameFromProperty(RttiDataMember), RttiDataMemberValue);
  end;
end;

function TBluePrintSerializer.SerializeValue(const Converter: IBluePrintConverter; const DataMemberValue: TValue): TValue;
var
  DataMemberType: TRttiType;

  function SerializeFlatClass(const DataMemberValue: TValue): TValue;
  begin
    for var RttiDataMember in GetPublishedStoredDataMembers(DataMemberValue) do
      Exit(SerializeValue(Converter, GetDataMemberValue(DataMemberValue, RttiDataMember)));
  end;

  function SerializeObject: TValue;
  begin
    if DataMemberType.Handle = TypeInfo(TValue) then
      Result := SerializeValue(Converter, DataMemberValue.AsType<TValue>)
    else if DataMemberType.HasAttribute<FlatAttribute> then
      Result := SerializeFlatClass(DataMemberValue)
    else
    begin
      Result := Converter.CreateObject(DataMemberType);

      SerializeProperties(Converter, DataMemberValue, Result, DataMemberType);
    end;
  end;

  function CreateArray: TValue;
  begin
    Result := Converter.CreateArray;

    for var A := 0 to Pred(DataMemberValue.GetArrayLength) do
      Converter.AppendArrayItem(Result, SerializeValue(Converter, DataMemberValue.GetArrayElement(A)));
  end;

  function CreateEnumerator: TValue;
  begin
    Result := Converter.CreateValue(GetEnumeratorNames(DataMemberType)[DataMemberValue.AsOrdinal]);
  end;

begin
  DataMemberType := RttiContext.GetType(DataMemberValue.TypeInfo);

  case DataMemberType.TypeKind of
    tkArray, tkDynArray: Result := CreateArray;
    tkClass, tkMRecord, tkRecord: Result := SerializeObject;
    tkEnumeration: Result := CreateEnumerator;
    else Result := Converter.CreateValue(DataMemberValue);
  end;
end;

class procedure TBluePrintSerializer.SetConverter(const ContentType: String; const Value: IBluePrintConverter);
begin
  FConverters.AddOrSetValue(ContentType, Value);
end;

procedure TBluePrintSerializer.SetDataMemberValue(const Instance: TValue; const RttiDataMember: TRttiDataMember; const Value: TValue);
begin
  RttiDataMember.SetValue(GetInstancePointer(Instance), Value);
end;

{ EInvalidContentTypeForConverter }

constructor EInvalidContentTypeForConverter.Create(const ContentType: String);
begin
  inherited CreateFmt('The content type "%s" has no valid converter!', [ContentType]);
end;

{ EInvalidValue }

constructor EInvalidValue.Create(const RttiType: TRttiType; const Value: String);
begin
  inherited CreateFmt('The value %s is invalid for the type %s!', [Value, RttiType.Name]);
end;

end.

