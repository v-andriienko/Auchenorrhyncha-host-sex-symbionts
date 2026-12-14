# Set the base directory using your favorite method
setwd("/home/veronika.andriienko/hmsc_projects/Diplocolenus_abdominalis")

##################################################################################################
# INPUT AND OUTPUT OF THIS SCRIPT (BEGINNING)
##################################################################################################
#   INPUT. HMSC input table (csv). Metadata columns are identified BY NAME (see
#   KNOWN_METADATA_COLS below), not by a fixed positional slice -- this is
#   deliberate: 07_prepare_hmsc_input_v2.R drops population/region/haplotype/
#   parasitoid_present from a species' file entirely if that species has
#   fewer than 2 levels for that factor, so the number of metadata columns
#   (and therefore where the genus/OTU columns start) VARIES PER SPECIES.
#   A fixed slice like otu[,-(1:6)] silently drops or keeps the wrong
#   columns depending on how many metadata columns that species actually
#   has -- selecting by name avoids that regardless of species.
#
#   OUTPUT. Unfitted models saved to "models/unfitted_models.RData":
#     m.pa  — presence/absence model (probit)
#     m.abu — conditional abundance model, zeros as NA, log-scaled (normal)
#
#   Fixed effects  : sex
#   Random effects : sample.id (always), plus whichever of
#                    population/region/haplotype/parasitoid_present are
#                    present in THIS species' data (i.e. had >=2 levels).
##################################################################################################
# INPUT AND OUTPUT OF THIS SCRIPT (END)
##################################################################################################

##################################################################################################
# SET DIRECTORIES (BEGINNING)
##################################################################################################
localDir  = "."
modelDir  = file.path(localDir, "models")
if (!dir.exists(modelDir)) dir.create(modelDir)
##################################################################################################
# SET DIRECTORIES (END)
##################################################################################################

library(Hmsc)

# --- Load data ----------------------------------------------------------------

otu = read.csv(file.path(localDir, "data", "Diplocolenus_abdominalis.csv"), check.names = FALSE)

# --- Identify metadata vs. genus/OTU columns BY NAME ---------------------------
# Every possible metadata column this pipeline can produce. sample-id and sex
# are expected in every species' file; population/region/haplotype/
# parasitoid_present are each present ONLY if that species had >=2 levels for
# that factor (see 07_prepare_hmsc_input_v2.R / columns_included_per_species.csv).

KNOWN_METADATA_COLS = c("sample-id", "haplotype", "population", "region",
                         "sex", "parasitoid_present")

meta_cols_present  = intersect(KNOWN_METADATA_COLS, colnames(otu))
genus_cols         = setdiff(colnames(otu), meta_cols_present)

if (!"sample-id" %in% meta_cols_present) {
  stop("Expected a 'sample-id' column in the input CSV -- none found. ",
       "Columns present: ", paste(colnames(otu), collapse = ", "))
}
if (!"sex" %in% meta_cols_present) {
  stop("Expected a 'sex' column in the input CSV (the fixed effect for every ",
       "species) -- none found. Columns present: ", paste(colnames(otu), collapse = ", "))
}
if (length(genus_cols) == 0) {
  stop("No genus/OTU columns detected after excluding known metadata columns. ",
       "Columns present: ", paste(colnames(otu), collapse = ", "))
}

cat(sprintf(
  "Metadata columns detected (%d): %s\nGenus/OTU columns detected: %d\n",
  length(meta_cols_present), paste(meta_cols_present, collapse = ", "), length(genus_cols)
))

# --- Y matrices ---------------------------------------------------------------

Y.raw = as.matrix(otu[, genus_cols, drop = FALSE])
storage.mode(Y.raw) = "numeric"

# Presence-absence
Y.pa = 1 * (Y.raw > 0)

# Conditional abundance: zeros -> NA, log-transform, scale
Y.abu = Y.raw
Y.abu[Y.abu == 0] = NA
Y.abu = scale(log(Y.abu))

# --- Study design (random effects) ---------------------------------------------
# sample.id is always included. population/region/haplotype/parasitoid_present
# are added ONLY if that column is actually present for this species -- i.e.
# this species had >=2 levels for that factor upstream. A factor with a single
# level for this species simply never reaches this point, so there's no need
# to conditionally exclude it here beyond checking column presence.

studyDesign_list = list(sample.id = as.factor(otu$`sample-id`))

if ("population" %in% meta_cols_present) {
  studyDesign_list$population = as.factor(otu$population)
}
if ("region" %in% meta_cols_present) {
  studyDesign_list$region = as.factor(otu$region)
}
if ("haplotype" %in% meta_cols_present) {
  studyDesign_list$haplotype = as.factor(otu$haplotype)
}
if ("parasitoid_present" %in% meta_cols_present) {
  studyDesign_list$parasitoid_present = as.factor(otu$parasitoid_present)
}

studyDesign = droplevels(as.data.frame(studyDesign_list, check.names = FALSE))

cat(sprintf(
  "Random effects included for this species: %s\n",
  paste(names(studyDesign_list), collapse = ", ")
))

# --- Fixed effects ---------------------------------------------------------------

XData = data.frame(sex = as.factor(otu$sex))
XData = droplevels(XData)

# --- Random levels -----------------------------------------------------------

ranLevels_list = list(sample.id = HmscRandomLevel(units = levels(studyDesign$sample.id)))

if ("population" %in% names(studyDesign)) {
  ranLevels_list$population = HmscRandomLevel(units = levels(studyDesign$population))
}
if ("region" %in% names(studyDesign)) {
  ranLevels_list$region = HmscRandomLevel(units = levels(studyDesign$region))
}
if ("haplotype" %in% names(studyDesign)) {
  ranLevels_list$haplotype = HmscRandomLevel(units = levels(studyDesign$haplotype))
}
if ("parasitoid_present" %in% names(studyDesign)) {
  ranLevels_list$parasitoid_present = HmscRandomLevel(units = levels(studyDesign$parasitoid_present))
}

# --- Models ---------------------------------------------------------------------

m.pa = Hmsc(
  Y           = Y.pa,
  XData       = XData,
  XFormula    = ~ sex,
  studyDesign = studyDesign,
  ranLevels   = ranLevels_list,
  distr       = "probit"
)

m.abu = Hmsc(
  Y           = Y.abu,
  XData       = XData,
  XFormula    = ~ sex,
  studyDesign = studyDesign,
  ranLevels   = ranLevels_list,
  distr       = "normal"
)

# --- Save -------------------------------------------------------------------

models = list(m.pa, m.abu)
names(models) = c("m.pa", "m.abu")

save(models, file = file.path(modelDir, "unfitted_models.RData"))
