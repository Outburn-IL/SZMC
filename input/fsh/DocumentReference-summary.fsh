Profile: SZMCSummaryDocument
Parent: il-hdp-document-reference
Id: szmc-summary-document
Title: "SZMC Visit Summary (DocumentReference)"
Description: "Discharge letters (ED, inpatient) and ambulatory visit summaries as DocumentReference; the file stays in SZMC and is fetched from the files service"

* insert SzmcStrongIdentifier(http://fhir.szmc.org.il/identifier/azma-summary)

* status = #current
* docStatus = #final

* type.coding.system = $loinc
* type.coding.code = #18842-5
* type.coding.display = "Discharge summary"

* content.attachment.data.extension contains ExtDocumentFileLocation named fileLocation 1..1
* insert ConformanceMetadata
