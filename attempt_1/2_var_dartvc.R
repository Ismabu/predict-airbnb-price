# L03 Variable Selection ----
# Variable selection using random forest

# Load package(s) ----
library(tidyverse)
library(tidymodels)
library(future)
library(bayesVC)
library(tictoc)
library(here)


# handle common conflicts
tidymodels_prefer()

# parallel processing ----
plan(multisession, workers = 15)

# create resamples/folds ----
load(here("attempt_1/data_vars/airbnb_split_folds.rda"))

# basic recipe ----
recipe_basic <- recipe(price ~., data = airbnb_train) |> 
  step_rm(id) |> 
  step_date(host_since, first_review, last_review, features = "year",
            keep_original_cols = F) |> 
  step_mutate(across(contains("year"), as.character),
              has_reviews = factor(ifelse(number_of_reviews == 0, F, T))) |> 
  step_impute_median(host_listings_count, host_total_listings_count,
                     bedrooms, beds, minimum_minimum_nights, 
                     maximum_minimum_nights, minimum_maximum_nights,
                     maximum_maximum_nights) |> 
  step_string2factor(all_nominal_predictors()) |> #added for 1.1
  step_impute_mode(bathrooms_text, host_has_profile_pic, 
                   host_identity_verified, host_response_time) |> 
  step_impute_knn(starts_with("review"), host_response_rate,
                  host_acceptance_rate, host_neighbourhood) |> 
  step_unknown(first_review_year, last_review_year, host_since_year, 
               new_level = "None") |> 
  step_dummy(all_nominal_predictors(), one_hot = T) |> 
  step_zv(all_predictors())

check <- recipe_basic |> 
  prep() |> 
  bake(new_data = NULL)

y <- check$price

X <- check |> 
  select(-price) |> 
  as.matrix()

dartvc_result <- DartVC(
  y = y,
  X = X,
  seed = 123,
  Lrep = 10,
  backend = "BART",
  mode = "regression"
)

# 5. Identify the selected variables
imp_var_dartvc <- colnames(check[dartvc_result$pos_idx])

save(imp_var_dartvc, file = here("attempt_1/data_vars/imp_var_dartvc.rda"))
