# L03 Variable Selection ----
# Assess final model

# Load packprice_log10(s) & set seed ----
library(tidymodels)
library(tidyverse)
set.seed(123)

# Handle conflicts
tidymodels_prefer()

load("attempt_3/data_vars/airbnb_split_folds.rda")

load("attempt_3/results/final_fit_bt_lgbm_na_rmse.rda")


#add predictions to test data

airbnb_results_bt_lgbm_na_rmse <- airbnb_test |> 
  select(id) |> 
  bind_cols(predict(final_fit_bt_lgbm_na_rmse, airbnb_test)) |> 
  rename(predicted = .pred) |>   
  mutate(predicted = 10^predicted) |> 
  mutate(
    predicted = case_when(
      predicted < 25 ~ 50,
      between(predicted, 15000, 45000) ~ 40000,
      predicted > 45000 ~ 50000,
      T ~ predicted
    )
  )

write_csv(airbnb_results_bt_lgbm_na_rmse,
          file = "submissions/attempt_3.0.2_bt_lgbm_na_rmse.csv")

