## Sub-Folders / directories

- [data_vars/](data_vars): contains the data folds for the selected model

- [recipes/](recipes): contains the recipe for the selected model

- [results/](results): contains the tuned model and finalized model

## Files / scripts:

- `1_initial_setup.R`: initial data cleaning & forming of resamples
- `3_recipes.R`: feature engineering for the selected model
- `4_tune_bt.R`: tuning the selected boosted tree model and fitting to resamples
- `5_model_comparison.R`: analysis of selected model on resamples
- `6_train_final_model.R`: fitting final model to training data 
- `7_assess_final_model.R`: predicting on test set and creating submission using
selected final model 
