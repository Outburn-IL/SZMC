// SZMC extensions for the medications mappings and visit summaries
// URLs: http://fhir.szmc.org.il/StructureDefinition/<Id> (SUSHI default)

Extension: DosageWayOfGiving
Id: dosageWayOfGiving
Title: "dosageWayOfGiving"
Description: "Local way of giving as recorded at SZMC"
Context: MedicationRequest.dosageInstruction, MedicationStatement.dosage
* extension 0..0
* value[x] 1..1
* value[x] only CodeableConcept
* valueCodeableConcept.coding 1..1
* valueCodeableConcept.coding.system 1..1
* valueCodeableConcept.coding.system = $azma-wayOfGiving
* valueCodeableConcept.coding.code 1..1


Extension: ProtocolName
Id: protocolName
Title: "protocolName"
Description: "Name of the medication protocol the order was derived from, carried beside the protocol URI rather than inside it. Used when the source holds both a protocol code and a name."
Context: MedicationRequest.instantiatesUri
* extension 0..0
* value[x] 1..1
* value[x] only string


Extension: ProtocolDescription
Id: protocolDescription
Title: "protocolDescription"
Description: "Free-text description of the medication protocol, for orders that carry a protocol description but no protocol code - there is no instantiatesUri to extend, so it sits on the resource root."
Context: MedicationRequest
* extension 0..0
* value[x] 1..1
* value[x] only string


Extension: OrderApproval
Id: orderApproval
Title: "orderApproval"
Description: "Approval history (ishrur / 'signature on orders') of an inpatient order from mr_Ishrur_Horaot (sug_pkuda = 1): when the patient enters a new department, periodically per department policy, and for phone orders (approval by the present physician). One instance per approval; period.start = metar_rofe, period.end = adTar_rofe, the current approval has no period.end. FHIR R4 has no native element for order verification; the alternative would be one Provenance resource (agent.type=verifier) per approval."
Context: MedicationRequest
* value[x] 0..0
* extension contains
    approver 1..1 and
    initial 0..1 and
    period 1..1
* extension[approver] ^short = "Approving physician"
* extension[approver].value[x] 1..1
* extension[approver].value[x] only Reference(PractitionerRole)
* extension[approver].valueReference.reference 1..1
* extension[initial] ^short = "Initial approval"
* extension[initial].value[x] 1..1
* extension[initial].value[x] only boolean
* extension[period] ^short = "Approval validity (start = metar_rofe, end = adTar_rofe)"
* extension[period].value[x] 1..1
* extension[period].value[x] only Period
* extension[period].valuePeriod.start 1..1


Extension: SZMCNarcoticMedication
Id: ext-narcotic-medication
Title: "ext-narcotic-medication"
Description: "Whether the medication is narcotic - a local copy of IL Core's http://fhir.health.gov.il/StructureDefinition/ext-narcotic-medication, whose context does not include MedicationStatement. Replace with the IL Core extension if IL Core widens its context"
Context: MedicationStatement
* extension 0..0
* value[x] 1..1
* value[x] only boolean


Extension: RecordedSetting
Id: recordedSetting
Title: "recordedSetting"
Description: "Who documented the home medication and in which documentation: the recording user, physician vs nurse admission, and in pre-op documentation physician vs anesthesiologist"
Context: MedicationStatement
* value[x] 0..0
* extension contains
    admissionType 0..1 and
    preOpPhysicianRole 0..1 and
    recorder 0..1
// admissionType
* extension[admissionType] ^short = "Admission documentation type (physician / nurse)"
* extension[admissionType].value[x] 1..1
* extension[admissionType].value[x] only CodeableConcept
* extension[admissionType].valueCodeableConcept.coding ^slicing.discriminator.type = #value
* extension[admissionType].valueCodeableConcept.coding ^slicing.discriminator.path = "system"
* extension[admissionType].valueCodeableConcept.coding ^slicing.rules = #open
* extension[admissionType].valueCodeableConcept.coding contains
    azma 0..1 and
    loinc 0..1
* extension[admissionType].valueCodeableConcept.coding[azma].system 1..1
* extension[admissionType].valueCodeableConcept.coding[azma].system = "http://fhir.szmc.org.il/CodeSystem/azma-admissionType"
* extension[admissionType].valueCodeableConcept.coding[azma].code 1..1
* extension[admissionType].valueCodeableConcept.coding[loinc].system 1..1
* extension[admissionType].valueCodeableConcept.coding[loinc].system = $loinc
* extension[admissionType].valueCodeableConcept.coding[loinc].code 1..1
// preOpPhysicianRole
* extension[preOpPhysicianRole] ^short = "Pre-op documenting physician role (physician / anesthesiologist)"
* extension[preOpPhysicianRole].value[x] 1..1
* extension[preOpPhysicianRole].value[x] only CodeableConcept
* extension[preOpPhysicianRole].valueCodeableConcept.coding ^slicing.discriminator.type = #value
* extension[preOpPhysicianRole].valueCodeableConcept.coding ^slicing.discriminator.path = "system"
* extension[preOpPhysicianRole].valueCodeableConcept.coding ^slicing.rules = #open
* extension[preOpPhysicianRole].valueCodeableConcept.coding contains
    azma 0..1 and
    snomed 0..1
* extension[preOpPhysicianRole].valueCodeableConcept.coding[azma].system 1..1
* extension[preOpPhysicianRole].valueCodeableConcept.coding[azma].system = "http://fhir.szmc.org.il/CodeSystem/azma-preOpPhysicianRole"
* extension[preOpPhysicianRole].valueCodeableConcept.coding[azma].code 1..1
* extension[preOpPhysicianRole].valueCodeableConcept.coding[snomed].system 1..1
* extension[preOpPhysicianRole].valueCodeableConcept.coding[snomed].system = $sct
* extension[preOpPhysicianRole].valueCodeableConcept.coding[snomed].code 1..1
// recorder
* extension[recorder] ^short = "Recording user"
* extension[recorder].value[x] 1..1
* extension[recorder].value[x] only Reference(PractitionerRole)
* extension[recorder].valueReference.reference 1..1


Extension: InformationSourceType
Id: informationSourceType
Title: "informationSourceType"
Description: "Who gave the information on the patient's behalf (patient, parent, spouse, referral letter ...). informationSource stays the Patient; this keeps the actual informant"
Context: MedicationStatement.informationSource
* extension 0..0
* value[x] 1..1
* value[x] only CodeableConcept
* valueCodeableConcept.coding ^slicing.discriminator.type = #value
* valueCodeableConcept.coding ^slicing.discriminator.path = "system"
* valueCodeableConcept.coding ^slicing.rules = #open
* valueCodeableConcept.coding contains
    azma 1..1 and
    hl7 0..1 and
    snomed 0..1
* valueCodeableConcept.coding[azma].system 1..1
* valueCodeableConcept.coding[azma].system = "http://fhir.szmc.org.il/CodeSystem/azma-informationSourceType"
* valueCodeableConcept.coding[azma].code 1..1
* valueCodeableConcept.coding[hl7].system 1..1
* valueCodeableConcept.coding[hl7].system = $v3-RoleCode
* valueCodeableConcept.coding[hl7].code 1..1
* valueCodeableConcept.coding[snomed].system 1..1
* valueCodeableConcept.coding[snomed].system = $sct
* valueCodeableConcept.coding[snomed].code 1..1


Extension: ExtDocumentFileLocation
Id: ext-document-file-location
Title: "ext-document-file-location"
Description: "Where the file is: the files service's table id and the file GUID. The file is not copied into FHIR; the server uses these to fetch it"
Context: DocumentReference.content.attachment.data
* value[x] 0..0
* extension contains
    guid 1..1 and
    tableId 1..1
* extension[guid] ^short = "File GUID in the files service"
* extension[guid].value[x] 1..1
* extension[guid].value[x] only string
* extension[tableId] ^short = "Files service table id"
* extension[tableId].value[x] 1..1
* extension[tableId].value[x] only string
* insert ConformanceMetadata
