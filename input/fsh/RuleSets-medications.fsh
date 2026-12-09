// Shared rules for the SZMC medications / document profiles

// SZMC strong identifier (IL Core identifier type strong-id). {system} = SZMC identifier system
// Patterns on the unsliced identifier: each resource carries a single SZMC identifier
RuleSet: SzmcStrongIdentifier(system)
* identifier ^short = "SZMC identifier (HDP strong identifier)"
* identifier.system = "{system}"
* identifier.type.coding.system = $il-core-id-type
* identifier.type.coding.code = #strong-id
* identifier.type.coding.display = "Strong Identifier"

// Coding slices by system on a CodeableConcept. {path} must end with ".coding"
RuleSet: CodingSlicingBySystem(path)
* {path} ^slicing.discriminator.type = #value
* {path} ^slicing.discriminator.path = "system"
* {path} ^slicing.rules = #open

// "Dose by levels" flag on a Dosage. {dosage} = dosageInstruction / dosage
RuleSet: DoseByLevelsInstruction(dosage)
* insert CodingSlicingBySystem({dosage}.additionalInstruction.coding)
* {dosage}.additionalInstruction.coding contains
    azma 0..1 and
    snomed 0..1
* {dosage}.additionalInstruction.coding[azma].system 1..1
* {dosage}.additionalInstruction.coding[azma].system = "http://fhir.szmc.org.il/CodeSystem/azma-dosage-flags"
* {dosage}.additionalInstruction.coding[azma].code 1..1
* {dosage}.additionalInstruction.coding[azma].code = #dose-by-levels
* {dosage}.additionalInstruction.coding[azma].display = "מינון לפי רמות"
* {dosage}.additionalInstruction.coding[azma].userSelected = true
* {dosage}.additionalInstruction.coding[snomed].system = $sct
* {dosage}.additionalInstruction.coding[snomed].code = #421769005
* {dosage}.additionalInstruction.coding[snomed].display = "Follow directions (qualifier value)"

// Way of giving + SNOMED site / route / method on a Dosage. {dosage} = dosageInstruction / dosage
RuleSet: DosageSiteRouteMethod(dosage)
* {dosage}.extension contains DosageWayOfGiving named way-of-giving 0..1
* {dosage}.site.coding.system = $sct
* insert CodingSlicingBySystem({dosage}.route.coding)
* {dosage}.route.coding contains snomed 0..1
* {dosage}.route.coding[snomed].system = $sct
* {dosage}.method.coding.system = $sct
