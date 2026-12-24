module

public import Series

public section
namespace CTDA.Chapter23

/- 23.1–23.3 · Monotonicity of the 3+3 expression, CRM order and minimizer existence -/
alias three_plus_three := Series.three_plus_three
alias escalation_decreasing := Series.escalation_decreasing
alias crm_order := Series.crm_order
alias closest_level := Series.closest_level

/- 23.5–23.7 · Strict Bernoulli log likelihood comparison and the position of the BOIN cutoff -/
alias strict_bern_log := Series.strict_bern_log
alias odds_gap_pos := Series.odds_gap_pos
alias boundary_difference := Series.boundary_difference
alias boundary_between := Series.boundary_between

/- 23.5–23.7 · Ordering of escalation and de-escalation boundaries and their decision rules -/
alias boundary_decision := Series.boundary_decision
alias boin_order := Series.boin_order

/- 23.6–23.7 · Equality boundary of two Bernoulli log likelihoods -/
alias bernoulli_boundary := Series.bernoulli_boundary

/- 23.9–23.11 · Unit mass on joined intervals, two-point isotonic regression and inverse logit -/
alias unit_mass_split := Series.unit_mass_split
alias isotonic_pool := Series.isotonic_pool
alias logit_recovery := Series.logit_recovery

/- 23.12 · Bounds for the predictive success probability with normalized weights -/
alias predictive_bounds := Series.predictive_bounds

/-- At the target toxicity rate neither move is triggered. -/
theorem target_stays {p q r : ℝ} (hp : 0 < p) (hl : p < q) (hu : q < r) (hr : r < 1) :
    ¬ q ≤ Series.doseBoundary p q ∧ ¬ Series.doseBoundary q r ≤ q := by
  obtain ⟨_,he,hd,_⟩ := Series.boin_order hp hl hu hr
  exact ⟨he.not_ge,hd.not_ge⟩

end CTDA.Chapter23
end
