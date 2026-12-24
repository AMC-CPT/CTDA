module

public import Series

public section
namespace CTDA.Chapter09

/- 9.1–9.3, 9.6–9.8 · Likelihood sets and the unique nonconstant normal-sample optimum -/
alias log_likelihood := Series.log_likelihood
alias score_zero := Series.score_zero
alias normal_profile := Series.normal_profile
alias normal_cost_min := Series.normal_cost_min
alias normal_joint_mle := Series.normal_joint_mle
alias likelihood_region := Series.likelihood_region

/- 9.1 (theorem), 9.11 · Log-likelihood ratio identity only -/
alias wilks_identity := Series.wilks_identity

/- 9.1, 9.3–9.5 · Profile maxima under reparametrization and normalized posterior -/
alias relative_likelihood := Series.relative_likelihood
alias mle_profile_map := Series.mle_profile_map
alias posterior_normalized := Series.posterior_normalized

/- 9.1 (theorem), 9.11 · Exact chi-square law for a normal mean with known variance -/
alias known_variance_lr := Series.known_variance_lr
alias normal_lr_chi_square := Series.normal_lr_chi_square

/- 9.9–9.14 · Profile deviance and exact algebraic relations with t, F and the cutoff -/
alias normal_profile_deviance := Series.normal_profile_deviance
alias normal_mean_lr := Series.normal_mean_lr
alias nested_f_lr := Series.nested_f_lr
alias f_log_cutoff := Series.f_log_cutoff

/-- Evaluating the likelihood ratio at its maximum gives zero deviance. -/
theorem deviance_at_maximum {M : ℝ} (h : 0 < M) : -2 * Real.log (M/M) = 0 := by
  rw [(wilks_identity h h le_rfl).1, sub_self, mul_zero]

/-- Eq. 9.13. Convert the t-statistic form of the deviance back to the ratio. -/
theorem likelihood_ratio_t {n : ℝ} (hn : 1 < n) (t : ℝ) :
    Real.exp (-(n*Real.log (1+t^2/(n-1)))/2) = (1+t^2/(n-1))^(-n/2) := by
  have h := sub_pos.mpr hn
  rw [Real.rpow_def_of_pos (by positivity)]
  congr 1
  ring

end CTDA.Chapter09
end
