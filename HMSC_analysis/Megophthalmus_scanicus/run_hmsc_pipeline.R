# run_pipeline.R

cat(">>> Running HMSC pipeline\n")

source("S1_define_models.R")
cat("✓ Step 1 complete: Models defined.\n")

source("S2_fit_models.R")
cat("✓ Step 2 complete: Models fitted.\n")

source("S3_evaluate_convergence.R")
cat("✓ Step 3 complete: MCMC convergence evaluated.\n")

source("S4_compute_model_fit.R")
cat("✓ Step 4 complete: Model fit computed.\n")

source("S5_show_model_fit.R")
cat("✓ Step 5 complete: Model fit visualized.\n")

source("S6_show_parameter_estimates.R")
cat("✓ Step 6 complete: Parameter estimates extracted.\n")

cat(">>> Pipeline finished successfully!\n")
