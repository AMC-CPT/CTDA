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

/-- Evaluating the likelihood ratio at its maximum gives zero deviance. -/
theorem deviance_at_maximum {M : ℝ} (h : 0 < M) : -2 * Real.log (M/M) = 0 := by
  rw [(wilks_identity h h le_rfl).1, sub_self, mul_zero]

end CTDA.Chapter09
end
