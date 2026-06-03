# Model selection/comparison & analysis

# Load package(s) & set seed ----
library(tidymodels)
library(tidyverse)
library(here)

# Handle conflicts
tidymodels_prefer()

load(here("attempt_2/results/tune_bt_lightgbm_na.rda"))



model_results <- as_workflow_set(
  bt_na = tune_bt_lightgbm_na
)

model_results |> 
  collect_metrics() |>  
  filter(.metric == "mae") |>  
  slice_min(mean, with_ties = F, by = wflow_id) |> 
  arrange(mean) |> 
  select(Model = wflow_id, MAE = mean, 'Std Error' = std_err, n) |> 
  knitr::kable()

select_best(tune_bt_lightgbm_na, metric = "mae")
autoplot(tune_bt_lightgbm_na, metric = "mae")
