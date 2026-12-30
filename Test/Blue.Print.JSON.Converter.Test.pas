unit Blue.Print.JSON.Converter.Test;

interface

uses Test.Insight.Framework, Blue.Print.JSON.Converter, Blue.Print.Serializer;

type
  [TestFixture]
  TBluePrintJSONConverterTest = class
  private
    FConverter: IBluePrintConverter;
  public
    [Setup]
    procedure Setup;
    [TearDown]
    procedure TearDown;
    [Test]
    procedure MustRegisterTheConverterInTheInitializationOfTheSystem;
    [Test]
    procedure WhenCallTheCreateObjectMustCreateAJSONObject;
    [Test]
    procedure WhenCallTheCreateArrayMustCreateAJSONArray;
    [Test]
    procedure WhenCallTheAppendPropertyMustCreateAJSONPair;
    [Test]
    procedure TheAppendPropertyMustLoadTheFieldNameInTheJSONStringValueFromTheJSONPair;
    [Test]
    procedure TheCreatedPairMustBeAppendedInTheJSONObject;
    [Test]
    procedure WhenLoadThePropertyValueMustLoadThePairValueHasExpected;
    [Test]
    procedure WhenConvertValueUsingAStringMustLoadAJONStringClassWithTheValue;
    [Test]
    procedure WhenConvertValueUsingAnIntegerMustLoadAJSONNumberWitheTheValueLoaded;
    [Test]
    procedure WhenConvertValueUsingAnInteger64MustLoadAJSONNumberWitheTheValueLoaded;
    [Test]
    procedure WhenConvertValueUsingADoubleMustLoadAJSONNumberWitheTheValueLoaded;
    [Test]
    procedure WhenAppendAnArrayValueMustLoadTheValueInTheArrayItemsHasExpected;
    [Test]
    procedure WhenLoadTheStreamValueMustLoadTheJSONValueHasExpected;
    [Test]
    procedure WhenTryToCreateAnInvalidValueMustRaiseAnAbortException;
    [Test]
    procedure WhenCallTheConvertValueMustReturnTheStringValueFromTheJSONValueHasExpected;
    [Test]
    procedure WhenConvertAJSONNumerValueMustReturnTheStringValueHasExpected;
    [Test]
    procedure WhenConvertAJSONBoolMustReturnTheStringValueForTheBooleanValueHasExpected;
    [Test]
    procedure WhenCreateTheMainObjectMustCreateAJSONObjectHasExpected;
    [Test]
    procedure WhenGetTheArrayValuesMustReturnTheItemsOfTheArrayHasExpected;
    [Test]
    procedure TheArrayValueItemsMustBeLoadedWithTheArrayValues;
    [Test]
    procedure WhenGetFieldListFromAnObjectMustLoadAllFieldInTheList;
    [Test]
    procedure MustLoadTheFieldNameWhenGetTheFieldList;
    [Test]
    procedure MustLoadTheFieldValuesWhenGetTheFieldList;
    [Test]
    procedure WhenTheValueIsEmptyMustReturnTheEmptyValueInTheType;
    [Test]
    procedure WhenTheJSONValueIsAnObjectMustReturnTheObjectType;
    [Test]
    procedure WhenTheJSONValueIsAnArrayMustReturnTheListType;
    [Test]
    procedure WhenTheJSONValueIsAStringMustReturnTheTextType;
    [Test]
    procedure WhenTheJSONValueIsANumberMustReturnTheTextType;
    [Test]
    procedure WhenLoadTheValueFromAStreamMustReturnTheJSONValueHasExpected;
    [Test]
    procedure WhenLoadFromAStreamAndTheStreamTypeIsntABytesStreamMustCopyTheValueAndLoadTheJSONHasExpected;
    [Test]
    procedure WhenLoadAnInvalidJSONValueMustRaiseAnError;
  end;

implementation

uses System.JSON, System.Rtti, System.SysUtils, System.Classes, Rest.Types;

{ TBluePrintJSONConverterTest }

procedure TBluePrintJSONConverterTest.MustLoadTheFieldNameWhenGetTheFieldList;
begin
  var Value := TJSONObject.Create;

  Value.AddPair('Field', 123);
  Value.AddPair('Field2', 'abc');
  Value.AddPair('Field3', True);

  var Fields := FConverter.GetFields(Value);

  Assert.AreEqual('Field', Fields[0].Key);
  Assert.AreEqual('Field2', Fields[1].Key);
  Assert.AreEqual('Field3', Fields[2].Key);

  Value.Free;
end;

procedure TBluePrintJSONConverterTest.MustLoadTheFieldValuesWhenGetTheFieldList;
begin
  var Value := TJSONObject.Create;

  Value.AddPair('Field', 123);
  Value.AddPair('Field2', 'abc');
  Value.AddPair('Field3', True);

  var Fields := FConverter.GetFields(Value);

  Assert.IsFalse(Fields[0].Value.IsEmpty);
  Assert.IsFalse(Fields[1].Value.IsEmpty);
  Assert.IsFalse(Fields[2].Value.IsEmpty);

  Assert.AreEqual(TJSONNumber, Fields[0].Value.AsObject.ClassType);
  Assert.AreEqual(TJSONString, Fields[1].Value.AsObject.ClassType);
  Assert.AreEqual(TJSONTrue, Fields[2].Value.AsObject.ClassType);

  Value.Free;
end;

procedure TBluePrintJSONConverterTest.MustRegisterTheConverterInTheInitializationOfTheSystem;
begin
  var Converter: IBluePrintConverter := nil;

  Assert.WillNotRaise(
    procedure
    begin
      Converter := TBluePrintSerializer.Converters[CONTENTTYPE_APPLICATION_JSON];
    end);

  Assert.IsNotNil(Converter);

  Assert.AreEqual(TBluePrintJSONConverter, TObject(Converter).ClassType);
end;

procedure TBluePrintJSONConverterTest.Setup;
begin
  FConverter := TBluePrintJSONConverter.Create;
end;

procedure TBluePrintJSONConverterTest.TearDown;
begin
  FConverter := nil;
end;

procedure TBluePrintJSONConverterTest.TheAppendPropertyMustLoadTheFieldNameInTheJSONStringValueFromTheJSONPair;
begin
  var JSONObject := TJSONObject.Create;
  var Value := FConverter.AppendProperty(JSONObject, nil, 'MyField');

  Assert.IsFalse(Value.IsEmpty);

  Assert.AreEqual('MyField', Value.AsType<TJSONPair>.JsonString.Value);

  JSONObject.Free;
end;

procedure TBluePrintJSONConverterTest.TheArrayValueItemsMustBeLoadedWithTheArrayValues;
begin
  var Value := TJSONArray.Create;

  Value.Add('abc');
  Value.Add('abc');
  Value.Add('abc');

  var Items := FConverter.GetArrayItems(Value);

  Assert.IsFalse(Items[0].IsEmpty);
  Assert.IsFalse(Items[1].IsEmpty);
  Assert.IsFalse(Items[2].IsEmpty);

  Assert.AreEqual(TJSONString, Items[0].AsObject.ClassType);
  Assert.AreEqual(TJSONString, Items[1].AsObject.ClassType);
  Assert.AreEqual(TJSONString, Items[2].AsObject.ClassType);

  Value.Free;
end;

procedure TBluePrintJSONConverterTest.TheCreatedPairMustBeAppendedInTheJSONObject;
begin
  var JSONObject := TJSONObject.Create;

  FConverter.AppendProperty(JSONObject, nil, 'MyField');

  FConverter.AppendProperty(JSONObject, nil, 'MyField2');

  FConverter.AppendProperty(JSONObject, nil, 'MyField3');

  Assert.AreEqual(3, JSONObject.Count);

  JSONObject.Free;
end;

procedure TBluePrintJSONConverterTest.WhenAppendAnArrayValueMustLoadTheValueInTheArrayItemsHasExpected;
begin
  var ArrayValue := FConverter.CreateArray;

  FConverter.AppendArrayItem(ArrayValue, TJSONString.Create('a'));

  FConverter.AppendArrayItem(ArrayValue, TJSONString.Create('b'));

  FConverter.AppendArrayItem(ArrayValue, TJSONString.Create('c'));

  var JSONArray := ArrayValue.AsType<TJSONArray>;

  Assert.AreEqual(3, JSONArray.Count);

  Assert.AreEqual(TJSONString, JSONArray.Items[0].ClassType);

  Assert.AreEqual('a', JSONArray.Items[0].Value);

  Assert.AreEqual('b', JSONArray.Items[1].Value);

  Assert.AreEqual('c', JSONArray.Items[2].Value);

  JSONArray.Free;
end;

procedure TBluePrintJSONConverterTest.WhenCallTheAppendPropertyMustCreateAJSONPair;
begin
  var JSONObject := TJSONObject.Create;
  var Value := FConverter.AppendProperty(JSONObject, nil, 'MyField');

  Assert.IsFalse(Value.IsEmpty);

  Assert.AreEqual(TJSONPair, Value.AsObject.ClassType);

  JSONObject.Free;
end;

procedure TBluePrintJSONConverterTest.WhenCallTheConvertValueMustReturnTheStringValueFromTheJSONValueHasExpected;
begin
  var Value := TJSONString.Create('abc');

  Assert.AreEqual('abc', FConverter.ConvertValue(Value));

  Value.Free;
end;

procedure TBluePrintJSONConverterTest.WhenCallTheCreateArrayMustCreateAJSONArray;
begin
  var Value := FConverter.CreateArray;

  Assert.IsFalse(Value.IsEmpty);

  Assert.AreEqual(TJSONArray, Value.AsObject.ClassType);

  Value.AsObject.Free;
end;

procedure TBluePrintJSONConverterTest.WhenCallTheCreateObjectMustCreateAJSONObject;
begin
  var Value := FConverter.CreateObject(nil);

  Assert.IsFalse(Value.IsEmpty);

  Assert.AreEqual(TJSONObject, Value.AsObject.ClassType);

  Value.AsObject.Free;
end;

procedure TBluePrintJSONConverterTest.WhenConvertValueUsingAStringMustLoadAJONStringClassWithTheValue;
begin
  var Value := FConverter.CreateValue('My Value');

  Assert.IsFalse(Value.IsEmpty);

  Assert.AreEqual(TJSONString, Value.AsObject.ClassType);

  Assert.AreEqual('My Value', Value.AsType<TJSONString>.Value);

  Value.AsObject.Free;
end;

procedure TBluePrintJSONConverterTest.WhenCreateTheMainObjectMustCreateAJSONObjectHasExpected;
begin
  var Value := FConverter.CreateMainObject(nil);

  Assert.IsFalse(Value.IsEmpty);

  Assert.AreEqual(TJSONObject, Value.AsObject.ClassType);

  Value.AsObject.Free;
end;

procedure TBluePrintJSONConverterTest.WhenGetFieldListFromAnObjectMustLoadAllFieldInTheList;
begin
  var Value := TJSONObject.Create;

  Value.AddPair('Field', 123);
  Value.AddPair('Field2', 'abc');
  Value.AddPair('Field3', True);

  Assert.AreEqual(3, Length(FConverter.GetFields(Value)));

  Value.Free;
end;

procedure TBluePrintJSONConverterTest.WhenGetTheArrayValuesMustReturnTheItemsOfTheArrayHasExpected;
begin
  var Value := TJSONArray.Create;

  Value.Add('abc');
  Value.Add('abc');
  Value.Add('abc');

  Assert.AreEqual(3, Length(FConverter.GetArrayItems(Value)));

  Value.Free;
end;

procedure TBluePrintJSONConverterTest.WhenConvertAJSONBoolMustReturnTheStringValueForTheBooleanValueHasExpected;
begin
  var Value := TJSONBool.Create(True);

  Assert.AreEqual('true', FConverter.ConvertValue(Value));

  Value.Free;
end;

procedure TBluePrintJSONConverterTest.WhenConvertAJSONNumerValueMustReturnTheStringValueHasExpected;
begin
  var Value := TJSONNumber.Create('123.456');

  Assert.AreEqual('123.456', FConverter.ConvertValue(Value));

  Value.Free;
end;

procedure TBluePrintJSONConverterTest.WhenConvertValueUsingADoubleMustLoadAJSONNumberWitheTheValueLoaded;
begin
  var Value := FConverter.CreateValue(1234.5678);

  Assert.IsFalse(Value.IsEmpty);

  Assert.AreEqual(TJSONNumber, Value.AsObject.ClassType);

  Assert.AreEqual(FloatToStr(1234.5678), FloatToStr(Value.AsType<TJSONNumber>.AsDouble));

  Value.AsObject.Free;
end;

procedure TBluePrintJSONConverterTest.WhenConvertValueUsingAnInteger64MustLoadAJSONNumberWitheTheValueLoaded;
begin
  var Value := FConverter.CreateValue(Int64(1234));

  Assert.IsFalse(Value.IsEmpty);

  Assert.AreEqual(TJSONNumber, Value.AsObject.ClassType);

  Assert.AreEqual(1234, Value.AsType<TJSONNumber>.AsInt);

  Value.AsObject.Free;
end;

procedure TBluePrintJSONConverterTest.WhenConvertValueUsingAnIntegerMustLoadAJSONNumberWitheTheValueLoaded;
begin
  var Value := FConverter.CreateValue(1234);

  Assert.IsFalse(Value.IsEmpty);

  Assert.AreEqual(TJSONNumber, Value.AsObject.ClassType);

  Assert.AreEqual(1234, Value.AsType<TJSONNumber>.AsInt);

  Value.AsObject.Free;
end;

procedure TBluePrintJSONConverterTest.WhenLoadAnInvalidJSONValueMustRaiseAnError;
begin
  var Stream := TMemoryStream.Create;

  Stream.WriteData(AnsiChar('{'));

  Assert.WillRaise(
    procedure
    begin
      FConverter.LoadFromStream(Stream);
    end, Exception);

  Stream.Free;
end;

procedure TBluePrintJSONConverterTest.WhenLoadFromAStreamAndTheStreamTypeIsntABytesStreamMustCopyTheValueAndLoadTheJSONHasExpected;
begin
  var Stream := TMemoryStream.Create;

  Stream.WriteData(AnsiChar('1'));
  Stream.WriteData(AnsiChar('2'));
  Stream.WriteData(AnsiChar('3'));

  var Value := FConverter.LoadFromStream(Stream);

  Assert.IsFalse(Value.IsEmpty);

  Assert.AreEqual(TJSONNumber, Value.AsObject.ClassType);

  Value.AsObject.Free;

  Stream.Free;
end;

procedure TBluePrintJSONConverterTest.WhenLoadThePropertyValueMustLoadThePairValueHasExpected;
begin
  var JSONObject := TJSONObject.Create;

  FConverter.LoadPropertyValue(FConverter.AppendProperty(JSONObject, nil, 'MyField'), TJSONString.Create('Value'));

  Assert.AreEqual('Value', TJSONString(JSONObject.Pairs[0].JsonValue).Value);

  JSONObject.Free;
end;

procedure TBluePrintJSONConverterTest.WhenLoadTheStreamValueMustLoadTheJSONValueHasExpected;
begin
  var JSONObject := FConverter.CreateObject(nil);

  FConverter.LoadPropertyValue(FConverter.AppendProperty(JSONObject, nil, 'Field'), FConverter.CreateValue('abc'));
  FConverter.LoadPropertyValue(FConverter.AppendProperty(JSONObject, nil, 'Field2'), FConverter.CreateValue(123));
  FConverter.LoadPropertyValue(FConverter.AppendProperty(JSONObject, nil, 'Field3'), FConverter.CreateValue(123.456));

  var Stream := FConverter.SaveToStream(JSONObject);

  Assert.IsNotNil(Stream);

  Assert.AreEqual('{"Field":"abc","Field2":123,"Field3":123.456}', (Stream as TStringStream).DataString);

  Stream.Free;

  JSONObject.AsObject.Free
end;

procedure TBluePrintJSONConverterTest.WhenLoadTheValueFromAStreamMustReturnTheJSONValueHasExpected;
begin
  var Stream := TStringStream.Create('{}');

  var Value := FConverter.LoadFromStream(Stream);

  Assert.IsFalse(Value.IsEmpty);

  Assert.AreEqual(TJSONObject, Value.AsObject.ClassType);

  Value.AsObject.Free;

  Stream.Free;
end;

procedure TBluePrintJSONConverterTest.WhenTheJSONValueIsAnArrayMustReturnTheListType;
begin
  var Value := TJSONArray.Create;

  Assert.AreEqual(TSerializedValueType.List, FConverter.GetSerializedValueType(Value));

  Value.Free;
end;

procedure TBluePrintJSONConverterTest.WhenTheJSONValueIsAnObjectMustReturnTheObjectType;
begin
  var Value := TJSONObject.Create;

  Assert.AreEqual(TSerializedValueType.Object, FConverter.GetSerializedValueType(Value));

  Value.Free;
end;

procedure TBluePrintJSONConverterTest.WhenTheJSONValueIsANumberMustReturnTheTextType;
begin
  var Value := TJSONNumber.Create;

  Assert.AreEqual(TSerializedValueType.Text, FConverter.GetSerializedValueType(Value));

  Value.Free;
end;

procedure TBluePrintJSONConverterTest.WhenTheJSONValueIsAStringMustReturnTheTextType;
begin
  var Value := TJSONString.Create;

  Assert.AreEqual(TSerializedValueType.Text, FConverter.GetSerializedValueType(Value));

  Value.Free;
end;

procedure TBluePrintJSONConverterTest.WhenTheValueIsEmptyMustReturnTheEmptyValueInTheType;
begin
  var Value := TJSONNull.Create;

  Assert.AreEqual(TSerializedValueType.Empty, FConverter.GetSerializedValueType(Value));

  Value.Free;
end;

procedure TBluePrintJSONConverterTest.WhenTryToCreateAnInvalidValueMustRaiseAnAbortException;
begin
  Assert.WillRaise(
    procedure
    begin
      FConverter.CreateValue(Self);
    end, EAbort);
end;

end.
