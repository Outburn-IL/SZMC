// AZMA CodeSystems - URLs follow the SZMC convention http://fhir.szmc.org.il/CodeSystem/<id>
// (SUSHI default: canonical + /CodeSystem/ + Id)

RuleSet: AzmaCodeSystemMetadata
* ^status = #draft
* ^publisher = "Shaare Zedek Medical Center"
* ^language = #he
* ^caseSensitive = true
* ^content = #complete

CodeSystem: AzmaDosageFlags
Id: azma-dosage-flags
Title: "AZMA dosage flags"
Description: "AZMA dosage flags"
* insert AzmaCodeSystemMetadata
* #dose-by-levels "מינון לפי רמות"

CodeSystem: AzmaOrderEndReason
Id: azma-orderEndReason
Title: "AZMA order end reasons (mrk_sibot_sium)"
Description: "AZMA order end reasons (mrk_sibot_sium)"
* insert AzmaCodeSystemMetadata
* #1 "גמר טיפול"
* #2 "חוסר תגובה"
* #7 "תופעות לוואי"
* #8 "רגישות"
* #9 "סיום פקודת אב"
* #99 "אחר"

CodeSystem: AzmaInformationSourceType
Id: azma-informationSourceType
Title: "AZMA who gave the information on the patient's behalf (makor_meida_id)"
Description: "AZMA who gave the information on the patient's behalf (makor_meida_id)"
* insert AzmaCodeSystemMetadata
* #1 "המטופל/ת"
* #2 "הורה"
* #3 "בן/בת"
* #4 "מטפל/ת"
* #6 "תיק אשפוז"
* #7 "בן/בת זוג"
* #8 "אח/אחות"
* #9 "מכתב הפניה"
* #10 "מלווה"
* #11 "סבא/סבתא"
* #100 "אחר"

CodeSystem: AzmaAdmissionType
Id: azma-admissionType
Title: "AZMA admission documentation type (sug_kabala)"
Description: "AZMA admission documentation type (sug_kabala)"
* insert AzmaCodeSystemMetadata
* #1 "קבלת רופא"
* #2 "קבלת אחות"

CodeSystem: AzmaPreOpPhysicianRole
Id: azma-preOpPhysicianRole
Title: "AZMA pre-op documenting physician role (sug_rofe)"
Description: "AZMA pre-op documenting physician role (sug_rofe)"
* insert AzmaCodeSystemMetadata
* #r "רופא"
* #m "מרדים"

CodeSystem: AzmaSolvent
Id: azma-solvent
Title: "AZMA solvents (kod_memis)"
Description: "AZMA solvents (kod_memis)"
* insert AzmaCodeSystemMetadata
* #1 "Dex 5%"
* #3 "NaCL 0.9%"
* #4 "Hartman"
* #5 "Pure"
* insert ConformanceMetadata
