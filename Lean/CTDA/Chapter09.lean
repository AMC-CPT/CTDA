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

/- 9.1 (theorem), 9.11 · Log-likelihood ratio identity and sign -/
alias wilks_identity := Series.wilks_identity

/- 9.1, 9.3–9.5 · Profile maxima under reparametrization and normalized posterior -/
alias relative_likelihood := Series.relative_likelihood
alias mle_profile_map := Series.mle_profile_map
alias posterior_normalized := Series.posterior_normalized

/- 9.1 (theorem), 9.11 · Exact chi-square law for a normal mean with known variance -/
alias known_variance_lr := Series.known_variance_lr
alias normal_lr_chi_square := Series.normal_lr_chi_square

/- 9.1 (theorem), 9.11 · Wilks theorem for a regular local chart with q tested coordinates -/
alias wilks_lan := Series.wilks_lan
alias wilks_iid_lan := Series.wilks_iid_lan
alias wilks_of_curvature := Series.wilks_of_curvature
alias wilks_iid := Series.wilks_iid

/- 9.1 (theorem), 9.11 · Likelihood suprema, local maximization and the error bound -/
alias lr_at_peaks := Series.lr_at_peaks
alias complete_score_square := Series.complete_score_square
alias score_maximum := Series.score_maximum
alias wilks_sandwich := Series.wilks_sandwich

/- 9.1 (theorem), 9.11 · Score tightness, convergence of the remainder and the limiting law -/
alias score_tail := Series.score_tail
alias wilks_approximation := Series.wilks_approximation
alias independent_normal_squares := Series.independent_normal_squares

/- 9.1 (theorem), 9.11 · Uniform directional second derivatives give a local quadratic expansion -/
alias quadratic_form := Series.quadratic_form
alias second_order_bound := Series.second_order_bound
alias curvature_to_quadratic := Series.curvature_to_quadratic
alias lan_from_information := Series.lan_from_information

/- 9.1 (theorem), 9.11 · Localization of both maxima for continuous concave log likelihoods -/
alias coord_energy_bound := Series.coord_energy_bound
alias quadratic_coercive := Series.quadratic_coercive
alias concave_peaks := Series.concave_peaks
alias localization_from_concavity := Series.localization_from_concavity

/- 9.1 (theorem), 9.11 · Multivariate CLT and independent standard normal tested coordinates -/
alias tested_coordinate_law := Series.tested_coordinate_law
alias tested_coordinate_independence := Series.tested_coordinate_independence
alias score_clt := Series.score_clt

/- 9.1 (theorem), 9.11 · Upper-tail rejection probabilities and asymptotic size -/
alias chi_continuity := Series.chi_continuity
alias chi_event_limit := Series.chi_event_limit
alias wilks_rejection_limit := Series.wilks_rejection_limit
alias wilks_level := Series.wilks_level

/- 9.1 (theorem), 9.11 · Worked example from the sums of squared residuals in a location model -/
alias location_expansion := Series.location_expansion
alias quadratic_lr := Series.quadratic_lr
alias location_lr := Series.location_lr
alias location_wilks := Series.location_wilks

/- 9.9–9.14 · Profile deviance and exact algebraic relations with t, F and the cutoff -/
alias normal_profile_deviance := Series.normal_profile_deviance
alias normal_mean_lr := Series.normal_mean_lr
alias nested_f_lr := Series.nested_f_lr
alias f_log_cutoff := Series.f_log_cutoff

/- 9.9–9.10, 9.12 · Monotone cutoff transform, finite bounds and limit for convergent inputs -/
alias lr_cutoff_order := Series.lr_cutoff_order
alias profile_bounds := Series.profile_bounds
alias profile_limit := Series.profile_limit
alias profile_fixed_limit := Series.profile_fixed_limit

/- 9.13 · Likelihood ratio as a power of the function of the sample t statistic -/
alias t_likelihood_ratio := Series.t_likelihood_ratio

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

open MeasureTheory ProbabilityTheory Filter Set
open scoped Topology

/-- Theorem 9.1. A chi-square critical value calibrates the iid LR test. -/
theorem iid_test_size {m q : ℕ} {Ω Θ : Type*} [MeasurableSpace Ω]
    {P : Measure Ω} [IsProbabilityMeasure P] {X : ℕ → Ω → Series.ScoreSpace m q}
    {L : ℕ → Ω → Θ → ℝ} {H : Set Θ} {φ : ℕ → Θ → Series.LocalCoord m q}
    {base : ℕ → Ω → ℝ} {c α : ℝ} (hq : 0 < q)
    (hmean : ∫ ω, X 0 ω ∂P = 0)
    (hcov : ∀ i j, cov[fun ω => X 0 ω i, fun ω => X 0 ω j; P] = (1 : Matrix _ _ ℝ) i j)
    (hind : iIndepFun X P) (heq : ∀ k, IdentDistrib (X k) (X 0) P P)
    (chart : ∀ R, 0 < R → ∀ᶠ n in atTop, Series.CoversNull (φ n) H R)
    (lan : Series.UniformLAN P L φ (Series.normalizedScore X) base)
    (peaks : Series.LocalizedMaxima P L φ H)
    (hm : ∀ n, AEMeasurable (Series.lrSeq L H n) P)
    (hc : (Series.chi q).real (Ioi c) = α) :
    Tendsto (fun n => P.real {ω | c < Series.lrSeq L H n ω}) atTop (𝓝 α) := by
  obtain ⟨ht,hy⟩ := Series.wilks_iid_lan hq hmean hcov hind heq chart lan peaks hm
  exact Series.wilks_level ht hy hc

end CTDA.Chapter09
end
