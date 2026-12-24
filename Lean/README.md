# Scientific Inference in Clinical Trials with R · Lean 4

[![Lean](https://github.com/AMC-CPT/CTDA/actions/workflows/lean.yml/badge.svg)](https://github.com/AMC-CPT/CTDA/actions/workflows/lean.yml) · [한국어](README.ko.md)

Theorems 5.1–5.5 and 6.1 cover expectations, variances and the binomial distribution. For Theorem 9.1 the proof checks the log-ratio identity and sign. Wilks’ asymptotic distribution is still open.

Open a chapter to see the Lean file for this book. Follow a theorem name to the first line of its proof in the [shared library](https://github.com/AMC-CPT/Lean/tree/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d). The 13 chapters refer to 34 distinct library theorems, counting each theorem once across chapters.

## Check the proofs

Install Elan, Git and Python 3.9 or later. If you already have this repository, start on the third line from its `Lean` directory.

```sh
git clone https://github.com/AMC-CPT/CTDA.git
cd CTDA/Lean
lake exe cache get
lake build
lake env python verify.py
```

Use `lake env python3 verify.py` if your Python command is `python3`. Open this directory in VS Code with the Lean 4 extension to inspect the proof steps.

`alias` gives a shared theorem a chapter-specific name. `lake build` compiles the examples as well. For each named theorem and alias, `verify.py` checks that any axioms used belong to the set `propext`, `Classical.choice` and `Quot.sound`.

## Proofs by chapter

| Chapter | Location | Topic | Shared proofs |
|---|---|---|---|
| [1](CTDA/Chapter01.lean) | 1.1 | Baseline and Hill half effect | [`hill_half`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/PMx.lean#L101) |
| [5](CTDA/Chapter05.lean) | 5.1–5.3 | Affine expectation and two variance identities | [`expect_affine`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Foundations.lean#L28), [`variance_shortcut`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Foundations.lean#L34), [`variance_affine`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Foundations.lean#L39) |
| [5](CTDA/Chapter05.lean) | 5.4–5.5 | Two variables without an independence assumption | [`expect_affine_pair`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Foundations.lean#L44), [`variance_affine_pair`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Foundations.lean#L52) |
| [6](CTDA/Chapter06.lean) | 6.1 | Binomial expectation and variance, including the endpoints | [`binomial_second`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Distributions.lean#L14), [`binomial_moments`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Distributions.lean#L41) |
| [7](CTDA/Chapter07.lean) | 7 | Centering and unbiased sample variance | [`centered_ss_shift`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Foundations.lean#L12), [`avg_moments`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Sampling.lean#L52), [`iid_avg`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Sampling.lean#L67), [`rss_expect`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Sampling.lean#L100), [`sample_variance_unbiased`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Sampling.lean#L122), [`mle_strict_bias`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Sampling.lean#L131) |
| [9](CTDA/Chapter09.lean) | 9.1–9.3, 9.6–9.8 | Likelihood sets and the unique nonconstant normal-sample optimum | [`log_likelihood`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Likelihood.lean#L13), [`score_zero`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Likelihood.lean#L23), [`normal_profile`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Likelihood.lean#L35), [`normal_cost_min`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Likelihood.lean#L39), [`normal_joint_mle`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Likelihood.lean#L62), [`likelihood_region`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Likelihood.lean#L16) |
| [9](CTDA/Chapter09.lean) | 9.1 (theorem), 9.11 | Log-likelihood ratio identity only | [`wilks_identity`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Likelihood.lean#L27) |
| [11](CTDA/Chapter11.lean) | 11 | Total sum of squares under orthogonality | [`sst_split`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Likelihood.lean#L87), [`regression_sst`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Likelihood.lean#L93) |
| [12](CTDA/Chapter12.lean) | 12 | Least squares from the normal equations | [`least_squares`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Likelihood.lean#L100) |
| [15](CTDA/Chapter15.lean) | 15.1–15.3 | Mixed-model covariance, entry by entry | [`mixed_covariance`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Connections.lean#L57) |
| [16](CTDA/Chapter16.lean) | 16.1, 16.3–16.5 | Oral model and the multivariate log likelihood | [`bateman_solution`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/PK.lean#L75), [`concentration_parameterization`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/PK.lean#L92), [`multivariate_loglik`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Likelihood.lean#L114) |
| [17](CTDA/Chapter17.lean) | 17.1–17.3, 17.6 | Combined error, positivity and sensitivity | [`combined_error`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Likelihood.lean#L122), [`individual_positive`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/PMx.lean#L13), [`concentration_sensitivity`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/PMx.lean#L18) |
| [21](CTDA/Chapter21.lean) | 21 | Ratio bounds on the log scale | [`ratio_interval`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Likelihood.lean#L134) |
| [22](CTDA/Chapter22.lean) | 22.2 | Algebraic relation between drift and sample size | [`drift_sample_size`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Likelihood.lean#L139) |
| [23](CTDA/Chapter23.lean) | 23.6–23.7 | Equality boundary of two Bernoulli log likelihoods | [`bernoulli_boundary`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Likelihood.lean#L143) |
