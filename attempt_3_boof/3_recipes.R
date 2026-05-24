# L03 Variable Selection ----
# Setup preprocessing/recipes/feature engineering

# Load package(s) ----
library(tidyverse)
library(tidymodels)
library(textrecipes)
library(MachineShop)
library(embed)
set.seed(123)

# handle common conflicts
tidymodels_prefer()

# load training data & variable selection results ----
load("attempt_3/data_vars/airbnb_split_folds.rda")

# # # Lightgbm recipe 
# recipe_tree_lightgbm <- recipe(price ~., data = airbnb_train) |>
#   step_rm(id) |>
#   step_date(host_since, first_review, last_review, features = "year",
#             keep_original_cols = F) |>
#   step_mutate(across(contains("year"), as.character)) |>
#   step_novel(all_nominal_predictors(),
#              -c(amenities, host_about, description)) |>
#   step_unknown(first_review_year, last_review_year, host_since_year,
#                host_location, new_level = "None") |>
#   step_string2factor(all_nominal_predictors(),
#                      -c(amenities, host_about, description)) |>
#   step_impute_median(all_numeric_predictors(),
#                      -c(starts_with("review"), host_response_rate,
#                         host_acceptance_rate)) |>
#   step_impute_mode(all_nominal_predictors(),
#                    -c(host_neighbourhood, amenities, host_about,
#                       description)) |>
#   step_impute_knn(starts_with("review"), host_response_rate,
#                   host_acceptance_rate, host_neighbourhood,
#                   impute_with =
#                     imp_vars(all_predictors(),
#                              -c(amenities, host_about, description))) |>
#   step_tokenize(amenities, host_about, description) |>
#   step_stopwords(description, host_about) |>
#   step_tokenfilter(amenities, max_tokens = 200) |>
#   step_tokenfilter(description, max_tokens = 125) |>
#   step_tokenfilter(host_about, max_tokens = 75) |>
#   step_tfidf(amenities, host_about, description, sparse = "no") |>
#   step_zv(all_predictors())
# 
# save(recipe_tree_lightgbm,
#      file = "attempt_3/recipes/recipe_tree_lightgbm.rda")
# # 
# # # Lightgbm recipe 2
# #
# recipe_tree_lightgbm_tt <- recipe(price ~., data = airbnb_train) |>
#   step_rm(id) |>
#   step_date(host_since, first_review, last_review, features = "year",
#             keep_original_cols = F) |>
#   step_mutate(across(contains("year"), as.character)) |>
#   step_novel(all_nominal_predictors(),
#              -c(amenities, host_about, description)) |>
#   step_unknown(first_review_year, last_review_year, host_since_year,
#                host_location, new_level = "None") |>
#   step_string2factor(all_nominal_predictors(),
#                      -c(amenities, host_about, description)) |>
#   step_impute_median(all_numeric_predictors(),
#                      -c(starts_with("review"), host_response_rate,
#                         host_acceptance_rate)) |>
#   step_impute_mode(all_nominal_predictors(),
#                    -c(host_neighbourhood, amenities, host_about,
#                       description)) |>
#   step_impute_knn(starts_with("review"), host_response_rate,
#                   host_acceptance_rate, host_neighbourhood,
#                   impute_with =
#                     imp_vars(all_predictors(),
#                              -c(amenities, host_about, description))) |>
#   step_tokenize(amenities, host_about, description) |>
#   step_stopwords(description, host_about) |>
#   step_tokenfilter(amenities,
#                    max_tokens = tune(id = "amenities_tokens")) |>
#   step_tokenfilter(description,
#                    max_tokens = tune(id = "description_tokens")) |>
#   step_tokenfilter(host_about,
#                    max_tokens = tune(id = "host_about_tokens")) |>
#   step_tfidf(amenities, host_about, description, sparse = "no") |>
#   step_zv(all_predictors())
# 
# save(recipe_tree_lightgbm_tt,
#      file = "attempt_3/recipes/recipe_tree_lightgbm_tt.rda")
# 
# # # Lightgbm recipe 3 (increased comp time 5x for small improvement)
# #
# recipe_tree_lightgbm_nn <- recipe(price ~., data = airbnb_train) |>
#   step_rm(id) |>
#   step_date(host_since, first_review, last_review, features = "year",
#             keep_original_cols = F) |>
#   step_mutate(across(contains("year"), as.character)) |>
#   step_novel(all_nominal_predictors(),
#              -c(amenities, host_about, description)) |>
#   step_unknown(first_review_year, last_review_year, host_since_year,
#                host_location, new_level = "None") |>
#   step_tokenize(amenities, host_about, description) |>
#   step_stopwords(description, host_about) |>
#   step_tokenfilter(amenities, max_tokens = 200) |>
#   step_tokenfilter(description, max_tokens = 75) |>
#   step_tokenfilter(host_about, max_tokens = 50 ) |>
#   step_tfidf(amenities, host_about, description, sparse = "no") |>
#   step_string2factor(all_nominal_predictors()) |>
#   step_impute_median(all_numeric_predictors(),
#                      -c(starts_with("review"), host_response_rate,
#                         host_acceptance_rate)) |>
#   step_impute_mode(all_nominal_predictors(), -host_neighbourhood) |>
#   step_impute_knn(starts_with("review"), host_response_rate,
#                   host_acceptance_rate, host_neighbourhood) |>
#   step_zv(all_predictors())
# 
# save(recipe_tree_lightgbm_nn,
#      file = "attempt_3/recipes/recipe_tree_lightgbm_nn.rda")

# Lightgbm recipe 4

recipe_tree_lightgbm_na <- recipe(price ~., data = airbnb_train) |>
  step_rm(id) |>
  step_date(host_since, first_review, last_review, features = "year",
            keep_original_cols = F) |>
  step_mutate(across(contains("year"), as.character)) |>
  step_novel(all_nominal_predictors(),
             -c(amenities, host_about, description)) |>
  step_tokenize(amenities, host_about, description) |>
  step_stopwords(description, host_about) |>
  step_tokenfilter(amenities, max_tokens = 200) |>
  step_tokenfilter(description, max_tokens = 75) |>
  step_tokenfilter(host_about, max_tokens = 50 ) |>
  step_tfidf(amenities, host_about, description, sparse = "yes") |>
  step_string2factor(all_nominal_predictors()) |>
  step_integer(all_nominal_predictors()) |>
  step_zv(all_predictors())

save(recipe_tree_lightgbm_na,
     file = "attempt_3/recipes/recipe_tree_lightgbm_na.rda")

# # Lightgbm recipe 5
# 
# recipe_tree_lightgbm_tf <- recipe(price ~., data = airbnb_train) |> 
#   step_rm(id) |> 
#   step_date(host_since, first_review, last_review, features = "year",
#             keep_original_cols = F) |> 
#   step_mutate(across(contains("year"), as.character)) |>
#   step_novel(all_nominal_predictors(),
#              -c(amenities, host_about, description)) |>
#   step_unknown(first_review_year, last_review_year, host_since_year, 
#                host_location, new_level = "None") |> 
#   step_string2factor(all_nominal_predictors(),
#                      -c(amenities, host_about, description)) |>
#   step_impute_median(all_numeric_predictors(), 
#                      -c(starts_with("review"), host_response_rate,
#                         host_acceptance_rate)) |> 
#   step_impute_mode(all_nominal_predictors(), 
#                    -c(host_neighbourhood, amenities, host_about, 
#                       description)) |> 
#   step_impute_knn(starts_with("review"), host_response_rate,
#                   host_acceptance_rate, host_neighbourhood,
#                   impute_with = 
#                     imp_vars(all_predictors(),
#                              -c(amenities, host_about, description))) |> 
#   step_tokenize(amenities, host_about, description) |> 
#   step_stopwords(description, host_about) |>
#   step_tokenfilter(amenities, max_tokens = 200) |>
#   step_tokenfilter(description, max_tokens = 75) |>
#   step_tokenfilter(host_about, max_tokens = 50 ) |>
#   step_tf(amenities, host_about, description, sparse = "no") |> 
#   step_zv(all_predictors())
# 
# save(recipe_tree_lightgbm_tf, 
#      file = "attempt_3/recipes/recipe_tree_lightgbm_tf.rda")
# 
# # Lightgbm recipe 6
# 
# recipe_tree_lightgbm_geo <- recipe(price ~., data = airbnb_train) |> 
#   step_rm(id) |> 
#   step_date(host_since, first_review, last_review, features = "year",
#             keep_original_cols = F) |> 
#   step_mutate(across(contains("year"), as.character),
#               center_lat = case_when(
#                 listing_location == "chicago" ~ 41.8839,
#                 listing_location == "jersey city" ~ 40.7175,
#                 listing_location == "washington dc" ~ 38.8951,
#                 .default = NULL
#               ),
#               center_lon = case_when(
#                 listing_location == "chicago" ~ -87.6316,
#                 listing_location == "jersey city" ~ -74.0370,
#                 listing_location == "washington dc" ~  -77.0364,
#                 .default = NULL
#               ),
#               geo_dist = geosphere::distHaversine(
#                 matrix(c(longitude, latitude), ncol = 2),
#                 matrix(c(center_lon, center_lat), ncol = 2))
#               ) |>
#   step_rm(center_lat, center_lon) |>
#   step_kmeans(latitude, longitude, k = 10) |> 
#   step_novel(all_nominal_predictors(),
#              -c(amenities, host_about, description)) |>
#   step_unknown(first_review_year, last_review_year, host_since_year, 
#                host_location, new_level = "None") |> 
#   step_string2factor(all_nominal_predictors(),
#                      -c(amenities, host_about, description)) |>
#   step_impute_median(all_numeric_predictors(), 
#                      -c(starts_with("review"), host_response_rate,
#                         host_acceptance_rate)) |> 
#   step_impute_mode(all_nominal_predictors(), 
#                    -c(host_neighbourhood, amenities, host_about, 
#                       description)) |> 
#   step_impute_knn(starts_with("review"), host_response_rate,
#                   host_acceptance_rate, host_neighbourhood,
#                   impute_with = 
#                     imp_vars(all_predictors(),
#                              -c(amenities, host_about, description))) |> 
#   step_tokenize(amenities, host_about, description) |> 
#   step_stopwords(description, host_about) |>
#   step_tokenfilter(amenities, max_tokens = 200) |>
#   step_tokenfilter(description, max_tokens = 75) |>
#   step_tokenfilter(host_about, max_tokens = 50 ) |>
#   step_tfidf(amenities, host_about, description, sparse = "no") |> 
#   step_zv(all_predictors())
# 
# save(recipe_tree_lightgbm_geo, 
#      file = "attempt_3/recipes/recipe_tree_lightgbm_geo.rda")
# 
# # Lightgbm recipe 7
# 
# recipe_tree_lightgbm_ratio <- recipe(price ~., data = airbnb_train) |> 
#   step_rm(id) |> 
#   step_date(host_since, first_review, last_review, features = "year",
#             keep_original_cols = F) |> 
#   step_mutate(across(contains("year"), as.character),
#               baths_per_accom = bathrooms / accommodates,
#               beds_per_accom = beds / accommodates,
#               amenity_density = num_amenities / accommodates) |>
#   step_novel(all_nominal_predictors(),
#              -c(amenities, host_about, description)) |>
#   step_unknown(first_review_year, last_review_year, host_since_year, 
#                host_location, new_level = "None") |> 
#   step_string2factor(all_nominal_predictors(),
#                      -c(amenities, host_about, description)) |>
#   step_impute_median(all_numeric_predictors(), 
#                      -c(starts_with("review"), host_response_rate,
#                         host_acceptance_rate)) |> 
#   step_impute_mode(all_nominal_predictors(), 
#                    -c(host_neighbourhood, amenities, host_about, 
#                       description)) |> 
#   step_impute_knn(starts_with("review"), host_response_rate,
#                   host_acceptance_rate, host_neighbourhood,
#                   impute_with = 
#                     imp_vars(all_predictors(),
#                              -c(amenities, host_about, description))) |> 
#   step_tokenize(amenities, host_about, description) |> 
#   step_stopwords(description, host_about) |>
#   step_tokenfilter(amenities, max_tokens = 200) |>
#   step_tokenfilter(description, max_tokens = 75) |>
#   step_tokenfilter(host_about, max_tokens = 50 ) |>
#   step_tfidf(amenities, host_about, description, sparse = "no") |> 
#   step_zv(all_predictors())
# 
# save(recipe_tree_lightgbm_ratio, 
#      file = "attempt_3/recipes/recipe_tree_lightgbm_ratio.rda")
# 
# # Lightgbm recipe 8
#
# recipe_tree_lightgbm_all <- recipe(price ~., data = airbnb_train) |>
#   step_rm(id) |>
#   step_date(host_since, first_review, last_review, features = "year",
#             keep_original_cols = F) |>
#   step_mutate(across(contains("year"), as.character),
#               baths_per_accom = bathrooms / accommodates,
#               beds_per_accom = beds / accommodates,
#               amenity_density = num_amenities / accommodates,
#               center_lat = case_when(
#                 listing_location == "chicago" ~ 41.8839,
#                 listing_location == "jersey city" ~ 40.7175,
#                 listing_location == "washington dc" ~ 38.8951,
#                 .default = NULL
#               ),
#               center_lon = case_when(
#                 listing_location == "chicago" ~ -87.6316,
#                 listing_location == "jersey city" ~ -74.0370,
#                 listing_location == "washington dc" ~  -77.0364,
#                 .default = NULL
#               ),
#               geo_dist = geosphere::distHaversine(
#                 matrix(c(longitude, latitude), ncol = 2),
#                 matrix(c(center_lon, center_lat), ncol = 2))
#   ) |>
#   step_rm(center_lat, center_lon) |>
#   step_tokenize(amenities, host_about, description,
#                 token = "ngrams", options = list(n = 2, n_min = 1)) |>
#   step_stopwords(description, host_about) |>
#   step_tokenfilter(amenities, max_tokens = 200) |>
#   step_tokenfilter(description, max_tokens = 75) |>
#   step_tokenfilter(host_about, max_tokens = 50 ) |>
#   step_tfidf(amenities, host_about, description, sparse = "yes") |>
#   step_novel(all_nominal_predictors()) |>
#   step_string2factor(all_nominal_predictors()) |>
#   step_lencode_glm(neighbourhood_cleansed, property_type,
#                    outcome = vars(price)) |>
#   step_integer(all_nominal_predictors()) |>
#   step_zv(all_predictors())
#
# save(recipe_tree_lightgbm_all,
#      file = "attempt_3/recipes/recipe_tree_lightgbm_all.rda")