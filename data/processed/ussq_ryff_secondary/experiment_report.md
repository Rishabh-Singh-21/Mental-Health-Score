# USSQ → six stored Ryff fields: secondary exploratory experiments

**Private, local-only output.** This report and its fitted models are not approved for distribution under the dataset licence.

- Dataset DOI: 10.5281/zenodo.20529873
- MD5: `0a6cb237fc577e2a83827b5202d76686`
- Rows/columns: 4925 × 45
- Split: {'train': 3447, 'validation': 739, 'test': 739} (seed 429)
- Outcomes are the six stored PWB fields. Their score formula has not been independently verified; no global score was created.
- F7 consists of unweighted means using published revised item memberships. This is not the authors' CFA EBM factor score.
- X contains only USSQ items/factor aggregates. `Unnamed: 0`, demographics, DASS fields, and every PWB field are excluded.
- Model selection: training-only five-fold CV with fold-fitted scaling for Ridge; simplest candidate within one standard error of best CV RMSE. Validation is diagnostic and provides 80% residual-quantile calibration; selected model is tested once.

## Selected-model results

| Stored target | Feature set | Selected model | CV RMSE | Train MAE / RMSE / R² | Validation MAE / RMSE / R² | Test MAE / RMSE / R² | 80% interval test coverage | SHAP additivity | SHAP rank stability |
|---|---|---|---:|---|---|---|---:|---|---|
| PWB_sel | F27 | ridge | 6.721 | 5.350 / 6.663 / 0.212 | 5.377 / 6.660 / 0.221 | 5.720 / 7.075 / 0.094 | 0.771 | 200/200 | 0.9184371184371184 |
| PWB_sel | F7 | ridge | 7.014 | 5.662 / 7.001 / 0.130 | 5.618 / 6.916 / 0.160 | 5.876 / 7.172 / 0.069 | 0.770 | 200/200 | 0.9857142857142858 |
| PWB_sel | F29 | ridge | 6.714 | 5.339 / 6.651 / 0.215 | 5.368 / 6.650 / 0.223 | 5.718 / 7.077 / 0.094 | 0.773 | 200/200 | 0.9197044334975366 |
| PWB_pos | F27 | ridge | 7.000 | 5.595 / 6.951 / 0.123 | 5.844 / 7.246 / 0.162 | 5.894 / 7.384 / 0.087 | 0.779 | 200/200 | 0.8709401709401711 |
| PWB_pos | F7 | ridge | 7.150 | 5.799 / 7.145 / 0.073 | 5.964 / 7.398 / 0.126 | 6.067 / 7.524 / 0.052 | 0.792 | 200/200 | 0.9285714285714286 |
| PWB_pos | F29 | ridge | 6.978 | 5.567 / 6.923 / 0.130 | 5.781 / 7.206 / 0.171 | 5.895 / 7.397 / 0.084 | 0.782 | 200/200 | 0.902758620689655 |
| PWB_aut | F27 | ridge | 6.242 | 4.964 / 6.181 / 0.097 | 4.924 / 6.101 / 0.114 | 5.228 / 6.468 / 0.078 | 0.758 | 200/200 | 0.8896214896214895 |
| PWB_aut | F7 | ridge | 6.297 | 5.045 / 6.274 / 0.069 | 5.005 / 6.146 / 0.101 | 5.319 / 6.559 / 0.051 | 0.752 | 200/200 | 0.8571428571428573 |
| PWB_aut | F29 | ridge | 6.249 | 4.962 / 6.179 / 0.097 | 4.926 / 6.101 / 0.114 | 5.230 / 6.470 / 0.077 | 0.759 | 200/200 | 0.8818719211822659 |
| PWB_env | F27 | ridge | 5.542 | 4.456 / 5.484 / 0.209 | 4.325 / 5.291 / 0.256 | 4.652 / 5.795 / 0.124 | 0.733 | 200/200 | 0.9218559218559218 |
| PWB_env | F7 | ridge | 5.722 | 4.654 / 5.708 / 0.143 | 4.490 / 5.487 / 0.200 | 4.795 / 5.894 / 0.094 | 0.763 | 200/200 | 0.9214285714285717 |
| PWB_env | F29 | ridge | 5.535 | 4.449 / 5.475 / 0.212 | 4.314 / 5.282 / 0.259 | 4.656 / 5.797 / 0.123 | 0.736 | 200/200 | 0.9372413793103446 |
| PWB_pur | F27 | ridge | 6.290 | 5.161 / 6.236 / 0.093 | 5.218 / 6.261 / 0.110 | 5.308 / 6.316 / 0.057 | 0.789 | 200/200 | 0.9212454212454213 |
| PWB_pur | F7 | ridge | 6.374 | 5.275 / 6.362 / 0.056 | 5.370 / 6.452 / 0.055 | 5.357 / 6.428 / 0.024 | 0.798 | 200/200 | 0.9428571428571431 |
| PWB_pur | F29 | ridge | 6.286 | 5.160 / 6.228 / 0.095 | 5.204 / 6.255 / 0.111 | 5.323 / 6.329 / 0.054 | 0.786 | 200/200 | 0.9071921182266006 |
| PWB_per | F27 | ridge | 6.656 | 5.398 / 6.591 / 0.160 | 5.289 / 6.499 / 0.198 | 5.166 / 6.544 / 0.088 | 0.809 | 200/200 | 0.9122100122100122 |
| PWB_per | F7 | ridge | 6.837 | 5.627 / 6.825 / 0.099 | 5.581 / 6.773 / 0.129 | 5.310 / 6.619 / 0.067 | 0.838 | 200/200 | 0.9500000000000002 |
| PWB_per | F29 | ridge | 6.635 | 5.372 / 6.567 / 0.166 | 5.268 / 6.477 / 0.203 | 5.175 / 6.540 / 0.089 | 0.809 | 200/200 | 0.9422660098522165 |

## Per-target model comparisons

### PWB_sel

The values below show training-CV and validation metrics for candidate models. Test metrics are reported only for the one-SE selected candidate in the table above.

| Feature set | Model | CV RMSE mean (SD) | Validation MAE | Validation RMSE | Validation R² | Selected |
|---|---|---:|---:|---:|---:|---|
| F27 | dummy_mean | 7.503 (0.270) | 6.179 | 7.549 | -0.001 |  |
| F27 | ridge | 6.721 (0.297) | 5.377 | 6.660 | 0.221 | yes |
| F27 | decision_tree | 7.005 (0.294) | 5.668 | 6.964 | 0.148 |  |
| F27 | random_forest | 6.807 (0.278) | 5.441 | 6.729 | 0.205 |  |
| F27 | gradient_boosting | 6.757 (0.265) | 5.396 | 6.693 | 0.213 |  |
| F7 | dummy_mean | 7.503 (0.270) | 6.179 | 7.549 | -0.001 |  |
| F7 | ridge | 7.014 (0.296) | 5.618 | 6.916 | 0.160 | yes |
| F7 | decision_tree | 7.081 (0.280) | 5.653 | 6.919 | 0.159 |  |
| F7 | random_forest | 7.011 (0.272) | 5.615 | 6.941 | 0.154 |  |
| F7 | gradient_boosting | 7.008 (0.275) | 5.631 | 6.910 | 0.161 |  |
| F29 | dummy_mean | 7.503 (0.270) | 6.179 | 7.549 | -0.001 |  |
| F29 | ridge | 6.714 (0.305) | 5.368 | 6.650 | 0.223 | yes |
| F29 | decision_tree | 7.005 (0.294) | 5.668 | 6.964 | 0.148 |  |
| F29 | random_forest | 6.805 (0.269) | 5.461 | 6.733 | 0.204 |  |
| F29 | gradient_boosting | 6.758 (0.268) | 5.392 | 6.689 | 0.214 |  |

### PWB_pos

The values below show training-CV and validation metrics for candidate models. Test metrics are reported only for the one-SE selected candidate in the table above.

| Feature set | Model | CV RMSE mean (SD) | Validation MAE | Validation RMSE | Validation R² | Selected |
|---|---|---:|---:|---:|---:|---|
| F27 | dummy_mean | 7.417 (0.314) | 6.363 | 7.916 | -0.000 |  |
| F27 | ridge | 7.000 (0.262) | 5.844 | 7.246 | 0.162 | yes |
| F27 | decision_tree | 7.189 (0.258) | 6.024 | 7.502 | 0.102 |  |
| F27 | random_forest | 7.069 (0.301) | 5.906 | 7.309 | 0.147 |  |
| F27 | gradient_boosting | 7.050 (0.260) | 5.873 | 7.265 | 0.157 |  |
| F7 | dummy_mean | 7.417 (0.314) | 6.363 | 7.916 | -0.000 |  |
| F7 | ridge | 7.150 (0.302) | 5.964 | 7.398 | 0.126 | yes |
| F7 | decision_tree | 7.265 (0.261) | 6.041 | 7.512 | 0.099 |  |
| F7 | random_forest | 7.178 (0.313) | 6.021 | 7.463 | 0.111 |  |
| F7 | gradient_boosting | 7.168 (0.284) | 5.989 | 7.422 | 0.121 |  |
| F29 | dummy_mean | 7.417 (0.314) | 6.363 | 7.916 | -0.000 |  |
| F29 | ridge | 6.978 (0.242) | 5.781 | 7.206 | 0.171 | yes |
| F29 | decision_tree | 7.189 (0.258) | 6.046 | 7.522 | 0.097 |  |
| F29 | random_forest | 7.069 (0.277) | 5.877 | 7.301 | 0.149 |  |
| F29 | gradient_boosting | 7.046 (0.241) | 5.832 | 7.243 | 0.163 |  |

### PWB_aut

The values below show training-CV and validation metrics for candidate models. Test metrics are reported only for the one-SE selected candidate in the table above.

| Feature set | Model | CV RMSE mean (SD) | Validation MAE | Validation RMSE | Validation R² | Selected |
|---|---|---:|---:|---:|---:|---|
| F27 | dummy_mean | 6.504 (0.086) | 5.281 | 6.484 | -0.000 |  |
| F27 | ridge | 6.242 (0.093) | 4.924 | 6.101 | 0.114 | yes |
| F27 | decision_tree | 6.307 (0.079) | 4.950 | 6.093 | 0.117 |  |
| F27 | random_forest | 6.244 (0.085) | 4.965 | 6.135 | 0.105 |  |
| F27 | gradient_boosting | 6.217 (0.086) | 4.920 | 6.078 | 0.121 |  |
| F7 | dummy_mean | 6.504 (0.086) | 5.281 | 6.484 | -0.000 |  |
| F7 | ridge | 6.297 (0.075) | 5.005 | 6.146 | 0.101 | yes |
| F7 | decision_tree | 6.344 (0.065) | 5.013 | 6.158 | 0.098 |  |
| F7 | random_forest | 6.306 (0.086) | 5.021 | 6.167 | 0.095 |  |
| F7 | gradient_boosting | 6.286 (0.083) | 5.016 | 6.172 | 0.094 |  |
| F29 | dummy_mean | 6.504 (0.086) | 5.281 | 6.484 | -0.000 |  |
| F29 | ridge | 6.249 (0.100) | 4.926 | 6.101 | 0.114 | yes |
| F29 | decision_tree | 6.307 (0.079) | 4.950 | 6.093 | 0.117 |  |
| F29 | random_forest | 6.242 (0.090) | 4.942 | 6.113 | 0.111 |  |
| F29 | gradient_boosting | 6.217 (0.088) | 4.927 | 6.086 | 0.119 |  |

### PWB_env

The values below show training-CV and validation metrics for candidate models. Test metrics are reported only for the one-SE selected candidate in the table above.

| Feature set | Model | CV RMSE mean (SD) | Validation MAE | Validation RMSE | Validation R² | Selected |
|---|---|---:|---:|---:|---:|---|
| F27 | dummy_mean | 6.166 (0.106) | 5.038 | 6.135 | -0.000 |  |
| F27 | ridge | 5.542 (0.059) | 4.325 | 5.291 | 0.256 | yes |
| F27 | decision_tree | 5.801 (0.069) | 4.601 | 5.626 | 0.159 |  |
| F27 | random_forest | 5.605 (0.064) | 4.480 | 5.479 | 0.203 |  |
| F27 | gradient_boosting | 5.552 (0.061) | 4.395 | 5.383 | 0.230 |  |
| F7 | dummy_mean | 6.166 (0.106) | 5.038 | 6.135 | -0.000 |  |
| F7 | ridge | 5.722 (0.109) | 4.490 | 5.487 | 0.200 | yes |
| F7 | decision_tree | 5.826 (0.123) | 4.605 | 5.617 | 0.162 |  |
| F7 | random_forest | 5.730 (0.112) | 4.537 | 5.557 | 0.180 |  |
| F7 | gradient_boosting | 5.731 (0.114) | 4.515 | 5.519 | 0.191 |  |
| F29 | dummy_mean | 6.166 (0.106) | 5.038 | 6.135 | -0.000 |  |
| F29 | ridge | 5.535 (0.065) | 4.314 | 5.282 | 0.259 | yes |
| F29 | decision_tree | 5.801 (0.069) | 4.601 | 5.626 | 0.159 |  |
| F29 | random_forest | 5.605 (0.065) | 4.428 | 5.397 | 0.226 |  |
| F29 | gradient_boosting | 5.536 (0.064) | 4.381 | 5.371 | 0.234 |  |

### PWB_pur

The values below show training-CV and validation metrics for candidate models. Test metrics are reported only for the one-SE selected candidate in the table above.

| Feature set | Model | CV RMSE mean (SD) | Validation MAE | Validation RMSE | Validation R² | Selected |
|---|---|---:|---:|---:|---:|---|
| F27 | dummy_mean | 6.545 (0.142) | 5.550 | 6.638 | -0.001 |  |
| F27 | ridge | 6.290 (0.166) | 5.218 | 6.261 | 0.110 | yes |
| F27 | decision_tree | 6.395 (0.147) | 5.352 | 6.481 | 0.046 |  |
| F27 | random_forest | 6.307 (0.141) | 5.282 | 6.330 | 0.090 |  |
| F27 | gradient_boosting | 6.305 (0.150) | 5.283 | 6.330 | 0.090 |  |
| F7 | dummy_mean | 6.545 (0.142) | 5.550 | 6.638 | -0.001 |  |
| F7 | ridge | 6.374 (0.153) | 5.370 | 6.452 | 0.055 | yes |
| F7 | decision_tree | 6.397 (0.145) | 5.360 | 6.450 | 0.055 |  |
| F7 | random_forest | 6.393 (0.141) | 5.353 | 6.413 | 0.066 |  |
| F7 | gradient_boosting | 6.363 (0.145) | 5.358 | 6.424 | 0.063 |  |
| F29 | dummy_mean | 6.545 (0.142) | 5.550 | 6.638 | -0.001 |  |
| F29 | ridge | 6.286 (0.173) | 5.204 | 6.255 | 0.111 | yes |
| F29 | decision_tree | 6.395 (0.147) | 5.352 | 6.481 | 0.046 |  |
| F29 | random_forest | 6.302 (0.140) | 5.286 | 6.325 | 0.091 |  |
| F29 | gradient_boosting | 6.297 (0.152) | 5.274 | 6.325 | 0.091 |  |

### PWB_per

The values below show training-CV and validation metrics for candidate models. Test metrics are reported only for the one-SE selected candidate in the table above.

| Feature set | Model | CV RMSE mean (SD) | Validation MAE | Validation RMSE | Validation R² | Selected |
|---|---|---:|---:|---:|---:|---|
| F27 | dummy_mean | 7.187 (0.206) | 5.980 | 7.256 | -0.000 |  |
| F27 | ridge | 6.656 (0.200) | 5.289 | 6.499 | 0.198 | yes |
| F27 | decision_tree | 6.756 (0.234) | 5.645 | 6.846 | 0.110 |  |
| F27 | random_forest | 6.654 (0.198) | 5.421 | 6.598 | 0.173 |  |
| F27 | gradient_boosting | 6.597 (0.215) | 5.340 | 6.531 | 0.190 |  |
| F7 | dummy_mean | 7.187 (0.206) | 5.980 | 7.256 | -0.000 |  |
| F7 | ridge | 6.837 (0.217) | 5.581 | 6.773 | 0.129 | yes |
| F7 | decision_tree | 6.858 (0.218) | 5.701 | 6.906 | 0.094 |  |
| F7 | random_forest | 6.826 (0.199) | 5.587 | 6.773 | 0.129 |  |
| F7 | gradient_boosting | 6.826 (0.219) | 5.617 | 6.805 | 0.120 |  |
| F29 | dummy_mean | 7.187 (0.206) | 5.980 | 7.256 | -0.000 |  |
| F29 | ridge | 6.635 (0.210) | 5.268 | 6.477 | 0.203 | yes |
| F29 | decision_tree | 6.756 (0.234) | 5.645 | 6.846 | 0.110 |  |
| F29 | random_forest | 6.648 (0.207) | 5.418 | 6.614 | 0.169 |  |
| F29 | gradient_boosting | 6.576 (0.211) | 5.340 | 6.539 | 0.188 |  |

## Target distributions

| Field | Min | Max | Mean | SD | Distinct values |
|---|---:|---:|---:|---:|---:|
| PWB_sel | 7.0 | 42.0 | 30.791 | 7.505 | 35 |
| PWB_pos | 7.0 | 42.0 | 33.703 | 7.547 | 36 |
| PWB_aut | 7.0 | 42.0 | 28.019 | 6.538 | 36 |
| PWB_env | 7.0 | 42.0 | 29.770 | 6.167 | 34 |
| PWB_pur | 7.0 | 42.0 | 33.329 | 6.555 | 35 |
| PWB_per | 7.0 | 42.0 | 30.003 | 7.151 | 36 |

## Interpretation and limits

These are internal associations for a Spanish, single-university cross-sectional sample. The stored outcomes are not clinically validated scores in this use, and the identical observed ranges do not resolve item membership or scoring. Metrics do not establish prospective risk, individual assessment utility, cross-cultural validity, causality, or intervention benefit. SHAP is model attribution, not cause or clinical advice. Models and local explanation files are kept under Git-ignored `data/processed/`; do not connect them to the app or distribute them.

The six outcomes are secondary exploratory analyses only. The approved primary global Ryff target remains unresolved. Mentor/rights-holder/institutional clarification is still required for training, model retention and any sharing; CC BY-NC-ND implications for model derivatives are not settled here.

Residual plots and comparison CSV are in this same private directory. Local SHAP attributions are in `local_shap_private/`; input values and row sequence identifiers are omitted.
