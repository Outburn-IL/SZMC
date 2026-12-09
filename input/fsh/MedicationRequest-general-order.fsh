Profile: SZMCMedGeneralOrder
Parent: il-hdp-medication-request
Id: szmc-med-general-order
Title: "SZMC Inpatient Medication Order - general (MedicationRequest)"
Description: "General medication order during hospitalization"

* extension contains
    OrderApproval named orderApproval 0..* and
    ProtocolDescription named protocolDescription 0..1

* insert SzmcStrongIdentifier(http://fhir.szmc.org.il/identifier/inpatient-order)

* statusReason.coding.system = "http://fhir.szmc.org.il/CodeSystem/azma-orderEndReason"

* category[il-core].coding.code = #inpatient
* category[il-core].coding.display = "Inpatient"

* insert CodingSlicingBySystem(medicationCodeableConcept.coding)
* medicationCodeableConcept.coding contains
    azma 0..1 and
    snomed 0..1
* medicationCodeableConcept.coding[azma].system 1..1
* medicationCodeableConcept.coding[azma].system = $azma-drug
* medicationCodeableConcept.coding[azma].code 1..1
* medicationCodeableConcept.coding[snomed].system = $sct

* instantiatesUri.extension contains ProtocolName named protocolName 0..1

* courseOfTherapyType.coding.system = $course-of-therapy
* courseOfTherapyType.coding.code = #acute
* courseOfTherapyType.coding.display = "Short course (acute) therapy"

* insert DosageSiteRouteMethod(dosageInstruction)
* dosageInstruction.doseAndRate.type.coding.system = $dose-rate-type
* dosageInstruction.doseAndRate.doseQuantity.system = $ucum
* dosageInstruction.doseAndRate.rateQuantity.system = $ucum
* insert ConformanceMetadata
