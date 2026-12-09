Profile: SZMCMedDischargeMedication
Parent: il-hdp-medication-request
Id: szmc-med-discharge-medication
Title: "SZMC Discharge Medication (MedicationRequest: proposals and prescriptions)"
Description: "Drug line of a discharge letter (AZMA fhir_historic_prescriptions): proposal until printed, then prescription; HDP medications bucket"

* insert SzmcStrongIdentifier(http://fhir.szmc.org.il/identifier/discharge-medication)

* category[il-core].coding.code = #discharge
* category[il-core].coding.display = "Discharge"

* insert CodingSlicingBySystem(medicationCodeableConcept.coding)
* medicationCodeableConcept.coding contains
    azma 0..1 and
    generic 0..1 and
    snomed 0..1
* medicationCodeableConcept.coding[azma].system = $azma-drug
* medicationCodeableConcept.coding[generic].system = $azma-generic
* medicationCodeableConcept.coding[snomed].system = $sct

* insert DosageSiteRouteMethod(dosageInstruction)
* insert DoseByLevelsInstruction(dosageInstruction)
* dosageInstruction.timing.repeat.boundsDuration.system = $ucum
* dosageInstruction.timing.repeat.period = 1
* insert ConformanceMetadata
