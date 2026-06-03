# L03 Variable Selection ----
# Train final model

# Load package(s) & set seed ----
library(tidymodels)
library(textrecipes)
library(bonsai)
library(tidyverse)
set.seed(123)

# Handle conflicts
tidymodels_prefer()

load("attempt_2/data_vars/airbnb_split_folds.rda")

load("attempt_2/results/tune_bt_lightgbm_na.rda")

### 2.1.0
final_flow_bt_lgbm_na <- extract_workflow(tune_bt_lightgbm_na) |>
  finalize_workflow(select_best(tune_bt_lightgbm_na, metric = "mae"))

final_fit_bt_lgbm_na <- fit(final_flow_bt_lgbm_na, airbnb_train)

save(final_fit_bt_lgbm_na, file = "attempt_2/results/final_fit_bt_lgbm_na.rda")

