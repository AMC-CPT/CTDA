module

public import Series

public section
namespace CTDA.Chapter01

/- 1.1 · Baseline and Hill half effect -/
alias hill_half := Series.hill_half

example {K : ℝ} (h : 0 < K) (E H : ℝ) : Series.hill E K H K = E / 2 :=
  (hill_half h E H 0).1

end CTDA.Chapter01
end
