module

public import Series

public section
namespace CTDA.Chapter21

/- 21 · Ratio bounds on the log scale -/
alias ratio_interval := Series.ratio_interval

/-- The 80% to 125% interval is symmetric on the log scale. -/
theorem symmetric_log_bounds {x y : ℝ} (hx : 0 < x) (hy : 0 < y) :
    (4/5 ≤ x/y ∧ x/y ≤ 5/4) ↔ |Real.log x - Real.log y| ≤ Real.log (5/4) := by
  rw [ratio_interval hx hy (by norm_num) (by norm_num), abs_le,
      show (4:ℝ)/5 = (5/4)⁻¹ by norm_num, Real.log_inv]

end CTDA.Chapter21
end
