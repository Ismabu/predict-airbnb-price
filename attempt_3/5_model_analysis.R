# Model selection/comparison & analysis

# Load package(s) & set seed ----
library(tidymodels)
library(tidyverse)
library(here)

# Handle conflicts
tidymodels_prefer()


load(here("attempt_3/results/tune_bt_lightgbm_na.rda"))
load(here("attempt_3/results/tune_bt_lightgbm_na_mae.rda"))
load(here("attempt_3/results/tune_bt_lightgbm_na_rmse.rda"))

model_results <- as_workflow_set(
  bt_na = tune_bt_lightgbm_na,
  bt_na_mae = tune_bt_lightgbm_na_mae,
  bt_na_rmse = tune_bt_lightgbm_na_rmse
)

model_results |> 
  collect_metrics() |>  
  filter(.metric == "mae") |>  
  slice_min(mean, with_ties = F, by = wflow_id) |> 
  arrange(mean) |> 
  select(Model = wflow_id, MAE = mean, 'Std Error' = std_err, n) |> 
  knitr::kable()

# select_best(tune_bt_lightgbm_na, metric = "mae")
# autoplot(tune_bt_lightgbm_na, metric = "mae")
# autoplot(tune_bt_lightgbm_wide, metric = "mae")
# autoplot(tune_bt_lightgbm_tf, metric = "mae")
# autoplot(tune_bt_lightgbm_geo, metric = "mae")
