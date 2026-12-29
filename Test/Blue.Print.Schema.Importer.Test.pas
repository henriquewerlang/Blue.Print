unit Blue.Print.Schema.Importer.Test;

interface

uses System.SysUtils, System.Rtti, System.Generics.Collections, Test.Insight.Framework, Blue.Print.Schema.Importer;

type
  TSchemaConverterMock = class;

  ESchemaNotLoaded = class(Exception)
  public
    constructor Create;
  end;

  EMainClassMustBeLoaded = class(Exception)
  public
    constructor Create;
  end;

  ESchemaFileConfigurationMustBeLoaded = class(Exception)
  public
    constructor Create;
  end;

  EImporterNotLoaded = class(Exception)
  public
    constructor Create;
  end;

  [TestFixture]
  TSchemaImporterTest = class
  private
    FConverter: TSchemaConverterMock;
    FConfiguration: TConfiguration;
    FCurrentTestFolder: String;
    FImporter: TSchemaImporter;

    function AddAppendProperty(const TypeName, PropertyName, PropertyType: String): TAppendProperty;
    function CreateNamespace(const Namespace, Prefix: String): TNamespaceConfiguration;
    function GenerateTempFileName: String;

    procedure CompareUnitDeclaration(const UnitDeclaration: String; const UnitConfiguration: TUnitConfiguration);
    procedure LinesCompareUnitDeclaration(const LinesToCompare: String; const UnitConfiguration: TUnitConfiguration);
    procedure SaveConfigurationFile(const FileName: String);

    property CurrentTestFolder: String read FCurrentTestFolder write FCurrentTestFolder;
  public
    [Setup]
    procedure Setup;
    [SetupFixture]
    procedure SetupFixture;
    [TearDown]
    procedure TearDown;
    [TearDownFixture]
    procedure TearDownFixture;
    [Test]
    procedure WhenTryToImportWithoutAConfigurationLoadedMustRaiseError;
    [Test]
    procedure IfTheConfigurationDoesntHaveTheUnitsConfigurationMustRaiseAnError;
    [Test]
    procedure IfAnUnitDontHaveTheNameLoadedMustRaiseError;
    [Test]
    procedure IfTheUnitConfigurationDoesntHaveAConfiguredFiledMustRaiseAnError;
    [Test]
    procedure IfTheUnitSchemaFileDontHaveTheSchemaTypeLoadedMustRaiseAnError;
    [Test]
    procedure IfTheUnitSchemaFileDontHaveTheFileNameLoadedMustRaiseAnError;
    [Test]
    procedure IfTheUnitSchemaFileDontHaveTheMainModuleNameLoadedMustRaiseAnError;
    [Test]
    procedure WhenTheConverterDoesntExistsMustRaiseAnError;
    [Test]
    procedure WhenImportMustLoadTheSchemaOfAllUnitConfigurated;
    [Test]
    procedure EverySchemaFileMustBeConverted;
    [Test]
    procedure WhenConvertingTheSchemaFileMustUseTheRightConverterForEveryFileHasExpected;
    [Test]
    procedure BeforeConvertingMustCallTheLoadSchemaFunctionFromTheConverter;
    [Test]
    procedure WhenLoadTheSchemaFileFromSistemaMustPassTheTextToTheLoadLoadSchemaFunction;
    [Test]
    procedure WhenAnUnitConfigurationHasTheSameNameFromAnotherConfigurationMustRaiseAnError;
    [Test]
    procedure WhenTryToAddAClassDefinitionAndTheNamespaceDoesntExistsMustRaiseAnError;
    [Test]
    procedure TheKeyValueFromTypeMustBeTheNamespaceWithTheClassNameHasExpected;
    [Test]
    procedure MustAppenTheClassInTheValueOfTheTypes;
    [Test]
    procedure WhenAddDuplicateTypeInTheTypesListMustRaiseAnError;
    [Test]
    procedure TheTryFindTypeMustReturnFalseIfDontFindTheType;
    [Test]
    procedure IfTheTryFindTypeFoundTheTypeMustReturnTrue;
    [Test]
    procedure WhenTheTypeIsFoundMustLoadTheTypeInTheParameterAsExpected;
    [Test]
    procedure WhenFindTheAndTheTypeIsFoundedMustReturnTheTypeHasExpected;
    [Test]
    procedure IfTheTypeIsntFoundMustRaiseAnError;
    [Test]
    procedure TheUnitNameCantBeAppendedToTheTypeNameInTheTypesList;
    [Test]
    procedure MustCreateTheMainClassWithTheNameInTheSchemaFileConfiguration;
    [Test]
    procedure WhenTheNameOfMainClassIsTheSameInAnotherSchemaFileMustUseTheSameClassDeclaration;
    [Test]
    procedure WhenTheMainClassHasTheSameNameInTwoDifferentConfigurationsTheyCannotShareTheSameClassInstance;
    [Test]
    procedure WhenLoadTheConverterLoadTheSchemaAndDontLoadTheNamespaceInformationMustRaiseAnError;
    [Test]
    procedure WhenTheNamespaceDoesntHaveThePrefixNameConfigurationMustRaiseAnError;
    [Test]
    procedure IfTheOutputFolderDoesntExistsMustCreateTheFolder;
    [Test]
    procedure WhenGenerateTheUnitFileMustBeSavedInTheOutputFolderConfiguration;
    [Test]
    procedure MustSaveAllUnitsInTheOutputFolderHasExpected;
    [Test]
    procedure IfTheOutputFolderIsARelativePathMustLoadTheRealPathWithTheFileConfigurationPath;
    [Test]
    procedure WhenGenerateTheUnitMustLoadTheFileHasExpected;
    [Test]
    procedure WhenTheUnitHasMoreThanOneClassMustLoadAllClassesInTheUnit;
    [Test]
    procedure WhenTheMainClassHasAnotherClassAppendedMustLoadThisClassInPublicTypeSectionFromTheMainClass;
    [Test]
    procedure WhenAClassHasMoreThanOneClassMustLoadAllClassesInThePublicTypeDefinition;
    [Test]
    procedure ThePublicTypeDeclarationMustBeRecursive;
    [Test]
    procedure WhenTheClassHasEnumerationDeclaredMustLoadInThePublicTypeOfTheClassDeclaration;
    [Test]
    procedure MustDeclareAllEnumerationsInTheClassDefinition;
    [Test]
    procedure WhenTheTypeHasAReservedNameTheTypeMustUseTheAmpersandBeforeTheName;
    [Test]
    procedure IfTheEnumeratorValueHasAReservedNameMustAppendTheAmpersandBeforeTheName;
    [Test]
    procedure WhenTheEnumeratorValueHaveOnlyNumberMustInsertALetterBeforeTheNumberAndAppendTheEnumValueAttribute;
    [Test]
    procedure WhenTheClassNameHasAnySpecialCharacterMustFormatTheNameToRemoveThisCharatersAndFixTheNameToCompileTheUnitCorrectly;
    [Test]
    procedure WhenTheClassDefinitionHaveAPropertyMustDeclareThePropertyInTheUnit;
    [Test]
    procedure MustDeclareAllPropertiesOfTheClassHasExpected;
    [Test]
    procedure WhenThePropertyHasAnSpecialCharacterMustAppendTheAmpersandBeforeTheClassName;
    [Test]
    procedure WhenTheClassTypeIsAClassDefinitionMustDeclareTheGetFunctionAndCreateTheClassIfTheValueIsntLoaded;
    [Test]
    procedure WhenThePropertyNeedTheGetFunctionMustDeclareAllFunctionsHasExpected;
    [Test]
    procedure WhenThePropertyTypeIsAnArrayMustDeclareTheTypeWithTheTArraySystemType;
    [Test]
    procedure WhenTheArrayTypeIsAnObjectMustCreateTheAddFunctionForTheType;
    [Test]
    procedure WhenThePropertyIsOptionalMustCreateTheFieldForStoreTheIsStoredInfoAndCreateTheSetFunctionForTheProperty;
    [Test]
    procedure MustAppendTheUnitNameBeforeTheTypeNameToAvoidDuplicateNames;
    [Test]
    procedure MustLoadTheImporterPropertyToAvoidError;
    [Test]
    procedure WhenThePropertyHasntATypeLoadedMustRaiseAnError;
    [Test]
    procedure TheBuildInTypeMustBeLoadedWhenImportTheSchemaSpecification;
    [Test]
    procedure TheSystemTypesMustBeLoadedInTheTypeUnitDefinitionOfTheSystem;
    [Test]
    procedure TheSystemTypesMustBeLoadedInTheSystemPrefixName;
    [Test]
    procedure TheTValueBuildInTypeMustBeLoadedInTheSystemRttiUnit;
    [Test]
    procedure TheTValueBuildInTypeMustBeLoadedInTheSystemRttiPrefix;
    [Test]
    procedure TheDynamicPropertyMustBeLoadedInTheBluePrintTypesUnit;
    [Test]
    procedure TheDynamicPropertyMustBeLoadedInBluePrintTypePrefix;
    [Test]
    procedure TheBuildInTypesNamesMustBeHasExpected;
    [Test]
    procedure WhenAPropertyUseATypeOutSideOfTheUnitBeenDeclaretedMustLoadTheUsesSectionWithTheNameOfTheUnitOfTheTypeUsed;
    [Test]
    procedure WhenTheTypeOfAPropertyIsFromSystemCantAddTheSystemInTheUsesList;
    [Test]
    procedure TheSelfUnitCantBeLoadedInTheUsesList;
    [Test]
    procedure CantDuplicateTheUsesList;
    [Test]
    procedure WhenThePropertyHasASubTypeCantLoadTheClassNameInTheUsesList;
    [Test]
    procedure WhenASubclassHasAPropertyWithATypeFromAnotherUnitMustLoadTheUnitNameInTheUsesList;
    [Test]
    procedure IfTheTypeDoesntHaveTheParentModuleLoadedMustRaiseAnError;
    [Test]
    procedure WhenCreateAnArrayTypeMustReturnTheClassCreated;
    [Test]
    procedure MustLoadTheArrayTypeItemWithTheParameter;
    [Test]
    procedure MustLoadTheParentModuleWithTheValueInTheParameter;
    [Test]
    procedure MustLoadTheArrayInTheTypeOfTheParentModule;
    [Test]
    procedure WhenCreateTheTypeReferenceMustReturnTheClassCreated;
    [Test]
    procedure MustLoadTheReferenceInfoWhenCreateTheReferenceClass;
    [Test]
    procedure MustLoadTheNamespaceInTheReferenceClassWithTheParameterValue;
    [Test]
    procedure MustLoadTheParentModuleWithTheMainClassVariable;
    [Test]
    procedure MustAppendTheClassInTheTypesArrayFromTheMainClass;
    [Test]
    procedure MustLoadTheReferenceNameInTheTypeNameWhenCreateTheReference;
    [Test]
    procedure WhenCreateTheClassTypeMustReturnTheClassTypeCreated;
    [Test]
    procedure MustLoadTheClassNameWithTheValueInTheParameter;
    [Test]
    procedure MustLoadTheParentModulePropertyFromTheClassType;
    [Test]
    procedure MustAddTheClassTypeInTheTypesFromTheParentModule;
    [Test]
    procedure MustAddTheClassTypeInTheClassesListFromParentModule;
    [Test]
    procedure WhenCreateAnEnumeratorMustReturnTheCreatedClass;
    [Test]
    procedure MustLoadTheEnumeratorNameWithTheParameter;
    [Test]
    procedure MustLoadTheParentModuleOfTheEnumeratorWithTheParameter;
    [Test]
    procedure TheEnumeratorMustBeAppendedInTheTypesOfTheParentModule;
    [Test]
    procedure TheEnumeratorMustBeAppendedInTheEnumeratorListOfTheParentModule;
    [Test]
    procedure WhenTheEnumeratorValueHasAnInvalidCharactererMustLoadTheFormatTheNameToRemoveTheInvalidCharacteres;
    [Test]
    procedure WhenThePropertyHasAReferenceTypeMustFindTheReferenceAndLoadThePropertyValue;
    [Test]
    procedure ThePublicTypeSectionMustBeDeclaredBeforeThePrivateSection;
    [Test]
    procedure WhenImportTheSchemaWithAFileConfigurationMustLoadTheConfigurationAndImportTheSchemaHasExpected;
    [Test]
    procedure WhenCreateTheTypeAliasMustReturnTheClassLoaded;
    [Test]
    procedure WhenCreateTheTypeAliasMustLoadTheNameInTheType;
    [Test]
    procedure WhenCreateTheTypeAliasMustLoadParentModule;
    [Test]
    procedure WhenCreateTheTypeAliasMustLoadTypeAlias;
    [Test]
    procedure WhenCreateTheTypeAliasMustAppendTheTypeInTheTypesListFromParentModule;
    [Test]
    procedure WhenCreateTheTypeAliasMustAppendTheAliasInTheAliasListFromParentModule;
    [Test]
    procedure WhenTheClassHasAnAliasDeclaredMustBuildTheUnitWithTheDefinitionHasExpected;
    [Test]
    procedure TheAliasTypeMustBeDeclaredWithTheFullTypeName;
    [Test]
    procedure WhenTheSchemaHasEnumerationsMustLoadTheScopedEnumsCompilerDirective;
    [Test]
    procedure MustLoadTheForwardClassDeclarationInTheUnitDeclaration;
    [Test]
    procedure TheAliasDeclarationMustBeLoadedAfterTheForwardClassDeclaration;
    [Test]
    procedure WhenAnArrayIsDeclaredTheArrayTypeMustBeFromSystemAndTheArrayTypeItemMustHaveTheFullPathToTheTypeName;
    [Test]
    procedure WhenThePropertyNameHasASpecialNameMustAppendTheFieldNameAttribute;
    [Test]
    procedure WhenThePropertyHasInvalidCharacteresInTheNameMustFixTheNameAndApplyTheFieldNameAttribute;
    [Test]
    procedure WhenTheStringTypeIsDeclaredCantUseTheEscapeCharacterInTheName;
    [Test]
    procedure WhenTheTypeIsAnAliasToAnArrayTypeMustCreateTheAddFunctionWithTheInternalAliasType;
    [Test]
    procedure WhenTheArrayTypeIsAReferenceMustLoadTheReferenceAndLoadTheArrayHasExpected;
    [Test]
    procedure WhenDeclareThePropertyFieldMustFormatTheNameToFixTheLowerCaseFirstCharactere;
    [Test]
    procedure WhenDeclareThePropertyGetFunctionMustFormatTheNameToFixTheLowerCaseFirstCharactere;
    [Test]
    procedure WhenDeclareThePropertySetFunctionMustFormatTheNameToFixTheLowerCaseFirstCharactere;
    [Test]
    procedure WhenDeclareThePropertyAddFunctionMustFormatTheNameToFixTheLowerCaseFirstCharactere;
    [Test]
    procedure WhenThePropertyTypeIsAReferenceToAnArrayWithAClassDefinitionTypeMustLoadTheAddFunctionHasExpected;
    [Test]
    procedure WhenThePropertyHasAnArrayTypeOfAConcretTypeMustCreateTheAddProcedureWithAParameterOsTheArrayType;
    [Test]
    procedure NeedToGroupTheAddFunctionsAndTheIsStoredFunctions;
    [Test]
    procedure WhenAClassTypeDefinitionIsFlatMustAppendTheFlatAttributeInTheClassDeclaration;
    [Test]
    procedure WhenCreateADynamicPropertyClassMustReturnTheClassAsExpected;
    [Test]
    procedure WhenCreateTheDynamicPropertyTypeMustLoadTheParentModuleInTheType;
    [Test]
    procedure WhenCreateTheDynamicPropertyTypeMustLoadTheTypeInTheTypesListFromParentModule;
    [Test]
    procedure WhenCreateTheDynamicPropertyTypeMustLoadTheDynamicPropertyOfTheParameter;
    [Test]
    procedure WhenDeclareADynamicTypeMustLoadThePropertyAsExpected;
    [Test]
    procedure WhenTheTypeOfDynamicPropertyIsAClassDefinitionMustCreateTheAddFunctionToAddThePropertyNameAndReturntTheClassDefinitionInTheReturnOfTheFunction;
    [Test]
    procedure WhenTheTypeOfDynamicPropertyIsAnIntegralTypeMustCreateAProcedureToLoadTheDynamicPropertyValue;
    [Test]
    procedure WhenCreateAReferenceTypeInsideASubClassDeclarationMustLoadTheFullTypeNameUsingTheParentModuleFromTheReferenceNotTheTypeReferece;
    [Test]
    procedure WhenAClassHasSubClassesMustLoadTheImplementationsOfGetFunctionFromTheSubClassesToo;
    [Test]
    procedure WhenAClassHasSubClassesMustLoadTheImplementationsOfSetFunctionFromTheSubClassesToo;
    [Test]
    procedure WhenTheParentClassHasSpecialCharacteresMustFormatTheClassNameHasExpected;
    [Test]
    procedure WhenChekingThePropertiesToImplementTheFunctionsMustBeDoneCorrectly;
    [Test]
    procedure WhenTheLastLevelClassHasEspecialNameMustLoadTheFunctionsWithTheCorrectName;
    [Test]
    procedure WhenTheTypeIsAClassDefinitionTypeMustCreateTheGetFunctionAndUseThePropertyToLoadTheValueToFillTheStoredFieldIfIsOptionalTheProperty;
    [Test]
    procedure CantAllowMoreThanOneNamespaceWithTheSameName;
    [Test]
    procedure CantAllowMoreThanOneNamespaceWithTheSamePrefix;
    [Test]
    procedure TheFunctionTryFindWithPrefixMustReturnFalseIfNotFountTheTypeName;
    [Test]
    procedure TheFunctionTryFindWithPrefixMustReturnTrueIfTheTypeIsFound;
    [Test]
    procedure TheFunctionTryFindWithPrefixMustLoadTheTypeDefinitonWithTheTypeFound;
    [Test]
    procedure TheFunctionFindTypeWithPrefixMustRaiseAnErrorIfNotFindTheTypeName;
    [Test]
    procedure TheFunctionFindTypeWithPrefixMustReturnTheTypeIfItIsFound;
    [Test]
    procedure WhenCreateAnAppendPropertiesConfigurationMustAppendThePropertyInTheClassHasExpected;
    [Test]
    procedure WhenAppendAPropertyMustLoadTheTypeInTheConfigurationHasExpected;
    [Test]
    procedure WhenAppendAPropertyMustLoadThePropertyNameFromTheConfiguration;
    [Test]
    procedure MustAppendThePropertyInTheTypeNameConfigurationHasExpected;
    [Test]
    procedure WhenAppendAPropertyWithOptionalFalseConfigurationThePropetyCantBeOptional;
    [Test]
    procedure MustAppendAllPropertiesInTheConfiguration;
    [Test]
    procedure WhenCreateTheAddFunctionForAnArrayMustUseThePropertyToLoadTheArrayValue;
    [Test]
    procedure WhenThePropertyTypeIsAReferenceToAClassDefinitionTypeMustLoadTheGetFunctionForTheProperty;
    [Test]
    procedure WhenThePropertyHasThePatternPropertyValueLoadedMustCreateThePatternPropertyAttributeInTheClass;
    [Test]
    procedure WhenThePropertyTypeIsAClassDefinitionMustDeclareTheDestroyProcedureInThePublicSection;
    [Test]
    procedure WhenThePropertyTypeIsAClassDefinitionTypeMustLoadTheDestructorToDestroyTheVariableReference;
    [Test]
    procedure AllPropertiesWithAClassDefinitionTypeMustCreateTheFreeImplementationInTheDestroyProcedure;
    [Test]
    procedure OnlyPropertiesWithAClassDefinitionMustHaveTheFreeImplementation;
    [Test]
    procedure WhenAnArrayHasAClassDefinitionWithInternalTypeMustDeclareTheDestroyProcedure;
    [Test]
    procedure WhenAnArrayHasAClassDefinitionHasInternalTypeMustDestroyTheArrayItemsInTheDestructorImplementation;
    [Test]
    procedure AllArrayPropertiesWithAClassDefinitionTypeMustDestroyTheItemsInTheDestroyImplementation;
    [Test]
    procedure OnlyArrayWithAClassDefinitionMustDeclareTheDestroyProcedureInPublicSection;
    [Test]
    procedure WhenDontHaveAnyArrayPropertyWithAClassDefinitionCantCreateTheDestroyProcedureImplementation;
    [Test]
    procedure WhenADynamicPropertyHasAClassDefinitionHasInternalTypeMustDeclareTheDestroyProcedure;
    [Test]
    procedure WhenADynamicPropertyHasAClassDefinitionHasInternalTypeMustDestroyItemValueInTheDestructorImplementation;
    [Test]
    procedure AllDynamicPropertiesWithAClassDefinitionTypeMustDestroyTheItemsInTheDestroyImplementation;
    [Test]
    procedure OnlyDynamicPropertiesWithAClassDefinitionMustCreateTheDestroyItemsSection;
    [Test]
    procedure OnlyDynamicPropertyWithAClassDefinitionMustDeclareTheDestroyProcedureInPublicSection;
    [Test]
    procedure WhenDontHaveAnyDynamicPropertyWithAClassDefinitionCantCreateTheDestroyProcedureImplementation;
    [Test]
    procedure WhenConfigureATypeConfigurationToChangeTheNameOfOneTypeMustChangeTheDeclarationInTheUnitGenereted;
    [Test]
    procedure IfTheSchemaFileIsARelativePathMustLoadTheFullPathFromFolderInTheConfigurationFileName;
    [Test]
    procedure TheUnderlineMustBeConsideredAValidCharactereNameForAClassName;
    [Test]
    procedure TheUnderlineMustBeConsideredAValidCharactereNameForAPropertyName;
    [Test]
    procedure WhenAnAliasHasSpecialCharacteresInTheNameMustFormatTheNameToRemoveTheInvalidCharacteres;
    [Test]
    procedure WhenTheEnumeratorValueIsEmptyCantRaiseErrorWhenConvertingTheSchema;
    [Test]
    procedure WhenTheEnumeratorValueIsEmptyMustTheLoadEmptyNameEnumeratorValue;
    [Test]
    procedure WhenCreateAnInterfaceTypeDefinitionMustReturnTheClassLoaded;
    [Test]
    procedure WhenCreateAnInterfaceTypeDefinitionMustAppendTheInterfaceInTheParentUnitInterfacesList;
    [Test]
    procedure WhenCreateAnInterfaceTypeDefinitionMustReturnTheNameLoadedHasExpected;
    [Test]
    procedure WhenCreateAnInterfaceTypeDefinitionMustAppendTheTypeInTheTypesListFromTheParentModule;
    [Test]
    procedure WhenTheServiceInterfaceNameConfigurationIsLoadedMustCreateTheTypeAndLoadInTheSchemaClass;
    [Test]
    procedure WhenTheServiceInterfaceNameConfigurationIsntLoadedCantCreateTheInterfaceService;
    [Test]
    procedure WhenTheServiceInterfaceNameConfigurationIsLoadedMustCreateTheInterfaceWithTheNameInTheConfiguration;
    [Test]
    procedure WhenCreateTheServiceInterfaceMustLoadTheTypeInTheMainNamespaceOfTheSchema;
    [Test]
    procedure WhenTheServiceInterfaceIsTheSameInTwoSchemaFilesMustLoadTheSameVariable;
    [Test]
    procedure WhenTheServiceInterfaceIsCreatedMustLoadTheInterfaceTypeInTheUnitGenerated;
    [Test]
    procedure MustLoadAHashValueForTheInterfaceNameAndLoadTheGUIDIdentificationWithTheHashValue;
    [Test]
    procedure WhenExistsMoreThanOneInterfaceDeclaredMustLoadAllInTheUnitGenerated;
    [Test]
    procedure WhenConvertTheSchemaMustLoadTheCurrentUnitPropertyOfTheSchema;
    [Test]
    procedure WhenCreateAMethodMustReturnTheClassCreated;
    [Test]
    procedure MustLoadTheNameInTheMethodCreated;
    [Test]
    procedure MustAppendTheMethodInTheMethodListOfTheInterfaceType;
    [Test]
    procedure MustLoadTheReturnTypeFromTheMethod;
    [Test]
    procedure WhenTheInterfaceHasAMethodAppendedMustLoadTheProcedureInTheUnit;
    [Test]
    procedure WhenExistsMoreThanOneMethodMustLoadAllInTheInterface;
    [Test]
    procedure WhenTheMethodHasAReturnTypeMustDeclareAFunctionWithTheReturnTypeInTheDeclaration;
    [Test]
    procedure TheReturnValueFunctionMustFormatTheTypeNameLoadingAllNamePath;
    [Test]
    procedure IfTheMethodHasInvalidCharacteresNameMustFormatTheNameToRemoveThis;
    [Test]
    procedure WhenCreateAParameterMustReturnTheClassCreated;
    [Test]
    procedure MustLoadTheParameterNameHasExpected;
    [Test]
    procedure MustAppendTheParameterInTheParametersListOfTheMethod;
    [Test]
    procedure MustLoadTheParameterTypeWhenCreate;
    [Test]
    procedure IfTheMethodHasParameterMustLoadInTheProcedureOfTheGeneretedUnit;
    [Test]
    procedure TheParameterTypeMustFormatTheFullTypeName;
    [Test]
    procedure IfTheParameterNameHasInvalidCharacteresMustFormatTheNameToAvoidProblems;
    [Test]
    procedure WhenTheMethodHasMoreThanOneParameterMustLoadAllInTheGeneratedUnit;
    [Test]
    procedure IfAllParametersAreTheSameTypeMustGroupAllThenTogether;
    [Test]
    procedure MustLoadTheFieldsDefinitionInAlphabeticalOrder;
    [Test]
    procedure TheMethodsDeclarationMustBeInAlphabeticalOrder;
    [Test]
    procedure WhenCreateAPatchAttributeMustReturnTheClassCreated;
    [Test]
    procedure MustAppendThePatchAttributeInTheMethod;
    [Test]
    procedure ThePatchAttributeMustHaveThePatchValueInTheAttributeDeclaration;
    [Test]
    procedure WhenCreateADeleteAttributeMustReturnTheClassCreated;
    [Test]
    procedure MustAppendTheDeleteAttributeInTheMethod;
    [Test]
    procedure TheDeleteAttributeMustHaveTheDeleteValueInTheAttributeDeclaration;
    [Test]
    procedure WhenCreateAGetAttributeMustReturnTheClassCreated;
    [Test]
    procedure MustAppendTheGetAttributeInTheMethod;
    [Test]
    procedure TheGetAttributeMustHaveTheGetValueInTheAttributeDeclaration;
    [Test]
    procedure WhenCreateAPostAttributeMustReturnTheClassCreated;
    [Test]
    procedure MustAppendThePostAttributeInTheMethod;
    [Test]
    procedure ThePostAttributeMustHaveThePostValueInTheAttributeDeclaration;
    [Test]
    procedure WhenCreateAPutAttributeMustReturnTheClassCreated;
    [Test]
    procedure MustAppendThePutAttributeInTheMethod;
    [Test]
    procedure ThePutAttributeMustHaveThePutValueInTheAttributeDeclaration;
    [Test]
    procedure WhenCreateAOptionsAttributeMustReturnTheClassCreated;
    [Test]
    procedure MustAppendTheOptionsAttributeInTheMethod;
    [Test]
    procedure TheOptionsAttributeMustHaveTheOptionsValueInTheAttributeDeclaration;
    [Test]
    procedure WhenAMethodHasAttributesMustLoadTheValueInTheGeneretedUnit;
    [Test]
    procedure MustLoadAllAttributesFromTheMethodInTheGeneratedUnit;
    [Test]
    procedure WhenCreateTheFieldNameAttributeMustReturnTheObjectCreated;
    [Test]
    procedure TheFieldNameAttributeMustBeAppendedInThePropertyAttributesList;
    [Test]
    procedure TheFieldNameAttributeMustLoadTheFieldNameInTheAttributeDeclaration;
    [Test]
    procedure WhenCreateThePatternPropertyMustReturnTheClassCreateWithThePatternValueLoaded;
    [Test]
    procedure WhenCreateThePatternPropertyMustLoadTheAttributeInTheProperty;
    [Test]
    procedure WhenAnEnumeratorValueIsDuplicatedMustRemoveTheDuplicatedValue;
    [Test]
    procedure WhenCreateMoreThanOneEnumeratorMustResetTheControlsToNotMixTheEnumeratorsValues;
    [Test]
    procedure WhenCreateTheBodyAttributeMustReturnTheClassInTheFunction;
    [Test]
    procedure TheBodyAttributeMustLoadTheDeclarationWithTheBodyHasExpected;
    [Test]
    procedure MustAppendTheBodyAttributeToTheParameterHasExpected;
    [Test]
    procedure WhenAParameterHasABodyAttributeMustLoadTheAttributeInTheDeclaration;
    [Test]
    procedure WhenCreateTheQueryAttributeMustReturnTheClassInTheFunction;
    [Test]
    procedure TheQueryAttributeMustLoadTheDeclarationWithTheQueryHasExpected;
    [Test]
    procedure MustAppendTheQueryAttributeToTheParameterHasExpected;
    [Test]
    procedure WhenCreateThePathAttributeMustReturnTheClassInTheFunction;
    [Test]
    procedure ThePathAttributeMustLoadTheDeclarationWithThePathHasExpected;
    [Test]
    procedure MustAppendThePathAttributeToTheParameterHasExpected;
    [Test]
    procedure WhenCreateThePathNameAttributeMustReturnTheClassInTheFunction;
    [Test]
    procedure ThePathNameAttributeMustLoadTheDeclarationWithThePathNameHasExpected;
    [Test]
    procedure MustAppendThePathNameAttributeToTheParameterHasExpected;
    [Test]
    procedure WhenCreateTheFormURLEncodedAttributeMustReturnTheClassInTheFunction;
    [Test]
    procedure TheFormURLEncodedAttributeMustLoadTheDeclarationWithTheFormURLEncodedHasExpected;
    [Test]
    procedure MustAppendTheFormURLEncodedAttributeToTheParameterHasExpected;
    [Test]
    procedure WhenCreateTheHeaderValueAttributeMustReturnTheClassInTheFunction;
    [Test]
    procedure TheHeaderValueAttributeMustLoadTheDeclarationWithTheHeaderValueHasExpected;
    [Test]
    procedure MustAppendTheHeaderValueAttributeToTheParameterHasExpected;
    [Test]
    procedure WhenCreateTheRemoteNameAttributeMustReturnTheClassInTheFunction;
    [Test]
    procedure TheRemoteNameAttributeMustLoadTheDeclarationWithTheRemoteNameHasExpected;
    [Test]
    procedure MustAppendTheRemoteNameAttributeToThMethodHasExpected;
    [Test]
    procedure WhenTheInterfaceServiceHaveAnAttributeMustLoadTheInformationInTheGeneratedUnit;
    [Test]
    procedure WhenTheMethodOfAnInterfaceServiceHasAParameterOptionalMustDeclareThenOverloadDirective;
    [Test]
    procedure WhenTheMethodHasMoreThanOneParameterOptionalMustDeclareAllVariationsOfTheMethod;
    [Test]
    procedure WhenTheMethodWithOptionalParametersHasAttributesMustLoadTheAttributesInAllDeclarations;
    [Test]
    procedure WhenCreateTheJSONAttributeMustReturnTheClassInTheFunction;
    [Test]
    procedure TheJSONAttributeMustLoadTheDeclarationWithTheJSONHasExpected;
    [Test]
    procedure MustAppendTheJSONAttributeToTheParameterHasExpected;
    [Test]
    procedure WhenCreateTheMultiPartFormDataAttributeMustReturnTheClassInTheFunction;
    [Test]
    procedure TheMultiPartFormDataAttributeMustLoadTheDeclarationWithTheMultiPartFormDataHasExpected;
    [Test]
    procedure MustAppendTheMultiPartFormDataAttributeToTheParameterHasExpected;
    [Test]
    procedure WhenCreateTheFlatAttributeMustReturnTheClassInTheFunction;
    [Test]
    procedure TheFlatAttributeMustLoadTheDeclarationWithTheFlatHasExpected;
    [Test]
    procedure MustAppendTheFlatAttributeToTheParameterHasExpected;
    [Test]
    procedure WhenTheClassHasAttributesMustLoadTheAttributesDeclarationsHasExpected;
    [Test]
    procedure WhenExistsAnPropertyConfigurationToChangeThePropertyNameMustChangeTheNameHasExpected;
    [Test]
    procedure WhenThePropertyTypeIsTheDynamicPropertyTypeCantLoadTheFieldNameAttributeIfTheNameIsInvalid;
    [Test]
    procedure WhenThePropertyConfigurationIsntFoundMustRaiseAnError;
    [Test]
    procedure MustDeclareAllIsStoredPropertiesInAlphabeticalOrder;
    [Test]
    procedure WhenAMethodParameterUsesATypeFromAnotherUnitMustLoadTheUnitInTheUsesList;
    [Test]
    procedure WhenTheReturnTypeOfAMethodIsFromAnotherUnitMustLoadTheUnitInTheUsesList;
    [Test]
    procedure WhenTheArrayTypeIsFromAnotherUnitMustLoadTheUnitInTheUsesList;
  end;

  [TestFixture]
  TSchemaConverterMockTeste = class
  private
    FConverter: ISchemaConverter;
    FConverterClass: TSchemaConverterMock;
    FMainClass: TTypeClassDefinition;
    FSchema: TSchema;
  public
    [Setup]
    procedure Setup;
    [TearDown]
    procedure TearDown;
    [Test]
    procedure BeforeCallConvertProcedureMustRaiseAnErrorIfNotLoadedTheSchemaBefore;
    [Test]
    procedure WhenCallTheConvertFunctionWithoutAMainsClassLoadedMustRaiseAnError;
    [Test]
    procedure WhenCallTheLoadSchemaProcedureMustLoadTheNamespacePropertyOfTheSchema;
    [Test]
    procedure WhenLoadTheSchemaMustLoadTheNamespacePropertyInTheSchemaNamespace;
  end;

  [TestFixture]
  TSchemaTest = class
  private
    FSchema: TSchema;
  public
    [Setup]
    procedure Setup;
    [TearDown]
    procedure TearDown;
    [Test]
    procedure IfTheSchemaValueIsAnObjectMustDestroyTheValueWhenTheSchemaIsDestroyed;
    [Test]
    procedure IfTheSchemaValueIsntAnObjectCantBeDestroyedWhenTheSchemaIsDestroyed;
  end;

  TSchemaConverterMock = class(TInterfacedObject, ISchemaConverter)
  private
    FTimesCalled: Integer;
    FSchemaText: String;
    FNamespace: String;
    FWhenExecuteConvert: TProc<TSchema>;
    FWhenExecuteLoadSchema: TProc<TSchema>;

    procedure Convert(const Schema: TSchema);
    procedure LoadSchema(const Schema: TSchema);
  public
    constructor Create;

    property WhenExecuteConvert: TProc<TSchema> read FWhenExecuteConvert write FWhenExecuteConvert;
    property WhenExecuteLoadSchema: TProc<TSchema> read FWhenExecuteLoadSchema write FWhenExecuteLoadSchema;

    property Namespace: String read FNamespace write FNamespace;
    property SchemaText: String read FSchemaText write FSchemaText;
    property TimesCalled: Integer read FTimesCalled write FTimesCalled;
  end;

  TObjectSchema = class
  public
    constructor Create;

    destructor Destroy; override;
  public class var
    DestroyCalled: Boolean;
  end;

implementation

uses System.IOUtils, System.Classes, Blue.Print.Serializer, Blue.Print.Types, REST.Types;

const
  EMPTY_SCHEMA_FILE = 'Empty Schema.json';

{ TSchemaImporterTest }

function TSchemaImporterTest.AddAppendProperty(const TypeName, PropertyName, PropertyType: String): TAppendProperty;
begin
  Result := TAppendProperty.Create;
  Result.Name := PropertyName;
  Result.PropertyType := PropertyType;
  Result.TypeName := TypeName;
end;

procedure TSchemaImporterTest.AllArrayPropertiesWithAClassDefinitionTypeMustDestroyTheItemsInTheDestroyImplementation;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      var MainClass := Schema.MainClass;

      MainClass.AddProperty('MyProperty', FImporter.CreateArrayType(MainClass, MainClass));

      MainClass.AddProperty('MyProperty2', FImporter.CreateArrayType(MainClass, MainClass));

      MainClass.AddProperty('MyProperty3', FImporter.CreateArrayType(MainClass, MainClass));
    end;

  FImporter.Import(FConfiguration);

  LinesCompareUnitDeclaration(
    '''
    implementation

    { MainModule }

    destructor MainModule.Destroy;
    begin
      for var Item in FMyProperty do
        Item.Free;

      for var Item in FMyProperty2 do
        Item.Free;

      for var Item in FMyProperty3 do
        Item.Free;

      inherited;
    end;

    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.AllDynamicPropertiesWithAClassDefinitionTypeMustDestroyTheItemsInTheDestroyImplementation;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      var MainClass := Schema.MainClass;

      MainClass.AddProperty('MyProperty', FImporter.CreateDynamicPropertyType(MainClass, MainClass));

      MainClass.AddProperty('MyProperty2', FImporter.CreateDynamicPropertyType(MainClass, MainClass));

      MainClass.AddProperty('MyProperty3', FImporter.CreateDynamicPropertyType(MainClass, MainClass));
    end;

  FImporter.Import(FConfiguration);

  LinesCompareUnitDeclaration(
    '''
    implementation

    { MainModule }

    destructor MainModule.Destroy;
    begin
      for var Item in FMyProperty do
        Item.Value.Free;

      for var Item in FMyProperty2 do
        Item.Value.Free;

      for var Item in FMyProperty3 do
        Item.Value.Free;

      inherited;
    end;

    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.AllPropertiesWithAClassDefinitionTypeMustCreateTheFreeImplementationInTheDestroyProcedure;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      var MainClass := Schema.MainClass;

      MainClass.AddProperty('MyProperty', MainClass);
      MainClass.AddProperty('MyProperty2', MainClass);
      MainClass.AddProperty('MyProperty3', MainClass);
    end;

  FImporter.Import(FConfiguration);

  LinesCompareUnitDeclaration(
    '''
    { MainModule }

    destructor MainModule.Destroy;
    begin
      FMyProperty.Free;

      FMyProperty2.Free;

      FMyProperty3.Free;

      inherited;
    end;
    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.BeforeConvertingMustCallTheLoadSchemaFunctionFromTheConverter;
begin
  Assert.WillNotRaise(
    procedure
    begin
      var Converter := TSchemaConverterMock.Create;
      TSchemaImporter.Converters[TSchemaType.OpenAPI20] := Converter;

      FImporter.Import(FConfiguration);
    end);
end;

procedure TSchemaImporterTest.CantAllowMoreThanOneNamespaceWithTheSameName;
begin
  FConfiguration.Namespaces := FConfiguration.Namespaces + [CreateNamespace('My Namespace2', 'MyPrefix'), CreateNamespace('My Namespace2', 'MyPrefix2')];

  Assert.WillRaise(
    procedure
    begin
      FImporter.Import(FConfiguration);
    end, ESchemaNamespaceAlreadyExists);
end;

procedure TSchemaImporterTest.CantAllowMoreThanOneNamespaceWithTheSamePrefix;
begin
  FConfiguration.Namespaces := FConfiguration.Namespaces + [CreateNamespace('My Namespace2', 'MyPrefix'), CreateNamespace('My Namespace3', 'MyPrefix')];

  Assert.WillRaise(
    procedure
    begin
      FImporter.Import(FConfiguration);
    end, ESchemaNamespaceWithSamePrefix);
end;

procedure TSchemaImporterTest.CantDuplicateTheUsesList;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      var MainClass := Schema.MainClass;

      MainClass.AddProperty('MyProperty', FImporter.BuildInTypes[TBuildInType.ValueType]);

      MainClass.AddProperty('MyProperty2', FImporter.BuildInTypes[TBuildInType.ValueType]);

      MainClass.AddProperty('MyProperty3', FImporter.BuildInTypes[TBuildInType.ValueType]);
    end;

  FImporter.Import(FConfiguration);

  CompareUnitDeclaration(
    '''
    unit MyUnit;

    interface

    {$M+}

    uses System.Rtti;

    type
      MainModule = class;

      MainModule = class
      private
        FMyProperty: System.Rtti.TValue;
        FMyProperty2: System.Rtti.TValue;
        FMyProperty3: System.Rtti.TValue;
      published
        property MyProperty: System.Rtti.TValue read FMyProperty write FMyProperty;
        property MyProperty2: System.Rtti.TValue read FMyProperty2 write FMyProperty2;
        property MyProperty3: System.Rtti.TValue read FMyProperty3 write FMyProperty3;
      end;

    implementation

    end.

    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.CompareUnitDeclaration(const UnitDeclaration: String; const UnitConfiguration: TUnitConfiguration);

  function FormatFileName(const UnitConfiguration: TUnitConfiguration): String;
  begin
    Result := Format('%s\%s.pas', [FConfiguration.OutputFolder, UnitConfiguration.Name]);
  end;

begin
  Assert.AreEqual(UnitDeclaration, TFile.ReadAllText(FormatFileName(UnitConfiguration)));
end;

function TSchemaImporterTest.CreateNamespace(const Namespace, Prefix: String): TNamespaceConfiguration;
begin
  Result := TNamespaceConfiguration.Create;
  Result.Namespace := Namespace;
  Result.Prefix := Prefix;
end;

procedure TSchemaImporterTest.EverySchemaFileMustBeConverted;
begin
  var Converter := TSchemaConverterMock.Create;
  TSchemaImporter.Converters[TSchemaType.OpenAPI30] := Converter;

  FConfiguration.Units[0].SchemaFiles[0].SchemaType := TSchemaType.OpenAPI30;
  FConfiguration.Units[1].SchemaFiles[0].SchemaType := TSchemaType.OpenAPI30;
  FConfiguration.Units[1].SchemaFiles[1].SchemaType := TSchemaType.OpenAPI30;

  FImporter.Import(FConfiguration);

  Assert.AreEqual(3, Converter.TimesCalled);
end;

function TSchemaImporterTest.GenerateTempFileName: String;
begin
  Result := CurrentTestFolder + TGUID.NewGuid.ToString + '.tmp';
end;

procedure TSchemaImporterTest.IfAllParametersAreTheSameTypeMustGroupAllThenTogether;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      var InterfaceType := FImporter.CreateInterfaceType(Schema.CurrentUnit, 'MainInterface');

      var MyMethod := FImporter.CreateServiceMethod(InterfaceType, 'MyMethod', nil);

      FImporter.CreateParameter(MyMethod, 'Parameter1', FImporter.BuildInTypes[TBuildInType.IntegerType]);
      FImporter.CreateParameter(MyMethod, 'Parameter2', FImporter.BuildInTypes[TBuildInType.IntegerType]);
      FImporter.CreateParameter(MyMethod, 'Parameter3', FImporter.BuildInTypes[TBuildInType.IntegerType]);
    end;

  FImporter.Import(FConfiguration);

  LinesCompareUnitDeclaration(
    '''
      MainInterface = interface
        ['{100D96E2-C832-EAE7-CD9F-433D0A835F8B}']
        procedure MyMethod(const Parameter1, Parameter2, Parameter3: System.Integer);
      end;
    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.IfAnUnitDontHaveTheNameLoadedMustRaiseError;
begin
  FConfiguration.Units[1].Name := EmptyStr;

  Assert.WillRaise(
    procedure
    begin
      FImporter.Import(FConfiguration);
    end, EUnitConfigurationWithoutName);
end;

procedure TSchemaImporterTest.IfTheConfigurationDoesntHaveTheUnitsConfigurationMustRaiseAnError;
begin
  for var UnitConfiguration in FConfiguration.Units do
    UnitConfiguration.Free;

  FConfiguration.Units := nil;

  Assert.WillRaise(
    procedure
    begin
      FImporter.Import(FConfiguration);
    end, ENeedUnitsConfiguration);
end;

procedure TSchemaImporterTest.IfTheEnumeratorValueHasAReservedNameMustAppendTheAmpersandBeforeTheName;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      var Enumerator := FImporter.CreateEnumeratorType(Schema.MainClass, 'MyEnum');

      Enumerator.AddEnumeration('if');
    end;

  FImporter.Import(FConfiguration);

  CompareUnitDeclaration(
    '''
    unit MyUnit;

    interface

    {$M+}
    {$SCOPEDENUMS ON}

    type
      MainModule = class;

      MainModule = class
      public type
        [EnumValue('if')]
        MyEnum = (&if);
      end;

    implementation

    end.

    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.IfTheMethodHasInvalidCharacteresNameMustFormatTheNameToRemoveThis;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      var InterfaceType := FImporter.CreateInterfaceType(Schema.CurrentUnit, 'MainInterface');

      FImporter.CreateServiceMethod(InterfaceType, '%invalid.name@for|method.', nil);
    end;

  FImporter.Import(FConfiguration);

  LinesCompareUnitDeclaration(
    '''
      MainInterface = interface
        ['{100D96E2-C832-EAE7-CD9F-433D0A835F8B}']
        procedure InvalidNameForMethod;
      end;
    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.IfTheMethodHasParameterMustLoadInTheProcedureOfTheGeneretedUnit;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      var InterfaceType := FImporter.CreateInterfaceType(Schema.CurrentUnit, 'MainInterface');

      var MyMethod := FImporter.CreateServiceMethod(InterfaceType, 'MyMethod', nil);

      FImporter.CreateParameter(MyMethod, 'MyParameter', FImporter.BuildInTypes[TBuildInType.IntegerType]);
    end;

  FImporter.Import(FConfiguration);

  LinesCompareUnitDeclaration(
    '''
      MainInterface = interface
        ['{100D96E2-C832-EAE7-CD9F-433D0A835F8B}']
        procedure MyMethod(const MyParameter: System.Integer);
      end;
    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.IfTheOutputFolderDoesntExistsMustCreateTheFolder;
begin
  FConfiguration.OutputFolder := FConfiguration.OutputFolder + 'MyFolder\MyFolder';

  Assert.WillNotRaise(
    procedure
    begin
      FImporter.Import(FConfiguration);
    end);
end;

procedure TSchemaImporterTest.IfTheOutputFolderIsARelativePathMustLoadTheRealPathWithTheFileConfigurationPath;
begin
  var Converter := TSchemaConverterMock.Create;
  FConfiguration.OutputFolder := '.\';
  var OutputPath := CurrentTestFolder + 'RelativePath\';
  TSchemaImporter.Converters[TSchemaType.OpenAPI30] := Converter;

  var FileName := OutputPath + 'MyConfiguration.json';

  ForceDirectories(OutputPath);

  SaveConfigurationFile(FileName);

  FImporter.Import(FileName);

  Assert.IsTrue(TFile.Exists(OutputPath + 'MyUnit.pas'));
end;

procedure TSchemaImporterTest.IfTheParameterNameHasInvalidCharacteresMustFormatTheNameToAvoidProblems;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      var InterfaceType := FImporter.CreateInterfaceType(Schema.CurrentUnit, 'MainInterface');

      var MyMethod := FImporter.CreateServiceMethod(InterfaceType, 'MyMethod', nil);

      FImporter.CreateParameter(MyMethod, '%invalid.name@for|parameter.', InterfaceType);
    end;

  FImporter.Import(FConfiguration);

  LinesCompareUnitDeclaration(
    '''
      MainInterface = interface
        ['{100D96E2-C832-EAE7-CD9F-433D0A835F8B}']
        procedure MyMethod(const InvalidNameForParameter: MyUnit.MainInterface);
      end;
    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.IfTheSchemaFileIsARelativePathMustLoadTheFullPathFromFolderInTheConfigurationFileName;
begin
  var ConfigFileFolder := CurrentTestFolder;
  var Converter := TSchemaConverterMock.Create;
  var SchemaFileName := '.\RelativePath\SchemaFile.txt';
  TSchemaImporter.Converters[TSchemaType.OpenAPI20] := Converter;

  var ConfigFileName := ConfigFileFolder + 'MyConfiguration.json';

  Converter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      if Schema.MainClass.Name = 'MainModule' then
        Assert.AreEqual('My schema', Schema.SchemaText);
    end;

  ForceDirectories(ConfigFileFolder);

  FConfiguration.Units[0].SchemaFiles[0].FileName := SchemaFileName;

  ForceDirectories(ExtractFilePath(ConfigFileFolder + SchemaFileName));

  TFile.WriteAllText(ConfigFileFolder + SchemaFileName, 'My schema');

  SaveConfigurationFile(ConfigFileName);

  FImporter.Import(ConfigFileName);
end;

procedure TSchemaImporterTest.IfTheTryFindTypeFoundTheTypeMustReturnTrue;
begin
  var ParentModule := TTypeUnitDefinition.Create;
  var TypeDefinition: TTypeDefinition;

  var CurrentClassDefinition := FImporter.CreateClassType(ParentModule, 'AClassName');

  FImporter.AddNamespace('My Namespace', 'my');

  FImporter.AddType('My Namespace', CurrentClassDefinition);

  Assert.IsTrue(FImporter.TryFindType('My Namespace', 'AClassName', TypeDefinition));

  ParentModule.Free;
end;

procedure TSchemaImporterTest.IfTheTypeDoesntHaveTheParentModuleLoadedMustRaiseAnError;
begin
  var SimpleType := TTypeDefinition.Create;

  Assert.WillRaise(
    procedure
    begin
      if SimpleType.ParentModule <> nil then;
    end, ETypeWithoutParentModule);

  SimpleType.Free;
end;

procedure TSchemaImporterTest.IfTheTypeIsntFoundMustRaiseAnError;
begin
  FImporter.AddNamespace('My Namespace', 'my');

  Assert.WillRaise(
    procedure
    begin
      FImporter.FindType('My Namespace', 'AClassName');
    end, ETypeNotFound);
end;

procedure TSchemaImporterTest.IfTheUnitConfigurationDoesntHaveAConfiguredFiledMustRaiseAnError;
begin
  for var SchemaFile in FConfiguration.Units[1].SchemaFiles do
    SchemaFile.Free;

  FConfiguration.Units[1].SchemaFiles := nil;

  Assert.WillRaise(
    procedure
    begin
      FImporter.Import(FConfiguration);
    end, EUnitConfigurationWithoutSchemaFiles);
end;

procedure TSchemaImporterTest.IfTheUnitSchemaFileDontHaveTheFileNameLoadedMustRaiseAnError;
begin
  FConfiguration.Units[1].SchemaFiles[1].FileName := EmptyStr;

  Assert.WillRaise(
    procedure
    begin
      FImporter.Import(FConfiguration);
    end, ESchemaFileConfigurationWithoutFileName);
end;

procedure TSchemaImporterTest.IfTheUnitSchemaFileDontHaveTheMainModuleNameLoadedMustRaiseAnError;
begin
  FConfiguration.Units[1].SchemaFiles[1].MainModuleName := EmptyStr;

  Assert.WillRaise(
    procedure
    begin
      FImporter.Import(FConfiguration);
    end, ESchemaFileConfigurationWithoutMainModuleName);
end;

procedure TSchemaImporterTest.IfTheUnitSchemaFileDontHaveTheSchemaTypeLoadedMustRaiseAnError;
begin
  FConfiguration.Units[1].SchemaFiles[1].SchemaType := TSchemaType.Undefined;

  Assert.WillRaise(
    procedure
    begin
      FImporter.Import(FConfiguration);
    end, ESchemaFileConfigurationWithoutSchemaType);
end;

procedure TSchemaImporterTest.LinesCompareUnitDeclaration(const LinesToCompare: String; const UnitConfiguration: TUnitConfiguration);

  function FormatFileName(const UnitConfiguration: TUnitConfiguration): String;
  begin
    Result := Format('%s\%s.pas', [FConfiguration.OutputFolder, UnitConfiguration.Name]);
  end;

begin
  var CurrentLine: NativeInt := 0;
  var Lines := TStringList.Create;
  var UnitFile := TStringList.Create;

  Lines.Text := LinesToCompare;

  UnitFile.LoadFromFile(FormatFileName(UnitConfiguration));

  for var A := 0 to Pred(UnitFile.Count) do
    if CurrentLine = Lines.Count then
      Break
    else if UnitFile[A] = Lines[CurrentLine] then
      Inc(CurrentLine)
    else
      CurrentLine := 0;

  try
    Assert.AreEqual(CurrentLine, Lines.Count);
  except
    Assert.AreEqual(LinesToCompare, UnitFile.Text);
  end;

  Lines.Free;

  UnitFile.Free;
end;

procedure TSchemaImporterTest.MustAddTheClassTypeInTheClassesListFromParentModule;
begin
  var ParentModule := TTypeUnitDefinition.Create;

  FImporter.CreateClassType(ParentModule, 'MyClass');

  Assert.AreEqual(1, Length(ParentModule.Classes));

  ParentModule.Free;
end;

procedure TSchemaImporterTest.MustAddTheClassTypeInTheTypesFromTheParentModule;
begin
  var ParentModule := TTypeUnitDefinition.Create;

  FImporter.CreateClassType(ParentModule, 'MyClass');

  Assert.AreEqual(1, Length(ParentModule.Types));

  ParentModule.Free;
end;

procedure TSchemaImporterTest.MustAppendAllPropertiesInTheConfiguration;
begin
  FConfiguration.AppendProperties := [AddAppendProperty('my:MainModule', 'MyProperty', 'System:String'), AddAppendProperty('my:MainModule', 'MyProperty2', 'System:String'), AddAppendProperty('my:MainModule', 'MyProperty3', 'System:String')];

  FImporter.Import(FConfiguration);

  LinesCompareUnitDeclaration(
    '''
      published
        property MyProperty: System.String read FMyProperty write SetMyProperty stored FMyPropertyStored;
        property MyProperty2: System.String read FMyProperty2 write SetMyProperty2 stored FMyProperty2Stored;
        property MyProperty3: System.String read FMyProperty3 write SetMyProperty3 stored FMyProperty3Stored;
      end;
    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.MustAppendTheBodyAttributeToTheParameterHasExpected;
begin
  var Parameter := TTypeParameterDefinition.Create;

  var Attribute := FImporter.CreateBodyAttribute(Parameter);

  Assert.AreEqual(1, Length(Parameter.Attributes));

  Assert.AreEqual(Attribute, Parameter.Attributes[0]);

  Parameter.Free;
end;

procedure TSchemaImporterTest.MustAppendTheClassInTheTypesArrayFromTheMainClass;
begin
  var MainClass := TTypeClassDefinition.Create;

  FImporter.CreateReferenceType(MainClass, 'My Reference', 'My Namespace', 'myReference');

  Assert.AreEqual(1, Length(MainClass.Types));

  MainClass.Free;
end;

procedure TSchemaImporterTest.MustAppendTheDeleteAttributeInTheMethod;
begin
  var Method := TTypeMethodDefinition.Create;

  var Attribute := FImporter.CreateDeleteAttribute(Method);

  Assert.AreEqual(1, Length(Method.Attributes));

  Assert.AreEqual(Attribute, Method.Attributes[0]);

  Method.Free;
end;

procedure TSchemaImporterTest.MustAppendTheFlatAttributeToTheParameterHasExpected;
begin
  var Parameter := TTypeParameterDefinition.Create;

  var Attribute := FImporter.CreateFlatAttribute(Parameter);

  Assert.AreEqual('Flat', Attribute.Declaration);

  Parameter.Free;
end;

procedure TSchemaImporterTest.MustAppendTheFormURLEncodedAttributeToTheParameterHasExpected;
begin
  var Parameter := TTypeParameterDefinition.Create;

  var Attribute := FImporter.CreateFormURLEncodedAttribute(Parameter);

  Assert.AreEqual('FormURLEncoded', Attribute.Declaration);

  Parameter.Free;
end;

procedure TSchemaImporterTest.MustAppendTheGetAttributeInTheMethod;
begin
  var Method := TTypeMethodDefinition.Create;

  var Attribute := FImporter.CreateGetAttribute(Method);

  Assert.AreEqual(1, Length(Method.Attributes));

  Assert.AreEqual(Attribute, Method.Attributes[0]);

  Method.Free;
end;

procedure TSchemaImporterTest.MustAppendTheHeaderValueAttributeToTheParameterHasExpected;
begin
  var Parameter := TTypeParameterDefinition.Create;

  var Attribute := FImporter.CreateHeaderValueAttribute(Parameter, 'MyHeader');

  Assert.AreEqual('HeaderValue(''MyHeader'')', Attribute.Declaration);

  Parameter.Free;
end;

procedure TSchemaImporterTest.MustAppendTheJSONAttributeToTheParameterHasExpected;
begin
  var Parameter := TTypeParameterDefinition.Create;

  var Attribute := FImporter.CreateJSONAttribute(Parameter);

  Assert.AreEqual('JSON', Attribute.Declaration);

  Parameter.Free;
end;

procedure TSchemaImporterTest.MustAppendTheMethodInTheMethodListOfTheInterfaceType;
begin
  var InterfaceType := TTypeInterfaceDefinition.Create;

  FImporter.CreateServiceMethod(InterfaceType, 'MyMethod', nil);

  Assert.AreEqual(1, Length(InterfaceType.Methods));

  InterfaceType.Free;
end;

procedure TSchemaImporterTest.MustAppendTheMultiPartFormDataAttributeToTheParameterHasExpected;
begin
  var Parameter := TTypeParameterDefinition.Create;

  var Attribute := FImporter.CreateMultiPartFormDataAttribute(Parameter);

  Assert.AreEqual('MultiPartFormData', Attribute.Declaration);

  Parameter.Free;
end;

procedure TSchemaImporterTest.MustAppendTheOptionsAttributeInTheMethod;
begin
  var Method := TTypeMethodDefinition.Create;

  var Attribute := FImporter.CreateOptionsAttribute(Method);

  Assert.AreEqual(1, Length(Method.Attributes));

  Assert.AreEqual(Attribute, Method.Attributes[0]);

  Method.Free;
end;

procedure TSchemaImporterTest.MustAppendTheParameterInTheParametersListOfTheMethod;
begin
  var ParentMethod := TTypeMethodDefinition.Create;

  var ParameterDefinition := FImporter.CreateParameter(ParentMethod, 'MyParameter', FImporter.BuildInTypes[TBuildInType.IntegerType]);

  Assert.AreEqual(1, Length(ParentMethod.Parameters));

  Assert.AreEqual(ParameterDefinition, ParentMethod.Parameters[0]);

  ParentMethod.Free;
end;

procedure TSchemaImporterTest.MustAppendThePatchAttributeInTheMethod;
begin
  var Method := TTypeMethodDefinition.Create;

  var Attribute := FImporter.CreatePatchAttribute(Method);

  Assert.AreEqual(1, Length(Method.Attributes));

  Assert.AreEqual(Attribute, Method.Attributes[0]);

  Method.Free;
end;

procedure TSchemaImporterTest.MustAppendThePathAttributeToTheParameterHasExpected;
begin
  var Parameter := TTypeParameterDefinition.Create;

  var Attribute := FImporter.CreatePathAttribute(Parameter);

  Assert.AreEqual(1, Length(Parameter.Attributes));

  Assert.AreEqual(Attribute, Parameter.Attributes[0]);

  Parameter.Free;
end;

procedure TSchemaImporterTest.MustAppendThePathNameAttributeToTheParameterHasExpected;
begin
  var Parameter := TTypeParameterDefinition.Create;

  var Attribute := FImporter.CreatePathNameAttribute(Parameter);

  Assert.AreEqual(1, Length(Parameter.Attributes));

  Assert.AreEqual(Attribute, Parameter.Attributes[0]);

  Parameter.Free;
end;

procedure TSchemaImporterTest.MustAppendThePostAttributeInTheMethod;
begin
  var Method := TTypeMethodDefinition.Create;

  var Attribute := FImporter.CreatePostAttribute(Method);

  Assert.AreEqual(1, Length(Method.Attributes));

  Assert.AreEqual(Attribute, Method.Attributes[0]);

  Method.Free;
end;

procedure TSchemaImporterTest.MustAppendThePropertyInTheTypeNameConfigurationHasExpected;
begin
  FConfiguration.AppendProperties := [AddAppendProperty('my:TMyClass', 'NewProperty', 'System:Integer')];

  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      if Schema.MainClass.Name = 'MainModule' then
        FImporter.AddType('My Namespace', FImporter.CreateClassType(Schema.MainClass, 'TMyClass'));
    end;

  FImporter.Import(FConfiguration);

  LinesCompareUnitDeclaration(
    '''
      MainModule = class
      public type
        TMyClass = class;

        TMyClass = class
    ''',
    FConfiguration.Units[0]);

  LinesCompareUnitDeclaration(
    '''
        published
          property NewProperty: System.Integer read FNewProperty write SetNewProperty stored FNewPropertyStored;
        end;
    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.MustAppendThePutAttributeInTheMethod;
begin
  var Method := TTypeMethodDefinition.Create;

  var Attribute := FImporter.CreatePutAttribute(Method);

  Assert.AreEqual(1, Length(Method.Attributes));

  Assert.AreEqual(Attribute, Method.Attributes[0]);

  Method.Free;
end;

procedure TSchemaImporterTest.MustAppendTheQueryAttributeToTheParameterHasExpected;
begin
  var Parameter := TTypeParameterDefinition.Create;

  var Attribute := FImporter.CreateQueryAttribute(Parameter);

  Assert.AreEqual(1, Length(Parameter.Attributes));

  Assert.AreEqual(Attribute, Parameter.Attributes[0]);

  Parameter.Free;
end;

procedure TSchemaImporterTest.MustAppendTheRemoteNameAttributeToThMethodHasExpected;
begin
  var Method := TTypeMethodDefinition.Create;

  var Attribute := FImporter.CreateRemoteNameAttribute(Method, 'Name');

  Assert.AreEqual(1, Length(Method.Attributes));

  Assert.AreEqual(Attribute, Method.Attributes[0]);

  Method.Free;
end;

procedure TSchemaImporterTest.MustAppendTheUnitNameBeforeTheTypeNameToAvoidDuplicateNames;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      Schema.MainClass.AddProperty('MyProperty', FImporter.BuildInTypes[TBuildInType.IntegerType]);
    end;

  FImporter.Import(FConfiguration);

  CompareUnitDeclaration(
    '''
    unit MyUnit;

    interface

    {$M+}

    type
      MainModule = class;

      MainModule = class
      private
        FMyProperty: System.Integer;
      published
        property MyProperty: System.Integer read FMyProperty write FMyProperty;
      end;

    implementation

    end.

    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.MustAppenTheClassInTheValueOfTheTypes;
begin
  var ParentModule := TTypeUnitDefinition.Create;

  var ClassDefinition := FImporter.CreateClassType(ParentModule, 'AClassName');

  FImporter.AddNamespace('My Namespace', 'my');

  FImporter.AddType('My Namespace', ClassDefinition);

  Assert.AreEqual(ClassDefinition, FImporter.Types['my:AClassName']);

  ParentModule.Free;
end;

procedure TSchemaImporterTest.MustCreateTheMainClassWithTheNameInTheSchemaFileConfiguration;
begin
  var Converter := TSchemaConverterMock.Create;
  FConfiguration.Units[0].SchemaFiles[0].MainModuleName := 'MyMainClassName';
  FConfiguration.Units[0].SchemaFiles[0].SchemaType := TSchemaType.OpenAPI30;
  TSchemaImporter.Converters[TSchemaType.OpenAPI30] := Converter;

  Converter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      Assert.AreEqual('MyMainClassName', Schema.MainClass.Name);
    end;

  FImporter.Import(FConfiguration);
end;

procedure TSchemaImporterTest.MustDeclareAllEnumerationsInTheClassDefinition;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      var Enumerator := FImporter.CreateEnumeratorType(Schema.MainClass, 'MyEnumerator');

      Enumerator.AddEnumeration('a');

      Enumerator.AddEnumeration('b');

      Enumerator.AddEnumeration('c');

      Enumerator := FImporter.CreateEnumeratorType(Schema.MainClass, 'MyEnumerator2');

      Enumerator.AddEnumeration('a');

      Enumerator.AddEnumeration('b');

      Enumerator.AddEnumeration('c');
    end;

  FImporter.Import(FConfiguration);

  CompareUnitDeclaration(
    '''
    unit MyUnit;

    interface

    {$M+}
    {$SCOPEDENUMS ON}

    type
      MainModule = class;

      MainModule = class
      public type
        MyEnumerator = (a, b, c);

        MyEnumerator2 = (a, b, c);
      end;

    implementation

    end.

    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.MustDeclareAllIsStoredPropertiesInAlphabeticalOrder;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      Schema.MainClass.AddProperty('JJJ', FImporter.BuildInTypes[TBuildInType.IntegerType]).Optional := True;
      Schema.MainClass.AddProperty('ZZZ', FImporter.BuildInTypes[TBuildInType.IntegerType]).Optional := True;
      Schema.MainClass.AddProperty('AAA', FImporter.BuildInTypes[TBuildInType.IntegerType]).Optional := True;
    end;

  FImporter.Import(FConfiguration);

  LinesCompareUnitDeclaration(
    '''
    unit MyUnit;

    interface

    {$M+}

    type
      MainModule = class;

      MainModule = class
      private
        FAAA: System.Integer;
        FAAAStored: Boolean;
        FJJJ: System.Integer;
        FJJJStored: Boolean;
        FZZZ: System.Integer;
        FZZZStored: Boolean;
        procedure SetAAA(const Value: System.Integer);
        procedure SetJJJ(const Value: System.Integer);
        procedure SetZZZ(const Value: System.Integer);
      public
        property IsAAAStored: Boolean read FAAAStored;
        property IsJJJStored: Boolean read FJJJStored;
        property IsZZZStored: Boolean read FZZZStored;
      published
        property JJJ: System.Integer read FJJJ write SetJJJ stored FJJJStored;
        property ZZZ: System.Integer read FZZZ write SetZZZ stored FZZZStored;
        property AAA: System.Integer read FAAA write SetAAA stored FAAAStored;
      end;

    implementation

    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.MustDeclareAllPropertiesOfTheClassHasExpected;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      Schema.MainClass.AddProperty('MyProperty', FImporter.BuildInTypes[TBuildInType.IntegerType]);
      Schema.MainClass.AddProperty('MyProperty2', FImporter.BuildInTypes[TBuildInType.IntegerType]);
      Schema.MainClass.AddProperty('MyProperty3', FImporter.BuildInTypes[TBuildInType.IntegerType]);
    end;

  FImporter.Import(FConfiguration);

  CompareUnitDeclaration(
    '''
    unit MyUnit;

    interface

    {$M+}

    type
      MainModule = class;

      MainModule = class
      private
        FMyProperty: System.Integer;
        FMyProperty2: System.Integer;
        FMyProperty3: System.Integer;
      published
        property MyProperty: System.Integer read FMyProperty write FMyProperty;
        property MyProperty2: System.Integer read FMyProperty2 write FMyProperty2;
        property MyProperty3: System.Integer read FMyProperty3 write FMyProperty3;
      end;

    implementation

    end.

    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.MustLoadAHashValueForTheInterfaceNameAndLoadTheGUIDIdentificationWithTheHashValue;
begin
  FConfiguration.Units[0].SchemaFiles[0].ServiceInterfaceName := 'MainInterface';

  FImporter.Import(FConfiguration);

  LinesCompareUnitDeclaration(
    '''
      MainInterface = interface
        ['{100D96E2-C832-EAE7-CD9F-433D0A835F8B}']
      end;
    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.MustLoadAllAttributesFromTheMethodInTheGeneratedUnit;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      var InterfaceType := FImporter.CreateInterfaceType(Schema.CurrentUnit, 'MainInterface');

      var MyMethod := FImporter.CreateServiceMethod(InterfaceType, 'MyMethod', nil);

      FImporter.CreateDeleteAttribute(MyMethod);
      FImporter.CreateGetAttribute(MyMethod);
      FImporter.CreatePatchAttribute(MyMethod);
      FImporter.CreatePostAttribute(MyMethod);
      FImporter.CreatePutAttribute(MyMethod);
      FImporter.CreateOptionsAttribute(MyMethod);
    end;

  FImporter.Import(FConfiguration);

  LinesCompareUnitDeclaration(
    '''
      MainInterface = interface
        ['{100D96E2-C832-EAE7-CD9F-433D0A835F8B}']
        [Delete, Get, Patch, Post, Put, Options]
        procedure MyMethod;
      end;
    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.MustLoadTheArrayInTheTypeOfTheParentModule;
begin
  var MainClass := TTypeClassDefinition.Create;
  var ArrayType := TTypeDefinition.Create;

  FImporter.CreateArrayType(MainClass, ArrayType);

  Assert.AreEqual(1, Length(MainClass.Types));

  ArrayType.Free;

  MainClass.Free;
end;

procedure TSchemaImporterTest.MustLoadTheArrayTypeItemWithTheParameter;
begin
  var MainClass := TTypeClassDefinition.Create;
  var ArrayType := TTypeDefinition.Create;

  Assert.AreEqual(ArrayType, FImporter.CreateArrayType(MainClass, ArrayType).ArrayType);

  ArrayType.Free;

  MainClass.Free;
end;

procedure TSchemaImporterTest.MustLoadTheClassNameWithTheValueInTheParameter;
begin
  var ParentModule := TTypeUnitDefinition.Create;

  var ClassDefinition := FImporter.CreateClassType(ParentModule, 'MyClass');

  Assert.AreEqual('MyClass', ClassDefinition.Name);

  ParentModule.Free;
end;

procedure TSchemaImporterTest.MustLoadTheEnumeratorNameWithTheParameter;
begin
  var ParentModule := TTypeUnitDefinition.Create;

  var Enumerator := FImporter.CreateEnumeratorType(ParentModule, 'MyEnumerator');

  Assert.AreEqual('MyEnumerator', Enumerator.Name);

  ParentModule.Free;
end;

procedure TSchemaImporterTest.MustLoadTheFieldsDefinitionInAlphabeticalOrder;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      Schema.MainClass.AddProperty('JJJ', FImporter.BuildInTypes[TBuildInType.IntegerType]);
      Schema.MainClass.AddProperty('ZZZ', FImporter.BuildInTypes[TBuildInType.IntegerType]);
      Schema.MainClass.AddProperty('AAA', FImporter.BuildInTypes[TBuildInType.IntegerType]);
    end;

  FImporter.Import(FConfiguration);

  CompareUnitDeclaration(
    '''
    unit MyUnit;

    interface

    {$M+}

    type
      MainModule = class;

      MainModule = class
      private
        FAAA: System.Integer;
        FJJJ: System.Integer;
        FZZZ: System.Integer;
      published
        property JJJ: System.Integer read FJJJ write FJJJ;
        property ZZZ: System.Integer read FZZZ write FZZZ;
        property AAA: System.Integer read FAAA write FAAA;
      end;

    implementation

    end.

    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.MustLoadTheForwardClassDeclarationInTheUnitDeclaration;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)

      procedure AddClass(const Name: String);
      begin
        FImporter.CreateClassType(Schema.MainClass, Name);
      end;

    begin
      AddClass('TMyClass');

      AddClass('TMyClass2');

      AddClass('TMyClass3');
    end;

  FImporter.Import(FConfiguration);

  CompareUnitDeclaration(
    '''
    unit MyUnit;

    interface

    {$M+}

    type
      MainModule = class;

      MainModule = class
      public type
        TMyClass = class;
        TMyClass2 = class;
        TMyClass3 = class;

        TMyClass = class
        end;

        TMyClass2 = class
        end;

        TMyClass3 = class
        end;
      end;

    implementation

    end.

    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.MustLoadTheImporterPropertyToAvoidError;
begin
  Assert.WillNotRaise(
    procedure
    begin
      FImporter.Import(FConfiguration);
    end);
end;

procedure TSchemaImporterTest.MustLoadTheNameInTheMethodCreated;
begin
  var InterfaceType := TTypeInterfaceDefinition.Create;
  var MyMethod := FImporter.CreateServiceMethod(InterfaceType, 'MyMethod', nil);

  Assert.AreEqual('MyMethod', MyMethod.Name);

  InterfaceType.Free;
end;

procedure TSchemaImporterTest.MustLoadTheNamespaceInTheReferenceClassWithTheParameterValue;
begin
  var MainClass := TTypeClassDefinition.Create;
  var TypeReference := FImporter.CreateReferenceType(MainClass, 'My Reference', 'My Namespace', 'myReference');

  Assert.AreEqual('My Namespace', TypeReference.Namespace);

  MainClass.Free;
end;

procedure TSchemaImporterTest.MustLoadTheParameterNameHasExpected;
begin
  var ParentMethod := TTypeMethodDefinition.Create;

  var ParameterDefinition := FImporter.CreateParameter(ParentMethod, 'MyParameter', FImporter.BuildInTypes[TBuildInType.IntegerType]);

  Assert.AreEqual('MyParameter', ParameterDefinition.Name);

  ParentMethod.Free;
end;

procedure TSchemaImporterTest.MustLoadTheParameterTypeWhenCreate;
begin
  var ParentMethod := TTypeMethodDefinition.Create;
  var TypeDefinition := TTypeDefinition.Create;

  var ParameterDefinition := FImporter.CreateParameter(ParentMethod, 'MyParameter', TypeDefinition);

  Assert.AreEqual(TypeDefinition, ParameterDefinition.ParameterType);

  ParentMethod.Free;

  TypeDefinition.Free;
end;

procedure TSchemaImporterTest.MustLoadTheParentModuleOfTheEnumeratorWithTheParameter;
begin
  var ParentModule := TTypeUnitDefinition.Create;

  var Enumerator := FImporter.CreateEnumeratorType(ParentModule, 'MyEnumerator');

  Assert.AreEqual(ParentModule, Enumerator.ParentModule);

  ParentModule.Free;
end;

procedure TSchemaImporterTest.MustLoadTheParentModulePropertyFromTheClassType;
begin
  var ParentModule := TTypeUnitDefinition.Create;

  var ClassDefinition := FImporter.CreateClassType(ParentModule, 'MyClass');

  Assert.AreEqual(ParentModule, ClassDefinition.ParentModule);

  ParentModule.Free;
end;

procedure TSchemaImporterTest.MustLoadTheParentModuleWithTheMainClassVariable;
begin
  var MainClass := TTypeClassDefinition.Create;
  var TypeReference := FImporter.CreateReferenceType(MainClass, 'My Reference', 'My Namespace', 'myReference');

  Assert.AreEqual(MainClass, TypeReference.ParentModule);

  MainClass.Free;
end;

procedure TSchemaImporterTest.MustLoadTheParentModuleWithTheValueInTheParameter;
begin
  var MainClass := TTypeClassDefinition.Create;
  var ArrayType := TTypeDefinition.Create;

  Assert.AreEqual(MainClass, FImporter.CreateArrayType(MainClass, ArrayType).ParentModule);

  ArrayType.Free;

  MainClass.Free;
end;

procedure TSchemaImporterTest.MustLoadTheReferenceInfoWhenCreateTheReferenceClass;
begin
  var MainClass := TTypeClassDefinition.Create;
  var TypeReference := FImporter.CreateReferenceType(MainClass, 'My Reference', 'My Namespace', 'myReference');

  Assert.AreEqual('myReference', TypeReference.Reference);

  MainClass.Free;
end;

procedure TSchemaImporterTest.MustLoadTheReferenceNameInTheTypeNameWhenCreateTheReference;
begin
  var MainClass := TTypeClassDefinition.Create;
  var TypeReference := FImporter.CreateReferenceType(MainClass, 'My Reference', 'My Namespace', 'myReference');

  Assert.AreEqual('My Reference', TypeReference.Name);

  MainClass.Free;
end;

procedure TSchemaImporterTest.MustLoadTheReturnTypeFromTheMethod;
begin
  var InterfaceType := TTypeInterfaceDefinition.Create;
  var MyMethod := FImporter.CreateServiceMethod(InterfaceType, 'MyMethod', InterfaceType);

  Assert.AreEqual(InterfaceType, MyMethod.ReturnValue);

  InterfaceType.Free;
end;

procedure TSchemaImporterTest.MustSaveAllUnitsInTheOutputFolderHasExpected;
begin
  FImporter.Import(FConfiguration);

  Assert.IsTrue(TFile.Exists(Format('%s\%s.pas', [FConfiguration.OutputFolder, FConfiguration.Units[0].Name])));
  Assert.IsTrue(TFile.Exists(Format('%s\%s.pas', [FConfiguration.OutputFolder, FConfiguration.Units[1].Name])));
end;

procedure TSchemaImporterTest.NeedToGroupTheAddFunctionsAndTheIsStoredFunctions;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      Schema.MainClass.AddProperty('MyProp', FImporter.CreateArrayType(Schema.MainClass, FImporter.BuildInTypes[TBuildInType.IntegerType])).Optional := True;
      Schema.MainClass.AddProperty('MyProp2', FImporter.CreateArrayType(Schema.MainClass, FImporter.BuildInTypes[TBuildInType.IntegerType])).Optional := True;
      Schema.MainClass.AddProperty('MyProp3', FImporter.CreateArrayType(Schema.MainClass, FImporter.BuildInTypes[TBuildInType.IntegerType])).Optional := True;
    end;

  FImporter.Import(FConfiguration);

  CompareUnitDeclaration(
    '''
    unit MyUnit;

    interface

    {$M+}

    type
      MainModule = class;

      MainModule = class
      private
        FMyProp: System.TArray<System.Integer>;
        FMyPropStored: Boolean;
        FMyProp2: System.TArray<System.Integer>;
        FMyProp2Stored: Boolean;
        FMyProp3: System.TArray<System.Integer>;
        FMyProp3Stored: Boolean;
        procedure SetMyProp(const Value: System.TArray<System.Integer>);
        procedure SetMyProp2(const Value: System.TArray<System.Integer>);
        procedure SetMyProp3(const Value: System.TArray<System.Integer>);
      public
        procedure AddMyProp(const Value: System.Integer);
        procedure AddMyProp2(const Value: System.Integer);
        procedure AddMyProp3(const Value: System.Integer);
        property IsMyPropStored: Boolean read FMyPropStored;
        property IsMyProp2Stored: Boolean read FMyProp2Stored;
        property IsMyProp3Stored: Boolean read FMyProp3Stored;
      published
        property MyProp: System.TArray<System.Integer> read FMyProp write SetMyProp stored FMyPropStored;
        property MyProp2: System.TArray<System.Integer> read FMyProp2 write SetMyProp2 stored FMyProp2Stored;
        property MyProp3: System.TArray<System.Integer> read FMyProp3 write SetMyProp3 stored FMyProp3Stored;
      end;

    implementation

    { MainModule }

    procedure MainModule.AddMyProp(const Value: System.Integer);
    begin
      MyProp := MyProp + [Value];
    end;

    procedure MainModule.AddMyProp2(const Value: System.Integer);
    begin
      MyProp2 := MyProp2 + [Value];
    end;

    procedure MainModule.AddMyProp3(const Value: System.Integer);
    begin
      MyProp3 := MyProp3 + [Value];
    end;

    procedure MainModule.SetMyProp(const Value: System.TArray<System.Integer>);
    begin
      FMyProp := Value;
      FMyPropStored := True;
    end;

    procedure MainModule.SetMyProp2(const Value: System.TArray<System.Integer>);
    begin
      FMyProp2 := Value;
      FMyProp2Stored := True;
    end;

    procedure MainModule.SetMyProp3(const Value: System.TArray<System.Integer>);
    begin
      FMyProp3 := Value;
      FMyProp3Stored := True;
    end;

    end.

    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.OnlyArrayWithAClassDefinitionMustDeclareTheDestroyProcedureInPublicSection;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      Schema.MainClass.AddProperty('MyProperty', FImporter.CreateArrayType(Schema.MainClass, FImporter.BuildInTypes[TBuildInType.IntegerType]));
    end;

  FImporter.Import(FConfiguration);

  LinesCompareUnitDeclaration(
    '''
    type
      MainModule = class;

      MainModule = class
      private
        FMyProperty: System.TArray<System.Integer>;
      public
        procedure AddMyProperty(const Value: System.Integer);
    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.OnlyDynamicPropertiesWithAClassDefinitionMustCreateTheDestroyItemsSection;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      Schema.MainClass.AddProperty('MyProperty', FImporter.CreateDynamicPropertyType(Schema.MainClass, FImporter.BuildInTypes[TBuildInType.IntegerType]));

      Schema.MainClass.AddProperty('MyProperty2', FImporter.CreateDynamicPropertyType(Schema.MainClass, FImporter.BuildInTypes[TBuildInType.IntegerType]));

      Schema.MainClass.AddProperty('MyProperty3', FImporter.CreateDynamicPropertyType(Schema.MainClass, Schema.MainClass));
    end;

  FImporter.Import(FConfiguration);

  LinesCompareUnitDeclaration(
    '''
    implementation

    { MainModule }

    destructor MainModule.Destroy;
    begin
      for var Item in FMyProperty3 do
        Item.Value.Free;

      inherited;
    end;

    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.OnlyDynamicPropertyWithAClassDefinitionMustDeclareTheDestroyProcedureInPublicSection;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      Schema.MainClass.AddProperty('MyProperty', FImporter.CreateDynamicPropertyType(Schema.MainClass, FImporter.BuildInTypes[TBuildInType.IntegerType]));
    end;

  FImporter.Import(FConfiguration);

  LinesCompareUnitDeclaration(
    '''
    type
      MainModule = class;

      MainModule = class
      private
        FMyProperty: Blue.Print.Types.TDynamicProperty<System.Integer>;
      public
        procedure AddMyProperty(const Name: System.String; const Value: System.Integer);
    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.OnlyPropertiesWithAClassDefinitionMustHaveTheFreeImplementation;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      Schema.MainClass.AddProperty('MyProperty', FImporter.BuildInTypes[TBuildInType.IntegerType]);
      Schema.MainClass.AddProperty('MyProperty2', FImporter.BuildInTypes[TBuildInType.IntegerType]);
      Schema.MainClass.AddProperty('MyProperty3', Schema.MainClass);
    end;

  FImporter.Import(FConfiguration);

  LinesCompareUnitDeclaration(
    '''
    { MainModule }

    destructor MainModule.Destroy;
    begin
      FMyProperty3.Free;

      inherited;
    end;
    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.SaveConfigurationFile(const FileName: String);
begin
  var OutputPath := ExtractFilePath(FileName);

  ForceDirectories(OutputPath);

  var Stream := (TBluePrintSerializer.Create as IBluePrintSerializer).Serialize(CONTENTTYPE_APPLICATION_JSON, FConfiguration) as TMemoryStream;

  Stream.SaveToFile(FileName);

  Stream.Free;
end;

procedure TSchemaImporterTest.Setup;

  function CreateUnit(const Name: String; const SchemaFiles: TArray<TSchemaFileConfiguration>): TUnitConfiguration;
  begin
    Result := TUnitConfiguration.Create;
    Result.Name := Name;
    Result.SchemaFiles := SchemaFiles;
  end;

  function CreateSchemaFile(const MainModuleName: String): TSchemaFileConfiguration;
  begin
    Result := TSchemaFileConfiguration.Create;
    Result.FileName := GenerateTempFileName;
    Result.MainModuleName := MainModuleName;
    Result.SchemaType := TSchemaType.OpenAPI20;

    TFile.WriteAllText(Result.FileName, EmptyStr);
  end;

begin
  inherited;

  FConfiguration := TConfiguration.Create;
  FConfiguration.Namespaces := [CreateNamespace('My Namespace', 'my')];
  FConfiguration.OutputFolder := CurrentTestFolder;
  FConfiguration.Units := [CreateUnit('MyUnit', [CreateSchemaFile('MainModule')]), CreateUnit('MyUnit2', [CreateSchemaFile('MainModule2'), CreateSchemaFile('MainModule3')])];
  FConverter := TSchemaConverterMock.Create;
  FImporter := TSchemaImporter.Create;
  TSchemaImporter.Converters[TSchemaType.OpenAPI20] := FConverter;
end;

procedure TSchemaImporterTest.SetupFixture;
begin
  CurrentTestFolder := Format('%sBlue Print Output Test\%s\', [TPath.GetTempPath, TGUID.NewGuid.ToString]);

  ForceDirectories(CurrentTestFolder);
end;

procedure TSchemaImporterTest.TearDown;
begin
  FConfiguration.Free;

  FImporter.Free;

  inherited;
end;

procedure TSchemaImporterTest.TearDownFixture;
begin
  var RemoveDirectory := CurrentTestFolder + '..\';

  if TDirectory.Exists(RemoveDirectory) then
    TDirectory.Delete(RemoveDirectory, True);
end;

procedure TSchemaImporterTest.TheAliasDeclarationMustBeLoadedAfterTheForwardClassDeclaration;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)

      function AddClass(const Name: String): TTypeClassDefinition;
      begin
        Result := FImporter.CreateClassType(Schema.MainClass, Name);
      end;

    begin
      AddClass('TMyClass');

      FImporter.CreateAliasType(Schema.MainClass, 'MyAlias', AddClass('TMyClass2'));

      AddClass('TMyClass3');
    end;

  FImporter.Import(FConfiguration);

  CompareUnitDeclaration(
    '''
    unit MyUnit;

    interface

    {$M+}

    type
      MainModule = class;

      MainModule = class
      public type
        TMyClass = class;
        TMyClass2 = class;
        TMyClass3 = class;

        MyAlias = MyUnit.MainModule.TMyClass2;

        TMyClass = class
        end;

        TMyClass2 = class
        end;

        TMyClass3 = class
        end;
      end;

    implementation

    end.

    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.TheAliasTypeMustBeDeclaredWithTheFullTypeName;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      FImporter.CreateAliasType(Schema.MainClass, 'Alias', FImporter.BuildInTypes[TBuildInType.IntegerType]);
      FImporter.CreateAliasType(Schema.MainClass, 'Alias2', FImporter.BuildInTypes[TBuildInType.ValueType]);
      FImporter.CreateAliasType(Schema.MainClass, 'Alias3', Schema.MainClass);
    end;

  FImporter.Import(FConfiguration);

  CompareUnitDeclaration(
    '''
    unit MyUnit;

    interface

    {$M+}

    type
      MainModule = class;

      MainModule = class
      public type
        Alias = System.Integer;
        Alias2 = System.Rtti.TValue;
        Alias3 = MyUnit.MainModule;
      end;

    implementation

    end.

    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.TheBodyAttributeMustLoadTheDeclarationWithTheBodyHasExpected;
begin
  var Parameter := TTypeParameterDefinition.Create;

  var Attribute := FImporter.CreateBodyAttribute(Parameter);

  Assert.AreEqual('Body', Attribute.Declaration);

  Parameter.Free;
end;

procedure TSchemaImporterTest.TheBuildInTypeMustBeLoadedWhenImportTheSchemaSpecification;
begin
  FImporter.Import(FConfiguration);

  for var BuildInType := Low(TBuildInType) to High(TBuildInType) do
    Assert.IsNotNil(FImporter.BuildInTypes[BuildInType], 'Type not registered ' + TRttiEnumerationType.GetName(BuildInType));
end;

procedure TSchemaImporterTest.TheBuildInTypesNamesMustBeHasExpected;
const
  BUILD_IN_TYPE_NAMES: array[TBuildInType] of String = ('String', 'Integer', 'Double', 'TDate', 'TTime', 'TDateTime', 'Boolean', 'TArray<%s>', 'TValue', 'TDynamicProperty<%s>');

begin
  FImporter.Import(FConfiguration);

  for var BuildInType := Low(TBuildInType) to High(TBuildInType) do
    Assert.AreEqual(BUILD_IN_TYPE_NAMES[BuildInType], FImporter.BuildInTypes[BuildInType].Name);
end;

procedure TSchemaImporterTest.TheDeleteAttributeMustHaveTheDeleteValueInTheAttributeDeclaration;
begin
  var Method := TTypeMethodDefinition.Create;

  var Attribute := FImporter.CreateDeleteAttribute(Method);

  Assert.AreEqual('Delete', Attribute.Declaration);

  Method.Free;
end;

procedure TSchemaImporterTest.TheDynamicPropertyMustBeLoadedInBluePrintTypePrefix;
begin
  var TypeDefinition: TTypeDefinition;

  FImporter.Import(FConfiguration);

  Assert.IsTrue(FImporter.TryFindTypeWithPrefix('Blue.Print.Types:' + FImporter.BuildInTypes[TBuildInType.DynamicPropertyType].Name, TypeDefinition));
end;

procedure TSchemaImporterTest.TheDynamicPropertyMustBeLoadedInTheBluePrintTypesUnit;
begin
  FImporter.Import(FConfiguration);

  Assert.AreEqual('Blue.Print.Types', FImporter.BuildInTypes[TBuildInType.DynamicPropertyType].ParentModule.Name);
end;

procedure TSchemaImporterTest.TheEnumeratorMustBeAppendedInTheEnumeratorListOfTheParentModule;
begin
  var ParentModule := TTypeUnitDefinition.Create;

  FImporter.CreateEnumeratorType(ParentModule, 'MyEnumerator');

  Assert.AreEqual(1, Length(ParentModule.Enumerations));

  ParentModule.Free;
end;

procedure TSchemaImporterTest.TheEnumeratorMustBeAppendedInTheTypesOfTheParentModule;
begin
  var ParentModule := TTypeUnitDefinition.Create;

  FImporter.CreateEnumeratorType(ParentModule, 'MyEnumerator');

  Assert.AreEqual(1, Length(ParentModule.Types));

  ParentModule.Free;
end;

procedure TSchemaImporterTest.TheFieldNameAttributeMustBeAppendedInThePropertyAttributesList;
begin
  var PropertyDefinition := TTypePropertyDefinition.Create;

  var Attribute := FImporter.CreateFieldNameType(PropertyDefinition, 'FieldName');

  Assert.AreEqual(1, Length(PropertyDefinition.Attributes));

  Assert.AreEqual(Attribute, PropertyDefinition.Attributes[0]);

  PropertyDefinition.Free;
end;

procedure TSchemaImporterTest.TheFieldNameAttributeMustLoadTheFieldNameInTheAttributeDeclaration;
begin
  var PropertyDefinition := TTypePropertyDefinition.Create;

  var Attribute := FImporter.CreateFieldNameType(PropertyDefinition, 'FieldName');

  Assert.AreEqual('FieldName(''FieldName'')', Attribute.Declaration);

  PropertyDefinition.Free;
end;

procedure TSchemaImporterTest.TheFlatAttributeMustLoadTheDeclarationWithTheFlatHasExpected;
begin
  var Parameter := TTypeParameterDefinition.Create;

  var Attribute := FImporter.CreateFlatAttribute(Parameter);

  Assert.AreEqual(1, Length(Parameter.Attributes));

  Assert.AreEqual(Attribute, Parameter.Attributes[0]);

  Parameter.Free;
end;

procedure TSchemaImporterTest.TheFormURLEncodedAttributeMustLoadTheDeclarationWithTheFormURLEncodedHasExpected;
begin
  var Parameter := TTypeParameterDefinition.Create;

  var Attribute := FImporter.CreateFormURLEncodedAttribute(Parameter);

  Assert.AreEqual(1, Length(Parameter.Attributes));

  Assert.AreEqual(Attribute, Parameter.Attributes[0]);

  Parameter.Free;
end;

procedure TSchemaImporterTest.TheFunctionFindTypeWithPrefixMustRaiseAnErrorIfNotFindTheTypeName;
begin
  Assert.WillRaise(
    procedure
    begin
      FImporter.FindTypeWithPrefix('my:MyType');
    end, ETypeNotFound);
end;

procedure TSchemaImporterTest.TheFunctionFindTypeWithPrefixMustReturnTheTypeIfItIsFound;
begin
  var ParentModule := TTypeUnitDefinition.Create;
  var TypeDefinition := FImporter.CreateAliasType(ParentModule, 'MyType', nil);

  FImporter.Types.Add('my:MyType', TypeDefinition);

  Assert.AreEqual(TypeDefinition, FImporter.FindTypeWithPrefix('my:MyType'));

  ParentModule.Free;
end;

procedure TSchemaImporterTest.TheFunctionTryFindWithPrefixMustLoadTheTypeDefinitonWithTheTypeFound;
begin
  var ParentModule := TTypeUnitDefinition.Create;
  var TypeAlias := FImporter.CreateAliasType(ParentModule, 'MyType', nil);
  var TypeDefinition: TTypeDefinition;

  FImporter.Types.Add('my:MyType', TypeAlias);

  Assert.IsTrue(FImporter.TryFindTypeWithPrefix('my:MyType', TypeDefinition));

  Assert.IsNotNil(TypeDefinition);

  Assert.AreEqual('MyType', TypeDefinition.Name);

  ParentModule.Free;
end;

procedure TSchemaImporterTest.TheFunctionTryFindWithPrefixMustReturnFalseIfNotFountTheTypeName;
begin
  var TypeDefinition: TTypeDefinition;

  Assert.IsFalse(FImporter.TryFindTypeWithPrefix('Invalid:Name', TypeDefinition));
end;

procedure TSchemaImporterTest.TheFunctionTryFindWithPrefixMustReturnTrueIfTheTypeIsFound;
begin
  var ParentModule := TTypeUnitDefinition.Create;
  var TypeDefinition: TTypeDefinition;

  FImporter.CreateAliasType(ParentModule, 'MyType', nil);

  FImporter.Types.Add('my:MyType', TypeDefinition);

  Assert.IsTrue(FImporter.TryFindTypeWithPrefix('my:MyType', TypeDefinition));

  ParentModule.Free;
end;

procedure TSchemaImporterTest.TheGetAttributeMustHaveTheGetValueInTheAttributeDeclaration;
begin
  var Method := TTypeMethodDefinition.Create;

  var Attribute := FImporter.CreateGetAttribute(Method);

  Assert.AreEqual('Get', Attribute.Declaration);

  Method.Free;
end;

procedure TSchemaImporterTest.TheHeaderValueAttributeMustLoadTheDeclarationWithTheHeaderValueHasExpected;
begin
  var Parameter := TTypeParameterDefinition.Create;

  var Attribute := FImporter.CreateHeaderValueAttribute(Parameter, 'MyHeader');

  Assert.AreEqual(1, Length(Parameter.Attributes));

  Assert.AreEqual(Attribute, Parameter.Attributes[0]);

  Parameter.Free;
end;

procedure TSchemaImporterTest.TheJSONAttributeMustLoadTheDeclarationWithTheJSONHasExpected;
begin
  var Parameter := TTypeParameterDefinition.Create;

  var Attribute := FImporter.CreateJSONAttribute(Parameter);

  Assert.AreEqual(1, Length(Parameter.Attributes));

  Assert.AreEqual(Attribute, Parameter.Attributes[0]);

  Parameter.Free;
end;

procedure TSchemaImporterTest.TheKeyValueFromTypeMustBeTheNamespaceWithTheClassNameHasExpected;
begin
  var ParentModule := TTypeUnitDefinition.Create;

  var CurrentClassDefinition := FImporter.CreateClassType(ParentModule, 'AClassName');

  FImporter.AddNamespace('My Namespace', 'my');

  FImporter.AddType('My Namespace', CurrentClassDefinition);

  Assert.AreEqual('my:AClassName', FImporter.Types.Keys.ToArray[0]);

  ParentModule.Free;
end;

procedure TSchemaImporterTest.TheMethodsDeclarationMustBeInAlphabeticalOrder;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      var InterfaceType := FImporter.CreateInterfaceType(Schema.CurrentUnit, 'MainInterface');

      FImporter.CreateServiceMethod(InterfaceType, 'JJJ', nil);
      FImporter.CreateServiceMethod(InterfaceType, 'ZZZ', nil);
      FImporter.CreateServiceMethod(InterfaceType, 'AAA', nil);
    end;

  FImporter.Import(FConfiguration);

  LinesCompareUnitDeclaration(
    '''
      MainInterface = interface
        ['{100D96E2-C832-EAE7-CD9F-433D0A835F8B}']
        procedure AAA;
        procedure JJJ;
        procedure ZZZ;
      end;
    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.TheMultiPartFormDataAttributeMustLoadTheDeclarationWithTheMultiPartFormDataHasExpected;
begin
  var Parameter := TTypeParameterDefinition.Create;

  var Attribute := FImporter.CreateMultiPartFormDataAttribute(Parameter);

  Assert.AreEqual(1, Length(Parameter.Attributes));

  Assert.AreEqual(Attribute, Parameter.Attributes[0]);

  Parameter.Free;
end;

procedure TSchemaImporterTest.TheOptionsAttributeMustHaveTheOptionsValueInTheAttributeDeclaration;
begin
  var Method := TTypeMethodDefinition.Create;

  var Attribute := FImporter.CreateOptionsAttribute(Method);

  Assert.AreEqual('Options', Attribute.Declaration);

  Method.Free;
end;

procedure TSchemaImporterTest.TheParameterTypeMustFormatTheFullTypeName;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      var InterfaceType := FImporter.CreateInterfaceType(Schema.CurrentUnit, 'MainInterface');

      var MyMethod := FImporter.CreateServiceMethod(InterfaceType, 'MyMethod', nil);

      FImporter.CreateParameter(MyMethod, 'MyParameter', InterfaceType);
    end;

  FImporter.Import(FConfiguration);

  LinesCompareUnitDeclaration(
    '''
      MainInterface = interface
        ['{100D96E2-C832-EAE7-CD9F-433D0A835F8B}']
        procedure MyMethod(const MyParameter: MyUnit.MainInterface);
      end;
    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.ThePatchAttributeMustHaveThePatchValueInTheAttributeDeclaration;
begin
  var Method := TTypeMethodDefinition.Create;

  var Attribute := FImporter.CreatePatchAttribute(Method);

  Assert.AreEqual('Patch', Attribute.Declaration);

  Method.Free;
end;

procedure TSchemaImporterTest.ThePathAttributeMustLoadTheDeclarationWithThePathHasExpected;
begin
  var Parameter := TTypeParameterDefinition.Create;

  var Attribute := FImporter.CreatePathAttribute(Parameter);

  Assert.AreEqual('Path', Attribute.Declaration);

  Parameter.Free;
end;

procedure TSchemaImporterTest.ThePathNameAttributeMustLoadTheDeclarationWithThePathNameHasExpected;
begin
  var Parameter := TTypeParameterDefinition.Create;

  var Attribute := FImporter.CreatePathNameAttribute(Parameter);

  Assert.AreEqual('PathName', Attribute.Declaration);

  Parameter.Free;
end;

procedure TSchemaImporterTest.ThePostAttributeMustHaveThePostValueInTheAttributeDeclaration;
begin
  var Method := TTypeMethodDefinition.Create;

  var Attribute := FImporter.CreatePostAttribute(Method);

  Assert.AreEqual('Post', Attribute.Declaration);

  Method.Free;
end;

procedure TSchemaImporterTest.ThePublicTypeDeclarationMustBeRecursive;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)

      function AddClass(const Name: String; const Parent: TTypeModuleDefinition): TTypeClassDefinition;
      begin
        Result := FImporter.CreateClassType(Parent, Name);
      end;

    begin
      AddClass('TMyClass3', AddClass('TMyClass2', AddClass('TMyClass', Schema.MainClass)));
    end;

  FImporter.Import(FConfiguration);

  CompareUnitDeclaration(
    '''
    unit MyUnit;

    interface

    {$M+}

    type
      MainModule = class;

      MainModule = class
      public type
        TMyClass = class;

        TMyClass = class
        public type
          TMyClass2 = class;

          TMyClass2 = class
          public type
            TMyClass3 = class;

            TMyClass3 = class
            end;
          end;
        end;
      end;

    implementation

    end.

    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.ThePublicTypeSectionMustBeDeclaredBeforeThePrivateSection;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      if Schema.MainClass.Name = 'MainModule' then
      begin
        var Enumerator := FImporter.CreateEnumeratorType(Schema.MainClass, 'MyEnumerator');

        Enumerator.AddEnumeration('Value');

        FImporter.AddType('My Namespace', Enumerator);

        var Reference := FImporter.CreateReferenceType(Schema.MainClass, 'My Reference', 'My Namespace', 'MyEnumerator');

        Schema.MainClass.AddProperty('MyProperty', Reference);
      end;
    end;

  FImporter.Import(FConfiguration);

  CompareUnitDeclaration(
    '''
    unit MyUnit;

    interface

    {$M+}
    {$SCOPEDENUMS ON}

    type
      MainModule = class;

      MainModule = class
      public type
        MyEnumerator = (Value);
      private
        FMyProperty: MyUnit.MainModule.MyEnumerator;
      published
        property MyProperty: MyUnit.MainModule.MyEnumerator read FMyProperty write FMyProperty;
      end;

    implementation

    end.

    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.ThePutAttributeMustHaveThePutValueInTheAttributeDeclaration;
begin
  var Method := TTypeMethodDefinition.Create;

  var Attribute := FImporter.CreatePutAttribute(Method);

  Assert.AreEqual('Put', Attribute.Declaration);

  Method.Free;
end;

procedure TSchemaImporterTest.TheQueryAttributeMustLoadTheDeclarationWithTheQueryHasExpected;
begin
  var Parameter := TTypeParameterDefinition.Create;

  var Attribute := FImporter.CreateQueryAttribute(Parameter);

  Assert.AreEqual('Query', Attribute.Declaration);

  Parameter.Free;
end;

procedure TSchemaImporterTest.TheRemoteNameAttributeMustLoadTheDeclarationWithTheRemoteNameHasExpected;
begin
  var Method := TTypeMethodDefinition.Create;

  var Attribute := FImporter.CreateRemoteNameAttribute(Method, 'Name');

  Assert.AreEqual('RemoteName(''Name'')', Attribute.Declaration);

  Method.Free;
end;

procedure TSchemaImporterTest.TheReturnValueFunctionMustFormatTheTypeNameLoadingAllNamePath;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      var InterfaceType := FImporter.CreateInterfaceType(Schema.CurrentUnit, 'MainInterface');

      FImporter.CreateServiceMethod(InterfaceType, 'MyProcedure', InterfaceType);
    end;

  FImporter.Import(FConfiguration);

  LinesCompareUnitDeclaration(
    '''
      MainInterface = interface
        ['{100D96E2-C832-EAE7-CD9F-433D0A835F8B}']
        function MyProcedure: MyUnit.MainInterface;
      end;
    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.TheSelfUnitCantBeLoadedInTheUsesList;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      if Schema.MainClass.ParentModule.Name = 'MyUnit' then
        Schema.MainClass.AddProperty('MyProperty', FImporter.CreateEnumeratorType(Schema.MainClass, 'SimpleType'));
    end;

  FImporter.Import(FConfiguration);

  CompareUnitDeclaration(
    '''
    unit MyUnit;

    interface

    {$M+}
    {$SCOPEDENUMS ON}

    type
      MainModule = class;

      MainModule = class
      public type
        SimpleType = ();
      private
        FMyProperty: MyUnit.MainModule.SimpleType;
      published
        property MyProperty: MyUnit.MainModule.SimpleType read FMyProperty write FMyProperty;
      end;

    implementation

    end.

    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.TheSystemTypesMustBeLoadedInTheSystemPrefixName;
begin
  var TypeDefinition: TTypeDefinition;

  FImporter.Import(FConfiguration);

  for var BuildInType in [TBuildInType.StringType, TBuildInType.IntegerType, TBuildInType.DoubleType, TBuildInType.DateType, TBuildInType.TimeType, TBuildInType.DateTimeType] do
    Assert.IsTrue(FImporter.TryFindTypeWithPrefix('System:' + FImporter.BuildInTypes[BuildInType].Name, TypeDefinition));
end;

procedure TSchemaImporterTest.TheSystemTypesMustBeLoadedInTheTypeUnitDefinitionOfTheSystem;
begin
  FImporter.Import(FConfiguration);

  for var BuildInType in [TBuildInType.StringType, TBuildInType.IntegerType, TBuildInType.DoubleType, TBuildInType.DateType, TBuildInType.TimeType, TBuildInType.DateTimeType] do
    Assert.AreEqual('System', FImporter.BuildInTypes[BuildInType].ParentModule.Name);
end;

procedure TSchemaImporterTest.TheTryFindTypeMustReturnFalseIfDontFindTheType;
begin
  var TypeDefinition: TTypeDefinition;

  FImporter.AddNamespace('My Namespace', 'my');

  Assert.IsFalse(FImporter.TryFindType('My Namespace', 'AClassName', TypeDefinition));
end;

procedure TSchemaImporterTest.TheTValueBuildInTypeMustBeLoadedInTheSystemRttiPrefix;
begin
  var TypeDefinition: TTypeDefinition;

  FImporter.Import(FConfiguration);

  Assert.IsTrue(FImporter.TryFindTypeWithPrefix('System.Rtti:' + FImporter.BuildInTypes[TBuildInType.ValueType].Name, TypeDefinition));
end;

procedure TSchemaImporterTest.TheTValueBuildInTypeMustBeLoadedInTheSystemRttiUnit;
begin
  FImporter.Import(FConfiguration);

  Assert.AreEqual('System.Rtti', FImporter.BuildInTypes[TBuildInType.ValueType].ParentModule.Name);
end;

procedure TSchemaImporterTest.TheUnderlineMustBeConsideredAValidCharactereNameForAClassName;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      FImporter.CreateClassType(Schema.MainClass, '_valid_Class_Name_');
    end;

  FImporter.Import(FConfiguration);

  LinesCompareUnitDeclaration(
    '''
    type
      MainModule = class;

      MainModule = class
      public type
        _valid_Class_Name_ = class;

        _valid_Class_Name_ = class
        end;
      end;
    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.TheUnderlineMustBeConsideredAValidCharactereNameForAPropertyName;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      FImporter.CreateClassType(Schema.MainClass, 'MyClass').AddProperty('_valid_property_name_', FImporter.BuildInTypes[TBuildInType.StringType]);
    end;

  FImporter.Import(FConfiguration);

  LinesCompareUnitDeclaration(
    '''
    type
      MainModule = class;

      MainModule = class
      public type
        MyClass = class;

        MyClass = class
        private
          F_valid_property_name_: System.String;
        published
          property _valid_property_name_: System.String read F_valid_property_name_ write F_valid_property_name_;
        end;
      end;
    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.TheUnitNameCantBeAppendedToTheTypeNameInTheTypesList;
begin
  var ParentModule := TTypeUnitDefinition.Create;

  var ClassDefinition := FImporter.CreateClassType(ParentModule, 'Schema.MainClass');

  FImporter.AddNamespace('My Namespace', 'my');

  FImporter.AddType('My Namespace', ClassDefinition);

  Assert.AreEqual(1, FImporter.Types.Count);

  Assert.AreEqual('my:Schema.MainClass', FImporter.Types.Keys.ToArray[0]);

  ParentModule.Free;
end;

procedure TSchemaImporterTest.WhenAClassHasMoreThanOneClassMustLoadAllClassesInThePublicTypeDefinition;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)

      procedure AddClass(const Name: String);
      begin
        FImporter.CreateClassType(Schema.MainClass, Name);
      end;

    begin
      AddClass('TMyClass');

      AddClass('TMyClass2');

      AddClass('TMyClass3');
    end;

  FImporter.Import(FConfiguration);

  CompareUnitDeclaration(
    '''
    unit MyUnit;

    interface

    {$M+}

    type
      MainModule = class;

      MainModule = class
      public type
        TMyClass = class;
        TMyClass2 = class;
        TMyClass3 = class;

        TMyClass = class
        end;

        TMyClass2 = class
        end;

        TMyClass3 = class
        end;
      end;

    implementation

    end.

    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.WhenAClassHasSubClassesMustLoadTheImplementationsOfGetFunctionFromTheSubClassesToo;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)

      function AddClass(const Name: String; const Parent: TTypeModuleDefinition): TTypeClassDefinition;
      begin
        Result := FImporter.CreateClassType(Parent, Name);
      end;

    begin
      var ClassDefinition := AddClass('TMyClass3', AddClass('TMyClass2', AddClass('TMyClass', Schema.MainClass)));

      ClassDefinition.AddProperty('MyProp', Schema.MainClass);
    end;

  FImporter.Import(FConfiguration);

  CompareUnitDeclaration(
    '''
    unit MyUnit;

    interface

    {$M+}

    type
      MainModule = class;

      MainModule = class
      public type
        TMyClass = class;

        TMyClass = class
        public type
          TMyClass2 = class;

          TMyClass2 = class
          public type
            TMyClass3 = class;

            TMyClass3 = class
            private
              FMyProp: MyUnit.MainModule;
              function GetMyProp: MyUnit.MainModule;
            public
              destructor Destroy; override;
            published
              property MyProp: MyUnit.MainModule read GetMyProp write FMyProp;
            end;
          end;
        end;
      end;

    implementation

    { MainModule.TMyClass.TMyClass2.TMyClass3 }

    destructor MainModule.TMyClass.TMyClass2.TMyClass3.Destroy;
    begin
      FMyProp.Free;

      inherited;
    end;

    function MainModule.TMyClass.TMyClass2.TMyClass3.GetMyProp: MyUnit.MainModule;
    begin
      if not Assigned(FMyProp) then
        MyProp := MyUnit.MainModule.Create;

      Result := FMyProp;
    end;

    end.

    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.WhenAClassHasSubClassesMustLoadTheImplementationsOfSetFunctionFromTheSubClassesToo;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)

      function AddClass(const Name: String; const Parent: TTypeModuleDefinition): TTypeClassDefinition;
      begin
        Result := FImporter.CreateClassType(Parent, Name);
      end;

    begin
      var ClassDefinition := AddClass('TMyClass3', AddClass('TMyClass2', AddClass('TMyClass', Schema.MainClass)));

      ClassDefinition.AddProperty('MyProp', FImporter.BuildInTypes[TBuildInType.IntegerType]).Optional := True;
    end;

  FImporter.Import(FConfiguration);

  CompareUnitDeclaration(
    '''
    unit MyUnit;

    interface

    {$M+}

    type
      MainModule = class;

      MainModule = class
      public type
        TMyClass = class;

        TMyClass = class
        public type
          TMyClass2 = class;

          TMyClass2 = class
          public type
            TMyClass3 = class;

            TMyClass3 = class
            private
              FMyProp: System.Integer;
              FMyPropStored: Boolean;
              procedure SetMyProp(const Value: System.Integer);
            public
              property IsMyPropStored: Boolean read FMyPropStored;
            published
              property MyProp: System.Integer read FMyProp write SetMyProp stored FMyPropStored;
            end;
          end;
        end;
      end;

    implementation

    { MainModule.TMyClass.TMyClass2.TMyClass3 }

    procedure MainModule.TMyClass.TMyClass2.TMyClass3.SetMyProp(const Value: System.Integer);
    begin
      FMyProp := Value;
      FMyPropStored := True;
    end;

    end.

    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.WhenAClassTypeDefinitionIsFlatMustAppendTheFlatAttributeInTheClassDeclaration;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      FImporter.CreateFlatAttribute(FImporter.CreateClassType(Schema.MainClass, 'MyClass'));

      FImporter.CreateClassType(Schema.MainClass, 'MyClass2');
    end;

  FImporter.Import(FConfiguration);

  LinesCompareUnitDeclaration(
    '''
      MainModule = class
      public type
        MyClass = class;
        MyClass2 = class;

        [Flat]
        MyClass = class
        end;

        MyClass2 = class
        end;
    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.WhenAddDuplicateTypeInTheTypesListMustRaiseAnError;
begin
  var ParentModule := TTypeUnitDefinition.Create;

  var ClassDefinition := FImporter.CreateClassType(ParentModule, 'Schema.MainClass');

  FImporter.AddNamespace('My Namespace', 'my');

  FImporter.AddType('My Namespace', ClassDefinition);

  Assert.WillRaise(
    procedure
    begin
      FImporter.AddType('My Namespace', ClassDefinition);
    end, ETypeDuplicateNameInTheNamespace);

  ParentModule.Free;
end;

procedure TSchemaImporterTest.WhenADynamicPropertyHasAClassDefinitionHasInternalTypeMustDeclareTheDestroyProcedure;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      Schema.MainClass.AddProperty('MyProperty', FImporter.CreateDynamicPropertyType(Schema.MainClass,Schema.MainClass));
    end;

  FImporter.Import(FConfiguration);

  LinesCompareUnitDeclaration(
    '''
    type
      MainModule = class;

      MainModule = class
      private
        FMyProperty: Blue.Print.Types.TDynamicProperty<MyUnit.MainModule>;
      public
        destructor Destroy; override;
    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.WhenADynamicPropertyHasAClassDefinitionHasInternalTypeMustDestroyItemValueInTheDestructorImplementation;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      Schema.MainClass.AddProperty('MyProperty', FImporter.CreateDynamicPropertyType(Schema.MainClass, Schema.MainClass));
    end;

  FImporter.Import(FConfiguration);

  LinesCompareUnitDeclaration(
    '''
    implementation

    { MainModule }

    destructor MainModule.Destroy;
    begin
      for var Item in FMyProperty do
        Item.Value.Free;

      inherited;
    end;

    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.WhenAMethodHasAttributesMustLoadTheValueInTheGeneretedUnit;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      var InterfaceType := FImporter.CreateInterfaceType(Schema.CurrentUnit, 'MainInterface');

      var MyMethod := FImporter.CreateServiceMethod(InterfaceType, 'MyMethod', nil);

      FImporter.CreateGetAttribute(MyMethod);
    end;

  FImporter.Import(FConfiguration);

  LinesCompareUnitDeclaration(
    '''
      MainInterface = interface
        ['{100D96E2-C832-EAE7-CD9F-433D0A835F8B}']
        [Get]
        procedure MyMethod;
      end;
    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.WhenAMethodParameterUsesATypeFromAnotherUnitMustLoadTheUnitInTheUsesList;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      var InterfaceType := FImporter.CreateInterfaceType(Schema.CurrentUnit, 'MainInterface');

      var MyMethod := FImporter.CreateServiceMethod(InterfaceType, 'MyMethod', nil);

      FImporter.CreateParameter(MyMethod, 'Parameter1', FImporter.BuildInTypes[TBuildInType.IntegerType]);
      FImporter.CreateParameter(MyMethod, 'Parameter2', FImporter.BuildInTypes[TBuildInType.IntegerType]);
      FImporter.CreateParameter(MyMethod, 'Parameter3', FImporter.BuildInTypes[TBuildInType.ValueType]);
    end;

  FImporter.Import(FConfiguration);

  LinesCompareUnitDeclaration(
    '''
    unit MyUnit;

    interface

    {$M+}

    uses System.Rtti;

    type
    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.WhenAnAliasHasSpecialCharacteresInTheNameMustFormatTheNameToRemoveTheInvalidCharacteres;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      FImporter.CreateAliasType(Schema.MainClass, 'my.special-alias;name', FImporter.BuildInTypes[TBuildInType.IntegerType]);
    end;

  FImporter.Import(FConfiguration);

  CompareUnitDeclaration(
    '''
    unit MyUnit;

    interface

    {$M+}

    type
      MainModule = class;

      MainModule = class
      public type
        TMySpecialAliasName = System.Integer;
      end;

    implementation

    end.

    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.WhenAnArrayHasAClassDefinitionHasInternalTypeMustDestroyTheArrayItemsInTheDestructorImplementation;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      Schema.MainClass.AddProperty('MyProperty', FImporter.CreateArrayType(Schema.MainClass, Schema.MainClass));
    end;

  FImporter.Import(FConfiguration);

  LinesCompareUnitDeclaration(
    '''
    implementation

    { MainModule }

    destructor MainModule.Destroy;
    begin
      for var Item in FMyProperty do
        Item.Free;

      inherited;
    end;

    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.WhenAnArrayHasAClassDefinitionWithInternalTypeMustDeclareTheDestroyProcedure;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      Schema.MainClass.AddProperty('MyProperty', FImporter.CreateArrayType(Schema.MainClass,Schema.MainClass));
    end;

  FImporter.Import(FConfiguration);

  LinesCompareUnitDeclaration(
    '''
    type
      MainModule = class;

      MainModule = class
      private
        FMyProperty: System.TArray<MyUnit.MainModule>;
      public
        destructor Destroy; override;
    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.WhenAnArrayIsDeclaredTheArrayTypeMustBeFromSystemAndTheArrayTypeItemMustHaveTheFullPathToTheTypeName;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      var ArrayType := FImporter.CreateArrayType(Schema.MainClass, FImporter.BuildInTypes[TBuildInType.IntegerType]);

      FImporter.CreateAliasType(Schema.MainClass, 'MyArray', ArrayType);
    end;

  FImporter.Import(FConfiguration);

  CompareUnitDeclaration(
    '''
    unit MyUnit;

    interface

    {$M+}

    type
      MainModule = class;

      MainModule = class
      public type
        MyArray = System.TArray<System.Integer>;
      end;

    implementation

    end.

    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.WhenAnEnumeratorValueIsDuplicatedMustRemoveTheDuplicatedValue;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      var Enumerator := FImporter.CreateEnumeratorType(Schema.MainClass, 'MyEnum');

      Enumerator.AddEnumeration('Value');

      Enumerator.AddEnumeration('Value');

      Enumerator.AddEnumeration('Value2');

      Enumerator.AddEnumeration('Value2');
    end;

  FImporter.Import(FConfiguration);

  CompareUnitDeclaration(
    '''
    unit MyUnit;

    interface

    {$M+}
    {$SCOPEDENUMS ON}

    type
      MainModule = class;

      MainModule = class
      public type
        MyEnum = (Value, Value2);
      end;

    implementation

    end.

    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.WhenAnUnitConfigurationHasTheSameNameFromAnotherConfigurationMustRaiseAnError;
begin
  FConfiguration.Units[0].Name := 'Unit1';
  FConfiguration.Units[1].Name := 'Unit1';

  Assert.WillRaise(
    procedure
    begin
      FImporter.Import(FConfiguration);
    end, EUnitConfigurationDuplicatedName);
end;

procedure TSchemaImporterTest.WhenAParameterHasABodyAttributeMustLoadTheAttributeInTheDeclaration;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      var InterfaceType := FImporter.CreateInterfaceType(Schema.CurrentUnit, 'MainInterface');

      var MyMethod := FImporter.CreateServiceMethod(InterfaceType, 'MyMethod', nil);

      var MyParameter := FImporter.CreateParameter(MyMethod, 'Parameter', FImporter.BuildInTypes[TBuildInType.IntegerType]);

      FImporter.CreateBodyAttribute(MyParameter);
    end;

  FImporter.Import(FConfiguration);

  LinesCompareUnitDeclaration(
    '''
      MainInterface = interface
        ['{100D96E2-C832-EAE7-CD9F-433D0A835F8B}']
        procedure MyMethod(const [Body] Parameter: System.Integer);
      end;
    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.WhenAppendAPropertyMustLoadThePropertyNameFromTheConfiguration;
begin
  FConfiguration.AppendProperties := [AddAppendProperty('my:MainModule', 'NewProperty', 'System:Integer')];

  FImporter.Import(FConfiguration);

  LinesCompareUnitDeclaration(
    '''
      published
        property NewProperty: System.Integer read FNewProperty write SetNewProperty stored FNewPropertyStored;
      end;
    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.WhenAppendAPropertyMustLoadTheTypeInTheConfigurationHasExpected;
begin
  FConfiguration.AppendProperties := [AddAppendProperty('my:MainModule', 'MyProperty', 'System.Rtti:TValue')];

  FImporter.Import(FConfiguration);

  LinesCompareUnitDeclaration(
    '''
      published
        property MyProperty: System.Rtti.TValue read FMyProperty write SetMyProperty stored FMyPropertyStored;
      end;
    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.WhenAppendAPropertyWithOptionalFalseConfigurationThePropetyCantBeOptional;
begin
  FConfiguration.AppendProperties := [AddAppendProperty('my:MainModule', 'MyProperty', 'System:String')];
  FConfiguration.AppendProperties[0].Optional := False;

  FImporter.Import(FConfiguration);

  LinesCompareUnitDeclaration(
    '''
      published
        property MyProperty: System.String read FMyProperty write FMyProperty;
      end;
    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.WhenAPropertyUseATypeOutSideOfTheUnitBeenDeclaretedMustLoadTheUsesSectionWithTheNameOfTheUnitOfTheTypeUsed;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      Schema.MainClass.AddProperty('MyProperty', FImporter.BuildInTypes[TBuildInType.ValueType]);
    end;

  FImporter.Import(FConfiguration);

  CompareUnitDeclaration(
    '''
    unit MyUnit;

    interface

    {$M+}

    uses System.Rtti;

    type
      MainModule = class;

      MainModule = class
      private
        FMyProperty: System.Rtti.TValue;
      published
        property MyProperty: System.Rtti.TValue read FMyProperty write FMyProperty;
      end;

    implementation

    end.

    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.WhenASubclassHasAPropertyWithATypeFromAnotherUnitMustLoadTheUnitNameInTheUsesList;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)

      function AddClass(const Name: String; const Parent: TTypeModuleDefinition): TTypeClassDefinition;
      begin
        Result := FImporter.CreateClassType(Parent, Name);
      end;

    begin
      var ClassDefinition := AddClass('TMyClass3', AddClass('TMyClass2', AddClass('TMyClass', Schema.MainClass)));

      ClassDefinition.AddProperty('MyProperty', FImporter.BuildInTypes[TBuildInType.ValueType]);
    end;

  FImporter.Import(FConfiguration);

  LinesCompareUnitDeclaration(
    '''
    unit MyUnit;

    interface

    {$M+}

    uses System.Rtti;

    type
    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.WhenChekingThePropertiesToImplementTheFunctionsMustBeDoneCorrectly;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)

      function AddClass(const Name: String; const Parent: TTypeModuleDefinition): TTypeClassDefinition;
      begin
        Result := FImporter.CreateClassType(Parent, Name);
      end;

    begin
      if Schema.MainClass.Name = 'MainModule' then
      begin
        var ClassDefinition := AddClass('TMyClass', Schema.MainClass);

        ClassDefinition.AddProperty('MyProp', FImporter.CreateArrayType(Schema.MainClass, FImporter.BuildInTypes[TBuildInType.IntegerType]));

        AddClass('TMyClass2', Schema.MainClass);

        AddClass('TMyClass3', Schema.MainClass);
      end;
    end;

  FImporter.Import(FConfiguration);

  CompareUnitDeclaration(
    '''
    unit MyUnit;

    interface

    {$M+}

    type
      MainModule = class;

      MainModule = class
      public type
        TMyClass = class;
        TMyClass2 = class;
        TMyClass3 = class;

        TMyClass = class
        private
          FMyProp: System.TArray<System.Integer>;
        public
          procedure AddMyProp(const Value: System.Integer);
        published
          property MyProp: System.TArray<System.Integer> read FMyProp write FMyProp;
        end;

        TMyClass2 = class
        end;

        TMyClass3 = class
        end;
      end;

    implementation

    { MainModule.TMyClass }

    procedure MainModule.TMyClass.AddMyProp(const Value: System.Integer);
    begin
      MyProp := MyProp + [Value];
    end;

    end.

    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.WhenConfigureATypeConfigurationToChangeTheNameOfOneTypeMustChangeTheDeclarationInTheUnitGenereted;
begin
  var TypeConfiguration := TTypeConfiguration.Create;
  TypeConfiguration.Name := 'my:MyClass';
  TypeConfiguration.ChangeName := 'TAnotherName';

  FConfiguration.TypeConfiguration := [TypeConfiguration];

  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      if Schema.MainClass.Name = 'MainModule' then
        FImporter.AddType('My Namespace', FImporter.CreateClassType(Schema.MainClass, 'MyClass'));
    end;

  FImporter.Import(FConfiguration);

  CompareUnitDeclaration(
    '''
    unit MyUnit;

    interface

    {$M+}

    type
      MainModule = class;

      MainModule = class
      public type
        TAnotherName = class;

        TAnotherName = class
        end;
      end;

    implementation

    end.

    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.WhenConvertingTheSchemaFileMustUseTheRightConverterForEveryFileHasExpected;
begin
  var Converter := TSchemaConverterMock.Create;
  var Converter2 := TSchemaConverterMock.Create;
  TSchemaImporter.Converters[TSchemaType.OpenAPI30] := Converter;
  TSchemaImporter.Converters[TSchemaType.OpenAPI31] := Converter2;

  FConfiguration.Units[0].SchemaFiles[0].SchemaType := TSchemaType.OpenAPI30;
  FConfiguration.Units[1].SchemaFiles[1].SchemaType := TSchemaType.OpenAPI31;

  FImporter.Import(FConfiguration);

  Assert.AreEqual(1, Converter.TimesCalled);

  Assert.AreEqual(1, Converter2.TimesCalled);
end;

procedure TSchemaImporterTest.WhenConvertTheSchemaMustLoadTheCurrentUnitPropertyOfTheSchema;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      Assert.IsNotNil(Schema.CurrentUnit);
    end;

  FImporter.Import(FConfiguration);
end;

procedure TSchemaImporterTest.WhenCreateADeleteAttributeMustReturnTheClassCreated;
begin
  var Method := TTypeMethodDefinition.Create;

  var Attribute := FImporter.CreateDeleteAttribute(Method);

  Assert.IsNotNil(Attribute);

  Method.Free;
end;

procedure TSchemaImporterTest.WhenCreateADynamicPropertyClassMustReturnTheClassAsExpected;
begin
  var MainClass := TTypeClassDefinition.Create;
  var DynamicType := TTypeDefinition.Create;

  var DynamicPropertyType := FImporter.CreateDynamicPropertyType(MainClass, DynamicType);

  Assert.IsNotNil(DynamicPropertyType);

  DynamicType.Free;

  MainClass.Free;
end;

procedure TSchemaImporterTest.WhenCreateAGetAttributeMustReturnTheClassCreated;
begin
  var Method := TTypeMethodDefinition.Create;

  var Attribute := FImporter.CreateGetAttribute(Method);

  Assert.IsNotNil(Attribute);

  Method.Free;
end;

procedure TSchemaImporterTest.WhenCreateAMethodMustReturnTheClassCreated;
begin
  var InterfaceType := TTypeInterfaceDefinition.Create;
  var MyMethod := FImporter.CreateServiceMethod(InterfaceType, 'MyMethod', nil);

  Assert.IsNotNil(MyMethod);

  InterfaceType.Free;
end;

procedure TSchemaImporterTest.WhenCreateAnAppendPropertiesConfigurationMustAppendThePropertyInTheClassHasExpected;
begin
  FConfiguration.AppendProperties := [AddAppendProperty('my:MainModule', 'MyProperty', 'System:String')];

  FImporter.Import(FConfiguration);

  LinesCompareUnitDeclaration(
    '''
      published
        property MyProperty: System.String read FMyProperty write SetMyProperty stored FMyPropertyStored;
      end;
    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.WhenCreateAnArrayTypeMustReturnTheClassCreated;
begin
  var MainClass := TTypeClassDefinition.Create;
  var ArrayType := TTypeDefinition.Create;

  Assert.IsNotNil(FImporter.CreateArrayType(MainClass, ArrayType));

  ArrayType.Free;

  MainClass.Free;
end;

procedure TSchemaImporterTest.WhenCreateAnEnumeratorMustReturnTheCreatedClass;
begin
  var ParentModule := TTypeUnitDefinition.Create;

  var Enumerator := FImporter.CreateEnumeratorType(ParentModule, 'MyEnumerator');

  Assert.IsNotNil(Enumerator);

  ParentModule.Free;
end;

procedure TSchemaImporterTest.WhenCreateAnInterfaceTypeDefinitionMustAppendTheInterfaceInTheParentUnitInterfacesList;
begin
  var ParentUnit := TTypeUnitDefinition.Create;

  FImporter.CreateInterfaceType(ParentUnit, 'MyInterface');

  Assert.AreEqual(1, Length(ParentUnit.Interfaces));

  ParentUnit.Free;
end;

procedure TSchemaImporterTest.WhenCreateAnInterfaceTypeDefinitionMustAppendTheTypeInTheTypesListFromTheParentModule;
begin
  var ParentUnit := TTypeUnitDefinition.Create;

  FImporter.CreateInterfaceType(ParentUnit, 'MyInterface');

  Assert.AreEqual(1, Length(ParentUnit.Types));

  ParentUnit.Free;
end;

procedure TSchemaImporterTest.WhenCreateAnInterfaceTypeDefinitionMustReturnTheClassLoaded;
begin
  var ParentUnit := TTypeUnitDefinition.Create;

  Assert.IsNotNil(FImporter.CreateInterfaceType(ParentUnit, 'MyInterface'));

  ParentUnit.Free;
end;

procedure TSchemaImporterTest.WhenCreateAnInterfaceTypeDefinitionMustReturnTheNameLoadedHasExpected;
begin
  var ParentUnit := TTypeUnitDefinition.Create;

  var InterfaceType := FImporter.CreateInterfaceType(ParentUnit, 'MyInterface');

  Assert.AreEqual('MyInterface', InterfaceType.Name);

  ParentUnit.Free;
end;

procedure TSchemaImporterTest.WhenCreateAOptionsAttributeMustReturnTheClassCreated;
begin
  var Method := TTypeMethodDefinition.Create;

  var Attribute := FImporter.CreateOptionsAttribute(Method);

  Assert.IsNotNil(Attribute);

  Method.Free;
end;

procedure TSchemaImporterTest.WhenCreateAParameterMustReturnTheClassCreated;
begin
  var ParentMethod := TTypeMethodDefinition.Create;

  var ParameterDefinition := FImporter.CreateParameter(ParentMethod, 'MyParameter', FImporter.BuildInTypes[TBuildInType.IntegerType]);

  Assert.IsNotNil(ParameterDefinition);

  ParentMethod.Free;
end;

procedure TSchemaImporterTest.WhenCreateAPatchAttributeMustReturnTheClassCreated;
begin
  var Method := TTypeMethodDefinition.Create;

  var Attribute := FImporter.CreatePatchAttribute(Method);

  Assert.IsNotNil(Attribute);

  Method.Free;
end;

procedure TSchemaImporterTest.WhenCreateAPostAttributeMustReturnTheClassCreated;
begin
  var Method := TTypeMethodDefinition.Create;

  var Attribute := FImporter.CreatePostAttribute(Method);

  Assert.IsNotNil(Attribute);

  Method.Free;
end;

procedure TSchemaImporterTest.WhenCreateAPutAttributeMustReturnTheClassCreated;
begin
  var Method := TTypeMethodDefinition.Create;

  var Attribute := FImporter.CreatePutAttribute(Method);

  Assert.IsNotNil(Attribute);

  Method.Free;
end;

procedure TSchemaImporterTest.WhenCreateAReferenceTypeInsideASubClassDeclarationMustLoadTheFullTypeNameUsingTheParentModuleFromTheReferenceNotTheTypeReferece;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)

      function AddClass(const Name: String; const Parent: TTypeModuleDefinition): TTypeClassDefinition;
      begin
        Result := FImporter.CreateClassType(Parent, Name);
      end;

    begin
      var ClassDefinition := AddClass('TMyClass3', AddClass('TMyClass2', AddClass('TMyClass', Schema.MainClass)));

      ClassDefinition.AddProperty('MyProp', FImporter.CreateReferenceType(ClassDefinition, 'My Reference', 'My Namespace', 'MainModule'));
    end;

  FImporter.Import(FConfiguration);

  LinesCompareUnitDeclaration(
    '''
    unit MyUnit;

    interface

    {$M+}

    type
      MainModule = class;

      MainModule = class
      public type
        TMyClass = class;

        TMyClass = class
        public type
          TMyClass2 = class;

          TMyClass2 = class
          public type
            TMyClass3 = class;

            TMyClass3 = class
            private
              FMyProp: MyUnit.MainModule;
              function GetMyProp: MyUnit.MainModule;
            public
              destructor Destroy; override;
            published
              property MyProp: MyUnit.MainModule read GetMyProp write FMyProp;
            end;
          end;
        end;
      end;
    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.WhenCreateMoreThanOneEnumeratorMustResetTheControlsToNotMixTheEnumeratorsValues;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      var Enumerator := FImporter.CreateEnumeratorType(Schema.MainClass, 'MyEnum');

      Enumerator.AddEnumeration('A');

      Enumerator.AddEnumeration('B');

      Enumerator.AddEnumeration('C');

      Enumerator := FImporter.CreateEnumeratorType(Schema.MainClass, 'MyEnum2');

      Enumerator.AddEnumeration('D');

      Enumerator.AddEnumeration('E');

      Enumerator.AddEnumeration('F');
    end;

  FImporter.Import(FConfiguration);

  CompareUnitDeclaration(
    '''
    unit MyUnit;

    interface

    {$M+}
    {$SCOPEDENUMS ON}

    type
      MainModule = class;

      MainModule = class
      public type
        MyEnum = (A, B, C);

        MyEnum2 = (D, E, F);
      end;

    implementation

    end.

    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.WhenCreateTheAddFunctionForAnArrayMustUseThePropertyToLoadTheArrayValue;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      Schema.MainClass.AddProperty('MyProperty', FImporter.CreateArrayType(Schema.MainClass, FImporter.BuildInTypes[TBuildInType.IntegerType]));
    end;

  FImporter.Import(FConfiguration);

  CompareUnitDeclaration(
    '''
    unit MyUnit;

    interface

    {$M+}

    type
      MainModule = class;

      MainModule = class
      private
        FMyProperty: System.TArray<System.Integer>;
      public
        procedure AddMyProperty(const Value: System.Integer);
      published
        property MyProperty: System.TArray<System.Integer> read FMyProperty write FMyProperty;
      end;

    implementation

    { MainModule }

    procedure MainModule.AddMyProperty(const Value: System.Integer);
    begin
      MyProperty := MyProperty + [Value];
    end;

    end.

    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.WhenCreateTheBodyAttributeMustReturnTheClassInTheFunction;
begin
  var Parameter := TTypeParameterDefinition.Create;

  var Attribute := FImporter.CreateBodyAttribute(Parameter);

  Assert.IsNotNil(Attribute);

  Parameter.Free;
end;

procedure TSchemaImporterTest.WhenCreateTheClassTypeMustReturnTheClassTypeCreated;
begin
  var ParentModule := TTypeUnitDefinition.Create;

  var ClassDefinition := FImporter.CreateClassType(ParentModule, 'MyClass');

  Assert.IsNotNil(ClassDefinition);

  ParentModule.Free;
end;

procedure TSchemaImporterTest.WhenCreateTheDynamicPropertyTypeMustLoadTheDynamicPropertyOfTheParameter;
begin
  var MainClass := TTypeClassDefinition.Create;
  var DynamicType := TTypeDefinition.Create;

  var DynamicPropertyType := FImporter.CreateDynamicPropertyType(MainClass, DynamicType);

  Assert.AreEqual(DynamicType, DynamicPropertyType.DynamicType);

  DynamicType.Free;

  MainClass.Free;
end;

procedure TSchemaImporterTest.WhenCreateTheDynamicPropertyTypeMustLoadTheParentModuleInTheType;
begin
  var MainClass := TTypeClassDefinition.Create;
  var DynamicType := TTypeDefinition.Create;

  var DynamicPropertyType := FImporter.CreateDynamicPropertyType(MainClass, DynamicType);

  Assert.AreEqual(MainClass, DynamicPropertyType.ParentModule);

  DynamicType.Free;

  MainClass.Free;
end;

procedure TSchemaImporterTest.WhenCreateTheDynamicPropertyTypeMustLoadTheTypeInTheTypesListFromParentModule;
begin
  var MainClass := TTypeClassDefinition.Create;
  var DynamicType := TTypeDefinition.Create;

  var DynamicPropertyType := FImporter.CreateDynamicPropertyType(MainClass, DynamicType);

  Assert.AreEqual(1, Length(DynamicPropertyType.ParentModule.Types));

  DynamicType.Free;

  MainClass.Free;
end;

procedure TSchemaImporterTest.WhenCreateTheFieldNameAttributeMustReturnTheObjectCreated;
begin
  var PropertyDefinition := TTypePropertyDefinition.Create;

  var Attribute := FImporter.CreateFieldNameType(PropertyDefinition, 'FieldName');

  Assert.IsNotNil(Attribute);

  PropertyDefinition.Free;
end;

procedure TSchemaImporterTest.WhenCreateTheFlatAttributeMustReturnTheClassInTheFunction;
begin
  var Parameter := TTypeParameterDefinition.Create;

  var Attribute := FImporter.CreateFlatAttribute(Parameter);

  Assert.IsNotNil(Attribute);

  Parameter.Free;
end;

procedure TSchemaImporterTest.WhenCreateTheFormURLEncodedAttributeMustReturnTheClassInTheFunction;
begin
  var Parameter := TTypeParameterDefinition.Create;

  var Attribute := FImporter.CreateFormURLEncodedAttribute(Parameter);

  Assert.IsNotNil(Attribute);

  Parameter.Free;
end;

procedure TSchemaImporterTest.WhenCreateTheHeaderValueAttributeMustReturnTheClassInTheFunction;
begin
  var Parameter := TTypeParameterDefinition.Create;

  var Attribute := FImporter.CreateHeaderValueAttribute(Parameter, 'MyHeader');

  Assert.IsNotNil(Attribute);

  Parameter.Free;
end;

procedure TSchemaImporterTest.WhenCreateTheJSONAttributeMustReturnTheClassInTheFunction;
begin
  var Parameter := TTypeParameterDefinition.Create;

  var Attribute := FImporter.CreateJSONAttribute(Parameter);

  Assert.IsNotNil(Attribute);

  Parameter.Free;
end;

procedure TSchemaImporterTest.WhenCreateTheMultiPartFormDataAttributeMustReturnTheClassInTheFunction;
begin
  var Parameter := TTypeParameterDefinition.Create;

  var Attribute := FImporter.CreateMultiPartFormDataAttribute(Parameter);

  Assert.IsNotNil(Attribute);

  Parameter.Free;
end;

procedure TSchemaImporterTest.WhenCreateThePathAttributeMustReturnTheClassInTheFunction;
begin
  var Parameter := TTypeParameterDefinition.Create;

  var Attribute := FImporter.CreatePathAttribute(Parameter);

  Assert.IsNotNil(Attribute);

  Parameter.Free;
end;

procedure TSchemaImporterTest.WhenCreateThePathNameAttributeMustReturnTheClassInTheFunction;
begin
  var Parameter := TTypeParameterDefinition.Create;

  var Attribute := FImporter.CreatePathNameAttribute(Parameter);

  Assert.IsNotNil(Attribute);

  Parameter.Free;
end;

procedure TSchemaImporterTest.WhenCreateThePatternPropertyMustLoadTheAttributeInTheProperty;
begin
  var PropertyDefinition := TTypePropertyDefinition.Create;

  var Attribute := FImporter.CreatePatternPropertyAttribute(PropertyDefinition, 'Value');

  Assert.AreEqual(1, Length(PropertyDefinition.Attributes));

  Assert.AreEqual(Attribute, PropertyDefinition.Attributes[0]);

  PropertyDefinition.Free;
end;

procedure TSchemaImporterTest.WhenCreateThePatternPropertyMustReturnTheClassCreateWithThePatternValueLoaded;
begin
  var PropertyDefinition := TTypePropertyDefinition.Create;

  var Attribute := FImporter.CreatePatternPropertyAttribute(PropertyDefinition, 'My*Pattern');

  Assert.IsNotNil(Attribute);

  Assert.AreEqual('PatternProperty(''My*Pattern'')', Attribute.Declaration);

  PropertyDefinition.Free;
end;

procedure TSchemaImporterTest.WhenCreateTheQueryAttributeMustReturnTheClassInTheFunction;
begin
  var Parameter := TTypeParameterDefinition.Create;

  var Attribute := FImporter.CreateQueryAttribute(Parameter);

  Assert.IsNotNil(Attribute);

  Parameter.Free;
end;

procedure TSchemaImporterTest.WhenCreateTheRemoteNameAttributeMustReturnTheClassInTheFunction;
begin
  var Method := TTypeMethodDefinition.Create;

  var Attribute := FImporter.CreateRemoteNameAttribute(Method, 'Name');

  Assert.IsNotNil(Attribute);

  Method.Free;
end;

procedure TSchemaImporterTest.WhenCreateTheServiceInterfaceMustLoadTheTypeInTheMainNamespaceOfTheSchema;
begin
  FConfiguration.Units[0].SchemaFiles[0].ServiceInterfaceName := 'MyInterface';

  FImporter.Import(FConfiguration);

  Assert.IsTrue(FImporter.Types.ContainsKey('my:MyInterface'));
end;

procedure TSchemaImporterTest.WhenCreateTheTypeAliasMustAppendTheAliasInTheAliasListFromParentModule;
begin
  var ParentModule := TTypeUnitDefinition.Create;

  FImporter.CreateAliasType(ParentModule, EmptyStr, nil);

  FImporter.CreateAliasType(ParentModule, EmptyStr, nil);

  FImporter.CreateAliasType(ParentModule, EmptyStr, nil);

  Assert.AreEqual(3, Length(ParentModule.Alias));

  ParentModule.Free;
end;

procedure TSchemaImporterTest.WhenCreateTheTypeAliasMustAppendTheTypeInTheTypesListFromParentModule;
begin
  var ParentModule := TTypeUnitDefinition.Create;

  FImporter.CreateAliasType(ParentModule, EmptyStr, nil);

  Assert.AreEqual(1, Length(ParentModule.Types));

  ParentModule.Free;
end;

procedure TSchemaImporterTest.WhenCreateTheTypeAliasMustLoadParentModule;
begin
  var ParentModule := TTypeUnitDefinition.Create;

  var Alias := FImporter.CreateAliasType(ParentModule, 'Alias', nil);

  Assert.AreEqual(ParentModule, Alias.ParentModule);

  ParentModule.Free;
end;

procedure TSchemaImporterTest.WhenCreateTheTypeAliasMustLoadTheNameInTheType;
begin
  var ParentModule := TTypeUnitDefinition.Create;

  var Alias := FImporter.CreateAliasType(ParentModule, 'Alias', nil);

  Assert.AreEqual('Alias', Alias.Name);

  ParentModule.Free;
end;

procedure TSchemaImporterTest.WhenCreateTheTypeAliasMustLoadTypeAlias;
begin
  var ParentModule := TTypeUnitDefinition.Create;
  var AliasType := FImporter.CreateClassType(ParentModule, 'MyClass');

  var Alias := FImporter.CreateAliasType(ParentModule, 'Alias', AliasType);

  Assert.AreEqual(AliasType, Alias.TypeAlias);

  ParentModule.Free;
end;

procedure TSchemaImporterTest.WhenCreateTheTypeAliasMustReturnTheClassLoaded;
begin
  var ParentModule := TTypeUnitDefinition.Create;

  var Alias := FImporter.CreateAliasType(ParentModule, EmptyStr, nil);

  Assert.IsNotNil(Alias);

  ParentModule.Free;
end;

procedure TSchemaImporterTest.WhenCreateTheTypeReferenceMustReturnTheClassCreated;
begin
  var MainClass := TTypeClassDefinition.Create;
  var TypeReference := FImporter.CreateReferenceType(MainClass, 'My Reference', 'My Namespace', 'myReference');

  Assert.IsNotNil(TypeReference);

  MainClass.Free;
end;

procedure TSchemaImporterTest.WhenDeclareADynamicTypeMustLoadThePropertyAsExpected;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      Schema.MainClass.AddProperty('MyDynamic', FImporter.CreateDynamicPropertyType(Schema.MainClass, FImporter.BuildInTypes[TBuildInType.IntegerType]));
    end;

  FImporter.Import(FConfiguration);

  LinesCompareUnitDeclaration(
    '''
      published
        property MyDynamic: Blue.Print.Types.TDynamicProperty<System.Integer> read FMyDynamic write FMyDynamic;
      end;

    implementation

    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.WhenDeclareThePropertyAddFunctionMustFormatTheNameToFixTheLowerCaseFirstCharactere;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      Schema.MainClass.AddProperty('myProperty', FImporter.CreateArrayType(Schema.MainClass, Schema.MainClass));
    end;

  FImporter.Import(FConfiguration);

  CompareUnitDeclaration(
    '''
    unit MyUnit;

    interface

    {$M+}

    type
      MainModule = class;

      MainModule = class
      private
        FMyProperty: System.TArray<MyUnit.MainModule>;
      public
        destructor Destroy; override;
        function AddMyProperty: MyUnit.MainModule;
      published
        property myProperty: System.TArray<MyUnit.MainModule> read FMyProperty write FMyProperty;
      end;

    implementation

    { MainModule }

    destructor MainModule.Destroy;
    begin
      for var Item in FMyProperty do
        Item.Free;

      inherited;
    end;

    function MainModule.AddMyProperty: MyUnit.MainModule;
    begin
      Result := MyUnit.MainModule.Create;

      myProperty := myProperty + [Result];
    end;

    end.

    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.WhenDeclareThePropertyFieldMustFormatTheNameToFixTheLowerCaseFirstCharactere;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      Schema.MainClass.AddProperty('lower', FImporter.BuildInTypes[TBuildInType.IntegerType]);
    end;

  FImporter.Import(FConfiguration);

  CompareUnitDeclaration(
    '''
    unit MyUnit;

    interface

    {$M+}

    type
      MainModule = class;

      MainModule = class
      private
        FLower: System.Integer;
      published
        property lower: System.Integer read FLower write FLower;
      end;

    implementation

    end.

    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.WhenDeclareThePropertyGetFunctionMustFormatTheNameToFixTheLowerCaseFirstCharactere;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      Schema.MainClass.AddProperty('myProperty', FImporter.CreateClassType(Schema.MainClass, 'MyClass'));
    end;

  FImporter.Import(FConfiguration);

  CompareUnitDeclaration(
    '''
    unit MyUnit;

    interface

    {$M+}

    type
      MainModule = class;

      MainModule = class
      public type
        MyClass = class;

        MyClass = class
        end;
      private
        FMyProperty: MyUnit.MainModule.MyClass;
        function GetMyProperty: MyUnit.MainModule.MyClass;
      public
        destructor Destroy; override;
      published
        property myProperty: MyUnit.MainModule.MyClass read GetMyProperty write FMyProperty;
      end;

    implementation

    { MainModule }

    destructor MainModule.Destroy;
    begin
      FMyProperty.Free;

      inherited;
    end;

    function MainModule.GetMyProperty: MyUnit.MainModule.MyClass;
    begin
      if not Assigned(FMyProperty) then
        myProperty := MyUnit.MainModule.MyClass.Create;

      Result := FMyProperty;
    end;

    end.

    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.WhenDeclareThePropertySetFunctionMustFormatTheNameToFixTheLowerCaseFirstCharactere;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      Schema.MainClass.AddProperty('myProperty', FImporter.BuildInTypes[TBuildInType.IntegerType]).Optional := True;
    end;

  FImporter.Import(FConfiguration);

  CompareUnitDeclaration(
    '''
    unit MyUnit;

    interface

    {$M+}

    type
      MainModule = class;

      MainModule = class
      private
        FMyProperty: System.Integer;
        FMyPropertyStored: Boolean;
        procedure SetMyProperty(const Value: System.Integer);
      public
        property IsMyPropertyStored: Boolean read FMyPropertyStored;
      published
        property myProperty: System.Integer read FMyProperty write SetMyProperty stored FMyPropertyStored;
      end;

    implementation

    { MainModule }

    procedure MainModule.SetMyProperty(const Value: System.Integer);
    begin
      FMyProperty := Value;
      FMyPropertyStored := True;
    end;

    end.

    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.WhenDontHaveAnyArrayPropertyWithAClassDefinitionCantCreateTheDestroyProcedureImplementation;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      Schema.MainClass.AddProperty('MyProperty', FImporter.CreateArrayType(Schema.MainClass, FImporter.BuildInTypes[TBuildInType.IntegerType]));
    end;

  FImporter.Import(FConfiguration);

  LinesCompareUnitDeclaration(
    '''
    implementation

    { MainModule }

    procedure MainModule.AddMyProperty(const Value: System.Integer);
    begin
    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.WhenDontHaveAnyDynamicPropertyWithAClassDefinitionCantCreateTheDestroyProcedureImplementation;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      Schema.MainClass.AddProperty('MyProperty', FImporter.CreateDynamicPropertyType(Schema.MainClass, FImporter.BuildInTypes[TBuildInType.IntegerType]));
    end;

  FImporter.Import(FConfiguration);

  LinesCompareUnitDeclaration(
    '''
    implementation

    { MainModule }

    procedure MainModule.AddMyProperty(const Name: System.String; const Value: System.Integer);
    begin
    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.WhenExistsAnPropertyConfigurationToChangeThePropertyNameMustChangeTheNameHasExpected;
begin
  var PropertyConfiguration := TPropertyConfiguration.Create;
  PropertyConfiguration.TypeName := 'my:MainModule';
  PropertyConfiguration.Name := 'MyProperty';
  PropertyConfiguration.ChangeName := 'ChangeName';

  FConfiguration.PropertyConfiguration := [PropertyConfiguration];

  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      var MainClass := Schema.MainClass;

      MainClass.AddProperty('MyProperty', FImporter.BuildInTypes[TBuildInType.IntegerType]);
    end;

  FImporter.Import(FConfiguration);

  CompareUnitDeclaration(
    '''
    unit MyUnit;

    interface

    {$M+}

    type
      MainModule = class;

      MainModule = class
      private
        FChangeName: System.Integer;
      published
        property ChangeName: System.Integer read FChangeName write FChangeName;
      end;

    implementation

    end.

    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.WhenExistsMoreThanOneInterfaceDeclaredMustLoadAllInTheUnitGenerated;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      FImporter.CreateInterfaceType(Schema.CurrentUnit, 'MainInterface');

      FImporter.CreateInterfaceType(Schema.CurrentUnit, 'MainInterface2');

      FImporter.CreateInterfaceType(Schema.CurrentUnit, 'MainInterface3');
    end;

  FImporter.Import(FConfiguration);

  CompareUnitDeclaration(
    '''
    unit MyUnit;

    interface

    {$M+}

    type
      MainModule = class;

      MainModule = class
      end;

      MainInterface = interface
        ['{100D96E2-C832-EAE7-CD9F-433D0A835F8B}']
      end;

      MainInterface2 = interface
        ['{A1DB2506-417D-1BB5-B38C-5A3EE0C023EC}']
      end;

      MainInterface3 = interface
        ['{25E62A5E-4114-FF0B-2E25-9DF1B5603F2C}']
      end;

    implementation

    end.

    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.WhenExistsMoreThanOneMethodMustLoadAllInTheInterface;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      var InterfaceType := FImporter.CreateInterfaceType(Schema.CurrentUnit, 'MainInterface');

      FImporter.CreateServiceMethod(InterfaceType, 'MyProcedure', nil);

      FImporter.CreateServiceMethod(InterfaceType, 'MyProcedure2', nil);

      FImporter.CreateServiceMethod(InterfaceType, 'MyProcedure3', nil);
    end;

  FImporter.Import(FConfiguration);

  LinesCompareUnitDeclaration(
    '''
      MainInterface = interface
        ['{100D96E2-C832-EAE7-CD9F-433D0A835F8B}']
        procedure MyProcedure;
        procedure MyProcedure2;
        procedure MyProcedure3;
      end;
    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.WhenFindTheAndTheTypeIsFoundedMustReturnTheTypeHasExpected;
begin
  var ParentModule := TTypeUnitDefinition.Create;

  var CurrentClassDefinition := FImporter.CreateClassType(ParentModule, 'AClassName');

  FImporter.AddNamespace('My Namespace', 'my');

  FImporter.AddType('My Namespace', CurrentClassDefinition);

  var ReturningType := FImporter.FindType('My Namespace', 'AClassName');

  Assert.IsNotNil(ReturningType);

  Assert.AreEqual(CurrentClassDefinition, ReturningType);

  ParentModule.Free;
end;

procedure TSchemaImporterTest.WhenGenerateTheUnitFileMustBeSavedInTheOutputFolderConfiguration;
begin
  FImporter.Import(FConfiguration);

  Assert.IsTrue(TFile.Exists(Format('%s\%s.pas', [FConfiguration.OutputFolder, FConfiguration.Units[0].Name])));
end;

procedure TSchemaImporterTest.WhenGenerateTheUnitMustLoadTheFileHasExpected;
begin
  FImporter.Import(FConfiguration);

  CompareUnitDeclaration(
    '''
    unit MyUnit;

    interface

    {$M+}

    type
      MainModule = class;

      MainModule = class
      end;

    implementation

    end.

    ''', FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.WhenImportMustLoadTheSchemaOfAllUnitConfigurated;
begin
  var Converter := TSchemaConverterMock.Create;
  TSchemaImporter.Converters[TSchemaType.OpenAPI20] := Converter;

  FImporter.Import(FConfiguration);

  Assert.AreEqual(3, Converter.TimesCalled);
end;

procedure TSchemaImporterTest.WhenImportTheSchemaWithAFileConfigurationMustLoadTheConfigurationAndImportTheSchemaHasExpected;
begin
  var Converter := TSchemaConverterMock.Create;
  var FileName := GenerateTempFileName;
  TSchemaImporter.Converters[TSchemaType.OpenAPI30] := Converter;

  FConfiguration.Units[0].SchemaFiles[0].SchemaType := TSchemaType.OpenAPI30;
  FConfiguration.Units[1].SchemaFiles[0].SchemaType := TSchemaType.OpenAPI30;
  FConfiguration.Units[1].SchemaFiles[1].SchemaType := TSchemaType.OpenAPI30;

  SaveConfigurationFile(FileName);

  FImporter.Import(FileName);

  Assert.AreEqual(3, Converter.TimesCalled);
end;

procedure TSchemaImporterTest.WhenLoadTheConverterLoadTheSchemaAndDontLoadTheNamespaceInformationMustRaiseAnError;
begin
  var Converter := TSchemaConverterMock.Create;
  Converter.Namespace := EmptyStr;
  TSchemaImporter.Converters[TSchemaType.OpenAPI20] := Converter;

  Assert.WillRaise(
    procedure
    begin
      FImporter.Import(FConfiguration);
    end, ESchemaNamespaceNotLoaded);
end;

procedure TSchemaImporterTest.WhenLoadTheSchemaFileFromSistemaMustPassTheTextToTheLoadLoadSchemaFunction;
begin
  var Converter := TSchemaConverterMock.Create;
  FConfiguration.Units[0].SchemaFiles[0].SchemaType := TSchemaType.OpenAPI30;
  var Payload := 'My payload from file';
  TSchemaImporter.Converters[TSchemaType.OpenAPI30] := Converter;

  TFile.WriteAllText(FConfiguration.Units[0].SchemaFiles[0].FileName, Payload);

  FImporter.Import(FConfiguration);

  Assert.AreEqual(Payload, Converter.SchemaText);
end;

procedure TSchemaImporterTest.WhenTheArrayTypeIsAnObjectMustCreateTheAddFunctionForTheType;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      Schema.MainClass.AddProperty('MyProperty', FImporter.CreateArrayType(Schema.MainClass, Schema.MainClass));

      Schema.MainClass.AddProperty('MyProperty2', FImporter.CreateArrayType(Schema.MainClass, Schema.MainClass));
    end;

  FImporter.Import(FConfiguration);

  CompareUnitDeclaration(
    '''
    unit MyUnit;

    interface

    {$M+}

    type
      MainModule = class;

      MainModule = class
      private
        FMyProperty: System.TArray<MyUnit.MainModule>;
        FMyProperty2: System.TArray<MyUnit.MainModule>;
      public
        destructor Destroy; override;
        function AddMyProperty: MyUnit.MainModule;
        function AddMyProperty2: MyUnit.MainModule;
      published
        property MyProperty: System.TArray<MyUnit.MainModule> read FMyProperty write FMyProperty;
        property MyProperty2: System.TArray<MyUnit.MainModule> read FMyProperty2 write FMyProperty2;
      end;

    implementation

    { MainModule }

    destructor MainModule.Destroy;
    begin
      for var Item in FMyProperty do
        Item.Free;

      for var Item in FMyProperty2 do
        Item.Free;

      inherited;
    end;

    function MainModule.AddMyProperty: MyUnit.MainModule;
    begin
      Result := MyUnit.MainModule.Create;

      MyProperty := MyProperty + [Result];
    end;

    function MainModule.AddMyProperty2: MyUnit.MainModule;
    begin
      Result := MyUnit.MainModule.Create;

      MyProperty2 := MyProperty2 + [Result];
    end;

    end.

    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.WhenTheArrayTypeIsAReferenceMustLoadTheReferenceAndLoadTheArrayHasExpected;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      Schema.MainClass.AddProperty('MyProperty', FImporter.CreateArrayType(Schema.MainClass, FImporter.CreateReferenceType(Schema.MainClass, 'My Reference', 'My Namespace', Schema.MainClass.Name)));
    end;

  FImporter.Import(FConfiguration);

  CompareUnitDeclaration(
    '''
    unit MyUnit;

    interface

    {$M+}

    type
      MainModule = class;

      MainModule = class
      private
        FMyProperty: System.TArray<MyUnit.MainModule>;
      public
        destructor Destroy; override;
        function AddMyProperty: MyUnit.MainModule;
      published
        property MyProperty: System.TArray<MyUnit.MainModule> read FMyProperty write FMyProperty;
      end;

    implementation

    { MainModule }

    destructor MainModule.Destroy;
    begin
      for var Item in FMyProperty do
        Item.Free;

      inherited;
    end;

    function MainModule.AddMyProperty: MyUnit.MainModule;
    begin
      Result := MyUnit.MainModule.Create;

      MyProperty := MyProperty + [Result];
    end;

    end.

    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.WhenTheArrayTypeIsFromAnotherUnitMustLoadTheUnitInTheUsesList;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      Schema.MainClass.AddProperty('MyProp', FImporter.CreateArrayType(Schema.MainClass, FImporter.BuildInTypes[TBuildInType.ValueType]));
    end;

  FImporter.Import(FConfiguration);

  LinesCompareUnitDeclaration(
    '''
    unit MyUnit;

    interface

    {$M+}

    uses System.Rtti;

    type
    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.WhenTheClassDefinitionHaveAPropertyMustDeclareThePropertyInTheUnit;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      Schema.MainClass.AddProperty('MyProperty', FImporter.BuildInTypes[TBuildInType.IntegerType]);
    end;

  FImporter.Import(FConfiguration);

  CompareUnitDeclaration(
    '''
    unit MyUnit;

    interface

    {$M+}

    type
      MainModule = class;

      MainModule = class
      private
        FMyProperty: System.Integer;
      published
        property MyProperty: System.Integer read FMyProperty write FMyProperty;
      end;

    implementation

    end.

    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.WhenTheClassHasAnAliasDeclaredMustBuildTheUnitWithTheDefinitionHasExpected;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      FImporter.CreateAliasType(Schema.MainClass, 'Alias', FImporter.BuildInTypes[TBuildInType.IntegerType]);
      FImporter.CreateAliasType(Schema.MainClass, 'Alias2', FImporter.BuildInTypes[TBuildInType.IntegerType]);
      FImporter.CreateAliasType(Schema.MainClass, 'Alias3', FImporter.BuildInTypes[TBuildInType.IntegerType]);
    end;

  FImporter.Import(FConfiguration);

  CompareUnitDeclaration(
    '''
    unit MyUnit;

    interface

    {$M+}

    type
      MainModule = class;

      MainModule = class
      public type
        Alias = System.Integer;
        Alias2 = System.Integer;
        Alias3 = System.Integer;
      end;

    implementation

    end.

    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.WhenTheClassHasAttributesMustLoadTheAttributesDeclarationsHasExpected;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)

      function AddClass(const Name: String; const Parent: TTypeModuleDefinition): TTypeClassDefinition;
      begin
        Result := FImporter.CreateClassType(Parent, Name);

        FImporter.CreateJSONAttribute(Result);
      end;

    begin
      AddClass('TMyClass3', AddClass('TMyClass2', AddClass('TMyClass', Schema.MainClass)));
    end;

  FImporter.Import(FConfiguration);

  CompareUnitDeclaration(
    '''
    unit MyUnit;

    interface

    {$M+}

    type
      MainModule = class;

      MainModule = class
      public type
        TMyClass = class;

        [JSON]
        TMyClass = class
        public type
          TMyClass2 = class;

          [JSON]
          TMyClass2 = class
          public type
            TMyClass3 = class;

            [JSON]
            TMyClass3 = class
            end;
          end;
        end;
      end;

    implementation

    end.

    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.WhenTheClassHasEnumerationDeclaredMustLoadInThePublicTypeOfTheClassDeclaration;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      var Enumerator := FImporter.CreateEnumeratorType(Schema.MainClass, 'MyEnumerator');

      Enumerator.AddEnumeration('a');

      Enumerator.AddEnumeration('b');

      Enumerator.AddEnumeration('c');
    end;

  FImporter.Import(FConfiguration);

  CompareUnitDeclaration(
    '''
    unit MyUnit;

    interface

    {$M+}
    {$SCOPEDENUMS ON}

    type
      MainModule = class;

      MainModule = class
      public type
        MyEnumerator = (a, b, c);
      end;

    implementation

    end.

    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.WhenTheClassNameHasAnySpecialCharacterMustFormatTheNameToRemoveThisCharatersAndFixTheNameToCompileTheUnitCorrectly;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      FImporter.CreateClassType(Schema.MainClass, 'my.special-class;name');
    end;

  FImporter.Import(FConfiguration);

  CompareUnitDeclaration(
    '''
    unit MyUnit;

    interface

    {$M+}

    type
      MainModule = class;

      MainModule = class
      public type
        TMySpecialClassName = class;

        TMySpecialClassName = class
        end;
      end;

    implementation

    end.

    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.WhenTheClassTypeIsAClassDefinitionMustDeclareTheGetFunctionAndCreateTheClassIfTheValueIsntLoaded;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      Schema.MainClass.AddProperty('MyProperty', Schema.MainClass);
    end;

  FImporter.Import(FConfiguration);

  LinesCompareUnitDeclaration(
    '''
    unit MyUnit;

    interface

    {$M+}

    type
      MainModule = class;

      MainModule = class
      private
        FMyProperty: MyUnit.MainModule;
        function GetMyProperty: MyUnit.MainModule;
      public
        destructor Destroy; override;
      published
        property MyProperty: MyUnit.MainModule read GetMyProperty write FMyProperty;
      end;

    implementation

    { MainModule }

    destructor MainModule.Destroy;
    begin
      FMyProperty.Free;

      inherited;
    end;

    function MainModule.GetMyProperty: MyUnit.MainModule;
    begin
      if not Assigned(FMyProperty) then
        MyProperty := MyUnit.MainModule.Create;

      Result := FMyProperty;
    end;

    end.

    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.WhenTheConverterDoesntExistsMustRaiseAnError;
begin
  TSchemaImporter.Converters[TSchemaType.OpenAPI20] := nil;

  Assert.WillRaise(
    procedure
    begin
      FImporter.Import(FConfiguration);
    end, ESchemaConverterNotRegistered);
end;

procedure TSchemaImporterTest.WhenTheEnumeratorValueHasAnInvalidCharactererMustLoadTheFormatTheNameToRemoveTheInvalidCharacteres;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      var Enumerator := FImporter.CreateEnumeratorType(Schema.MainClass, 'MyEnum');

      Enumerator.AddEnumeration('%invalid.name@for|enumerator$value.');
    end;

  FImporter.Import(FConfiguration);

  CompareUnitDeclaration(
    '''
    unit MyUnit;

    interface

    {$M+}
    {$SCOPEDENUMS ON}

    type
      MainModule = class;

      MainModule = class
      public type
        [EnumValue('%invalid.name@for|enumerator$value.')]
        MyEnum = (InvalidNameForEnumeratorValue);
      end;

    implementation

    end.

    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.WhenTheEnumeratorValueHaveOnlyNumberMustInsertALetterBeforeTheNumberAndAppendTheEnumValueAttribute;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      var Enumerator := FImporter.CreateEnumeratorType(Schema.MainClass, 'MyEnum');

      Enumerator.AddEnumeration('1');

      Enumerator.AddEnumeration('2');

      Enumerator.AddEnumeration('3');
    end;

  FImporter.Import(FConfiguration);

  CompareUnitDeclaration(
    '''
    unit MyUnit;

    interface

    {$M+}
    {$SCOPEDENUMS ON}

    type
      MainModule = class;

      MainModule = class
      public type
        [EnumValue('1, 2, 3')]
        MyEnum = (t1, t2, t3);
      end;

    implementation

    end.

    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.WhenTheEnumeratorValueIsEmptyCantRaiseErrorWhenConvertingTheSchema;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      var Enumerator := FImporter.CreateEnumeratorType(Schema.MainClass, 'MyEnum');

      Enumerator.AddEnumeration(EmptyStr);

      Enumerator.AddEnumeration('Value');
    end;

  Assert.WillNotRaise(
    procedure
    begin
      FImporter.Import(FConfiguration);
    end);
end;

procedure TSchemaImporterTest.WhenTheEnumeratorValueIsEmptyMustTheLoadEmptyNameEnumeratorValue;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      var Enumerator := FImporter.CreateEnumeratorType(Schema.MainClass, 'MyEnum');

      Enumerator.AddEnumeration(EmptyStr);

      Enumerator.AddEnumeration('Value');
    end;

  FImporter.Import(FConfiguration);

  CompareUnitDeclaration(
    '''
    unit MyUnit;

    interface

    {$M+}
    {$SCOPEDENUMS ON}

    type
      MainModule = class;

      MainModule = class
      public type
        [EnumValue(', Value')]
        MyEnum = (tEmpty, Value);
      end;

    implementation

    end.

    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.WhenTheInterfaceHasAMethodAppendedMustLoadTheProcedureInTheUnit;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      var InterfaceType := FImporter.CreateInterfaceType(Schema.CurrentUnit, 'MainInterface');
      FImporter.CreateServiceMethod(InterfaceType, 'MyProcedure', nil);
    end;

  FImporter.Import(FConfiguration);

  LinesCompareUnitDeclaration(
    '''
      MainInterface = interface
        ['{100D96E2-C832-EAE7-CD9F-433D0A835F8B}']
        procedure MyProcedure;
      end;
    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.WhenTheInterfaceServiceHaveAnAttributeMustLoadTheInformationInTheGeneratedUnit;
begin
  FConfiguration.Units[0].SchemaFiles[0].ServiceInterfaceName := 'MainInterface';

  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      if Schema.MainClass.Name = 'MainModule' then
        FImporter.CreateRemoteNameAttribute(Schema.ServiceInterface, 'Remote');
    end;

  FImporter.Import(FConfiguration);

  LinesCompareUnitDeclaration(
    '''
      [RemoteName('Remote')]
      MainInterface = interface
        ['{100D96E2-C832-EAE7-CD9F-433D0A835F8B}']
      end;
    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.WhenTheLastLevelClassHasEspecialNameMustLoadTheFunctionsWithTheCorrectName;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)

      function AddClass(const Name: String; const Parent: TTypeModuleDefinition): TTypeClassDefinition;
      begin
        Result := FImporter.CreateClassType(Parent, Name);
      end;

    begin
      if Schema.MainClass.Name = 'MainModule' then
      begin
        var ClassDefinition := AddClass('.my.class', Schema.MainClass);

        ClassDefinition.AddProperty('MyProp', FImporter.CreateArrayType(Schema.MainClass, FImporter.BuildInTypes[TBuildInType.IntegerType]));
      end;
    end;

  FImporter.Import(FConfiguration);

  CompareUnitDeclaration(
    '''
    unit MyUnit;

    interface

    {$M+}

    type
      MainModule = class;

      MainModule = class
      public type
        TMyClass = class;

        TMyClass = class
        private
          FMyProp: System.TArray<System.Integer>;
        public
          procedure AddMyProp(const Value: System.Integer);
        published
          property MyProp: System.TArray<System.Integer> read FMyProp write FMyProp;
        end;
      end;

    implementation

    { MainModule.TMyClass }

    procedure MainModule.TMyClass.AddMyProp(const Value: System.Integer);
    begin
      MyProp := MyProp + [Value];
    end;

    end.

    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.WhenTheMainClassHasAnotherClassAppendedMustLoadThisClassInPublicTypeSectionFromTheMainClass;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      FImporter.CreateClassType(Schema.MainClass, 'TMyClass');
    end;

  FImporter.Import(FConfiguration);

  CompareUnitDeclaration(
    '''
    unit MyUnit;

    interface

    {$M+}

    type
      MainModule = class;

      MainModule = class
      public type
        TMyClass = class;

        TMyClass = class
        end;
      end;

    implementation

    end.

    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.WhenTheMainClassHasTheSameNameInTwoDifferentConfigurationsTheyCannotShareTheSameClassInstance;
begin
  var Converter := TSchemaConverterMock.Create;
  var Converter2 := TSchemaConverterMock.Create;
  FConfiguration.Units[0].SchemaFiles[0].MainModuleName := 'MyMainClassName';
  FConfiguration.Units[0].SchemaFiles[0].SchemaType := TSchemaType.OpenAPI20;
  FConfiguration.Units[1].SchemaFiles[0].MainModuleName := 'MyMainClassName2';
  FConfiguration.Units[1].SchemaFiles[0].SchemaType := TSchemaType.OpenAPI30;
  var MainClassAssert: TTypeClassDefinition := nil;
  TSchemaImporter.Converters[TSchemaType.OpenAPI20] := Converter;
  TSchemaImporter.Converters[TSchemaType.OpenAPI30] := Converter2;

  Converter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      MainClassAssert := Schema.MainClass;
    end;

  Converter2.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      Assert.IsFalse(MainClassAssert = Schema.MainClass);
    end;

  FImporter.Import(FConfiguration);
end;

procedure TSchemaImporterTest.WhenTheMethodHasAReturnTypeMustDeclareAFunctionWithTheReturnTypeInTheDeclaration;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      var InterfaceType := FImporter.CreateInterfaceType(Schema.CurrentUnit, 'MainInterface');
      FImporter.CreateServiceMethod(InterfaceType, 'MyProcedure', FImporter.BuildInTypes[TBuildInType.IntegerType]);
    end;

  FImporter.Import(FConfiguration);

  LinesCompareUnitDeclaration(
    '''
      MainInterface = interface
        ['{100D96E2-C832-EAE7-CD9F-433D0A835F8B}']
        function MyProcedure: System.Integer;
      end;

    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.WhenTheMethodHasMoreThanOneParameterMustLoadAllInTheGeneratedUnit;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      var InterfaceType := FImporter.CreateInterfaceType(Schema.CurrentUnit, 'MainInterface');

      var MyMethod := FImporter.CreateServiceMethod(InterfaceType, 'MyMethod', nil);

      FImporter.CreateParameter(MyMethod, 'Parameter1', FImporter.BuildInTypes[TBuildInType.IntegerType]);
      FImporter.CreateParameter(MyMethod, 'Parameter2', FImporter.BuildInTypes[TBuildInType.StringType]);
      FImporter.CreateParameter(MyMethod, 'Parameter3', FImporter.BuildInTypes[TBuildInType.DoubleType]);
    end;

  FImporter.Import(FConfiguration);

  LinesCompareUnitDeclaration(
    '''
      MainInterface = interface
        ['{100D96E2-C832-EAE7-CD9F-433D0A835F8B}']
        procedure MyMethod(const Parameter1: System.Integer; const Parameter2: System.String; const Parameter3: System.Double);
      end;
    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.WhenTheMethodHasMoreThanOneParameterOptionalMustDeclareAllVariationsOfTheMethod;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      var InterfaceType := FImporter.CreateInterfaceType(Schema.CurrentUnit, 'MainInterface');

      var MyMethod := FImporter.CreateServiceMethod(InterfaceType, 'MyMethod', nil);

      FImporter.CreateParameter(MyMethod, 'Parameter', FImporter.BuildInTypes[TBuildInType.IntegerType]).IsOptional := True;
      FImporter.CreateParameter(MyMethod, 'Parameter2', FImporter.BuildInTypes[TBuildInType.IntegerType]).IsOptional := True;
    end;

  FImporter.Import(FConfiguration);

  LinesCompareUnitDeclaration(
    '''
      MainInterface = interface
        ['{100D96E2-C832-EAE7-CD9F-433D0A835F8B}']
        procedure MyMethod; overload;
        procedure MyMethod(const Parameter: System.Integer); overload;
        procedure MyMethod(const Parameter, Parameter2: System.Integer); overload;
      end;
    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.WhenTheMethodOfAnInterfaceServiceHasAParameterOptionalMustDeclareThenOverloadDirective;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      var InterfaceType := FImporter.CreateInterfaceType(Schema.CurrentUnit, 'MainInterface');

      var MyMethod := FImporter.CreateServiceMethod(InterfaceType, 'MyMethod', nil);

      FImporter.CreateParameter(MyMethod, 'Parameter', FImporter.BuildInTypes[TBuildInType.IntegerType]).IsOptional := True;
    end;

  FImporter.Import(FConfiguration);

  LinesCompareUnitDeclaration(
    '''
      MainInterface = interface
        ['{100D96E2-C832-EAE7-CD9F-433D0A835F8B}']
        procedure MyMethod; overload;
    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.WhenTheMethodWithOptionalParametersHasAttributesMustLoadTheAttributesInAllDeclarations;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      var InterfaceType := FImporter.CreateInterfaceType(Schema.CurrentUnit, 'MainInterface');

      var MyMethod := FImporter.CreateServiceMethod(InterfaceType, 'MyMethod', nil);

      FImporter.CreateGetAttribute(MyMethod);

      FImporter.CreateParameter(MyMethod, 'Parameter', FImporter.BuildInTypes[TBuildInType.IntegerType]).IsOptional := True;
      FImporter.CreateParameter(MyMethod, 'Parameter2', FImporter.BuildInTypes[TBuildInType.IntegerType]).IsOptional := True;
    end;

  FImporter.Import(FConfiguration);

  LinesCompareUnitDeclaration(
    '''
      MainInterface = interface
        ['{100D96E2-C832-EAE7-CD9F-433D0A835F8B}']
        [Get]
        procedure MyMethod; overload;
        [Get]
        procedure MyMethod(const Parameter: System.Integer); overload;
        [Get]
        procedure MyMethod(const Parameter, Parameter2: System.Integer); overload;
      end;
    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.WhenTheNameOfMainClassIsTheSameInAnotherSchemaFileMustUseTheSameClassDeclaration;
begin
  var Converter := TSchemaConverterMock.Create;
  var Converter2 := TSchemaConverterMock.Create;
  FConfiguration.Units[0].SchemaFiles[0].MainModuleName := 'MyMainClassName';
  FConfiguration.Units[0].SchemaFiles[0].SchemaType := TSchemaType.OpenAPI30;
  FConfiguration.Units[1].SchemaFiles[0].MainModuleName := 'MyMainClassName';
  FConfiguration.Units[1].SchemaFiles[0].SchemaType := TSchemaType.OpenAPI31;
  var MainClassAssert: TTypeClassDefinition := nil;
  TSchemaImporter.Converters[TSchemaType.OpenAPI30] := Converter;
  TSchemaImporter.Converters[TSchemaType.OpenAPI31] := Converter2;

  Converter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      MainClassAssert := Schema.MainClass;
    end;

  Converter2.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      Assert.AreEqual(MainClassAssert, Schema.MainClass);
    end;

  FImporter.Import(FConfiguration);
end;

procedure TSchemaImporterTest.WhenTheNamespaceDoesntHaveThePrefixNameConfigurationMustRaiseAnError;
begin
  FConfiguration.Namespaces[0].Free;

  FConfiguration.Namespaces := nil;

  Assert.WillRaise(
    procedure
    begin
      FImporter.Import(FConfiguration);
    end, ESchemaNamespaceWithoutConfiguraton);
end;

procedure TSchemaImporterTest.WhenTheParentClassHasSpecialCharacteresMustFormatTheClassNameHasExpected;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)

      function AddClass(const Name: String; const Parent: TTypeModuleDefinition): TTypeClassDefinition;
      begin
        Result := FImporter.CreateClassType(Parent, Name);
      end;

    begin
      var ClassDefinition := AddClass('TMyClass3', AddClass('my.special-class;name', AddClass('TMyClass', Schema.MainClass)));

      ClassDefinition.AddProperty('MyProp', ClassDefinition);
    end;

  FImporter.Import(FConfiguration);

  CompareUnitDeclaration(
    '''
    unit MyUnit;

    interface

    {$M+}

    type
      MainModule = class;

      MainModule = class
      public type
        TMyClass = class;

        TMyClass = class
        public type
          TMySpecialClassName = class;

          TMySpecialClassName = class
          public type
            TMyClass3 = class;

            TMyClass3 = class
            private
              FMyProp: MyUnit.MainModule.TMyClass.TMySpecialClassName.TMyClass3;
              function GetMyProp: MyUnit.MainModule.TMyClass.TMySpecialClassName.TMyClass3;
            public
              destructor Destroy; override;
            published
              property MyProp: MyUnit.MainModule.TMyClass.TMySpecialClassName.TMyClass3 read GetMyProp write FMyProp;
            end;
          end;
        end;
      end;

    implementation

    { MainModule.TMyClass.TMySpecialClassName.TMyClass3 }

    destructor MainModule.TMyClass.TMySpecialClassName.TMyClass3.Destroy;
    begin
      FMyProp.Free;

      inherited;
    end;

    function MainModule.TMyClass.TMySpecialClassName.TMyClass3.GetMyProp: MyUnit.MainModule.TMyClass.TMySpecialClassName.TMyClass3;
    begin
      if not Assigned(FMyProp) then
        MyProp := MyUnit.MainModule.TMyClass.TMySpecialClassName.TMyClass3.Create;

      Result := FMyProp;
    end;

    end.

    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.WhenThePropertyConfigurationIsntFoundMustRaiseAnError;
begin
  var PropertyConfiguration := TPropertyConfiguration.Create;
  PropertyConfiguration.TypeName := 'my:MainModule';
  PropertyConfiguration.Name := 'AnotherMyProperty';
  PropertyConfiguration.ChangeName := 'ChangeName';

  FConfiguration.PropertyConfiguration := [PropertyConfiguration];

  Assert.WillRaise(
    procedure
    begin
      FImporter.Import(FConfiguration);
    end, EPropertyConfigurationNotFound);
end;

procedure TSchemaImporterTest.WhenThePropertyHasAnArrayTypeOfAConcretTypeMustCreateTheAddProcedureWithAParameterOsTheArrayType;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      Schema.MainClass.AddProperty('MyProp', FImporter.CreateArrayType(Schema.MainClass, FImporter.BuildInTypes[TBuildInType.IntegerType]));
    end;

  FImporter.Import(FConfiguration);

  CompareUnitDeclaration(
    '''
    unit MyUnit;

    interface

    {$M+}

    type
      MainModule = class;

      MainModule = class
      private
        FMyProp: System.TArray<System.Integer>;
      public
        procedure AddMyProp(const Value: System.Integer);
      published
        property MyProp: System.TArray<System.Integer> read FMyProp write FMyProp;
      end;

    implementation

    { MainModule }

    procedure MainModule.AddMyProp(const Value: System.Integer);
    begin
      MyProp := MyProp + [Value];
    end;

    end.

    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.WhenThePropertyHasAnSpecialCharacterMustAppendTheAmpersandBeforeTheClassName;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      Schema.MainClass.AddProperty('if', FImporter.BuildInTypes[TBuildInType.IntegerType]);
    end;

  FImporter.Import(FConfiguration);

  CompareUnitDeclaration(
    '''
    unit MyUnit;

    interface

    {$M+}

    uses Blue.Print.Types;

    type
      MainModule = class;

      MainModule = class
      private
        FIf: System.Integer;
      published
        [FieldName('if')]
        property &if: System.Integer read FIf write FIf;
      end;

    implementation

    end.

    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.WhenThePropertyHasAReferenceTypeMustFindTheReferenceAndLoadThePropertyValue;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      if Schema.MainClass.Name = 'MainModule' then
      begin
        var Enumerator := FImporter.CreateEnumeratorType(Schema.MainClass, 'MyEnumerator');

        Enumerator.AddEnumeration('Value');

        FImporter.AddType('My Namespace', Enumerator);

        var Reference := FImporter.CreateReferenceType(Schema.MainClass, 'My Reference', 'My Namespace', 'MyEnumerator');

        Schema.MainClass.AddProperty('MyProperty', Reference);
      end;
    end;

  FImporter.Import(FConfiguration);

  CompareUnitDeclaration(
    '''
    unit MyUnit;

    interface

    {$M+}
    {$SCOPEDENUMS ON}

    type
      MainModule = class;

      MainModule = class
      public type
        MyEnumerator = (Value);
      private
        FMyProperty: MyUnit.MainModule.MyEnumerator;
      published
        property MyProperty: MyUnit.MainModule.MyEnumerator read FMyProperty write FMyProperty;
      end;

    implementation

    end.

    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.WhenThePropertyHasASubTypeCantLoadTheClassNameInTheUsesList;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)

      function AddClass(const Namespace, Name: String; const Parent: TTypeModuleDefinition): TTypeClassDefinition;
      begin
        Result := FImporter.CreateClassType(Parent, Name);
      end;

    begin
      var ClassDefinition := AddClass('My Namespace', 'TMyClass', Schema.MainClass);
      var EnumeratorDefinition := FImporter.CreateEnumeratorType(ClassDefinition, 'MyEnumerator');

      EnumeratorDefinition.AddEnumeration('Value');

      Schema.MainClass.AddProperty('MyProperty', EnumeratorDefinition);
    end;

  FImporter.Import(FConfiguration);

  CompareUnitDeclaration(
    '''
    unit MyUnit;

    interface

    {$M+}
    {$SCOPEDENUMS ON}

    type
      MainModule = class;

      MainModule = class
      public type
        TMyClass = class;

        TMyClass = class
        public type
          MyEnumerator = (Value);
        end;
      private
        FMyProperty: MyUnit.MainModule.TMyClass.MyEnumerator;
      published
        property MyProperty: MyUnit.MainModule.TMyClass.MyEnumerator read FMyProperty write FMyProperty;
      end;

    implementation

    end.

    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.WhenThePropertyHasInvalidCharacteresInTheNameMustFixTheNameAndApplyTheFieldNameAttribute;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      Schema.MainClass.AddProperty('%invalid.name@for|property.', FImporter.BuildInTypes[TBuildInType.IntegerType]);
    end;

  FImporter.Import(FConfiguration);

  CompareUnitDeclaration(
    '''
    unit MyUnit;

    interface

    {$M+}

    uses Blue.Print.Types;

    type
      MainModule = class;

      MainModule = class
      private
        FInvalidNameForProperty: System.Integer;
      published
        [FieldName('%invalid.name@for|property.')]
        property InvalidNameForProperty: System.Integer read FInvalidNameForProperty write FInvalidNameForProperty;
      end;

    implementation

    end.

    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.WhenThePropertyHasntATypeLoadedMustRaiseAnError;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      Schema.MainClass.AddProperty('MyProperty', nil);
    end;

  Assert.WillRaise(
    procedure
    begin
      FImporter.Import(FConfiguration);
    end, EPropertyWithoutType);
end;

procedure TSchemaImporterTest.WhenThePropertyHasThePatternPropertyValueLoadedMustCreateThePatternPropertyAttributeInTheClass;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      FImporter.CreatePatternPropertyAttribute(Schema.MainClass.AddProperty('MyProperty', FImporter.BuildInTypes[TBuildInType.IntegerType]), 'xxxx');
    end;

  FImporter.Import(FConfiguration);

  LinesCompareUnitDeclaration(
    '''
      published
        [PatternProperty('xxxx')]
        property MyProperty: System.Integer read FMyProperty write FMyProperty;
      end;

    implementation
    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.WhenThePropertyIsOptionalMustCreateTheFieldForStoreTheIsStoredInfoAndCreateTheSetFunctionForTheProperty;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      Schema.MainClass.AddProperty('MyProperty', FImporter.BuildInTypes[TBuildInType.IntegerType]).Optional := True;

      Schema.MainClass.AddProperty('MyProperty2', FImporter.BuildInTypes[TBuildInType.IntegerType]).Optional := True;
    end;

  FImporter.Import(FConfiguration);

  CompareUnitDeclaration(
    '''
    unit MyUnit;

    interface

    {$M+}

    type
      MainModule = class;

      MainModule = class
      private
        FMyProperty: System.Integer;
        FMyPropertyStored: Boolean;
        FMyProperty2: System.Integer;
        FMyProperty2Stored: Boolean;
        procedure SetMyProperty(const Value: System.Integer);
        procedure SetMyProperty2(const Value: System.Integer);
      public
        property IsMyPropertyStored: Boolean read FMyPropertyStored;
        property IsMyProperty2Stored: Boolean read FMyProperty2Stored;
      published
        property MyProperty: System.Integer read FMyProperty write SetMyProperty stored FMyPropertyStored;
        property MyProperty2: System.Integer read FMyProperty2 write SetMyProperty2 stored FMyProperty2Stored;
      end;

    implementation

    { MainModule }

    procedure MainModule.SetMyProperty(const Value: System.Integer);
    begin
      FMyProperty := Value;
      FMyPropertyStored := True;
    end;

    procedure MainModule.SetMyProperty2(const Value: System.Integer);
    begin
      FMyProperty2 := Value;
      FMyProperty2Stored := True;
    end;

    end.

    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.WhenThePropertyNameHasASpecialNameMustAppendTheFieldNameAttribute;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      Schema.MainClass.AddProperty('if', FImporter.BuildInTypes[TBuildInType.IntegerType]);
    end;

  FImporter.Import(FConfiguration);

  CompareUnitDeclaration(
    '''
    unit MyUnit;

    interface

    {$M+}

    uses Blue.Print.Types;

    type
      MainModule = class;

      MainModule = class
      private
        FIf: System.Integer;
      published
        [FieldName('if')]
        property &if: System.Integer read FIf write FIf;
      end;

    implementation

    end.

    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.WhenThePropertyNeedTheGetFunctionMustDeclareAllFunctionsHasExpected;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      Schema.MainClass.AddProperty('MyProperty', Schema.MainClass);

      Schema.MainClass.AddProperty('MyProperty2', Schema.MainClass);
    end;

  FImporter.Import(FConfiguration);

  CompareUnitDeclaration(
    '''
    unit MyUnit;

    interface

    {$M+}

    type
      MainModule = class;

      MainModule = class
      private
        FMyProperty: MyUnit.MainModule;
        FMyProperty2: MyUnit.MainModule;
        function GetMyProperty: MyUnit.MainModule;
        function GetMyProperty2: MyUnit.MainModule;
      public
        destructor Destroy; override;
      published
        property MyProperty: MyUnit.MainModule read GetMyProperty write FMyProperty;
        property MyProperty2: MyUnit.MainModule read GetMyProperty2 write FMyProperty2;
      end;

    implementation

    { MainModule }

    destructor MainModule.Destroy;
    begin
      FMyProperty.Free;

      FMyProperty2.Free;

      inherited;
    end;

    function MainModule.GetMyProperty: MyUnit.MainModule;
    begin
      if not Assigned(FMyProperty) then
        MyProperty := MyUnit.MainModule.Create;

      Result := FMyProperty;
    end;

    function MainModule.GetMyProperty2: MyUnit.MainModule;
    begin
      if not Assigned(FMyProperty2) then
        MyProperty2 := MyUnit.MainModule.Create;

      Result := FMyProperty2;
    end;

    end.

    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.WhenThePropertyTypeIsAClassDefinitionMustDeclareTheDestroyProcedureInThePublicSection;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      Schema.MainClass.AddProperty('MyProperty', Schema.MainClass);
    end;

  FImporter.Import(FConfiguration);

  LinesCompareUnitDeclaration(
    '''
    type
      MainModule = class;

      MainModule = class
      private
        FMyProperty: MyUnit.MainModule;
        function GetMyProperty: MyUnit.MainModule;
      public
        destructor Destroy; override;
    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.WhenThePropertyTypeIsAClassDefinitionTypeMustLoadTheDestructorToDestroyTheVariableReference;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      Schema.MainClass.AddProperty('MyProperty', Schema.MainClass);
    end;

  FImporter.Import(FConfiguration);

  LinesCompareUnitDeclaration(
    '''
    { MainModule }

    destructor MainModule.Destroy;
    begin
      FMyProperty.Free;

      inherited;
    end;
    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.WhenThePropertyTypeIsAnArrayMustDeclareTheTypeWithTheTArraySystemType;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      Schema.MainClass.AddProperty('MyProperty', FImporter.CreateArrayType(Schema.MainClass, Schema.MainClass));
    end;

  FImporter.Import(FConfiguration);

  LinesCompareUnitDeclaration(
    '''
      published
        property MyProperty: System.TArray<MyUnit.MainModule> read FMyProperty write FMyProperty;
      end;

    implementation
    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.WhenThePropertyTypeIsAReferenceToAClassDefinitionTypeMustLoadTheGetFunctionForTheProperty;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      Schema.MainClass.AddProperty('MyProperty', FImporter.CreateReferenceType(Schema.MainClass, 'My Reference', 'My Namespace', Schema.MainClass.Name));
    end;

  FImporter.Import(FConfiguration);

  CompareUnitDeclaration(
    '''
    unit MyUnit;

    interface

    {$M+}

    type
      MainModule = class;

      MainModule = class
      private
        FMyProperty: MyUnit.MainModule;
        function GetMyProperty: MyUnit.MainModule;
      public
        destructor Destroy; override;
      published
        property MyProperty: MyUnit.MainModule read GetMyProperty write FMyProperty;
      end;

    implementation

    { MainModule }

    destructor MainModule.Destroy;
    begin
      FMyProperty.Free;

      inherited;
    end;

    function MainModule.GetMyProperty: MyUnit.MainModule;
    begin
      if not Assigned(FMyProperty) then
        MyProperty := MyUnit.MainModule.Create;

      Result := FMyProperty;
    end;

    end.

    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.WhenThePropertyTypeIsAReferenceToAnArrayWithAClassDefinitionTypeMustLoadTheAddFunctionHasExpected;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      if Schema.MainClass.Name = 'MainModule' then
      begin
        FImporter.AddType('My Namespace', FImporter.CreateAliasType(Schema.MainClass, 'MyArray', FImporter.CreateArrayType(Schema.MainClass, Schema.MainClass)));

        Schema.MainClass.AddProperty('MyProperty', FImporter.CreateReferenceType(Schema.MainClass, 'My Reference', 'My Namespace', 'MyArray'));
      end;
    end;

  FImporter.Import(FConfiguration);

  CompareUnitDeclaration(
    '''
    unit MyUnit;

    interface

    {$M+}

    type
      MainModule = class;

      MainModule = class
      public type
        MyArray = System.TArray<MyUnit.MainModule>;
      private
        FMyProperty: MyUnit.MainModule.MyArray;
      public
        destructor Destroy; override;
        function AddMyProperty: MyUnit.MainModule;
      published
        property MyProperty: MyUnit.MainModule.MyArray read FMyProperty write FMyProperty;
      end;

    implementation

    { MainModule }

    destructor MainModule.Destroy;
    begin
      for var Item in FMyProperty do
        Item.Free;

      inherited;
    end;

    function MainModule.AddMyProperty: MyUnit.MainModule;
    begin
      Result := MyUnit.MainModule.Create;

      MyProperty := MyProperty + [Result];
    end;

    end.

    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.WhenThePropertyTypeIsTheDynamicPropertyTypeCantLoadTheFieldNameAttributeIfTheNameIsInvalid;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      Schema.MainClass.AddProperty('.MyDynamic.', FImporter.CreateDynamicPropertyType(Schema.MainClass, FImporter.BuildInTypes[TBuildInType.IntegerType]));
    end;

  FImporter.Import(FConfiguration);

  CompareUnitDeclaration(
    '''
    unit MyUnit;

    interface

    {$M+}

    type
      MainModule = class;

      MainModule = class
      private
        FMyDynamic: Blue.Print.Types.TDynamicProperty<System.Integer>;
      public
        procedure AddMyDynamic(const Name: System.String; const Value: System.Integer);
      published
        property MyDynamic: Blue.Print.Types.TDynamicProperty<System.Integer> read FMyDynamic write FMyDynamic;
      end;

    implementation

    { MainModule }

    procedure MainModule.AddMyDynamic(const Name: System.String; const Value: System.Integer);
    begin
      MyDynamic := MyDynamic + [TDynamicPair<System.Integer>.Create(Name, Value)];
    end;

    end.

    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.WhenTheReturnTypeOfAMethodIsFromAnotherUnitMustLoadTheUnitInTheUsesList;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      var InterfaceType := FImporter.CreateInterfaceType(Schema.CurrentUnit, 'MainInterface');

      FImporter.CreateServiceMethod(InterfaceType, 'MyMethod', FImporter.BuildInTypes[TBuildInType.ValueType]);
    end;

  FImporter.Import(FConfiguration);

  LinesCompareUnitDeclaration(
    '''
    unit MyUnit;

    interface

    {$M+}

    uses System.Rtti;

    type
    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.WhenTheSchemaHasEnumerationsMustLoadTheScopedEnumsCompilerDirective;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      var Enumerator := FImporter.CreateEnumeratorType(Schema.MainClass, 'MyEnum');

      Enumerator.AddEnumeration('Value');
    end;

  FImporter.Import(FConfiguration);

  CompareUnitDeclaration(
    '''
    unit MyUnit;

    interface

    {$M+}
    {$SCOPEDENUMS ON}

    type
      MainModule = class;

      MainModule = class
      public type
        MyEnum = (Value);
      end;

    implementation

    end.

    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.WhenTheServiceInterfaceNameConfigurationIsLoadedMustCreateTheInterfaceWithTheNameInTheConfiguration;
begin
  FConfiguration.Units[0].SchemaFiles[0].ServiceInterfaceName := 'MyInterface';

  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      if Schema.MainClass.Name = 'MainModule' then
        Assert.AreEqual('MyInterface', Schema.ServiceInterface.Name);
    end;

  FImporter.Import(FConfiguration);
end;

procedure TSchemaImporterTest.WhenTheServiceInterfaceNameConfigurationIsLoadedMustCreateTheTypeAndLoadInTheSchemaClass;
begin
  FConfiguration.Units[0].SchemaFiles[0].ServiceInterfaceName := 'MyService';

  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      if Schema.MainClass.Name = 'MainModule' then
        Assert.IsNotNil(Schema.ServiceInterface);
    end;

  FImporter.Import(FConfiguration);
end;

procedure TSchemaImporterTest.WhenTheServiceInterfaceNameConfigurationIsntLoadedCantCreateTheInterfaceService;
begin
  FConfiguration.Units[0].SchemaFiles[0].ServiceInterfaceName := EmptyStr;

  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      if Schema.MainClass.Name = 'MainModule' then
        Assert.IsNil(Schema.ServiceInterface);
    end;

  FImporter.Import(FConfiguration);
end;

procedure TSchemaImporterTest.WhenTheServiceInterfaceIsCreatedMustLoadTheInterfaceTypeInTheUnitGenerated;
begin
  FConfiguration.Units[0].SchemaFiles[0].ServiceInterfaceName := 'MainInterface';

  FImporter.Import(FConfiguration);

  LinesCompareUnitDeclaration(
    '''
    unit MyUnit;

    interface

    {$M+}

    type
      MainModule = class;

      MainModule = class
      end;

      MainInterface = interface
    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.WhenTheServiceInterfaceIsTheSameInTwoSchemaFilesMustLoadTheSameVariable;
begin
  FConfiguration.Units[1].SchemaFiles[0].ServiceInterfaceName := 'MyInterface';
  FConfiguration.Units[1].SchemaFiles[1].ServiceInterfaceName := 'MyInterface';
  var MyInterface: TTypeInterfaceDefinition := nil;

  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      if Assigned(MyInterface) then
        Assert.AreEqual(MyInterface, Schema.ServiceInterface)
      else
        MyInterface := Schema.ServiceInterface;
    end;

  FImporter.Import(FConfiguration);
end;

procedure TSchemaImporterTest.WhenTheStringTypeIsDeclaredCantUseTheEscapeCharacterInTheName;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      FImporter.CreateAliasType(Schema.MainClass, 'MyAlias', FImporter.BuildInTypes[TBuildInType.StringType]);
    end;

  FImporter.Import(FConfiguration);

  CompareUnitDeclaration(
    '''
    unit MyUnit;

    interface

    {$M+}

    type
      MainModule = class;

      MainModule = class
      public type
        MyAlias = System.String;
      end;

    implementation

    end.

    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.WhenTheTypeHasAReservedNameTheTypeMustUseTheAmpersandBeforeTheName;
begin
  var ReservedNames := ['type', 'mod', 'to', 'if', 'then', 'else', 'type', 'class', 'array', 'object', 'string', 'const', 'not', 'in', 'file', 'is', 'end', 'label', 'function', 'procedure'];

  for var ReservedName in ReservedNames do
  begin
    var Importer := TSchemaImporter.Create;

    FConverter.WhenExecuteConvert :=
      procedure (Schema: TSchema)
      begin
        var Enumerator := FImporter.CreateEnumeratorType(Schema.MainClass, ReservedName);

        Enumerator.AddEnumeration('a');

        FImporter.CreateClassType(Schema.MainClass, ReservedName);
      end;

    Importer.Import(FConfiguration);

    CompareUnitDeclaration(Format(
      '''
      unit MyUnit;

      interface

      {$M+}
      {$SCOPEDENUMS ON}

      type
        MainModule = class;

        MainModule = class
        public type
          &%0:s = (a);

          &%0:s = class;

          &%0:s = class
          end;
        end;

      implementation

      end.

      ''',
      [ReservedName]), FConfiguration.Units[0]);

    Importer.Free;
  end;
end;

procedure TSchemaImporterTest.WhenTheTypeIsAClassDefinitionTypeMustCreateTheGetFunctionAndUseThePropertyToLoadTheValueToFillTheStoredFieldIfIsOptionalTheProperty;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      Schema.MainClass.AddProperty('MyProperty', Schema.MainClass);
    end;

  FImporter.Import(FConfiguration);

  CompareUnitDeclaration(
    '''
    unit MyUnit;

    interface

    {$M+}

    type
      MainModule = class;

      MainModule = class
      private
        FMyProperty: MyUnit.MainModule;
        function GetMyProperty: MyUnit.MainModule;
      public
        destructor Destroy; override;
      published
        property MyProperty: MyUnit.MainModule read GetMyProperty write FMyProperty;
      end;

    implementation

    { MainModule }

    destructor MainModule.Destroy;
    begin
      FMyProperty.Free;

      inherited;
    end;

    function MainModule.GetMyProperty: MyUnit.MainModule;
    begin
      if not Assigned(FMyProperty) then
        MyProperty := MyUnit.MainModule.Create;

      Result := FMyProperty;
    end;

    end.

    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.WhenTheTypeIsAnAliasToAnArrayTypeMustCreateTheAddFunctionWithTheInternalAliasType;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      Schema.MainClass.AddProperty('MyProperty', FImporter.CreateAliasType(Schema.MainClass, 'MyAlias', FImporter.CreateArrayType(Schema.MainClass, Schema.MainClass)));
    end;

  FImporter.Import(FConfiguration);

  CompareUnitDeclaration(
    '''
    unit MyUnit;

    interface

    {$M+}

    type
      MainModule = class;

      MainModule = class
      public type
        MyAlias = System.TArray<MyUnit.MainModule>;
      private
        FMyProperty: MyUnit.MainModule.MyAlias;
      public
        destructor Destroy; override;
        function AddMyProperty: MyUnit.MainModule;
      published
        property MyProperty: MyUnit.MainModule.MyAlias read FMyProperty write FMyProperty;
      end;

    implementation

    { MainModule }

    destructor MainModule.Destroy;
    begin
      for var Item in FMyProperty do
        Item.Free;

      inherited;
    end;

    function MainModule.AddMyProperty: MyUnit.MainModule;
    begin
      Result := MyUnit.MainModule.Create;

      MyProperty := MyProperty + [Result];
    end;

    end.

    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.WhenTheTypeIsFoundMustLoadTheTypeInTheParameterAsExpected;
begin
  var ParentModule := TTypeUnitDefinition.Create;
  var TypeDefinition: TTypeDefinition;

  var CurrentClassDefinition := FImporter.CreateClassType(ParentModule, 'AClassName');

  FImporter.AddNamespace('My Namespace', 'my');

  FImporter.AddType('My Namespace', CurrentClassDefinition);

  FImporter.TryFindType('My Namespace', 'AClassName', TypeDefinition);

  Assert.AreEqual(TypeDefinition, CurrentClassDefinition);

  ParentModule.Free;
end;

procedure TSchemaImporterTest.WhenTheTypeOfAPropertyIsFromSystemCantAddTheSystemInTheUsesList;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      Schema.MainClass.AddProperty('MyProperty', FImporter.BuildInTypes[TBuildInType.IntegerType]);
    end;

  FImporter.Import(FConfiguration);

  CompareUnitDeclaration(
    '''
    unit MyUnit;

    interface

    {$M+}

    type
      MainModule = class;

      MainModule = class
      private
        FMyProperty: System.Integer;
      published
        property MyProperty: System.Integer read FMyProperty write FMyProperty;
      end;

    implementation

    end.

    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.WhenTheTypeOfDynamicPropertyIsAClassDefinitionMustCreateTheAddFunctionToAddThePropertyNameAndReturntTheClassDefinitionInTheReturnOfTheFunction;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      Schema.MainClass.AddProperty('MyDynamic', FImporter.CreateDynamicPropertyType(Schema.MainClass, Schema.MainClass));
    end;

  FImporter.Import(FConfiguration);

  CompareUnitDeclaration(
    '''
    unit MyUnit;

    interface

    {$M+}

    type
      MainModule = class;

      MainModule = class
      private
        FMyDynamic: Blue.Print.Types.TDynamicProperty<MyUnit.MainModule>;
      public
        destructor Destroy; override;
        function AddMyDynamic(const Name: System.String): MyUnit.MainModule;
      published
        property MyDynamic: Blue.Print.Types.TDynamicProperty<MyUnit.MainModule> read FMyDynamic write FMyDynamic;
      end;

    implementation

    { MainModule }

    destructor MainModule.Destroy;
    begin
      for var Item in FMyDynamic do
        Item.Value.Free;

      inherited;
    end;

    function MainModule.AddMyDynamic(const Name: System.String): MyUnit.MainModule;
    begin
      Result := MyUnit.MainModule.Create;

      MyDynamic := MyDynamic + [TDynamicPair<MyUnit.MainModule>.Create(Name, Result)];
    end;

    end.

    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.WhenTheTypeOfDynamicPropertyIsAnIntegralTypeMustCreateAProcedureToLoadTheDynamicPropertyValue;
begin
  FConverter.WhenExecuteConvert :=
    procedure (Schema: TSchema)
    begin
      Schema.MainClass.AddProperty('MyDynamic', FImporter.CreateDynamicPropertyType(Schema.MainClass, FImporter.BuildInTypes[TBuildInType.IntegerType]));
    end;

  FImporter.Import(FConfiguration);

  CompareUnitDeclaration(
    '''
    unit MyUnit;

    interface

    {$M+}

    type
      MainModule = class;

      MainModule = class
      private
        FMyDynamic: Blue.Print.Types.TDynamicProperty<System.Integer>;
      public
        procedure AddMyDynamic(const Name: System.String; const Value: System.Integer);
      published
        property MyDynamic: Blue.Print.Types.TDynamicProperty<System.Integer> read FMyDynamic write FMyDynamic;
      end;

    implementation

    { MainModule }

    procedure MainModule.AddMyDynamic(const Name: System.String; const Value: System.Integer);
    begin
      MyDynamic := MyDynamic + [TDynamicPair<System.Integer>.Create(Name, Value)];
    end;

    end.

    ''',
    FConfiguration.Units[0]);
end;

procedure TSchemaImporterTest.WhenTheUnitHasMoreThanOneClassMustLoadAllClassesInTheUnit;
begin
  FImporter.Import(FConfiguration);

  CompareUnitDeclaration(
    '''
    unit MyUnit2;

    interface

    {$M+}

    type
      MainModule2 = class;
      MainModule3 = class;

      MainModule2 = class
      end;

      MainModule3 = class
      end;

    implementation

    end.

    ''',
    FConfiguration.Units[1]);
end;

procedure TSchemaImporterTest.WhenTryToAddAClassDefinitionAndTheNamespaceDoesntExistsMustRaiseAnError;
begin
  var ParentModule := TTypeUnitDefinition.Create;

  var CurrentClassDefinition := FImporter.CreateClassType(ParentModule, 'AClassName');

  Assert.WillRaise(
    procedure
    begin
      FImporter.AddType('Invalid Namespace', CurrentClassDefinition);
    end, ESchemaNamespaceWithoutConfiguraton);

  ParentModule.Free;
end;

procedure TSchemaImporterTest.WhenTryToImportWithoutAConfigurationLoadedMustRaiseError;
begin
  Assert.WillRaise(
    procedure
    begin
      FImporter.Import(nil);
    end, ENeedConfiguration);
end;

{ TSchemaConverterMockTeste }

procedure TSchemaConverterMockTeste.BeforeCallConvertProcedureMustRaiseAnErrorIfNotLoadedTheSchemaBefore;
begin
  Assert.WillRaise(
    procedure
    begin
      FConverter.Convert(nil);
    end, ESchemaNotLoaded);
end;

procedure TSchemaConverterMockTeste.Setup;
begin
  FConverterClass := TSchemaConverterMock.Create;
  FMainClass := TTypeClassDefinition.Create;
  FSchema := TSchema.Create;

  FConverter := FConverterClass;
end;

procedure TSchemaConverterMockTeste.TearDown;
begin
  FConverter := nil;

  FSchema.Importer.Free;

  FSchema.SchemaFile.Free;

  FSchema.Free;

  FMainClass.Free;
end;

procedure TSchemaConverterMockTeste.WhenCallTheConvertFunctionWithoutAMainsClassLoadedMustRaiseAnError;
begin
  Assert.WillRaise(
    procedure
    begin
      FConverter.Convert(FSchema);
    end, EMainClassMustBeLoaded);
end;

procedure TSchemaConverterMockTeste.WhenCallTheLoadSchemaProcedureMustLoadTheNamespacePropertyOfTheSchema;
begin
  FConverter.LoadSchema(FSchema);

  Assert.IsNotEmpty(FSchema.Namespace);
end;

procedure TSchemaConverterMockTeste.WhenLoadTheSchemaMustLoadTheNamespacePropertyInTheSchemaNamespace;
begin
  FConverter.LoadSchema(FSchema);

  Assert.AreEqual('My Namespace', FSchema.Namespace);
end;

{ ESchemaNotLoaded }

constructor ESchemaNotLoaded.Create;
begin
  inherited Create('The schema isn''t loaded!');
end;

{ EMainClassMustBeLoaded }

constructor EMainClassMustBeLoaded.Create;
begin
  inherited Create('The main class parameter must be loaded!');
end;

{ TSchemaConverterMock }

procedure TSchemaConverterMock.Convert(const Schema: TSchema);
begin
  if not Assigned(Schema) then
    raise ESchemaNotLoaded.Create;

  if not Assigned(Schema.MainClass) then
    raise EMainClassMustBeLoaded.Create;

  if not Assigned(Schema.SchemaFile) then
    raise ESchemaFileConfigurationMustBeLoaded.Create;

  if not Assigned(Schema.Importer) then
    raise EImporterNotLoaded.Create;

  SchemaText := Schema.SchemaText;

  if Assigned(WhenExecuteConvert) then
    WhenExecuteConvert(Schema);

  Inc(FTimesCalled);
end;

constructor TSchemaConverterMock.Create;
begin
  inherited;

  FNamespace := 'My Namespace';
end;

procedure TSchemaConverterMock.LoadSchema(const Schema: TSchema);
begin
  if Assigned(WhenExecuteLoadSchema) then
    WhenExecuteLoadSchema(Schema);

  Schema.Namespace := Namespace;
end;

{ ESchemaFileConfigurationMustBeLoaded }

constructor ESchemaFileConfigurationMustBeLoaded.Create;
begin
  inherited Create('The schema file configuration must be loaded!');
end;

{ TSchemaTest }

procedure TSchemaTest.IfTheSchemaValueIsAnObjectMustDestroyTheValueWhenTheSchemaIsDestroyed;
begin
  var Schema := TSchema.Create;
  Schema.SchemaValue := TObjectSchema.Create;

  Schema.Free;

  Assert.IsTrue(TObjectSchema.DestroyCalled);
end;

procedure TSchemaTest.IfTheSchemaValueIsntAnObjectCantBeDestroyedWhenTheSchemaIsDestroyed;
begin
  var Schema := TSchema.Create;
  Schema.SchemaValue := 'String';

  Assert.WillNotRaise(
    procedure
    begin
      Schema.Free;
    end);
end;

procedure TSchemaTest.Setup;
begin
  FSchema := TSchema.Create;
end;

procedure TSchemaTest.TearDown;
begin
  FSchema.Free;
end;

{ TObjectSchema }

constructor TObjectSchema.Create;
begin
  inherited;

  DestroyCalled := False;
end;

destructor TObjectSchema.Destroy;
begin
  DestroyCalled := True;

  inherited;
end;

{ EImporterNotLoaded }

constructor EImporterNotLoaded.Create;
begin
  inherited Create('The importer isn''t loaded!');
end;

end.

