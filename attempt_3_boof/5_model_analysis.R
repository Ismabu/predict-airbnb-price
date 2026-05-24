# Model selection/comparison & analysis

# Load package(s) & set seed ----
library(tidymodels)
library(tidyverse)
library(here)

# Handle conflicts
tidymodels_prefer()

# load(here("attempt_1/results/lm_fit.rda"))
# load(here("attempt_1/results/lm_fit_yj.rda"))
# load(here("attempt_1/results/tune_mars.rda"))
# load(here("attempt_1/results/tune_mars_yj.rda"))
# load(here("attempt_1/results/tune_svm_poly.rda"))
# load(here("attempt_1/results/tune_svm_poly_yj.rda"))
# load(here("attempt_1/results/tune_svm_radial.rda"))
# load(here("attempt_1/results/tune_svm_radial_yj.rda"))
# load(here("attempt_1/results/tune_rf.rda"))
# load(here("attempt_3/results/tune_bt_lightgbm.rda"))
# load(here("attempt_3/results/tune_bt_lightgbm_wide.rda"))
# load(here("attempt_3/results/tune_bt_lightgbm_tt.rda"))
# load(here("attempt_3/results/tune_bt_lightgbm_nn.rda"))
load(here("attempt_3/results/tune_bt_lightgbm_na.rda"))
load(here("attempt_3/results/tune_bt_lightgbm_na_mae.rda"))
load(here("attempt_3/results/tune_bt_lightgbm_na_rmse.rda"))
# load(here("attempt_3/results/tune_bt_lightgbm_tf.rda"))
# load(here("attempt_3/results/tune_bt_lightgbm_geo.rda"))
# load(here("attempt_3/results/tune_bt_lightgbm_ratio.rda"))


# load(here("attempt_1/results/tune_nn.rda"))
# load(here("attempt_1/results/tune_nn_yj.rda"))
# load(here("attempt_1/results/tune_knn.rda"))
# load(here("attempt_1/results/tune_knn_yj.rda"))



#model results table

# model_results <- as_workflow_set(
#   poly_lasso = tune_svm_poly_rec1,
#   poly_rf = tune_svm_poly_rec2,
#   poly_dartvc = tune_svm_poly_rec3,
#   radial_lasso = tune_svm_radial_rec1,
#   radial_rf = tune_svm_radial_rec2,
#   radial_dartvc = tune_svm_radial_rec3
# )

model_results <- as_workflow_set(
  # lm = lm_fit,
  # lm_yj = lm_fit_yj,
  # mars = tune_mars,
  # mars_yj = tune_mars_yj,
  # svm_poly = tune_svm_poly,
  # svm_poly_yj = tune_svm_poly_yj,
  # svm_radial = tune_svm_radial,
  # svm_radial_yj = tune_svm_radial_yj,
  # rf = tune_rf,
  # bt = tune_bt_lightgbm,
  # bt_wide = tune_bt_lightgbm_wide,
  # bt_tt = tune_bt_lightgbm_tt,
  # bt_nn = tune_bt_lightgbm_nn,
  bt_na = tune_bt_lightgbm_na,
  bt_na_mae = tune_bt_lightgbm_na_mae,
  bt_na_rmse = tune_bt_lightgbm_na_rmse
  # bt_tf = tune_bt_lightgbm_tf,
  # bt_geo= tune_bt_lightgbm_geo,
  # bt_ratio= tune_bt_lightgbm_ratio
  
  # nn = tune_nn,
  # nn_yj = tune_nn_yj,
  # knn = tune_knn,
  # knn_yj = tune_knn_yj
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


# runtime <- bind_rows(
#   tictoc_svm_poly_rec1   |> mutate(wflow_id = "poly_lasso"),
#   tictoc_svm_poly_rec2   |> mutate(wflow_id = "poly_rf"),
#   tictoc_svm_poly_rec3   |> mutate(wflow_id = "poly_dartvc"),
#   tictoc_svm_radial_rec1 |> mutate(wflow_id = "radial_lasso"),
#   tictoc_svm_radial_rec2 |> mutate(wflow_id = "radial_rf"),
#   tictoc_svm_radial_rec3 |> mutate(wflow_id = "radial_dartvc")
# ) |> 
#   select(wflow_id, runtime)
# 
# results_tbl <- model_results |> 
#   collect_metrics() |> 
#   filter(.metric == "mae") |> 
#   slice_min(mean, by = wflow_id) |> 
#   left_join(runtime, by = "wflow_id") |> 
#   arrange(mean) |> 
#   select(
#     Model = wflow_id, mae = mean, `Std Error` = std_err,
#     `Runtime (sec)` = runtime)
# 
# save(results_tbl, file = "results/results_tbl.rda")
