Profile: SZMCMedHomeMedication
Parent: il-hdp-medication-statement
Id: szmc-med-home-medication
Title: "SZMC Home Medication (MedicationStatement)"
Description: "Medication the patient declares he takes regularly at home, recorded in AZMA (kabala_trufot_babayit, via fhir_historic_medication_statements); HDP medications bucket"

* extension contains
    SZMCNarcoticMedication named narcotic 0..1 and
    RecordedSetting named recordedSetting 0..1

* insert SzmcStrongIdentifier(http://fhir.szmc.org.il/identifier/azma-home-med)

* category.coding.system = $med-req-category
* category.coding.code = #patientspecified
* category.coding.display = "Patient Specified"

* insert CodingSlicingBySystem(medicationCodeableConcept.coding)
* medicationCodeableConcept.coding contains
    azma 1..1 and
    snomed 0..1
* medicationCodeableConcept.coding[azma].system = $azma-drug
* medicationCodeableConcept.coding[azma].code 1..1
* medicationCodeableConcept.coding[snomed].system = $sct

* informationSource.extension contains InformationSourceType named informationSourceType 0..1

* insert DosageSiteRouteMethod(dosage)
* insert DoseByLevelsInstruction(dosage)
* dosage.timing.repeat.period = 1
* insert ConformanceMetadata
