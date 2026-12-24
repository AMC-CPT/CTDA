module

public import Series

public section
namespace CTDA.Chapter22

/- 22.1, 22.4 · Standardizing the score covariance and solving for events -/
alias information_correlation := Series.information_correlation
alias events_from_drift := Series.events_from_drift

/- 22.2 · Algebraic relation between drift and sample size -/
alias drift_sample_size := Series.drift_sample_size

example {n : ℝ} (hn : 0 ≤ n) (h : 2 = (1/2 : ℝ) * Real.sqrt n) : n = 16 := by
  rw [drift_sample_size hn (by norm_num) h]
  norm_num

end CTDA.Chapter22
end
