unit Blue.Print.Serializer.Test;

interface

{$SCOPEDENUMS ON}

uses System.Rtti, System.Classes, System.Generics.Collections, Test.Insight.Framework, Blue.Print.Serializer, Blue.Print.Types;

type
  TMockArray = class;
  TMockConvertedValue = class;
  TMockObject = class;
  TMockValue = class;

  [TestFixture]
  TBluePrintSerializerTest = class
  private
    FMockObject: TMockObject;
    FSerializer: IBluePrintSerializer;

    function CreateSerializer: IBluePrintSerializer;
    function Deserialize<T>: T;
    function Serialize(const Value: TValue): TMockObject;
  public
    [Setup]
    procedure Setup;
    [TearDown]
    procedure TearDown;
    [Test]
    procedure WhenTryToSerializeAValueWithAnInvalidContentTypeMustRaiseAnError;
    [Test]
    procedure WhenCreateTheObjectOfTheConverterMustPassTheRttiTypeInTheParameter;
    [Test]
    procedure WhenSerializeAnObjectMustCreateTheObjectFirst;
    [Test]
    procedure AfterCreateTheObjectMustSerializeTheProperty;
    [Test]
    procedure MustSerializeAllPropertiesFromTheObject;
    [Test]
    procedure WhenSerializeMustPassTheRttiPropertyInformationHasExpected;
    [Test]
    procedure MustLoadThePropertyValueInTheFieldHasExpected;
    [Test]
    procedure WhenThePropetyHasFieldNameAttributeMustLoadTheFieldNameWithTheValueOfTheAttribute;
    [Test]
    procedure WhenThePropertyHasAnEnumeratorTypeMustLoadTheEnumeratorValueNameInThePropertyValue;
    [Test]
    procedure WhenTheEnumeratorHasTheEnumValueAttributeMustLoadTheValueInTheAttribute;
    [Test]
    procedure WhenThePropertyIsAnArrayTypeMustCreateTheArray;
    [Test]
    procedure MustLoadTheArrayItemsHasExpected;
    [Test]
    procedure MustSerializeOnlyTheStoredProperties;
    [Test]
    procedure OnlyPublishedPropertiesCanBeSerialized;
    [Test]
    procedure MustRespectTheDeclarationOrderOfThePropertiesInTheGeneratedObject;
    [Test]
    procedure WhenThePropertyIsAnObjectMustCreateTheObjectHasExpected;
    [Test]
    procedure WhenThePropertyIsAnObjectMustLoadThePropertiesFromTheAnotherClass;
    [Test]
    procedure WhenTheObjectPropertyIsntLoadedCantRaiseAnyError;
    [Test]
    procedure WhenThePropertyValueIsntSerializedMustCallTheConvertValueFromTheConverterHasExpected;
    [Test]
    procedure WhenStartToSerializeAnObjectMustCallTheCreateMainObjectInTheInterfaceHasExpected;
    [Test]
    procedure WhenCallTheCreateMainObjectMustLoadTheRttiInfoHasExpected;
    [Test]
    procedure TheMainObjectMustBeSavedInTheStreamHasExpected;
    [Test]
    procedure IfTheMainObjectIsAnObjectTypeMustDestroyTheInstanceAfterSerialize;
    [Test]
    procedure WhenTheMainObjectIsntAnObjectCantTryToDetroyTheObject;
    [Test]
    procedure IfTheConverterDontExistsMustRaiseErrorWhenDeserializeAnValue;
    [Test]
    procedure WhenDeserializeAnClassMustCreateTheObjectHasExpected;
    [Test]
    procedure MustLoadThePropertyWithTheValueHasExpected;
    [Test]
    procedure MustConvertThePropertyValueBeforeLoadTheValueInTheClassProperty;
    [Test]
    procedure MustLoadAllPropertiesFromTheClassWithTheValuesHasExpected;
    [Test]
    procedure MustDestroyTheSerializedObjectIfItIsAnObject;
    [Test]
    procedure IfTheMainObjectIsntAnObjectCantDestroyTheValue;
    [Test]
    procedure WhenThePropertyHasTheFieldNameAttributeMustFindThePropertyByThisAttributeAndLoadTheValueHasExpected;
    [Test]
    procedure IfThePropertyForTheFieldDoesntExistsCantRaiseAnyError;
    [Test]
    procedure WhenThePropertyTypeIsAnEnumeratorMustLoadTheValueHasExpected;
    [Test]
    procedure TheEnumeratorNameMustBeCaseInsensitiveToLoadTheCorrectValue;
    [Test]
    procedure WhenTheEnumeratorHasTheEnumValuAttributeMustLoadTheEnumeratorWithTheValueAsExpected;
    [Test]
    procedure IfTheEnumeratorValueIsInvalidMustRaiseAnError;
    [Test]
    procedure WhenThePropertyIsAnArrayTypeMustLoadTheItemsHasExpected;
    [Test]
    procedure TheArrayItemsValuesMustBeLoadedWithTheValuesHasExpected;
    [Test]
    procedure WhenTheArrayTypeIsAnEnumeratorMustLoadTheValuesHasExpected;
    [Test]
    procedure OnlyPublishedPropertiesMustBeDeserialized;
    [Test]
    procedure WhenDeserializingAnObjectValueMustCreateTheInstanceHasExpected;
    [Test]
    procedure MustLoadAllPropertiesFromThePropertyObjectField;
    [Test]
    procedure WhenAClassHasAPropertyWithAFlatTypeMustLoadTheValueFromTheLoadedPropertyInsideTheFlatType;
    [Test]
    procedure MustSerializeTheStoredFlatPropertyOnly;
    [Test]
    procedure WhenTheFlatTypeMustBeSerializedToBeConvertedMustCallSerializeTheValueHasExpected;
    [Test]
    procedure MustSerializeOnlyTheFirstLoadedPropertyInTheFlatType;
    [Test]
    procedure WhenThePropertyTypeIsAFlatClassMustLoadThePropertyValueWithTheClass;
    [Test]
    procedure WhenDeserializeAPropertyWithATypeWithTheFlatAttributeMustLoadTheFlatPropertyByTheTypeOfTheValue;
    [Test]
    procedure WhenTheFieldValueIsAnInt64AndTheFlatClassHasAPropertyWithTheTypeInt64MustLoadThisField;
    [Test]
    procedure WhenTheFieldValueIsAnIntegerAndTheFlatClassHasAPropertyWithTheTypeFloatMustLoadThisField;
    [Test]
    procedure WhenTheFieldValueIsAFloatAndTheFlatClassHasAPropertyWithTheTypeFloatMustLoadThisField;
    [Test]
    procedure WhenDeserializeAFlatClassWithEnumeratorPropertyMustLoadTheEnumeratorWithTheValueHasExpected;
    [Test]
    procedure WhenDontFindTheEnumeratorValueForTheFlatClassPropertyCantRaiseAnyError;
    [Test]
    procedure WhenNotFindTheEnumeratorValueFromOnePropertyMustTryToLoadTheNextProperty;
    [Test]
    procedure WhenTheValueOfTheFlatPropertyIsAnArrayMustLoadTheValueHasExpected;
    [Test]
    procedure WhenTheFlatValueIsAnArrayMustLoadAllItemsHasExpected;
    [Test]
    procedure WhenDeserializingASimpleTypeCantRaiseAnyError;
    [Test]
    procedure WhenTheFieldIsOfIntegerTypeMustLoadTheValueHasExpected;
    [Test]
    procedure WhenTheIntegerValueIsInvalidMustRaiseAnError;
    [Test]
    procedure WhenTheFieldIsOfInt64TypeMustLoadTheValueHasExpected;
    [Test]
    procedure WhenTheInt64ValueIsInvalidMustRaiseAnError;
    [Test]
    procedure WhenTheFieldIsOfDoubleTypeMustLoadTheValueHasExpected;
    [Test]
    procedure WhenTheDoubleValueIsInvalidMustRaiseAnError;
    [Test]
    procedure WhenTheSerializedValueIsAnObjectMustLoadTheObjectPropertyInTheFlatClass;
    [Test]
    procedure TheFlatObjectMustLoadAllPropertiesValuesHasExpected;
    [Test]
    procedure WhenTheFlatClassMoreThanOneObjectMustLoadTheObjectsOnlyWhenFindTheFieldInTheObjectProperties;
    [Test]
    procedure WhenSerializeAClassWithDynamicPropertyMustLoadTheFieldsWithTheFieldsLoadedInTheDynamicProperty;
    [Test]
    procedure MustLoadTheFieldNamesOfTheDynamicPropertyInTheSerializedObjectHasExpected;
    [Test]
    procedure MustSerializeTheDynamicPropertyValueHasExpected;
    [Test]
    procedure WhenDeserializeAnValueAndNotFoundThePropertyMustLoadTheValueInTheDynamicProperty;
    [Test]
    procedure WhenFindThePropertyNameInTheClassMustLoadThisFieldNotTheDynamicProperty;
    [Test]
    procedure WhenExistsAPropertyAfterADynamicPropertyThisPropertyCantBeLoaded;
    [Test]
    procedure ThenExistsMoreThanOneFieldInTheObjectMustLoadAllValuesInTheDynamicProperty;
    [Test]
    procedure MustLoadTheFieldNamesInTheDynamicPropertyHasExpected;
    [Test]
    procedure MustLoadTheFieldValueInTheDynamicPropertyHasExpected;
    [Test]
    procedure MustDeserializeTheDynamicPropertyValueHasExpected;
    [Test]
    procedure WhenTheFieldValueIsNullCantRaiseAnyErrorWhenDeserializing;
    [Test]
    procedure WhenTheFieldValueIsNullInTheObjectCantLoadThePropertyValue;
    [Test]
    procedure WhenTheDynamicPropertyHasAPatterPropertyAttributeMustLoadOnlyTheFieldWithTheSamePatternInTheProperty;
    [Test]
    procedure WhenSerializeAnRecordCantRaiseAnyError;
    [Test]
    procedure WhenSerializeARecordMustLoadAllFieldsInTheSerializedValue;
    [Test]
    procedure OnlyPulicFieldCanBeSerializedInARecordType;
    [Test]
    procedure WhenDeserializeARecordCantRaiseAnyError;
    [Test]
    procedure TheFieldOfTheRecordMustBeLoadedWithTheValuesHasExpected;
    [Test]
    procedure WhenSerializeAFieldWithARecordTypeCantRaiseAnyError;
    [Test]
    procedure WhenDeserializeARecordWithAFieldWithARecordTypeCantRaiseAnyError;
    [Test]
    procedure WhenThePropertyTypeIsATValueRecordMustSerializeTheValueLoadedInThePropertyAndNoTheRecord;
    [Test]
    procedure WhenDeserializeAPropertyWithATValueTypeMustLoadTheValueAsString;
  end;

  TConverterMock = class(TInterfacedObject, IBluePrintConverter)
  protected
    function AppendProperty(const SerializedObject: TValue; const RttiDataMember: TRttiDataMember; const FieldName: String): TValue;
    function ConvertValue(const SerializedValue: TValue): String;
    function CreateArray: TValue;
    function CreateMainObject(const RttiType: TRttiType): TValue;
    function CreateObject(const RttiType: TRttiType): TValue;
    function CreateValue(const Value: TValue): TValue;
    function GetArrayItems(const SerializedValue: TValue): TArray<TValue>;
    function GetFields(const SerializedObject: TValue): TArray<TFieldInfo>;
    function GetMockObject(const SerializedObject: TValue): TMockObject;
    function GetMockValue(const Value: TValue): TMockValue;
    function GetSerializedValueType(const SerializedValue: TValue): TSerializedValueType;
    function LoadFromStream(const Stream: TStream): TValue;
    function SaveToStream(const SerializedObject: TValue): TStream;

    procedure AppendArrayItem(const SerializedArray, SerializedValue: TValue);
    procedure LoadPropertyValue(const SerializedProperty, SerializedValue: TValue);
  end;

  TConverterMockMainObject = class(TConverterMock, IBluePrintConverter)
  private
    FLoadTValue: Boolean;
    FMainObjectCalled: Boolean;
    FMainObjectSaved: Boolean;
  protected
    function CreateMainObject(const RttiType: TRttiType): TValue;
    function LoadFromStream(const Stream: TStream): TValue;
    function SaveToStream(const SerializedObject: TValue): TStream;
  public
    constructor Create(const LoadTValue: Boolean = False);

    property MainObjectCalled: Boolean read FMainObjectCalled write FMainObjectCalled;
    property MainObjectSaved: Boolean read FMainObjectSaved write FMainObjectSaved;
  end;

  TMockValue = class
  private
    function GetAsArray: TMockArray;
    function GetAsConvertedValue: TMockConvertedValue;
    function GetAsObject: TMockObject;
  public
    property AsArray: TMockArray read GetAsArray;
    property AsConvertedValue: TMockConvertedValue read GetAsConvertedValue;
    property AsObject: TMockObject read GetAsObject;
  end;

  TMockConvertedValue = class(TMockValue)
  private
    FValue: String;
  public
    constructor Create(const ConvertedValue: String);

    property Value: String read FValue;
  end;

  TMockProperty = class
  private
    FName: String;
    FValue: TMockValue;
  public
    destructor Destroy; override;

    property Name: String read FName write FName;
    property Value: TMockValue read FValue write FValue;
  end;

  TMockObject = class(TMockValue)
  private
    FProperties: TArray<TMockProperty>;
    FName: String;
  public
    destructor Destroy; override;

    function AddProperty(const Name: String): TMockProperty;

    property Name: String read FName write FName;
    property Properties: TArray<TMockProperty> read FProperties write FProperties;
  end;

  TMockMainObject = class(TMockObject)
  public
    destructor Destroy; override;
  public class var
    ObjectDestroyed: Boolean;
  end;

  TMockArray = class(TMockValue)
  private
    FItems: TArray<TMockValue>;
  public
    destructor Destroy; override;

    property Items: TArray<TMockValue> read FItems write FItems;
  end;

  TMockStream = class(TStream)
  private
    FMockObject: TMockObject;
  public
    constructor Create(const MockObject: TMockObject);

    property MockObject: TMockObject read FMockObject write FMockObject;
  end;

  TMyClass = class
  private
    FField: String;
  published
    property Field: String read FField write FField;
  end;

  TMyClassWithProperties = class
  private
    FField: String;
    FField2: String;
    FField3: String;
  published
    property Field: String read FField write FField;
    property Field2: String read FField2 write FField2;
    property Field3: String read FField3 write FField3;
  end;

  TMyClassWithFieldNameAttribute = class
  private
    FField: String;
  published
    [FieldName('AnotherField')]
    property Field: String read FField write FField;
  end;

  TMyClassWithEnumerator = class
  public type
    Enumerator = (Value1, Value2, Value3);
    [EnumValue('1, 2, 3')]
    Enumerator2 = (Value1, Value2, Value3);
  private
    FMyEnumerator: Enumerator;
    FMyEnumerator2: Enumerator2;
  published
    property MyEnumerator: Enumerator read FMyEnumerator write FMyEnumerator;
    property MyEnumerator2: Enumerator2 read FMyEnumerator2 write FMyEnumerator2;
  end;

  TMyClassWithArray = class
  private
    FMyArray: TArray<String>;
    FMyEnumeratorArray: TArray<TMyClassWithEnumerator.Enumerator>;
  published
    property MyArray: TArray<String> read FMyArray write FMyArray;
    property MyEnumeratorArray: TArray<TMyClassWithEnumerator.Enumerator> read FMyEnumeratorArray write FMyEnumeratorArray;
  end;

  TMyClassWithStoredProperty = class
  private
    FField: String;
    FField2: String;
  public
    StoredField: Boolean;
    StoredField2: Boolean;
  published
    property Field: String read FField write FField stored StoredField;
    property Field2: String read FField2 write FField2 stored StoredField2;
  end;

  TMyClassWithPublicProperty = class
  private
    FField: String;
    FField2: String;
  public
    property Field: String read FField write FField;
  published
    property Field2: String read FField2 write FField2;
  end;

  TMyClassDerived = class(TMyClassWithPublicProperty)
  private
    FField3: String;
  published
    property Field3: String read FField3 write FField3;
  end;

  TMyClassWithObjectProperty = class
  private
    FField: TMyClass;
  published
    property Field: TMyClass read FField write FField;
  end;

  TMyClassWithSimpleTypes = class
  public type
    TMyEnumerator = (Value, Value2, Value3);
  private
    FField: String;
    FField2: Integer;
    FField3: Double;
    FField4: Int64;
    FField5: TMyEnumerator;
  published
    property Field: String read FField write FField;
    property Field2: Integer read FField2 write FField2;
    property Field3: Double read FField3 write FField3;
    property Field4: Int64 read FField4 write FField4;
    property Field5: TMyEnumerator read FField5 write FField5;
  end;

  [Flat]
  TMyFlatClass = class
  private
    FFlatField: String;
    FFlatFieldStored: Boolean;
    FFlatField2: TMyClassWithProperties;
    FFlatField2Stored: Boolean;
    FFlatField3: Integer;
    FFlatField3Stored: Boolean;
    FFlatField4: TMyClassWithEnumerator.Enumerator2;
    FFlatField4Stored: Boolean;
    FFlatField5: TArray<Integer>;
    FFlatField6: TMyClassWithFieldNameAttribute;
    procedure SetFlatField(const Value: String);
    procedure SetFlatField2(const Value: TMyClassWithProperties);
    procedure SetFlatField3(const Value: Integer);
    procedure SetFlatField4(const Value: TMyClassWithEnumerator.Enumerator2);
  published
    property FlatField: String read FFlatField write SetFlatField stored FFlatFieldStored;
    property FlatField2: TMyClassWithProperties read FFlatField2 write SetFlatField2 stored FFlatField2Stored;
    property FlatField3: Integer read FFlatField3 write SetFlatField3 stored FFlatField3Stored;
    property FlatField4: TMyClassWithEnumerator.Enumerator2 read FFlatField4 write SetFlatField4 stored FFlatField4Stored;
    property FlatField5: TArray<Integer> read FFlatField5 write FFlatField5;
    property FlatField6: TMyClassWithFieldNameAttribute read FFlatField6 write FFlatField6;
  end;

  [Flat]
  TMyFlatClassWithEnumerator = class
  private
    FField: TMyClassWithEnumerator.Enumerator;
    FField2: TMyClassWithEnumerator.Enumerator2;
    FField3: String;
  published
    property Field: TMyClassWithEnumerator.Enumerator read FField write FField;
    property Field2: TMyClassWithEnumerator.Enumerator2 read FField2 write FField2;
    property Field3: String read FField3 write FField3;
  end;

  [Flat]
  TMyFlatClassWithInt64 = class
  private
    FFlatField: String;
    FFlatField2: Int64;
  published
    property FlatField: String read FFlatField write FFlatField;
    property FlatField2: Int64 read FFlatField2 write FFlatField2;
  end;

  [Flat]
  TMyFlatClassWithFloat = class
  private
    FFlatField: String;
    FFlatField2: Double;
  published
    property FlatField: String read FFlatField write FFlatField;
    property FlatField2: Double read FFlatField2 write FFlatField2;
  end;

  TMyClassWithFlatProperty = class
  private
    FField: TMyFlatClass;
    FField2: TMyFlatClassWithInt64;
    FField3: TMyFlatClassWithFloat;
    FEnumerator: TMyFlatClassWithEnumerator;
  published
    property Field: TMyFlatClass read FField write FField;
    property Field2: TMyFlatClassWithInt64 read FField2 write FField2;
    property Field3: TMyFlatClassWithFloat read FField3 write FField3;
    property Enumerator: TMyFlatClassWithEnumerator read FEnumerator write FEnumerator;
  end;

  TMyClassWithDynamicProperty = class
  private
    FField: TDynamicProperty<TMyClass>;
  published
    property Field: TDynamicProperty<TMyClass> read FField write FField;
  end;

  TMyClassWithPatternProperty = class
  private
    FField: TDynamicProperty<String>;
  published
    [PatternProperty('^Field')]
    property Field: TDynamicProperty<String> read FField write FField;
  end;

  TMyClassWithDynamicPropertyWithFields = class
  private
    FField: String;
    FField2: TDynamicProperty<TMyClass>;
    FField3: String;
  published
    property Field: String read FField write FField;
    property Field2: TDynamicProperty<TMyClass> read FField2 write FField2;
    property Field3: String read FField3 write FField3;
  end;

  TMyClassWithStoredFields = class
  private
    FField: String;
    FField2: Integer;
    FField3: TMyClass;
    FIsFieldStored: Boolean;
    FIsField2Stored: Boolean;
    FIsField3Stored: Boolean;
    procedure SetField(const Value: String);
    procedure SetField2(const Value: Integer);
    procedure SetField3(const Value: TMyClass);
  public
    property IsFieldStored: Boolean read FIsFieldStored;
    property IsField2Stored: Boolean read FIsField2Stored;
    property IsField3Stored: Boolean read FIsField3Stored;
  published
    property Field: String read FField write SetField;
    property Field2: Integer read FField2 write SetField2;
    property Field3: TMyClass read FField3 write SetField3;
  end;

  TMyClassWithTValueProperty = class
  private
    FField: TValue;
  published
    property Field: TValue read FField write FField;
  end;

  TMyRecord = record
  public
    Field: String;
    Field2: Integer;
  end;

  TMyRecordWithPrivateFields = record
  private
    Field: String;
    Field2: Integer;
  public
    // Just to remove the hint
    property F: String read Field;
    property F2: Integer read Field2;
  end;

  TMyRecordWithRecordValue = record
  public
    Field: TMyRecord;
  end;

const
  BLUE_PRINT_TEST_CONTENT = 'BluePrint/Test';

implementation

uses System.SysUtils;

type
  ENoRttiType = class(Exception)
  end;

  ENoRttiProperty = class(Exception)
  end;

  ENotConvertedValue = class(Exception)
  end;

{ TBluePrintSerializerTest }

procedure TBluePrintSerializerTest.AfterCreateTheObjectMustSerializeTheProperty;
begin
  var MyClass := TMyClass.Create;
  var Value := Serialize(MyClass);

  Assert.IsNotNil(Value);

  Assert.AreEqual(1, Length(Value.Properties));

  Assert.AreEqual('Field', Value.Properties[0].Name);

  MyClass.Free;
end;

function TBluePrintSerializerTest.CreateSerializer: IBluePrintSerializer;
begin
  Result := TBluePrintSerializer.Create;
end;

function TBluePrintSerializerTest.Deserialize<T>: T;
begin
  var Stream := TMockStream.Create(FMockObject);

  try
    Result := FSerializer.Deserialize(BLUE_PRINT_TEST_CONTENT, TypeInfo(T), Stream).AsType<T>;
  finally
    Stream.Free;
  end;
end;

procedure TBluePrintSerializerTest.IfTheConverterDontExistsMustRaiseErrorWhenDeserializeAnValue;
begin
  Assert.WillRaise(
    procedure
    begin
      FSerializer.Deserialize('invalid/content', nil, nil);
    end, EInvalidContentTypeForConverter);
end;

procedure TBluePrintSerializerTest.IfTheEnumeratorValueIsInvalidMustRaiseAnError;
begin
  FMockObject := TMockObject.Create;
  FMockObject.AddProperty('MyEnumerator2').Value := TMockConvertedValue.Create('Invalid');

  var Value: TMyClassWithEnumerator;

  Assert.WillRaise(
  procedure
  begin
    Value := Deserialize<TMyClassWithEnumerator>;
  end, EInvalidValue);

  Value.Free;
end;

procedure TBluePrintSerializerTest.IfTheMainObjectIsAnObjectTypeMustDestroyTheInstanceAfterSerialize;
begin
  var Converter := TConverterMockMainObject.Create;
  TBluePrintSerializer.Converters[BLUE_PRINT_TEST_CONTENT] := Converter;
  TMockMainObject.ObjectDestroyed := False;

  var MyClass := TMyClass.Create;

  FSerializer.Serialize(BLUE_PRINT_TEST_CONTENT, MyClass).Free;

  Assert.IsTrue(TMockMainObject.ObjectDestroyed);

  MyClass.Free;
end;

procedure TBluePrintSerializerTest.IfTheMainObjectIsntAnObjectCantDestroyTheValue;
begin
  var Converter := TConverterMockMainObject.Create(True);
  TBluePrintSerializer.Converters[BLUE_PRINT_TEST_CONTENT] := Converter;
  var MainObject := TMockMainObject.Create;
  TMockMainObject.ObjectDestroyed := False;
  var Stream := TMockStream.Create(MainObject);

  FSerializer.Deserialize(BLUE_PRINT_TEST_CONTENT, TypeInfo(TMyClass), Stream).AsObject.Free;

  Assert.IsFalse(TMockMainObject.ObjectDestroyed);

  MainObject.Free;

  Stream.Free;
end;

procedure TBluePrintSerializerTest.IfThePropertyForTheFieldDoesntExistsCantRaiseAnyError;
begin
  FMockObject := TMockObject.Create;
  FMockObject.AddProperty('ErrorField').Value := TMockConvertedValue.Create('aaa');

  var Value: TMyClassWithFieldNameAttribute;

  Assert.WillNotRaise(
    procedure
    begin
      Value := Deserialize<TMyClassWithFieldNameAttribute>;
    end);

  Value.Free;
end;

procedure TBluePrintSerializerTest.MustConvertThePropertyValueBeforeLoadTheValueInTheClassProperty;
begin
  FMockObject := TMockObject.Create;
  FMockObject.AddProperty('Field').Value := TMockConvertedValue.Create('xxx');

  var Value := Deserialize<TMyClass>;

  Assert.AreEqual('xxx', Value.Field);

  Value.Free;
end;

procedure TBluePrintSerializerTest.MustDeserializeTheDynamicPropertyValueHasExpected;
begin
  FMockObject := TMockObject.Create;
  var MockObjectValue := TMockObject.Create;
  MockObjectValue.AddProperty('Field').Value := TMockConvertedValue.Create('abc');

  FMockObject.AddProperty('AnotherField').Value := MockObjectValue;

  var Value := Deserialize<TMyClassWithDynamicPropertyWithFields>;

  Assert.AreEqual('abc', Value.Field2[0].Value.Field);

  Value.Field2[0].Value.Free;

  Value.Free;
end;

procedure TBluePrintSerializerTest.MustDestroyTheSerializedObjectIfItIsAnObject;
begin
  var Converter := TConverterMockMainObject.Create;
  TBluePrintSerializer.Converters[BLUE_PRINT_TEST_CONTENT] := Converter;
  TMockMainObject.ObjectDestroyed := False;
  var Stream := TMockStream.Create(TMockMainObject.Create);

  FSerializer.Deserialize(BLUE_PRINT_TEST_CONTENT, TypeInfo(TMyClass), Stream).AsObject.Free;

  Assert.IsTrue(TMockMainObject.ObjectDestroyed);

  Stream.Free;
end;

procedure TBluePrintSerializerTest.MustLoadAllPropertiesFromTheClassWithTheValuesHasExpected;
begin
  FMockObject := TMockObject.Create;
  FMockObject.AddProperty('Field').Value := TMockConvertedValue.Create('aaa');
  FMockObject.AddProperty('Field2').Value := TMockConvertedValue.Create('bbb');
  FMockObject.AddProperty('Field3').Value := TMockConvertedValue.Create('ccc');

  var Value := Deserialize<TMyClassWithProperties>;

  Assert.AreEqual('aaa', Value.Field);
  Assert.AreEqual('bbb', Value.Field2);
  Assert.AreEqual('ccc', Value.Field3);

  Value.Free;
end;

procedure TBluePrintSerializerTest.MustLoadAllPropertiesFromThePropertyObjectField;
begin
  FMockObject := TMockObject.Create;
  var MockObject := TMockObject.Create;
  MockObject.AddProperty('Field').Value := TMockConvertedValue.Create('abc');

  FMockObject.AddProperty('Field').Value := MockObject;

  var Value := Deserialize<TMyClassWithObjectProperty>;

  Assert.AreEqual('abc', Value.Field.Field);

  Value.Field.Free;

  Value.Free;
end;

procedure TBluePrintSerializerTest.MustLoadTheArrayItemsHasExpected;
begin
  var MyClass := TMyClassWithArray.Create;
  MyClass.MyArray := ['a', 'b', 'c'];
  var Value := Serialize(MyClass);

  var MockArray := Value.Properties[0].Value.AsArray;

  Assert.AreEqual(3, Length(MockArray.Items));

  Assert.AreEqual('a', MockArray.Items[0].AsConvertedValue.Value);
  Assert.AreEqual('b', MockArray.Items[1].AsConvertedValue.Value);
  Assert.AreEqual('c', MockArray.Items[2].AsConvertedValue.Value);

  MyClass.Free;
end;

procedure TBluePrintSerializerTest.MustLoadTheFieldNamesInTheDynamicPropertyHasExpected;
begin
  FMockObject := TMockObject.Create;

  FMockObject.AddProperty('AnotherField').Value := TMockObject.Create;

  var Value := Deserialize<TMyClassWithDynamicPropertyWithFields>;

  Assert.AreEqual('AnotherField', Value.Field2[0].Key);

  Value.Field2[0].Value.Free;

  Value.Free;
end;

procedure TBluePrintSerializerTest.MustLoadTheFieldNamesOfTheDynamicPropertyInTheSerializedObjectHasExpected;
begin
  var MyClass := TMyClassWithDynamicProperty.Create;
  MyClass.Field := [TDynamicPair<TMyClass>.Create('Field1', nil), TDynamicPair<TMyClass>.Create('Field2', nil), TDynamicPair<TMyClass>.Create('Field3', nil)];
  var Value := Serialize(MyClass);

  Assert.AreEqual('Field1', Value.Properties[0].Name);
  Assert.AreEqual('Field2', Value.Properties[1].Name);
  Assert.AreEqual('Field3', Value.Properties[2].Name);

  MyClass.Free;
end;

procedure TBluePrintSerializerTest.MustLoadTheFieldValueInTheDynamicPropertyHasExpected;
begin
  FMockObject := TMockObject.Create;

  FMockObject.AddProperty('AnotherField').Value := TMockObject.Create;

  var Value := Deserialize<TMyClassWithDynamicPropertyWithFields>;

  Assert.IsNotNil(Value.Field2[0].Value);

  Value.Field2[0].Value.Free;

  Value.Free;
end;

procedure TBluePrintSerializerTest.MustLoadThePropertyValueInTheFieldHasExpected;
begin
  var MyClass := TMyClass.Create;
  MyClass.Field := 'MyValue';
  var Value := Serialize(MyClass);

  Assert.AreEqual('MyValue', Value.Properties[0].Value.AsConvertedValue.Value);

  MyClass.Free;
end;

procedure TBluePrintSerializerTest.MustLoadThePropertyWithTheValueHasExpected;
begin
  FMockObject := TMockObject.Create;
  FMockObject.AddProperty('Field').Value := TMockConvertedValue.Create('abc');

  var Value := Deserialize<TMyClass>;

  Assert.AreEqual('abc', Value.Field);

  Value.Free;
end;

procedure TBluePrintSerializerTest.MustRespectTheDeclarationOrderOfThePropertiesInTheGeneratedObject;
begin
  var MyClass := TMyClassDerived.Create;
  var Value := Serialize(MyClass);

  Assert.AreEqual('Field2', Value.Properties[0].Name);
  Assert.AreEqual('Field3', Value.Properties[1].Name);

  MyClass.Free;
end;

procedure TBluePrintSerializerTest.MustSerializeAllPropertiesFromTheObject;
begin
  var MyClass := TMyClassWithProperties.Create;
  var Value := Serialize(MyClass);

  Assert.AreEqual(3, Length(Value.Properties));

  Assert.AreEqual('Field', Value.Properties[0].Name);
  Assert.AreEqual('Field2', Value.Properties[1].Name);
  Assert.AreEqual('Field3', Value.Properties[2].Name);

  MyClass.Free;
end;

procedure TBluePrintSerializerTest.MustSerializeOnlyTheFirstLoadedPropertyInTheFlatType;
begin
  var MyClass := TMyClassWithFlatProperty.Create;
  MyClass.Field := TMyFlatClass.Create;
  MyClass.Field.FlatField := 'abc';
  MyClass.Field.FlatField4 := TMyClassWithEnumerator.Enumerator2.Value3;

  var Value := Serialize(MyClass);

  Assert.AreEqual(TMockConvertedValue, Value.Properties[0].Value.ClassType);

  Assert.AreEqual('abc', Value.Properties[0].Value.AsConvertedValue.Value);

  MyClass.Field.Free;

  MyClass.Free;
end;

procedure TBluePrintSerializerTest.MustSerializeOnlyTheStoredProperties;
begin
  var MyClass := TMyClassWithStoredProperty.Create;
  MyClass.Field := 'Value';
  MyClass.Field2 := 'Value2';
  MyClass.StoredField2 := True;
  var Value := Serialize(MyClass);

  Assert.AreEqual('Field2', Value.Properties[0].Name);

  Assert.AreEqual('Value2', Value.Properties[0].Value.AsConvertedValue.Value);

  MyClass.Free;
end;

procedure TBluePrintSerializerTest.MustSerializeTheDynamicPropertyValueHasExpected;
begin
  var MyDynamicValue := TMyClass.Create;
  var MyClass := TMyClassWithDynamicProperty.Create;
  MyClass.Field := [TDynamicPair<TMyClass>.Create('Field1', MyDynamicValue)];
  var Value := Serialize(MyClass);

  Assert.IsNotNil(Value.Properties[0].Value);

  Assert.AreEqual(TMockObject, Value.Properties[0].Value.ClassType);

  MyDynamicValue.Free;

  MyClass.Free;
end;

procedure TBluePrintSerializerTest.MustSerializeTheStoredFlatPropertyOnly;
begin
  var MyClass := TMyClassWithFlatProperty.Create;
  MyClass.Field := TMyFlatClass.Create;
  MyClass.Field.FlatField3 := 1234;

  var Value := Serialize(MyClass);

  Assert.AreEqual(TMockConvertedValue, Value.Properties[0].Value.ClassType);

  Assert.AreEqual('1234', Value.Properties[0].Value.AsConvertedValue.Value);

  MyClass.Field.Free;

  MyClass.Free;
end;

procedure TBluePrintSerializerTest.OnlyPublishedPropertiesCanBeSerialized;
begin
  var MyClass := TMyClassWithPublicProperty.Create;
  var Value := Serialize(MyClass);

  Assert.AreEqual('Field2', Value.Properties[0].Name);

  MyClass.Free;
end;

procedure TBluePrintSerializerTest.OnlyPublishedPropertiesMustBeDeserialized;
begin
  FMockObject := TMockObject.Create;
  FMockObject.AddProperty('Field').Value := TMockConvertedValue.Create('aaa');
  FMockObject.AddProperty('Field2').Value := TMockConvertedValue.Create('bbb');

  var Value := Deserialize<TMyClassWithPublicProperty>;

  Assert.AreEqual(EmptyStr, Value.Field);
  Assert.AreEqual('bbb', Value.Field2);

  Value.Free;
end;

procedure TBluePrintSerializerTest.OnlyPulicFieldCanBeSerializedInARecordType;
begin
  var MyRecord: TMyRecordWithPrivateFields;

  var Value := Serialize(TValue.From(MyRecord));

  Assert.AreEqual(0, Length(Value.Properties));
end;

function TBluePrintSerializerTest.Serialize(const Value: TValue): TMockObject;
begin
  var Stream := FSerializer.Serialize(BLUE_PRINT_TEST_CONTENT, Value);

  FMockObject := TMockStream(Stream).MockObject;
  Result := FMockObject;

  Stream.Free;
end;

procedure TBluePrintSerializerTest.Setup;
begin
  FMockObject := nil;
  FSerializer := TBluePrintSerializer.Create;
  TBluePrintSerializer.Converters[BLUE_PRINT_TEST_CONTENT] := TConverterMock.Create;
end;

procedure TBluePrintSerializerTest.TearDown;
begin
  FSerializer := nil;

  FMockObject.Free;
end;

procedure TBluePrintSerializerTest.TheArrayItemsValuesMustBeLoadedWithTheValuesHasExpected;
begin
  var ArrayValue := TMockArray.Create;
  ArrayValue.Items := [TMockConvertedValue.Create('a'), TMockConvertedValue.Create('b'), TMockConvertedValue.Create('c')];
  FMockObject := TMockObject.Create;
  FMockObject.AddProperty('MyArray').Value := ArrayValue;

  var Value := Deserialize<TMyClassWithArray>;

  Assert.AreEqual('a', Value.MyArray[0]);
  Assert.AreEqual('b', Value.MyArray[1]);
  Assert.AreEqual('c', Value.MyArray[2]);

  Value.Free;
end;

procedure TBluePrintSerializerTest.TheEnumeratorNameMustBeCaseInsensitiveToLoadTheCorrectValue;
begin
  FMockObject := TMockObject.Create;
  FMockObject.AddProperty('MyEnumerator').Value := TMockConvertedValue.Create('valuE3');

  var Value := Deserialize<TMyClassWithEnumerator>;

  Assert.AreEqual(TMyClassWithEnumerator.Enumerator.Value3, Value.MyEnumerator);

  Value.Free;
end;

procedure TBluePrintSerializerTest.TheFieldOfTheRecordMustBeLoadedWithTheValuesHasExpected;
begin
  FMockObject := TMockObject.Create;
  FMockObject.AddProperty('Field').Value := TMockConvertedValue.Create('aaa');
  FMockObject.AddProperty('Field2').Value := TMockConvertedValue.Create('123');

  var Value := Deserialize<TMyRecord>;

  Assert.AreEqual('aaa', Value.Field);
  Assert.AreEqual(123, Value.Field2);
end;

procedure TBluePrintSerializerTest.TheFlatObjectMustLoadAllPropertiesValuesHasExpected;
begin
  FMockObject := TMockObject.Create;
  var MockObject := TMockObject.Create;

  MockObject.AddProperty('Field').Value := TMockConvertedValue.Create('aaa');
  MockObject.AddProperty('Field2').Value := TMockConvertedValue.Create('bbb');
  MockObject.AddProperty('Field3').Value := TMockConvertedValue.Create('ccc');

  FMockObject.AddProperty('Field').Value := MockObject;

  var Value := Deserialize<TMyClassWithFlatProperty>;

  Assert.AreEqual('aaa', Value.Field.FlatField2.Field);
  Assert.AreEqual('bbb', Value.Field.FlatField2.Field2);
  Assert.AreEqual('ccc', Value.Field.FlatField2.Field3);

  Value.Field.FlatField2.Free;

  Value.Field.Free;

  Value.Free;
end;

procedure TBluePrintSerializerTest.TheMainObjectMustBeSavedInTheStreamHasExpected;
begin
  var Converter := TConverterMockMainObject.Create;
  TBluePrintSerializer.Converters[BLUE_PRINT_TEST_CONTENT] := Converter;

  var MyClass := TMyClass.Create;

  FSerializer.Serialize(BLUE_PRINT_TEST_CONTENT, MyClass).Free;

  Assert.IsTrue(Converter.MainObjectSaved);

  MyClass.Free;
end;

procedure TBluePrintSerializerTest.ThenExistsMoreThanOneFieldInTheObjectMustLoadAllValuesInTheDynamicProperty;
begin
  FMockObject := TMockObject.Create;

  FMockObject.AddProperty('AnotherField').Value := TMockObject.Create;
  FMockObject.AddProperty('AnotherField').Value := TMockObject.Create;
  FMockObject.AddProperty('AnotherField').Value := TMockObject.Create;

  var Value := Deserialize<TMyClassWithDynamicPropertyWithFields>;

  Assert.AreEqual(3, Length(Value.Field2));

  Value.Field2[0].Value.Free;

  Value.Field2[1].Value.Free;

  Value.Field2[2].Value.Free;

  Value.Free;
end;

procedure TBluePrintSerializerTest.WhenAClassHasAPropertyWithAFlatTypeMustLoadTheValueFromTheLoadedPropertyInsideTheFlatType;
begin
  var MyClass := TMyClassWithFlatProperty.Create;
  MyClass.Field := TMyFlatClass.Create;
  MyClass.Field.FlatField := 'abc';

  var Value := Serialize(MyClass);

  Assert.AreEqual(TMockConvertedValue, Value.Properties[0].Value.ClassType);

  Assert.AreEqual('abc', Value.Properties[0].Value.AsConvertedValue.Value);

  MyClass.Field.Free;

  MyClass.Free;
end;

procedure TBluePrintSerializerTest.WhenCallTheCreateMainObjectMustLoadTheRttiInfoHasExpected;
begin
  var Converter := TConverterMockMainObject.Create;
  TBluePrintSerializer.Converters[BLUE_PRINT_TEST_CONTENT] := Converter;

  var MyClass := TMyClass.Create;

  Assert.WillNotRaise(
    procedure
    begin
      FSerializer.Serialize(BLUE_PRINT_TEST_CONTENT, MyClass).Free;
    end);

  MyClass.Free;
end;

procedure TBluePrintSerializerTest.WhenCreateTheObjectOfTheConverterMustPassTheRttiTypeInTheParameter;
begin
  var MyClass := TMyClass.Create;

  Assert.WillNotRaise(
    procedure
    begin
      Serialize(MyClass);
    end);

  MyClass.Free;
end;

procedure TBluePrintSerializerTest.WhenDeserializeAFlatClassWithEnumeratorPropertyMustLoadTheEnumeratorWithTheValueHasExpected;
begin
  FMockObject := TMockObject.Create;

  FMockObject.AddProperty('Enumerator').Value := TMockConvertedValue.Create('Value3');

  var Value := Deserialize<TMyClassWithFlatProperty>;

  Assert.IsNotNil(Value.Enumerator);

  Assert.AreEqual(TMyClassWithEnumerator.Enumerator.Value3, Value.Enumerator.Field);

  Value.Enumerator.Free;

  Value.Free;
end;

procedure TBluePrintSerializerTest.WhenDeserializeAnClassMustCreateTheObjectHasExpected;
begin
  FMockObject := TMockObject.Create;

  var Value := Deserialize<TMyClass>;

  Assert.IsNotNil(Value);

  Value.Free;
end;

procedure TBluePrintSerializerTest.WhenDeserializeAnValueAndNotFoundThePropertyMustLoadTheValueInTheDynamicProperty;
begin
  FMockObject := TMockObject.Create;

  FMockObject.AddProperty('AnotherName').Value := TMockObject.Create;

  var Value := Deserialize<TMyClassWithDynamicPropertyWithFields>;

  Assert.AreEqual(1, Length(Value.Field2));

  Value.Field2[0].Value.Free;

  Value.Free;
end;

procedure TBluePrintSerializerTest.WhenDeserializeAPropertyWithATValueTypeMustLoadTheValueAsString;
begin
  FMockObject := TMockObject.Create;
  FMockObject.AddProperty('Field').Value := TMockConvertedValue.Create('123456');

  var Value := Deserialize<TMyClassWithTValueProperty>;

  Assert.AreEqual('123456', Value.Field.AsString);
end;

procedure TBluePrintSerializerTest.WhenDeserializeAPropertyWithATypeWithTheFlatAttributeMustLoadTheFlatPropertyByTheTypeOfTheValue;
begin
  FMockObject := TMockObject.Create;

  FMockObject.AddProperty('Field').Value := TMockConvertedValue.Create('1234');

  var Value := Deserialize<TMyClassWithFlatProperty>;

  Assert.IsNotNil(Value.Field);

  Assert.AreEqual(1234, Value.Field.FlatField3);

  Value.Field.Free;

  Value.Free;
end;

procedure TBluePrintSerializerTest.WhenDeserializeARecordCantRaiseAnyError;
begin
  FMockObject := TMockObject.Create;
  FMockObject.AddProperty('Field').Value := TMockConvertedValue.Create('aaa');
  FMockObject.AddProperty('Field2').Value := TMockConvertedValue.Create('123');

  Assert.WillNotRaise(
    procedure
    begin
      Deserialize<TMyRecord>;
    end);
end;

procedure TBluePrintSerializerTest.WhenDeserializeARecordWithAFieldWithARecordTypeCantRaiseAnyError;
begin
  FMockObject := TMockObject.Create;
  var MockObject := TMockObject.Create;
  MockObject.AddProperty('Field').Value := TMockConvertedValue.Create('aaa');
  MockObject.AddProperty('Field2').Value := TMockConvertedValue.Create('123');

  FMockObject.AddProperty('Field').Value := MockObject;

  Assert.WillNotRaise(
    procedure
    begin
      Deserialize<TMyRecordWithRecordValue>;
    end);
end;

procedure TBluePrintSerializerTest.WhenDeserializingAnObjectValueMustCreateTheInstanceHasExpected;
begin
  FMockObject := TMockObject.Create;
  FMockObject.AddProperty('Field').Value := TMockObject.Create;

  var Value := Deserialize<TMyClassWithObjectProperty>;

  Assert.IsNotNil(Value.Field);

  Value.Field.Free;

  Value.Free;
end;

procedure TBluePrintSerializerTest.WhenDeserializingASimpleTypeCantRaiseAnyError;
begin
  FMockObject := TMockObject.Create;
  FMockObject.AddProperty('Field2').Value := TMockConvertedValue.Create('123');

  var Value: TObject;

  Assert.WillNotRaise(
    procedure
    begin
      Value := Deserialize<TMyClassWithSimpleTypes>;
    end);

  Value.Free;
end;

procedure TBluePrintSerializerTest.WhenDontFindTheEnumeratorValueForTheFlatClassPropertyCantRaiseAnyError;
begin
  FMockObject := TMockObject.Create;
  var Value: TMyClassWithFlatProperty;

  FMockObject.AddProperty('Enumerator').Value := TMockConvertedValue.Create('InvalidValue');

  Assert.WillNotRaise(
    procedure
    begin
      Value := Deserialize<TMyClassWithFlatProperty>;
    end);

  Value.Enumerator.Free;

  Value.Free;
end;

procedure TBluePrintSerializerTest.WhenExistsAPropertyAfterADynamicPropertyThisPropertyCantBeLoaded;
begin
  FMockObject := TMockObject.Create;

  FMockObject.AddProperty('Field3');
  FMockObject.AddProperty('Field3');
  FMockObject.AddProperty('Field3');

  var Value := Deserialize<TMyClassWithDynamicPropertyWithFields>;

  Assert.AreEqual(EmptyStr, Value.Field3);

  Value.Free;
end;

procedure TBluePrintSerializerTest.WhenFindThePropertyNameInTheClassMustLoadThisFieldNotTheDynamicProperty;
begin
  FMockObject := TMockObject.Create;

  FMockObject.AddProperty('Field').Value := TMockConvertedValue.Create('abc');

  var Value := Deserialize<TMyClassWithDynamicPropertyWithFields>;

  Assert.AreEqual(0, Length(Value.Field2));
  Assert.AreEqual('abc', Value.Field);

  Value.Free;
end;

procedure TBluePrintSerializerTest.WhenNotFindTheEnumeratorValueFromOnePropertyMustTryToLoadTheNextProperty;
begin
  FMockObject := TMockObject.Create;

  FMockObject.AddProperty('Enumerator').Value := TMockConvertedValue.Create('3');

  var Value := Deserialize<TMyClassWithFlatProperty>;

  Assert.IsNotNil(Value.Enumerator);

  Assert.AreEqual(TMyClassWithEnumerator.Enumerator.Value1, Value.Enumerator.Field);
  Assert.AreEqual(TMyClassWithEnumerator.Enumerator2.Value3, Value.Enumerator.Field2);

  Value.Enumerator.Free;

  Value.Free;
end;

procedure TBluePrintSerializerTest.WhenSerializeAClassWithDynamicPropertyMustLoadTheFieldsWithTheFieldsLoadedInTheDynamicProperty;
begin
  var MyClass := TMyClassWithDynamicProperty.Create;
  MyClass.Field := [TDynamicPair<TMyClass>.Create('Field1', nil), TDynamicPair<TMyClass>.Create('Field2', nil), TDynamicPair<TMyClass>.Create('Field2', nil)];
  var Value := Serialize(MyClass);

  Assert.AreEqual(3, Length(Value.Properties));

  MyClass.Free;
end;

procedure TBluePrintSerializerTest.WhenSerializeAFieldWithARecordTypeCantRaiseAnyError;
begin
  var MyRecord: TMyRecordWithRecordValue;

  Assert.WillNotRaise(
    procedure
    begin
      Serialize(TValue.From(MyRecord));
    end);
end;

procedure TBluePrintSerializerTest.WhenSerializeAnObjectMustCreateTheObjectFirst;
begin
  var MyClass := TMyClass.Create;
  var Value := Serialize(MyClass);

  Assert.IsNotNil(Value);

  Assert.AreEqual('TMyClass', Value.Name);

  MyClass.Free;
end;

procedure TBluePrintSerializerTest.WhenSerializeAnRecordCantRaiseAnyError;
begin
  var MyRecord: TMyRecord;

  Assert.WillNotRaise(
    procedure
    begin
      Serialize(TValue.From(MyRecord));
    end);
end;

procedure TBluePrintSerializerTest.WhenSerializeARecordMustLoadAllFieldsInTheSerializedValue;
begin
  var MyRecord: TMyRecord;

  var Value := Serialize(TValue.From(MyRecord));

  Assert.AreEqual(2, Length(Value.Properties));
end;

procedure TBluePrintSerializerTest.WhenSerializeMustPassTheRttiPropertyInformationHasExpected;
begin
  var MyClass := TMyClass.Create;

  Assert.WillNotRaise(
    procedure
    begin
      Serialize(MyClass);
    end);

  MyClass.Free;
end;

procedure TBluePrintSerializerTest.WhenStartToSerializeAnObjectMustCallTheCreateMainObjectInTheInterfaceHasExpected;
begin
  var Converter := TConverterMockMainObject.Create;
  TBluePrintSerializer.Converters[BLUE_PRINT_TEST_CONTENT] := Converter;

  var MyClass := TMyClass.Create;

  FSerializer.Serialize(BLUE_PRINT_TEST_CONTENT, MyClass).Free;

  Assert.IsTrue(Converter.MainObjectCalled);

  MyClass.Free;
end;

procedure TBluePrintSerializerTest.WhenTheArrayTypeIsAnEnumeratorMustLoadTheValuesHasExpected;
begin
  var ArrayValue := TMockArray.Create;
  ArrayValue.Items := [TMockConvertedValue.Create('Value2'), TMockConvertedValue.Create('Value2'), TMockConvertedValue.Create('Value2')];
  FMockObject := TMockObject.Create;
  FMockObject.AddProperty('MyEnumeratorArray').Value := ArrayValue;

  var Value := Deserialize<TMyClassWithArray>;

  Assert.AreEqual(TMyClassWithEnumerator.Enumerator.Value2, Value.MyEnumeratorArray[0]);
  Assert.AreEqual(TMyClassWithEnumerator.Enumerator.Value2, Value.MyEnumeratorArray[1]);
  Assert.AreEqual(TMyClassWithEnumerator.Enumerator.Value2, Value.MyEnumeratorArray[2]);

  Value.Free;
end;

procedure TBluePrintSerializerTest.WhenTheDoubleValueIsInvalidMustRaiseAnError;
begin
  FMockObject := TMockObject.Create;
  FMockObject.AddProperty('Field3').Value := TMockConvertedValue.Create('abc');

  Assert.WillRaise(
    procedure
    begin
      Deserialize<TMyClassWithSimpleTypes>;
    end, EInvalidValue);
end;

procedure TBluePrintSerializerTest.WhenTheDynamicPropertyHasAPatterPropertyAttributeMustLoadOnlyTheFieldWithTheSamePatternInTheProperty;
begin
  FMockObject := TMockObject.Create;

  FMockObject.AddProperty('AnotherField').Value := TMockConvertedValue.Create('aaa');
  FMockObject.AddProperty('Field').Value := TMockConvertedValue.Create('bbb');
  FMockObject.AddProperty('AnotherField').Value := TMockConvertedValue.Create('ccc');

  var Value := Deserialize<TMyClassWithPatternProperty>;

  Assert.AreEqual(1, Length(Value.Field));

  Value.Free;
end;

procedure TBluePrintSerializerTest.WhenTheEnumeratorHasTheEnumValuAttributeMustLoadTheEnumeratorWithTheValueAsExpected;
begin
  FMockObject := TMockObject.Create;
  FMockObject.AddProperty('MyEnumerator2').Value := TMockConvertedValue.Create('2');

  var Value := Deserialize<TMyClassWithEnumerator>;

  Assert.AreEqual(TMyClassWithEnumerator.Enumerator2.Value2, Value.MyEnumerator2);

  Value.Free;
end;

procedure TBluePrintSerializerTest.WhenTheEnumeratorHasTheEnumValueAttributeMustLoadTheValueInTheAttribute;
begin
  var MyClass := TMyClassWithEnumerator.Create;
  MyClass.MyEnumerator2 := TMyClassWithEnumerator.Enumerator2.Value3;
  var Value := Serialize(MyClass);

  Assert.AreEqual('3', Value.Properties[1].Value.AsConvertedValue.Value);

  MyClass.Free;
end;

procedure TBluePrintSerializerTest.WhenTheFieldIsOfDoubleTypeMustLoadTheValueHasExpected;
begin
  FMockObject := TMockObject.Create;
  FMockObject.AddProperty('Field3').Value := TMockConvertedValue.Create('123.456');

  var Value := Deserialize<TMyClassWithSimpleTypes>;

  Assert.AreEqual(123.456, Value.Field3);

  Value.Free;
end;

procedure TBluePrintSerializerTest.WhenTheFieldIsOfInt64TypeMustLoadTheValueHasExpected;
begin
  FMockObject := TMockObject.Create;
  FMockObject.AddProperty('Field4').Value := TMockConvertedValue.Create('123456789012345');

  var Value := Deserialize<TMyClassWithSimpleTypes>;

  Assert.AreEqual(123456789012345, Value.Field4);

  Value.Free;
end;

procedure TBluePrintSerializerTest.WhenTheFieldIsOfIntegerTypeMustLoadTheValueHasExpected;
begin
  FMockObject := TMockObject.Create;
  FMockObject.AddProperty('Field2').Value := TMockConvertedValue.Create('123');

  var Value := Deserialize<TMyClassWithSimpleTypes>;

  Assert.AreEqual(123, Value.Field2);

  Value.Free;
end;

procedure TBluePrintSerializerTest.WhenTheFieldValueIsAFloatAndTheFlatClassHasAPropertyWithTheTypeFloatMustLoadThisField;
begin
  FMockObject := TMockObject.Create;

  FMockObject.AddProperty('Field3').Value := TMockConvertedValue.Create('1234.456');

  var Value := Deserialize<TMyClassWithFlatProperty>;

  Assert.IsNotNil(Value.Field3);

  Assert.AreEqual(1234.456, Value.Field3.FlatField2);

  Value.Field3.Free;

  Value.Free;
end;

procedure TBluePrintSerializerTest.WhenTheFieldValueIsAnInt64AndTheFlatClassHasAPropertyWithTheTypeInt64MustLoadThisField;
begin
  FMockObject := TMockObject.Create;

  FMockObject.AddProperty('Field2').Value := TMockConvertedValue.Create('1234');

  var Value := Deserialize<TMyClassWithFlatProperty>;

  Assert.IsNotNil(Value.Field2);

  Assert.AreEqual(1234, Value.Field2.FlatField2);

  Value.Field2.Free;

  Value.Free;
end;

procedure TBluePrintSerializerTest.WhenTheFieldValueIsAnIntegerAndTheFlatClassHasAPropertyWithTheTypeFloatMustLoadThisField;
begin
  FMockObject := TMockObject.Create;

  FMockObject.AddProperty('Field3').Value := TMockConvertedValue.Create('1234');

  var Value := Deserialize<TMyClassWithFlatProperty>;

  Assert.IsNotNil(Value.Field3);

  Assert.AreEqual(1234, Value.Field3.FlatField2);

  Value.Field3.Free;

  Value.Free;
end;

procedure TBluePrintSerializerTest.WhenTheFieldValueIsNullCantRaiseAnyErrorWhenDeserializing;
begin
  FMockObject := TMockObject.Create;

  FMockObject.AddProperty('Field');
  FMockObject.AddProperty('Field2');
  FMockObject.AddProperty('Field3');

  var Value: TObject;

  Assert.WillNotRaise(
    procedure
    begin
      Value := Deserialize<TMyClassWithStoredFields>;
    end);

  Value.Free;
end;

procedure TBluePrintSerializerTest.WhenTheFieldValueIsNullInTheObjectCantLoadThePropertyValue;
begin
  FMockObject := TMockObject.Create;

  FMockObject.AddProperty('Field');
  FMockObject.AddProperty('Field2');
  FMockObject.AddProperty('Field3');

  var Value := Deserialize<TMyClassWithStoredFields>;

  Assert.IsFalse(Value.IsFieldStored);
  Assert.IsFalse(Value.IsField2Stored);
  Assert.IsFalse(Value.IsField3Stored);

  Value.Free;
end;

procedure TBluePrintSerializerTest.WhenTheFlatClassMoreThanOneObjectMustLoadTheObjectsOnlyWhenFindTheFieldInTheObjectProperties;
begin
  FMockObject := TMockObject.Create;
  var MockObject := TMockObject.Create;

  MockObject.AddProperty('AnotherField').Value := TMockConvertedValue.Create('aaa');

  FMockObject.AddProperty('Field').Value := MockObject;

  var Value := Deserialize<TMyClassWithFlatProperty>;

  Assert.IsNil(Value.Field.FlatField2);

  Assert.IsNotNil(Value.Field.FlatField6);

  Assert.AreEqual('aaa', Value.Field.FlatField6.Field);

  Value.Field.FlatField6.Free;

  Value.Field.Free;

  Value.Free;
end;

procedure TBluePrintSerializerTest.WhenTheFlatTypeMustBeSerializedToBeConvertedMustCallSerializeTheValueHasExpected;
begin
  var MyClass := TMyClassWithFlatProperty.Create;
  MyClass.Field := TMyFlatClass.Create;
  MyClass.Field.FlatField4 := TMyClassWithEnumerator.Enumerator2.Value3;

  var Value := Serialize(MyClass);

  Assert.AreEqual(TMockConvertedValue, Value.Properties[0].Value.ClassType);

  Assert.AreEqual('3', Value.Properties[0].Value.AsConvertedValue.Value);

  MyClass.Field.Free;

  MyClass.Free;
end;

procedure TBluePrintSerializerTest.WhenTheFlatValueIsAnArrayMustLoadAllItemsHasExpected;
begin
  FMockObject := TMockObject.Create;
  var MyArray := TMockArray.Create;
  MyArray.Items := [TMockConvertedValue.Create('1'), TMockConvertedValue.Create('2'), TMockConvertedValue.Create('3')];

  FMockObject.AddProperty('Field').Value := MyArray;

  var Value := Deserialize<TMyClassWithFlatProperty>;

  Assert.AreEqual(3, Length(Value.Field.FlatField5));

  Assert.AreEqual(1, Value.Field.FlatField5[0]);

  Assert.AreEqual(2, Value.Field.FlatField5[1]);

  Assert.AreEqual(3, Value.Field.FlatField5[2]);

  Value.Field.Free;

  Value.Free;
end;

procedure TBluePrintSerializerTest.WhenTheInt64ValueIsInvalidMustRaiseAnError;
begin
  FMockObject := TMockObject.Create;
  FMockObject.AddProperty('Field4').Value := TMockConvertedValue.Create('abc');

  Assert.WillRaise(
    procedure
    begin
      Deserialize<TMyClassWithSimpleTypes>;
    end, EInvalidValue);
end;

procedure TBluePrintSerializerTest.WhenTheIntegerValueIsInvalidMustRaiseAnError;
begin
  FMockObject := TMockObject.Create;
  FMockObject.AddProperty('Field2').Value := TMockConvertedValue.Create('abc');

  Assert.WillRaise(
    procedure
    begin
      Deserialize<TMyClassWithSimpleTypes>;
    end, EInvalidValue);
end;

procedure TBluePrintSerializerTest.WhenTheMainObjectIsntAnObjectCantTryToDetroyTheObject;
begin
  var Converter := TConverterMockMainObject.Create(True);
  TBluePrintSerializer.Converters[BLUE_PRINT_TEST_CONTENT] := Converter;
  TMockMainObject.ObjectDestroyed := False;

  var MyClass := TMyClass.Create;

  Serialize(MyClass);

  Assert.IsFalse(TMockMainObject.ObjectDestroyed);

  MyClass.Free;
end;

procedure TBluePrintSerializerTest.WhenTheObjectPropertyIsntLoadedCantRaiseAnyError;
begin
  var MyClass := TMyClassWithObjectProperty.Create;
  var Value: TMockObject;

  Assert.WillNotRaise(
    procedure
    begin
       Value := Serialize(MyClass);
    end);

  MyClass.Free;
end;

procedure TBluePrintSerializerTest.WhenThePropertyHasAnEnumeratorTypeMustLoadTheEnumeratorValueNameInThePropertyValue;
begin
  var MyClass := TMyClassWithEnumerator.Create;
  MyClass.MyEnumerator := TMyClassWithEnumerator.Enumerator.Value3;
  var Value := Serialize(MyClass);

  Assert.AreEqual('Value3', Value.Properties[0].Value.AsConvertedValue.Value);

  MyClass.Free;
end;

procedure TBluePrintSerializerTest.WhenThePropertyHasTheFieldNameAttributeMustFindThePropertyByThisAttributeAndLoadTheValueHasExpected;
begin
  FMockObject := TMockObject.Create;
  FMockObject.AddProperty('AnotherField').Value := TMockConvertedValue.Create('aaa');

  var Value := Deserialize<TMyClassWithFieldNameAttribute>;

  Assert.AreEqual('aaa', Value.Field);

  Value.Free;
end;

procedure TBluePrintSerializerTest.WhenThePropertyIsAnArrayTypeMustCreateTheArray;
begin
  var MyClass := TMyClassWithArray.Create;
  var Value := Serialize(MyClass);

  Assert.AreEqual(TMockArray, Value.Properties[0].Value.ClassType);

  MyClass.Free;
end;

procedure TBluePrintSerializerTest.WhenThePropertyIsAnArrayTypeMustLoadTheItemsHasExpected;
begin
  var ArrayValue := TMockArray.Create;
  ArrayValue.Items := [TMockConvertedValue.Create('a'), TMockConvertedValue.Create('b'), TMockConvertedValue.Create('c')];
  FMockObject := TMockObject.Create;
  FMockObject.AddProperty('MyArray').Value := ArrayValue;

  var Value := Deserialize<TMyClassWithArray>;

  Assert.AreEqual(3, Length(Value.MyArray));

  Value.Free;
end;

procedure TBluePrintSerializerTest.WhenThePropertyIsAnObjectMustCreateTheObjectHasExpected;
begin
  var MyClass := TMyClassWithObjectProperty.Create;
  MyClass.Field := TMyClass.Create;
  var Value := Serialize(MyClass);

  Assert.IsNotNil(Value.Properties[0].Value);

  Assert.AreEqual(TMockObject, Value.Properties[0].Value.ClassType);

  Assert.AreEqual('TMyClass', Value.Properties[0].Value.AsObject.Name);

  MyClass.Field.Free;

  MyClass.Free;
end;

procedure TBluePrintSerializerTest.WhenThePropertyIsAnObjectMustLoadThePropertiesFromTheAnotherClass;
begin
  var MyClass := TMyClassWithObjectProperty.Create;
  MyClass.Field := TMyClass.Create;
  MyClass.Field.Field := 'abc';
  var Value := Serialize(MyClass);

  Assert.IsNotNil(Value.Properties[0].Value);

  Assert.AreEqual(1, Length(Value.Properties[0].Value.AsObject.Properties));
  Assert.AreEqual('Field', Value.Properties[0].Value.AsObject.Properties[0].Name);
  Assert.AreEqual('abc', Value.Properties[0].Value.AsObject.Properties[0].Value.AsConvertedValue.Value);

  MyClass.Field.Free;

  MyClass.Free;
end;

procedure TBluePrintSerializerTest.WhenThePropertyTypeIsAFlatClassMustLoadThePropertyValueWithTheClass;
begin
  FMockObject := TMockObject.Create;

  FMockObject.AddProperty('Field').Value := TMockConvertedValue.Create('1234');

  var Value := Deserialize<TMyClassWithFlatProperty>;

  Assert.IsNotNil(Value.Field);

  Value.Field.Free;

  Value.Free;
end;

procedure TBluePrintSerializerTest.WhenThePropertyTypeIsAnEnumeratorMustLoadTheValueHasExpected;
begin
  FMockObject := TMockObject.Create;
  FMockObject.AddProperty('MyEnumerator').Value := TMockConvertedValue.Create('Value2');

  var Value := Deserialize<TMyClassWithEnumerator>;

  Assert.AreEqual(TMyClassWithEnumerator.Enumerator.Value2, Value.MyEnumerator);

  Value.Free;
end;

procedure TBluePrintSerializerTest.WhenThePropertyTypeIsATValueRecordMustSerializeTheValueLoadedInThePropertyAndNoTheRecord;
begin
  var MyClass := TMyClassWithTValueProperty.Create;
  MyClass.Field := 'abc';

  var Value := Serialize(MyClass);

  Assert.AreEqual(TMockConvertedValue, Value.Properties[0].Value.ClassType);
  Assert.AreEqual('abc', Value.Properties[0].Value.AsConvertedValue.Value);

  MyClass.Free;
end;

procedure TBluePrintSerializerTest.WhenThePropertyValueIsntSerializedMustCallTheConvertValueFromTheConverterHasExpected;
begin
  var MyClass := TMyClassWithSimpleTypes.Create;
  MyClass.Field := 'abc';
  MyClass.Field2 := 123;
  MyClass.Field3 := 123.456;
  MyClass.Field4 := 789;
  MyClass.Field5 := TMyClassWithSimpleTypes.TMyEnumerator.Value2;
  var Value: TMockObject;

  Assert.WillNotRaise(
    procedure
    begin
      Value := Serialize(MyClass);
    end);

  Assert.AreEqual('abc', Value.Properties[0].Value.AsConvertedValue.Value);
  Assert.AreEqual('123', Value.Properties[1].Value.AsConvertedValue.Value);
  Assert.AreEqual(FloatToStr(123.456), Value.Properties[2].Value.AsConvertedValue.Value);
  Assert.AreEqual('789', Value.Properties[3].Value.AsConvertedValue.Value);
  Assert.AreEqual('Value2', Value.Properties[4].Value.AsConvertedValue.Value);

  MyClass.Free;
end;

procedure TBluePrintSerializerTest.WhenThePropetyHasFieldNameAttributeMustLoadTheFieldNameWithTheValueOfTheAttribute;
begin
  var MyClass := TMyClassWithFieldNameAttribute.Create;
  var Value := Serialize(MyClass);

  Assert.AreEqual('AnotherField', Value.Properties[0].Name);

  MyClass.Free;
end;

procedure TBluePrintSerializerTest.WhenTheSerializedValueIsAnObjectMustLoadTheObjectPropertyInTheFlatClass;
begin
  FMockObject := TMockObject.Create;
  var MockObject := TMockObject.Create;
  MockObject.AddProperty('Field').Value := TMockConvertedValue.Create('abc');

  FMockObject.AddProperty('Field').Value := MockObject;

  var Value := Deserialize<TMyClassWithFlatProperty>;

  Assert.IsNotNil(Value.Field.FlatField2);

  Value.Field.FlatField2.Free;

  Value.Field.Free;

  Value.Free;
end;

procedure TBluePrintSerializerTest.WhenTheValueOfTheFlatPropertyIsAnArrayMustLoadTheValueHasExpected;
begin
  FMockObject := TMockObject.Create;
  var MyArray := TMockArray.Create;
  MyArray.Items := [TMockConvertedValue.Create('1'), TMockConvertedValue.Create('2'), TMockConvertedValue.Create('3')];

  FMockObject.AddProperty('Field').Value := MyArray;

  var Value := Deserialize<TMyClassWithFlatProperty>;

  Assert.IsNotNil(Value.Field.FlatField5);

  Value.Field.Free;

  Value.Free;
end;

procedure TBluePrintSerializerTest.WhenTryToSerializeAValueWithAnInvalidContentTypeMustRaiseAnError;
begin
  var Serializer := CreateSerializer;
  Assert.WillRaise(
    procedure
    begin
      Serializer.Serialize('invalid/content', nil);
    end, EInvalidContentTypeForConverter);
end;

{ TConverterMock }

procedure TConverterMock.AppendArrayItem(const SerializedArray, SerializedValue: TValue);
begin
  var ArrayList := SerializedArray.AsType<TMockArray>;

  ArrayList.Items := ArrayList.Items + [GetMockValue(SerializedValue)];
end;

function TConverterMock.AppendProperty(const SerializedObject: TValue; const RttiDataMember: TRttiDataMember; const FieldName: String): TValue;
begin
  if not Assigned(RttiDataMember) then
    raise ENoRttiProperty.Create('No property information');

  Result := GetMockObject(SerializedObject).AddProperty(FieldName);
end;

function TConverterMock.ConvertValue(const SerializedValue: TValue): String;
begin
  Result := GetMockValue(SerializedValue).AsConvertedValue.Value;
end;

function TConverterMock.CreateArray: TValue;
begin
  Result := TMockArray.Create;
end;

function TConverterMock.CreateMainObject(const RttiType: TRttiType): TValue;
begin
  Result := CreateObject(RttiType);

  Result := TValue.From(Result);
end;

function TConverterMock.CreateObject(const RttiType: TRttiType): TValue;
begin
  if not Assigned(RttiType) then
    raise ENoRttiType.Create('No RTTI Type loaded!');

  var MockObject := TMockObject.Create;
  MockObject.Name := RttiType.Name;
  Result := MockObject;
end;

function TConverterMock.CreateValue(const Value: TValue): TValue;
begin
  if Value.Kind in [tkClass, tkRecord, tkMRecord] then
    Abort
  else
    Result := TMockConvertedValue.Create(Value.ToString);
end;

function TConverterMock.GetArrayItems(const SerializedValue: TValue): TArray<TValue>;
begin
  var MockArray := SerializedValue.AsType<TMockArray>;
  Result := nil;

  for var ArrayItem in MockArray.Items do
    Result := Result + [ArrayItem];
end;

function TConverterMock.GetFields(const SerializedObject: TValue): TArray<TFieldInfo>;
begin
  Result := nil;

  for var MockProperty in GetMockObject(SerializedObject).Properties do
    Result := Result + [TFieldInfo.Create(MockProperty.Name, MockProperty.Value)];
end;

function TConverterMock.GetMockObject(const SerializedObject: TValue): TMockObject;
begin
  if not SerializedObject.IsType<TMockObject> then
    Result := GetMockObject(SerializedObject.AsType<TValue>)
  else
    Result := SerializedObject.AsType<TMockObject>;
end;

function TConverterMock.GetMockValue(const Value: TValue): TMockValue;
begin
  if Value.IsType<TMockValue> then
    Result := Value.AsType<TMockValue>
  else
    raise ENotConvertedValue.Create('Must call convert value first!');
end;

function TConverterMock.GetSerializedValueType(const SerializedValue: TValue): TSerializedValueType;
begin
  var Value := GetMockValue(SerializedValue);

  if not Assigned(Value) then
    Result := TSerializedValueType.Empty
  else if Value is TMockArray then
    Result := TSerializedValueType.List
  else if Value is TMockObject then
    Result := TSerializedValueType.Object
  else if Value is TMockConvertedValue then
    Result := TSerializedValueType.Text
  else
    Abort;
end;

function TConverterMock.LoadFromStream(const Stream: TStream): TValue;
begin
  Result := TMockStream(Stream).MockObject;

  Result := TValue.From(Result);
end;

procedure TConverterMock.LoadPropertyValue(const SerializedProperty, SerializedValue: TValue);
begin
  var PropertyMock := SerializedProperty.AsType<TMockProperty>;

  PropertyMock.Value := GetMockValue(SerializedValue);
end;

function TConverterMock.SaveToStream(const SerializedObject: TValue): TStream;
begin
  Result := TMockStream.Create(SerializedObject.AsType<TValue>.AsType<TMockObject>);
end;

{ TMockObject }

function TMockObject.AddProperty(const Name: String): TMockProperty;
begin
  Result := TMockProperty.Create;
  Result.Name := Name;

  Properties := Properties + [Result];
end;

destructor TMockObject.Destroy;
begin
  for var MockProperty in Properties do
    MockProperty.Free;

  inherited;
end;

{ TMockStream }

constructor TMockStream.Create(const MockObject: TMockObject);
begin
  inherited Create;

  FMockObject := MockObject;
end;

{ TMockProperty }

destructor TMockProperty.Destroy;
begin
  FValue.Free;

  inherited;
end;

{ TMyFlatClass }

procedure TMyFlatClass.SetFlatField(const Value: String);
begin
  FFlatField := Value;
  FFlatFieldStored := True;
end;

procedure TMyFlatClass.SetFlatField2(const Value: TMyClassWithProperties);
begin
  FFlatField2 := Value;
  FFlatField2Stored := True;
end;

procedure TMyFlatClass.SetFlatField3(const Value: Integer);
begin
  FFlatField3 := Value;
  FFlatField3Stored := True;
end;

procedure TMyFlatClass.SetFlatField4(const Value: TMyClassWithEnumerator.Enumerator2);
begin
  FFlatField4 := Value;
  FFlatField4Stored := True;
end;

{ TMockConvertedValue }

constructor TMockConvertedValue.Create(const ConvertedValue: String);
begin
  FValue := ConvertedValue;
end;

{ TMockValue }

function TMockValue.GetAsArray: TMockArray;
begin
  Result := Self as TMockArray;
end;

function TMockValue.GetAsConvertedValue: TMockConvertedValue;
begin
  Result := Self as TMockConvertedValue;
end;

function TMockValue.GetAsObject: TMockObject;
begin
  Result := Self as TMockObject;
end;

{ TMockArray }

destructor TMockArray.Destroy;
begin
  for var Item in Items do
    Item.Free;

  inherited;
end;

{ TConverterMockMainObject }

constructor TConverterMockMainObject.Create(const LoadTValue: Boolean);
begin
  inherited Create;

  FLoadTValue := LoadTValue;
end;

function TConverterMockMainObject.CreateMainObject(const RttiType: TRttiType): TValue;
begin
  if not Assigned(RttiType) then
    raise ENoRttiType.Create('No RTTI Type loaded!');

  MainObjectCalled := True;
  var MockObject := TMockMainObject.Create;
  MockObject.Name := 'MyMockObject';

  Result := MockObject;

  if FLoadTValue then
    Result := TValue.From(Result);
end;

function TConverterMockMainObject.LoadFromStream(const Stream: TStream): TValue;
begin
  Result := inherited LoadFromStream(Stream);

  if not FLoadTValue then
    Result := Result.AsType<TValue>.AsObject;
end;

function TConverterMockMainObject.SaveToStream(const SerializedObject: TValue): TStream;
begin
  var MainObject := SerializedObject;

  if FLoadTValue then
    MainObject := MainObject.AsType<TValue>;

  MainObjectSaved := MainObject.AsType<TMockObject>.Name = 'MyMockObject';

  Result := inherited SaveToStream(SerializedObject);
end;

{ TMockMainObject }

destructor TMockMainObject.Destroy;
begin
  ObjectDestroyed := True;

  inherited;
end;

{ TMyClassWithStoredFields }

procedure TMyClassWithStoredFields.SetField(const Value: String);
begin
  FField := Value;
  FIsFieldStored := True;
end;

procedure TMyClassWithStoredFields.SetField2(const Value: Integer);
begin
  FField2 := Value;
  FIsField3Stored := True;
end;

procedure TMyClassWithStoredFields.SetField3(const Value: TMyClass);
begin
  FField3 := Value;
  FIsField3Stored := True;
end;

end.

