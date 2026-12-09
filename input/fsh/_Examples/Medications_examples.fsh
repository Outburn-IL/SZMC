// Examples for the SZMC medications profiles and the visit summary document.
// AZMA codes (drugs, generics, ways of giving, not-given reasons) are invented for illustration -
// those code systems have no published CodeSystem resource yet.

// ============================================================================
// Discharge medication - warfarin, dose by INR levels
// ============================================================================
Instance: SzmcDischargeMedicationExample01
InstanceOf: SZMCMedDischargeMedication
Usage: #example
Title: "SZMC Discharge Medication - Warfarin 5 mg"
Description: "Discharge letter drug line: warfarin 5 mg once daily for 30 days, dosed by INR levels"

* identifier.system = $id-discharge-medication
* identifier.value = "DM-2026-0045871-1"
* identifier.type = $il-core-id-type#strong-id "Strong Identifier"

* status = #active
* intent = #order
* category[il-core].coding.system = $med-req-category
* category[il-core].coding.code = #discharge
* category[il-core].coding.display = "Discharge"

* medicationCodeableConcept.coding[azma] = $azma-drug#10452 "COUMADIN 5MG TAB"
* medicationCodeableConcept.coding[generic] = $azma-generic#3307 "WARFARIN SODIUM"
* medicationCodeableConcept.coding[snomed] = $sct#319735007 "Warfarin sodium 5 mg oral tablet"
* medicationCodeableConcept.text = "קומדין 5 מ\"ג טבליה"

* subject = Reference(SzmcPatientExample01)
* authoredOn = "2026-11-12T11:30:00+02:00"
* requester = Reference(SzmcPractitionerRoleExample01)
* courseOfTherapyType = $course-of-therapy#continuous "Continuous long term therapy"

* dosageInstruction.text = "5 מ\"ג פעם ביום דרך הפה למשך 30 יום, מינון לפי רמות INR"
* dosageInstruction.extension[way-of-giving].valueCodeableConcept = $azma-wayOfGiving#1 "פומי"
* dosageInstruction.additionalInstruction.coding[azma] = http://fhir.szmc.org.il/CodeSystem/azma-dosage-flags#dose-by-levels "מינון לפי רמות"
* dosageInstruction.additionalInstruction.coding[azma].userSelected = true
* dosageInstruction.additionalInstruction.coding[snomed] = $sct#421769005 "Follow directions (qualifier value)"
* dosageInstruction.additionalInstruction.text = "מינון לפי רמות"
* dosageInstruction.timing.repeat.boundsDuration = 30 $ucum#d "day"
* dosageInstruction.timing.repeat.frequency = 1
* dosageInstruction.timing.repeat.period = 1
* dosageInstruction.timing.repeat.periodUnit = #d
* dosageInstruction.route.coding[snomed] = $sct#26643006 "Oral route"
* dosageInstruction.method.coding = $sct#738995006 "Swallow"
* dosageInstruction.doseAndRate.doseQuantity = 5 $ucum#mg "mg"


// ============================================================================
// Inpatient general order - ceftriaxone IV, with approvals and protocol name
// ============================================================================
Instance: SzmcGeneralOrderExample01
InstanceOf: SZMCMedGeneralOrder
Usage: #example
Title: "SZMC Inpatient Order - Ceftriaxone 1 g IV"
Description: "Inpatient order: ceftriaxone 1 g IV once daily in 100 mL over 30 minutes, under a protocol, approved twice, ended at end of treatment"

* extension[orderApproval][0].extension[approver].valueReference = Reference(SzmcPractitionerRoleExample01)
* extension[orderApproval][0].extension[initial].valueBoolean = true
* extension[orderApproval][0].extension[period].valuePeriod.start = "2026-11-08T09:15:00+02:00"
* extension[orderApproval][0].extension[period].valuePeriod.end = "2026-11-10T08:00:00+02:00"
* extension[orderApproval][1].extension[approver].valueReference = Reference(SzmcPractitionerRoleExample01)
* extension[orderApproval][1].extension[initial].valueBoolean = false
* extension[orderApproval][1].extension[period].valuePeriod.start = "2026-11-10T08:00:00+02:00"

* identifier.system = $id-inpatient-order
* identifier.value = "IO-2026-0783321"
* identifier.type = $il-core-id-type#strong-id "Strong Identifier"

* status = #completed
* statusReason.coding = http://fhir.szmc.org.il/CodeSystem/azma-orderEndReason#1 "גמר טיפול"
* intent = #order
* category[il-core].coding.system = $med-req-category
* category[il-core].coding.code = #inpatient
* category[il-core].coding.display = "Inpatient"

* medicationCodeableConcept.coding[azma] = $azma-drug#20517 "ROCEPHIN 1G VIAL"
* medicationCodeableConcept.coding[snomed] = $sct#323990001 "Ceftriaxone (as ceftriaxone sodium) 1 g powder for solution for injection vial"

* instantiatesUri = "http://fhir.szmc.org.il/protocol/azma/431"
* instantiatesUri.extension[protocolName].valueString = "טיפול אנטיביוטי בדלקת ריאות נרכשת בקהילה"

* subject = Reference(SzmcPatientExample01)
* authoredOn = "2026-11-08T09:10:00+02:00"
* requester = Reference(SzmcPractitionerRoleExample01)
* courseOfTherapyType.coding = $course-of-therapy#acute "Short course (acute) therapy"

* dosageInstruction.text = "1 גרם פעם ביום בעירוי תוך-ורידי ב-100 מ\"ל במשך 30 דקות"
* dosageInstruction.extension[way-of-giving].valueCodeableConcept = $azma-wayOfGiving#5 "עירוי תוך ורידי"
* dosageInstruction.timing.repeat.frequency = 1
* dosageInstruction.timing.repeat.period = 1
* dosageInstruction.timing.repeat.periodUnit = #d
* dosageInstruction.route.coding[snomed] = $sct#47625008 "Intravenous route"
* dosageInstruction.doseAndRate[0].type.coding = $dose-rate-type#ordered "Ordered"
* dosageInstruction.doseAndRate[0].doseQuantity = 1 $ucum#g "g"
* dosageInstruction.doseAndRate[1].type.coding = $dose-rate-type#ordered "Ordered"
* dosageInstruction.doseAndRate[1].rateQuantity = 200 $ucum#mL/h "mL/h"


// ============================================================================
// Inpatient general order - oral paracetamol, protocol description only
// ============================================================================
Instance: SzmcGeneralOrderExample02
InstanceOf: SZMCMedGeneralOrder
Usage: #example
Title: "SZMC Inpatient Order - Paracetamol 500 mg"
Description: "Inpatient order: paracetamol 500 mg orally every 6 hours, under a protocol that has a description but no protocol code"

* extension[protocolDescription].valueString = "פרוטוקול שיכוך כאב לאחר ניתוח"

* identifier.system = $id-inpatient-order
* identifier.value = "IO-2026-0783402"
* identifier.type = $il-core-id-type#strong-id "Strong Identifier"

* status = #active
* intent = #order
* category[il-core].coding.system = $med-req-category
* category[il-core].coding.code = #inpatient
* category[il-core].coding.display = "Inpatient"

* medicationCodeableConcept.coding[azma] = $azma-drug#11873 "ACAMOL 500MG TAB"
* medicationCodeableConcept.coding[snomed] = $sct#322236009 "Acetaminophen 500 mg oral tablet"

* subject = Reference(SzmcPatientExample01)
* authoredOn = "2026-11-09T14:20:00+02:00"
* requester = Reference(SzmcPractitionerRoleExample01)
* courseOfTherapyType.coding = $course-of-therapy#acute "Short course (acute) therapy"

* dosageInstruction.text = "500 מ\"ג כל 6 שעות דרך הפה"
* dosageInstruction.extension[way-of-giving].valueCodeableConcept = $azma-wayOfGiving#1 "פומי"
* dosageInstruction.timing.repeat.frequency = 1
* dosageInstruction.timing.repeat.period = 6
* dosageInstruction.timing.repeat.periodUnit = #h
* dosageInstruction.route.coding[snomed] = $sct#26643006 "Oral route"
* dosageInstruction.method.coding = $sct#738995006 "Swallow"
* dosageInstruction.doseAndRate.type.coding = $dose-rate-type#ordered "Ordered"
* dosageInstruction.doseAndRate.doseQuantity = 500 $ucum#mg "mg"


// ============================================================================
// Home medication - metformin, from physician admission, told by the spouse
// ============================================================================
Instance: SzmcHomeMedicationExample01
InstanceOf: SZMCMedHomeMedication
Usage: #example
Title: "SZMC Home Medication - Metformin 850 mg"
Description: "Home medication recorded in the physician admission; the information was given by the patient's spouse"

* extension[courseOfTherapyType].valueCodeableConcept = $course-of-therapy#continuous "Continuous long term therapy"
* extension[narcotic].valueBoolean = false
* extension[recordedSetting].extension[admissionType].valueCodeableConcept.coding[azma] = http://fhir.szmc.org.il/CodeSystem/azma-admissionType#1 "קבלת רופא"
* extension[recordedSetting].extension[admissionType].valueCodeableConcept.coding[loinc] = $loinc#47039-3 "Hospital Admission History and Physical Note"
* extension[recordedSetting].extension[recorder].valueReference = Reference(SzmcPractitionerRoleExample01)

* identifier.system = $id-azma-home-med
* identifier.value = "HM-2026-0019922"
* identifier.type = $il-core-id-type#strong-id "Strong Identifier"

* status = #active
* category.coding = $med-req-category#patientspecified "Patient Specified"

* medicationCodeableConcept.coding[azma] = $azma-drug#14520 "GLUCOMIN 850MG TAB"
* medicationCodeableConcept.coding[snomed] = $sct#325279004 "Metformin hydrochloride 850 mg oral tablet"

* subject = Reference(SzmcPatientExample01)
* dateAsserted = "2026-11-08T08:40:00+02:00"
* informationSource = Reference(SzmcPatientExample01)
* informationSource.extension[informationSourceType].valueCodeableConcept.coding[azma] = http://fhir.szmc.org.il/CodeSystem/azma-informationSourceType#7 "בן/בת זוג"
* informationSource.extension[informationSourceType].valueCodeableConcept.coding[hl7] = $v3-RoleCode#SPS "spouse"
* informationSource.extension[informationSourceType].valueCodeableConcept.coding[snomed] = $sct#127848009 "Spouse"

* dosage.text = "850 מ\"ג פעמיים ביום עם הארוחה"
* dosage.extension[way-of-giving].valueCodeableConcept = $azma-wayOfGiving#1 "פומי"
* dosage.timing.repeat.frequency = 2
* dosage.timing.repeat.period = 1
* dosage.timing.repeat.periodUnit = #d
* dosage.route.coding[snomed] = $sct#26643006 "Oral route"
* dosage.method.coding = $sct#738995006 "Swallow"
* dosage.doseAndRate.doseQuantity = 850 $ucum#mg "mg"


// ============================================================================
// Home medication - lithium, dose by levels, recorded in pre-op by the anesthesiologist
// ============================================================================
Instance: SzmcHomeMedicationExample02
InstanceOf: SZMCMedHomeMedication
Usage: #example
Title: "SZMC Home Medication - Lithium (pre-op)"
Description: "Home medication recorded in the pre-op documentation by the anesthesiologist; dosed by blood levels"

* extension[courseOfTherapyType].valueCodeableConcept = $course-of-therapy#continuous "Continuous long term therapy"
* extension[recordedSetting].extension[preOpPhysicianRole].valueCodeableConcept.coding[azma] = http://fhir.szmc.org.il/CodeSystem/azma-preOpPhysicianRole#m "מרדים"
* extension[recordedSetting].extension[preOpPhysicianRole].valueCodeableConcept.coding[snomed] = $sct#88189002 "Anesthesiologist"
* extension[recordedSetting].extension[recorder].valueReference = Reference(SzmcPractitionerRoleExample01)

* identifier.system = $id-azma-home-med
* identifier.value = "HM-2026-0020117"
* identifier.type = $il-core-id-type#strong-id "Strong Identifier"

* status = #active
* category.coding = $med-req-category#patientspecified "Patient Specified"

* medicationCodeableConcept.coding[azma] = $azma-drug#16034 "LITHIUM CARBONATE 300MG TAB"

* subject = Reference(SzmcPatientExample01)
* dateAsserted = "2026-11-14T07:30:00+02:00"
* informationSource = Reference(SzmcPatientExample01)
* informationSource.extension[informationSourceType].valueCodeableConcept.coding[azma] = http://fhir.szmc.org.il/CodeSystem/azma-informationSourceType#1 "המטופל/ת"

* dosage.text = "300 מ\"ג פעמיים ביום, מינון לפי רמות ליתיום בדם"
* dosage.additionalInstruction.coding[azma] = http://fhir.szmc.org.il/CodeSystem/azma-dosage-flags#dose-by-levels "מינון לפי רמות"
* dosage.additionalInstruction.coding[azma].userSelected = true
* dosage.additionalInstruction.coding[snomed] = $sct#421769005 "Follow directions (qualifier value)"
* dosage.timing.repeat.frequency = 2
* dosage.timing.repeat.period = 1
* dosage.timing.repeat.periodUnit = #d
* dosage.route.coding[snomed] = $sct#26643006 "Oral route"
* dosage.doseAndRate.doseQuantity = 300 $ucum#mg "mg"


// ============================================================================
// Medication administration - saline bag at a set rate
// ============================================================================
Instance: SzmcMedAdministrationExample01
InstanceOf: SZMCMedAdministration
Usage: #example
Title: "SZMC Medication Administration - NaCl 0.9% bag"
Description: "Nurse hung a 1000 mL sodium chloride 0.9% bag at 83 mL/h (one administration per bag)"

* identifier.system = $id-medication-administration
* identifier.value = "MA-2026-1120045-B1"
* identifier.type = $il-core-id-type#strong-id "Strong Identifier"

* status = #completed
* category.coding = $med-req-category#inpatient "Inpatient"

* medicationCodeableConcept.coding[azma] = $azma-drug#30012 "SODIUM CHLORIDE 0.9% 1000ML BAG"
* medicationCodeableConcept.coding[snomed] = $sct#1263456009 "Sodium chloride 9 mg/mL solution for infusion"

* subject = Reference(SzmcPatientExample01)
* effectivePeriod.start = "2026-11-09T06:00:00+02:00"
* effectivePeriod.end = "2026-11-09T18:00:00+02:00"
* performer.actor = Reference(SzmcPractitionerRoleExample02)

* dosage.text = "1000 מ\"ל בקצב 83 מ\"ל לשעה"
* dosage.route.coding = $sct#47625008 "Intravenous route"
* dosage.dose = 1000 $ucum#mL "mL"
* dosage.rateQuantity = 83 $ucum#mL/h "mL/h"


// ============================================================================
// Medication administration - not given (patient refused)
// ============================================================================
Instance: SzmcMedAdministrationExample02
InstanceOf: SZMCMedAdministration
Usage: #example
Title: "SZMC Medication Administration - not given"
Description: "Scheduled ceftriaxone dose not given: the patient refused"

* identifier.system = $id-medication-administration
* identifier.value = "MA-2026-1120311"
* identifier.type = $il-core-id-type#strong-id "Strong Identifier"

* status = #not-done
* statusReason.coding = $azma-notGivenReason#3 "המטופל סירב"
* category.coding = $med-req-category#inpatient "Inpatient"

* medicationCodeableConcept.coding[azma] = $azma-drug#20517 "ROCEPHIN 1G VIAL"

* subject = Reference(SzmcPatientExample01)
* effectiveDateTime = "2026-11-10T10:00:00+02:00"
* performer.actor = Reference(SzmcPractitionerRoleExample02)
* request = Reference(SzmcGeneralOrderExample01)

* dosage.route.coding = $sct#47625008 "Intravenous route"
* dosage.dose = 1 $ucum#g "g"


// ============================================================================
// Visit summary - inpatient discharge letter, file kept in the SZMC files service
// ============================================================================
Instance: SzmcSummaryDocumentExample01
InstanceOf: SZMCSummaryDocument
Usage: #example
Title: "SZMC Visit Summary - Inpatient discharge letter"
Description: "Inpatient discharge letter; the PDF stays in the SZMC files service and is located by table id and GUID"

* meta.security[HDP] = $info-buckets#clinicalNotes "סיכומים"

* identifier.system = $id-azma-summary
* identifier.value = "SUM-2026-0045871"
* identifier.type = $il-core-id-type#strong-id "Strong Identifier"

* status = #current
* docStatus = #final
* type.coding = $loinc#18842-5 "Discharge summary"

* subject = Reference(SzmcPatientExample01)
* date = "2026-11-12T12:05:00+02:00"
* author = Reference(SzmcPractitionerRoleExample01)

* content.attachment.contentType = #application/pdf
* content.attachment.language = #he
* content.attachment.title = "מכתב שחרור - פנימית א"
* content.attachment.creation = "2026-11-12T12:00:00+02:00"
* content.attachment.data.extension[fileLocation].extension[tableId].valueString = "17"
* content.attachment.data.extension[fileLocation].extension[guid].valueString = "3f2b8c1e-7a4d-4e9b-9c61-5d8e2a7f0b34"
