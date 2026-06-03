# Define and fit ...

# load packages ----
library(tidyverse)
library(tidymodels)
library(lightgbm)
library(bonsai)
library(finetune)
library(embed)
library(stopwords)
library(textrecipes)
library(future)
library(tictoc)
set.seed(123)

# handle common conflicts
tidymodels_prefer()

# load training data

load("attempt_3/data_vars/airbnb_split_folds.rda")

# load pre-processing/feature engineering/recipe

load("attempt_3/recipes/recipe_tree_lightgbm_na.rda")


# set up parallel processing
plan(multisession, workers = 10)

#### LIGHT GBM 5 (No Imputation, RMSE) ###################################

bt_spec_na_rmse <-
  boost_tree(
    min_n = tune(),
    mtry = tune(),
    learn_rate = tune(),
    trees = tune(),
    tree_depth = tune(),
    stop_iter = 50
  ) |>
  set_engine("lightgbm", num_leaves = 17) |>
  set_mode("regression")

# define workflows ----

bt_wkflow_lightgbm_na_rmse <- workflow() |>
  add_model(bt_spec_na_rmse) |>
  add_recipe(recipe_tree_lightgbm_na)

# hyperparameter tuning values ----

bt_params_na_rmse <- extract_parameter_set_dials(
  bt_wkflow_lightgbm_na_rmse) |>
  update(
    mtry = mtry(c(50,200)),
    learn_rate = learn_rate(c(-3, -0.5)),
    trees = trees(c(750, 3250)),
    tree_depth = tree_depth(c(6,10)),
  )

bt_grid_na_rmse <- grid_space_filling(bt_params_na_rmse, size = 40)

# fit workflows/models ----
tic.clearlog() # clear log
tic("BT-lightgbm-na_rmse") # start clock

tune_bt_lightgbm_na_rmse <- tune_grid(
  bt_wkflow_lightgbm_na_rmse,
  resamples = airbnb_folds,
  grid = bt_grid_na_rmse,
  metrics = metric_set(rmse, mae),
  control = control_grid(save_workflow = T)
)

toc(log = TRUE) # stop clock

# Extract runtime info
time_log <- tic.log(format = FALSE)

tictoc_bt_lightgbm_na_rmse <- tibble(
  model = time_log[[1]]$msg,
  start_time = time_log[[1]]$tic,
  end_time = time_log[[1]]$toc,
  runtime = end_time - start_time
)

# # write out results (fitted/trained workflows) ----
save(tune_bt_lightgbm_na_rmse, tictoc_bt_lightgbm_na_rmse,
     file = "attempt_3/results/tune_bt_lightgbm_na_rmse.rda")
