# =============================================================================
# LATEX MATHEMATICAL FORMULAS - URBAN INSTITUTE METHODOLOGY
# Copy and paste these formulas into your document sections as needed
# =============================================================================

# STEP 1: BASELINE CALCULATIONS
# =============================================================================

# Retention Rate Calculation
retention_rate_formula <- "$$\\text{Retention Rate} = \\frac{\\text{End Year Population} - \\text{Annual Releases}}{\\text{End Year Population}}$$"

# Length of Stay Conversion (Urban Institute Core Formula)
los_formula <- "$$\\text{Average LOS} = \\frac{1}{1 - \\text{Retention Rate}}$$"

# Little's Law Validation
littles_law_formula <- "$$\\text{Average LOS} = \\frac{\\text{Population}}{\\text{Annual Releases}}$$"

# Population Equilibrium Check
equilibrium_formula <- "$$\\text{Net Change} = \\text{Admissions} - \\text{Releases}$$"

# STEP 2: HISTORICAL TREND ANALYSIS
# =============================================================================

# Year-over-Year Percent Change
pct_change_formula <- "$$\\text{PCT\\_CHANGE}_t = \\frac{\\text{LOS}_t - \\text{LOS}_{t-1}}{\\text{LOS}_{t-1}}$$"

# Weighted Trend Calculation
weighted_trend_formula <- "$$\\text{Weighted Trend} = \\frac{\\sum_{i=1}^{n} (\\text{PCT\\_CHANGE}_i \\times \\text{Weight}_i)}{\\sum_{i=1}^{n} \\text{Weight}_i}$$"

# Urban Institute Weight Vector
weight_vector_formula <- "$$\\text{Weights} = [1, 2, 2, 3] \\text{ for years } [t-3, t-2, t-1, t]$$"

# Bounded Trend Function (tanh)
bounded_trend_formula <- "$$\\text{Bounded Trend} = \\tanh(\\text{Weighted Trend} \\times 4)$$"

# Baseline Weighted Average LOS
baseline_los_formula <- "$$\\text{Baseline LOS} = \\frac{\\sum_{i=1}^{5} (\\text{LOS}_i \\times \\text{Baseline Weight}_i)}{\\sum_{i=1}^{5} \\text{Baseline Weight}_i}$$"

# Baseline Weight Vector
baseline_weight_formula <- "$$\\text{Baseline Weights} = [1, 1, 2, 2, 3] \\text{ for years } [t-4, t-3, t-2, t-1, t]$$"

# STEP 3: POLICY APPLICATION
# =============================================================================

# Policy Multiplier
policy_multiplier_formula <- "$$\\text{Policy Multiplier} = 1 + \\text{Policy Change Percentage}$$"

# Trend-Adjusted Baseline LOS
trend_adjusted_los_formula <- "$$\\text{Trend Adjusted LOS} = \\text{Baseline LOS} \\times (1 + \\text{Bounded Trend})$$"

# Policy-Adjusted LOS
policy_adjusted_los_formula <- "$$\\text{New LOS} = \\text{Trend Adjusted LOS} \\times \\text{Policy Multiplier}$$"

# Combined Policy and Trend Formula
combined_los_formula <- "$$\\text{New LOS} = \\text{Baseline LOS} \\times (1 + \\text{Bounded Trend}) \\times \\text{Policy Multiplier}$$"

# Convert LOS to Retention Rate
los_to_retention_formula <- "$$\\text{New Retention Rate} = 1 - \\frac{1}{\\text{New LOS}}$$"

# STEP 4: POPULATION PROJECTION (URBAN INSTITUTE CORE)
# =============================================================================

# Urban Institute Population Formula
ui_population_formula <- "$$\\text{Population}_{t+1} = \\text{Population}_t \\times \\text{Retention Rate} + \\text{Admissions}_t$$"

# Stock-Flow Population Formula (General)
stock_flow_formula <- "$$\\text{Population}_{t+1} = \\text{Population}_t + \\text{Inflows}_t - \\text{Outflows}_t$$"

# Retained Population Calculation
retained_population_formula <- "$$\\text{Retained Population} = \\text{Current Population} \\times \\text{New Retention Rate}$$"

# Implied Releases Calculation
implied_releases_formula <- "$$\\text{Implied Releases} = \\text{Current Population} \\times (1 - \\text{New Retention Rate})$$"

# Population Change Calculation
population_change_formula <- "$$\\text{Population Change} = \\text{New Population} - \\text{Current Population}$$"

# STEP 5: MULTI-YEAR DYNAMIC PROJECTIONS
# =============================================================================

# Implementation Timeline Function
implementation_formula <- "$$\\text{Implementation Factor}_t = \\min(1, \\text{S-curve}(t, \\text{policy type}))$$"

# S-Curve Implementation (Logistic)
s_curve_formula <- "$$\\text{S-curve}(t) = \\frac{1}{1 + e^{-k(t - t_{\\text{midpoint}})}}$$"

# Time-Adjusted Policy Effect
time_adjusted_formula <- "$$\\text{Policy Effect}_t = \\text{Base Policy Effect} \\times \\text{Implementation Factor}_t$$"

# Multi-Year Population Recursion
multiyear_recursion_formula <- "$$\\text{Pop}_t = \\text{Pop}_{t-1} \\times \\text{Retention}_{t} + \\text{Admissions}_{t} + \\text{Recidivism}_{t-4}$$"

# STEP 6: RECIDIVISM MODELING
# =============================================================================

# Baseline Recidivism Events
baseline_recidivism_formula <- "$$\\text{Baseline Recidivism Events} = \\text{Annual Releases} \\times \\text{Recidivism Rate}$$"

# Policy-Adjusted Recidivism Rate
adjusted_recidivism_formula <- "$$\\text{New Recidivism Rate} = \\text{Baseline Rate} \\times (1 + \\text{Sentence Effect} \\times 0.15)$$"

# Recidivism Feedback to Admissions
recidivism_feedback_formula <- "$$\\text{Recidivism Admissions}_{t+4} = \\text{Releases}_t \\times \\text{Recidivism Rate} \\times 0.75$$"

# Weighted Recidivism Rate (Combined Policies)
weighted_recidivism_formula <- "$$\\text{Weighted Rate} = \\frac{\\text{Prison Participants} \\times \\text{Prison Rate} + \\text{Diversion Participants} \\times \\text{Diversion Rate}}{\\text{Total Participants}}$$"

# STEP 7: DIVERSION PROGRAM MODELING
# =============================================================================

# Diversion Effect Multiplier
diversion_effect_formula <- "$$\\text{Diversion Effect} = 1 - (\\text{Expansion Factor} \\times \\text{Max Diversion Rate})$$"

# Maximum Diversion Rate Constraint
max_diversion_formula <- "$$\\text{Max Diversion Rate} = 0.18 \\text{ (18\\% of eligible admissions)}$$"

# Diversion Saturation Function
diversion_saturation_formula <- "$$\\text{Saturated Effect} = \\begin{cases} 
1 - (\\text{Expansion} \\times 0.18) & \\text{if Expansion} \\leq 1.5 \\\\
\\text{Saturated Base} \\times (1 - \\text{Excess} \\times 0.3) & \\text{if Expansion} > 1.5
\\end{cases}$$"

# New Admissions with Diversion
diversion_admissions_formula <- "$$\\text{New Admissions} = \\text{Baseline Admissions} \\times \\text{Diversion Effect}$$"

# STEP 8: COST-BENEFIT ANALYSIS
# =============================================================================

# Prison Cost Savings
prison_cost_formula <- "$$\\text{Prison Cost Savings} = \\text{Population Reduction} \\times \\text{Cost per Inmate}$$"

# Recidivism Cost Impact
recidivism_cost_formula <- "$$\\text{Recidivism Cost Impact} = \\text{Events Prevented} \\times \\text{Cost per Event}$$"

# Total Recidivism Cost per Event
total_recidivism_cost_formula <- "$$\\text{Cost per Event} = \\text{Incarceration Cost} + \\text{Court Cost} + \\text{Victim Cost}$$"

# Program Investment Costs
program_cost_formula <- "$$\\text{Program Costs} = \\text{Participants} \\times \\text{Cost per Participant} + \\text{Implementation Costs}$$"

# Net Annual Benefit
net_benefit_formula <- "$$\\text{Net Benefit} = \\text{Prison Savings} + \\text{Recidivism Savings} - \\text{Program Costs}$$"

# Return on Investment
roi_formula <- "$$\\text{ROI} = \\frac{\\text{Total Benefits} - \\text{Total Costs}}{\\text{Total Costs}} \\times 100\\%$$"

# STEP 9: UNCERTAINTY QUANTIFICATION
# =============================================================================

# Monte Carlo Parameter Sampling
mc_sampling_formula <- "$$\\theta_i \\sim N(\\mu_{\\theta}, \\sigma_{\\theta}^2) \\text{ for parameter } \\theta \\text{ in simulation } i$$"

# Confidence Interval Calculation
confidence_interval_formula <- "$$\\text{CI}_{\\alpha} = [\\text{Quantile}_{\\alpha/2}, \\text{Quantile}_{1-\\alpha/2}]$$"

# Value at Risk
var_formula <- "$$\\text{VaR}_{\\alpha} = \\text{Quantile}_{\\alpha}(\\text{Net Benefits})$$"

# Probability of Success
prob_success_formula <- "$$P(\\text{Success}) = \\frac{\\sum_{i=1}^{N} \\mathbf{1}_{\\text{Net Benefit}_i > 0}}{N}$$"

# STEP 10: VALIDATION FORMULAS  
# =============================================================================

# Mean Absolute Percentage Error
mape_formula <- "$$\\text{MAPE} = \\frac{1}{n} \\sum_{t=1}^{n} \\left|\\frac{\\text{Actual}_t - \\text{Predicted}_t}{\\text{Actual}_t}\\right| \\times 100\\%$$"

# Root Mean Square Error
rmse_formula <- "$$\\text{RMSE} = \\sqrt{\\frac{1}{n} \\sum_{t=1}^{n} (\\text{Actual}_t - \\text{Predicted}_t)^2}$$"

# Model R-squared
r_squared_formula <- "$$R^2 = 1 - \\frac{\\sum_{t=1}^{n} (\\text{Actual}_t - \\text{Predicted}_t)^2}{\\sum_{t=1}^{n} (\\text{Actual}_t - \\bar{\\text{Actual}})^2}$$"

# Prediction Interval
prediction_interval_formula <- "$$\\text{PI}_{\\alpha} = \\hat{y} \\pm t_{\\alpha/2, n-p-1} \\times s_{\\text{pred}} \\sqrt{1 + \\mathbf{x}^T(\\mathbf{X}^T\\mathbf{X})^{-1}\\mathbf{x}}$$"

# =============================================================================
# ORGANIZED FORMULA LISTS BY SECTION
# =============================================================================

# List 1: Core Urban Institute Formulas
core_ui_formulas <- list(
  retention_rate = retention_rate_formula,
  los_conversion = los_formula,
  population_projection = ui_population_formula,
  bounded_trend = bounded_trend_formula
)

# List 2: Historical Trend Analysis
trend_formulas <- list(
  pct_change = pct_change_formula,
  weighted_trend = weighted_trend_formula,
  weight_vector = weight_vector_formula,
  bounded_trend = bounded_trend_formula,
  baseline_los = baseline_los_formula
)

# List 3: Policy Application
policy_formulas <- list(
  policy_multiplier = policy_multiplier_formula,
  trend_adjusted = trend_adjusted_los_formula,
  policy_adjusted = policy_adjusted_los_formula,
  combined_effect = combined_los_formula,
  retention_conversion = los_to_retention_formula
)

# List 4: Population Dynamics
population_formulas <- list(
  stock_flow = stock_flow_formula,
  ui_population = ui_population_formula,
  retained_pop = retained_population_formula,
  implied_releases = implied_releases_formula,
  population_change = population_change_formula
)

# List 5: Multi-Year Projections
multiyear_formulas <- list(
  implementation = implementation_formula,
  s_curve = s_curve_formula,
  time_adjusted = time_adjusted_formula,
  recursion = multiyear_recursion_formula
)

# List 6: Recidivism Modeling
recidivism_formulas <- list(
  baseline_events = baseline_recidivism_formula,
  adjusted_rate = adjusted_recidivism_formula,
  feedback = recidivism_feedback_formula,
  weighted_rate = weighted_recidivism_formula
)

# List 7: Cost-Benefit Analysis
cost_formulas <- list(
  prison_savings = prison_cost_formula,
  recidivism_cost = recidivism_cost_formula,
  program_cost = program_cost_formula,
  net_benefit = net_benefit_formula,
  roi = roi_formula
)

# List 8: Validation Metrics
validation_formulas <- list(
  mape = mape_formula,
  rmse = rmse_formula,
  r_squared = r_squared_formula,
  prediction_interval = prediction_interval_formula
)

# =============================================================================
# QUICK ACCESS: ALL FORMULAS BY NAME
# =============================================================================

all_formulas <- list(
  # Core calculations
  retention_rate = retention_rate_formula,
  los_conversion = los_formula,
  littles_law = littles_law_formula,
  
  # Trend analysis
  pct_change = pct_change_formula,
  weighted_trend = weighted_trend_formula,
  bounded_trend = bounded_trend_formula,
  baseline_los = baseline_los_formula,
  
  # Policy application
  policy_multiplier = policy_multiplier_formula,
  combined_los = combined_los_formula,
  los_to_retention = los_to_retention_formula,
  
  # Population projection
  ui_population = ui_population_formula,
  stock_flow = stock_flow_formula,
  implied_releases = implied_releases_formula,
  
  # Multi-year dynamics
  implementation = implementation_formula,
  multiyear_recursion = multiyear_recursion_formula,
  
  # Recidivism
  baseline_recidivism = baseline_recidivism_formula,
  recidivism_feedback = recidivism_feedback_formula,
  
  # Cost-benefit
  net_benefit = net_benefit_formula,
  roi = roi_formula,
  
  # Validation
  mape = mape_formula,
  rmse = rmse_formula
)

# =============================================================================
# USAGE INSTRUCTIONS
# =============================================================================

# To use these formulas in your document:
# 1. Copy the formula string from the appropriate list
# 2. Paste directly into your R markdown document
# 3. The LaTeX will render automatically in HTML/PDF output

# Example usage:
# cat(retention_rate_formula)
# cat(ui_population_formula)
# cat(net_benefit_formula)

# To see all available formulas:
# names(all_formulas)

# To get a specific formula:
# all_formulas$retention_rate
# all_formulas$ui_population

cat("LaTeX formulas loaded. Use 'names(all_formulas)' to see available formulas.\n")
cat("Example: cat(all_formulas$retention_rate) to display a formula.\n")



