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

load("attempt_3/data_vars/airbnb_split_folds.rda")

load("attempt_3/results/tune_bt_lightgbm_na_rmse.rda")

### 3.0.1
final_flow_bt_lgbm_na_rmse <- extract_workflow(tune_bt_lightgbm_na_rmse) |>
  finalize_workflow(select_best(tune_bt_lightgbm_na_rmse, metric = "rmse"))

final_fit_bt_lgbm_na_rmse <- fit(final_flow_bt_lgbm_na_rmse, airbnb_train)

save(final_fit_bt_lgbm_na_rmse, 
     file = "attempt_3/results/final_fit_bt_lgbm_na_rmse.rda")

