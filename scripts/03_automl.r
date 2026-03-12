
library(h2o)
library(tidyverse)
cat(" Initializing H2O cluster\n")
h2o.init(nthreads = -1, max_mem_size = "4G")
h2o.no_progress()
tr <- readRDS("D:/Projects/P2/data/train_raw.rds")
te<- readRDS("D:/Projects/P2/data/test_raw.rds")
trh<- as.h2o(tr)
teh<- as.h2o(te)
t<- "target"
fe<- setdiff(names(tr), t)
cat("Target:", t, "\n")
cat("Features:", length(fe), "columns\n")
cat("\nRunning AutoML...\n")
automl <- h2o.automl(
  x                   = fe,
  y                   = t,
  training_frame      = trh,
  leaderboard_frame   = teh,
  max_runtime_secs    = 180,     
  max_models          = 20,
  balance_classes     = TRUE,     
  seed                = 42,
  project_name        = "heart_disease_automl"
)
cat("\nModel Leaderboard (Top 10):\n")
lb <- as.data.frame(automl@leaderboard)
print(head(lb, 10))
best_model <- automl@leader
cat("\n Best Model ID:", best_model@model_id, "\n")
write_csv(lb, "models/leaderboard.csv")
h2o.saveModel(best_model, path = "models/", force = TRUE)
saveRDS(best_model@model_id, "models/best_model_id.rds")
cat("\nAutoML complete! Best model saved to /models folder.\n")
cat("Shutting down H2O cluster...\n")
h2o.shutdown(prompt = FALSE)