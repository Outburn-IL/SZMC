# SZMC package update: new local conformance resources (draft)

These are the profiles, extensions and CodeSystems defined for the SZMC medications mappings (discharge medication,
inpatient orders, home medication, administration) and the visit summaries (DocumentReference). Please re-create them
in FSH and publish them in the next version of `il.szmc.fhir.r4` on Simplifier.

The JSON files are **drafts generated from the mapping model**, not SUSHI output. Each StructureDefinition has a
differential only, with no snapshot, and has not been through SUSHI or the IG Publisher. Take them as the specification:
element ids, cardinalities, slicing, patterns and extension contexts are what the mappings need. Naming, ordering and
FSH style are up to you.

## What changed against the current package (0.3.4)

- **All resources in this zip are new.** None of them exists in 0.3.4. The existing Patient, Practitioner,
  PractitionerRole, Organization and Condition resources are unchanged.
- **Base profiles are HDP 0.6.0.** The mappings are checked against `il.hdp.fhir.r4` 0.6.0 (IL Core 0.22.0). The
  current package depends on `il.hdp.fhir.r4` 0.3.1, so the dependency needs to move to 0.6.0. Please check that the
  existing profiles still compile against it.
- **CodeSystem URLs use `/CodeSystem/`.** The new CodeSystems are under `http://fhir.szmc.org.il/CodeSystem/<id>`
  with English camelCase ids, which is the agreed SZMC convention. The two existing condition CodeSystems are
  under `/cs/`. Leave them as they are, but please don't move the new ones to `/cs/`, because the mappings already
  use these URLs.
- Suggested version: **0.4.0**.

## Points to decide when writing the FSH

1. **Only CodeSystems with codes are included.** All of them are complete, with Hebrew displays (`language = he`).
   Seven more system URIs are used in the profiles' codings but have no CodeSystem resource yet: the large AZMA
   catalogues (drugs, generics, ways of giving, dose / frequency / duration units) and the not-given reasons,
   whose codes SZMC hasn't sent. They're listed under the inventory below. Please don't create empty CodeSystems for them.
2. **No ValueSets or bindings.** The model doesn't bind the AZMA codings to local ValueSets; the slices fix only the
   system. Add a ValueSet per CodeSystem only if you want explicit bindings.
3. **Reference targets.** The `approver` sub-extension of `orderApproval` and the `recorder` sub-extension of
   `recordedSetting` target base `PractitionerRole`. You can switch them to `szmc-practitioner-role` if the package
   prefers its own profile.
4. **`ext-narcotic-medication`** is a local copy of the IL Core extension of the same name, because the IL Core
   extension's context doesn't include MedicationStatement. It's used only on the home-medication profile.
5. **Identifier patterns.** `identifier.system` and `identifier.type` are set as patterns on the unsliced
   `identifier` element, because each resource carries a single SZMC identifier. If you prefer a named identifier
   slice, use the same values.
6. **`szmc-med-onco-order` is a placeholder.** Its source isn't defined yet, so it has no local constraints. Publish
   it as an empty profile on `il-hdp-medication-request`, or leave it out of this version.
7. **`szmc-summary-document` and `ext-document-file-location`** are drafts. The row key and the file-service table
   id are still open with SZMC, so expect small changes.
8. **Discriminators.** New coding slices are discriminated by `value:system` and extension slices by `value:url`.
   Choice elements that the base still leaves open (`medication[x]`, `dose[x]`, `rate[x]`, `bounds[x]`) get a type
   slice, as SUSHI writes it for `* medicationCodeableConcept.coding ...`.

## Inventory

### Profiles

| id | base | title | differential elements |
|---|---|---|---|
| `szmc-med-discharge-medication` | `il-hdp-medication-request` | SZMC Discharge Medication (MedicationRequest: proposals and prescriptions) | 36 |
| `szmc-med-general-order` | `il-hdp-medication-request` | SZMC Inpatient Medication Order - general (MedicationRequest) | 35 |
| `szmc-med-onco-order` | `il-hdp-medication-request` | SZMC Oncology Medication Order (MedicationRequest) | 0 |
| `szmc-med-home-medication` | `il-hdp-medication-statement` | SZMC Home Medication (MedicationStatement) | 36 |
| `szmc-med-administration` | `il-hdp-medication-administration` | SZMC Medication Administration (MedicationAdministration) | 21 |
| `szmc-summary-document` | `il-hdp-document-reference` | SZMC Visit Summary (DocumentReference) | 11 |

### Extensions

| id | context | description |
|---|---|---|
| `dosageWayOfGiving` | MedicationRequest.dosageInstruction, MedicationStatement.dosage | dosageWayOfGiving |
| `protocolName` | MedicationRequest.instantiatesUri | protocolName |
| `orderApproval` | MedicationRequest | orderApproval |
| `ext-narcotic-medication` | MedicationStatement | ext-narcotic-medication |
| `recordedSetting` | MedicationStatement | recordedSetting |
| `informationSourceType` | MedicationStatement.informationSource | informationSourceType |
| `protocolDescription` | MedicationRequest | protocolDescription |
| `ext-document-file-location` | DocumentReference.content.attachment.data | ext-document-file-location |

### CodeSystems

| id | title | content |
|---|---|---|
| `azma-dosage-flags` | AZMA dosage flags | complete (1 codes) |
| `azma-orderEndReason` | AZMA order end reasons (mrk_sibot_sium) | complete (6 codes) |
| `azma-informationSourceType` | AZMA who gave the information on the patient's behalf (makor_meida_id) | complete (11 codes) |
| `azma-admissionType` | AZMA admission documentation type (sug_kabala) | complete (2 codes) |
| `azma-preOpPhysicianRole` | AZMA pre-op documenting physician role (sug_rofe) | complete (2 codes) |
| `azma-solvent` | AZMA solvents (kod_memis) | complete (4 codes) |

### Code system URIs used without a CodeSystem resource

The profiles fix these systems on codings, but no CodeSystem resource is published for them (the codes are not in the model yet).

- `http://fhir.szmc.org.il/CodeSystem/azma-drug` - AZMA drug list (trufa_id)
- `http://fhir.szmc.org.il/CodeSystem/azma-generic` - AZMA generic code (kod_genery)
- `http://fhir.szmc.org.il/CodeSystem/azma-wayOfGiving` - AZMA route of administration (kod_derech_matan)
- `http://fhir.szmc.org.il/CodeSystem/azma-dose-unit` - AZMA dose units (kod_yehida_mida)
- `http://fhir.szmc.org.il/CodeSystem/azma-frequency-unit` - AZMA frequency units (kod_yehidat_tedirut)
- `http://fhir.szmc.org.il/CodeSystem/azma-duration-unit` - AZMA duration units (kod_yehidat_zman_lemeshech)
- `http://fhir.szmc.org.il/CodeSystem/azma-notGivenReason` - AZMA reasons a drug was not given (kod_sibat_i_bitzua) - list to be sent by SZMC

### Identifier systems used by the profiles (no resource needed; listed for the IG text)

- `http://fhir.szmc.org.il/identifier/discharge-medication` - discharge medication line (proposal or prescription)
- `http://fhir.szmc.org.il/identifier/inpatient-order` - inpatient medication order
- `http://fhir.szmc.org.il/identifier/medication-administration` - nurse medication administration (one per bag for fluids)
- `http://fhir.szmc.org.il/identifier/azma-home-med` - home medication declared by the patient
- `http://fhir.szmc.org.il/identifier/azma-summary` - summary document

## Not in the StructureDefinitions (per resource)

Values the mappings set that are not profile constraints: conditional fixed values and values inside contained resources. They are listed so nothing looks forgotten; the mapping produces them.

### szmc-med-discharge-medication

- dosageInstruction.additionalInstruction.text = 'מינון לפי רמות' [0..1] - IF minun_lefi_ramot='1' (conditional fixed value); not a profile constraint
- dosageInstruction.doseAndRate.doseQuantity.system = 'http://unitsofmeasure.org' [0..1] - IF minun_lo_yadua != 1 (conditional fixed value); not a profile constraint

### szmc-med-general-order

- medicationReference.reference = '#Cocktail' [0..1] - cocktail only (conditional fixed value); not a profile constraint
- supportingInformation[bodyWeight].reference = '#Weight' [0..1] - IF kod_kviat_minun=2 (conditional fixed value); not a profile constraint
- contained: 43 mapping-level values (contained resources / fixed positions in a repeating element), e.g. contained.ingredient[0].itemCodeableConcept.coding; contained.ingredient[0].itemCodeableConcept.coding[azma] [0..1]; contained.ingredient[0].itemCodeableConcept.coding[azma].system = 'http://fhir.szmc.org.il/CodeSystem/azma-solvent' [1..1] - not profiled; the mapping sets them
- dosageInstruction.doseAndRate[1]: 4 mapping-level values (contained resources / fixed positions in a repeating element), e.g. dosageInstruction.doseAndRate[1].type.coding.system = 'http://terminology.hl7.org/CodeSystem/dose-rate-type' [0..1]; dosageInstruction.doseAndRate[1].type.coding.code = 'ordered' [0..1]; dosageInstruction.doseAndRate[1].type.coding.display = 'Ordered' [0..1] - not profiled; the mapping sets them

### szmc-med-home-medication

- dosage.additionalInstruction.text = 'מינון לפי רמות' [0..1] - IF minun_lefi_ramot='1' (conditional fixed value); not a profile constraint
- dosage.doseAndRate.doseQuantity.system = 'http://unitsofmeasure.org' [0..1] - IF minun_lo_yadua != 1 (conditional fixed value); not a profile constraint

