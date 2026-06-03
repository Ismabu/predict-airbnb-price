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
# load("attempt_3/results/tune_bt_lightgbm.rda")
# load("attempt_3/results/tune_bt_lightgbm_nn.rda")
load("attempt_3/results/tune_bt_lightgbm_na.rda")
load("attempt_3/results/tune_bt_lightgbm_na_mae.rda")
load("attempt_3/results/tune_bt_lightgbm_na_rmse.rda")




# ### 2.0
# final_flow_bt_lgbm <- extract_workflow(tune_bt_lightgbm) |>
#   finalize_workflow(select_best(tune_bt_lightgbm, metric = "mae"))
# 
# final_fit_bt_lgbm <- fit(final_flow_bt_lgbm, airbnb_train)
# 
# save(final_fit_bt_lgbm, file = "attempt_3/results/final_fit_bt_lgbm.rda")

### 2.0.3
final_flow_bt_lgbm_na <- extract_workflow(tune_bt_lightgbm_na) |>
  finalize_workflow(select_best(tune_bt_lightgbm_na, metric = "mae"))

final_fit_bt_lgbm_na <- fit(final_flow_bt_lgbm_na, airbnb_train)

save(final_fit_bt_lgbm_na, file =
       "attempt_3/results/final_fit_bt_lgbm_na.rda")

### 3.0.0
final_flow_bt_lgbm_na_mae <- extract_workflow(tune_bt_lightgbm_na_mae) |>
  finalize_workflow(select_best(tune_bt_lightgbm_na_mae, metric = "mae"))

final_fit_bt_lgbm_na_mae <- fit(final_flow_bt_lgbm_na_mae, airbnb_train)

save(final_fit_bt_lgbm_na_mae, 
     file = "attempt_3/results/final_fit_bt_lgbm_na_mae.rda")

### 3.0.1
final_flow_bt_lgbm_na_rmse <- extract_workflow(tune_bt_lightgbm_na_rmse) |>
  finalize_workflow(select_best(tune_bt_lightgbm_na_rmse, metric = "rmse"))

final_fit_bt_lgbm_na_rmse <- fit(final_flow_bt_lgbm_na_rmse, airbnb_train)

save(final_fit_bt_lgbm_na_rmse, 
     file = "attempt_3/results/final_fit_bt_lgbm_na_rmse.rda")

