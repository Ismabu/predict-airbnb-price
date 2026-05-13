library(tidyverse)
library(tidymodels)
library(naniar)
set.seed(123)

data <- read_csv("data/train.csv")
test <- read_csv("data/test.csv")

# skimr::skim(data)
# data |> select(amenities) |> view()
# data |> select(description) |> view()

## Cleaning ----

## Attempt 1 :
# airbnb_train <- data |>
#   select(-c(host_about, host_location, amenities, description,
#             has_availability)) |>
#   mutate(
#     across(where(is.character), ~na_if(.x, "N/A")),
#     price = log10(parse_number(price)),
#     host_response_rate = parse_number(host_response_rate),
#     host_acceptance_rate = parse_number(host_acceptance_rate),
#     across(where(is.character), as.factor),
#     across(where(is.logical), as.factor)
#   )
# 
# airbnb_test <- test |>
#   select(-c(host_about, host_location, amenities, description,
#             has_availability)) |>
#   mutate(
#     across(where(is.character), ~na_if(.x, "N/A")),
#     host_response_rate = parse_number(host_response_rate),
#     host_acceptance_rate = parse_number(host_acceptance_rate),
#     across(where(is.character), as.factor),
#     across(where(is.logical), as.factor)
#   )

## Attempt 1.1 :
airbnb_train <- data |>
  select(-c(host_about, host_location, amenities, description,
            has_availability)) |>
  mutate(
    across(where(is.character), ~na_if(.x, "N/A")),
    price = log10(parse_number(price)),
    host_response_rate = parse_number(host_response_rate),
    host_acceptance_rate = parse_number(host_acceptance_rate),
    across(where(is.logical), as.factor)
  )

airbnb_test <- test |>
  select(-c(host_about, host_location, amenities, description,
            has_availability)) |>
  mutate(
    across(where(is.character), ~na_if(.x, "N/A")),
    host_response_rate = parse_number(host_response_rate),
    host_acceptance_rate = parse_number(host_acceptance_rate),
    across(where(is.logical), as.factor)
  )

## Folds ----
airbnb_folds <- airbnb_train |>
  vfold_cv(
    v = 5,
    repeats = 3,
    strata = price)

## Saving ----
save(airbnb_train, airbnb_test, airbnb_folds,
     file = "attempt_1/data_vars/airbnb_split_folds.rda")

## EDA ----

# skimr::skim(airbnb_train)

# airbnb_train|> filter(is.na(review_scores_rating)) |> view()
# airbnb_train|> filter(is.na(has_availability)) |> view()
# airbnb_train|> filter(is.na(host_response_rate) & is.na(host_acceptance_rate) 
#          & number_of_reviews == 0) |> view()
# airbnb_train|> filter(is.na(host_listings_count) & number_of_reviews == 0) |> view()
# airbnb_train|> filter(is.na(host_listings_count)) |> view()

# gg_miss_upset(airbnb_train, nsets = 25, nintersects = 50,
#               mb.ratio = c(0.4, 0.7))

# miss_var_summary(airbnb_train) |> 
#   filter(n_miss > 0) |> 
#   print(n = 26)
# 
# missing_names <- miss_var_summary(airbnb_train) |> 
#   filter(n_miss > 0) |> 
#   pull(variable)
# 
# airbnb_train|> 
#   select(all_of(missing_names)) |> 
#   gg_miss_var()

# ggplot(airbnb_train, aes(log10_price)) +
#   geom_histogram()

# yj_obj <- bestNormalize::yeojohnson(airbnb$price)
# transformed_data <- yj_obj$x.t
# 
# hist(transformed_data, main = "Transformed", col = "skyblue")

