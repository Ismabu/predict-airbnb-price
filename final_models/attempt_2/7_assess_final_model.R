# L03 Variable Selection ----
# Assess final model

# Load packprice_log10(s) & set seed ----
library(tidymodels)
library(tidyverse)
set.seed(123)

# Handle conflicts
tidymodels_prefer()

load("attempt_2/data_vars/airbnb_split_folds.rda")

load("attempt_2/results/final_fit_bt_lgbm_na.rda")

#add predictions to test data

airbnb_results_bt_lgbm_na <- airbnb_test |> 
  select(id) |> 
  bind_cols(predict(final_fit_bt_lgbm_na, airbnb_test)) |> 
  rename(predicted = .pred) |>   
  mutate(
    predicted = case_when(
      predicted < 25 ~ 50,
      between(predicted, 15000, 45000) ~ 40000,
      predicted > 45000 ~ 50000,
      T ~ predicted
    )
  )

write_csv(airbnb_results_bt_lgbm_na,
          file = "submissions/attempt_2.1.0_bt_lgbm_na.csv")