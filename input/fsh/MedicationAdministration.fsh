Profile: SZMCMedAdministration
Parent: il-hdp-medication-administration
Id: szmc-med-administration
Title: "SZMC Medication Administration (MedicationAdministration)"
Description: "Nurse administration of an inpatient medication order (AZMA mr_ahayot_pkudot + mr_tliyat_sakiot for fluids); HDP medications bucket"

* insert SzmcStrongIdentifier(http://fhir.szmc.org.il/identifier/medication-administration)

* statusReason.coding.system = $azma-notGivenReason

* category.coding.system = $med-req-category
* category.coding.code = #inpatient
* category.coding.display = "Inpatient"

* insert CodingSlicingBySystem(medicationCodeableConcept.coding)
* medicationCodeableConcept.coding contains
    azma 1..1 and
    snomed 0..1
* medicationCodeableConcept.coding[azma].system 1..1
* medicationCodeableConcept.coding[azma].system = $azma-drug
* medicationCodeableConcept.coding[azma].code 1..1
* medicationCodeableConcept.coding[snomed].system = $sct

* dosage.rateQuantity.unit = "mL/h"
* dosage.rateQuantity.system = $ucum
* dosage.rateQuantity.code = #mL/h
* insert ConformanceMetadata
