# 임상시험에서의 과학적 추론 with R · Lean 4

[![Lean](https://github.com/AMC-CPT/CTDA/actions/workflows/lean.yml/badge.svg)](https://github.com/AMC-CPT/CTDA/actions/workflows/lean.yml) · [English](README.md)

정리 5.1–5.5와 6.1에서 기댓값, 분산, 이항분포의 적률을 검증했습니다. 정리 9.1은 로그가능도비의 항등식과 부호를 다룹니다. Wilks 정리의 점근분포는 남아 있습니다.

장 번호를 누르면 이 책의 Lean 파일이 열립니다. 정리 이름을 누르면 [공통 라이브러리](https://github.com/AMC-CPT/Lean/tree/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d)에서 해당 증명의 첫 줄로 이동합니다. 이 책은 13개 장에서 서로 다른 정리 34개를 참조합니다. 같은 정리를 여러 장에서 사용해도 한 번만 셉니다.

## 직접 검증하기

Elan, Git, Python 3.9 이상을 설치한 뒤 다음 명령을 실행하세요. 이미 저장소를 내려받았다면 그 안의 `Lean` 폴더에서 세 번째 줄부터 실행하세요.

```sh
git clone https://github.com/AMC-CPT/CTDA.git
cd CTDA/Lean
lake exe cache get
lake build
lake env python verify.py
```

Python 명령이 `python3`인 환경에서는 마지막 줄에 `lake env python3 verify.py`를 쓰세요. VS Code의 Lean 4 확장으로 이 폴더를 열면 각 단계의 증명 상태를 확인할 수 있습니다.

`alias`는 공통 정리에 장별 이름을 붙입니다. `lake build`는 교재 예제까지 컴파일하고, `verify.py`는 이름이 붙은 정리와 별칭에서 `propext`, `Classical.choice`, `Quot.sound` 이외의 공리에 의존하는지 확인합니다.

## 장별 증명

| 장 | 교재 위치 | 내용 | 공통 증명 |
|---|---|---|---|
| [1](CTDA/Chapter01.lean) | 1.1 | 기저값과 Hill 모형의 절반 효과 | [`hill_half`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/PMx.lean#L101) |
| [5](CTDA/Chapter05.lean) | 5.1–5.3 | 선형변환의 기댓값과 두 분산 공식 | [`expect_affine`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Foundations.lean#L28), [`variance_shortcut`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Foundations.lean#L34), [`variance_affine`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Foundations.lean#L39) |
| [5](CTDA/Chapter05.lean) | 5.4–5.5 | 독립성을 가정하지 않은 두 확률변수 | [`expect_affine_pair`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Foundations.lean#L44), [`variance_affine_pair`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Foundations.lean#L52) |
| [6](CTDA/Chapter06.lean) | 6.1 | 경계 확률을 포함한 이항분포의 적률 | [`binomial_second`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Distributions.lean#L14), [`binomial_moments`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Distributions.lean#L41) |
| [7](CTDA/Chapter07.lean) | 7 | 중심화와 표본분산의 비편향성 | [`centered_ss_shift`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Foundations.lean#L12), [`avg_moments`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Sampling.lean#L52), [`iid_avg`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Sampling.lean#L67), [`rss_expect`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Sampling.lean#L100), [`sample_variance_unbiased`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Sampling.lean#L122), [`mle_strict_bias`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Sampling.lean#L131) |
| [9](CTDA/Chapter09.lean) | 9.1–9.3, 9.6–9.8 | 가능도 집합과 상수 자료가 아닌 정규표본의 유일한 최적점 | [`log_likelihood`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Likelihood.lean#L13), [`score_zero`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Likelihood.lean#L23), [`normal_profile`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Likelihood.lean#L35), [`normal_cost_min`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Likelihood.lean#L39), [`normal_joint_mle`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Likelihood.lean#L62), [`likelihood_region`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Likelihood.lean#L16) |
| [9](CTDA/Chapter09.lean) | 9.1 (정리), 9.11 | 로그가능도비의 항등식과 부호 | [`wilks_identity`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Likelihood.lean#L27) |
| [11](CTDA/Chapter11.lean) | 11 | 직교 조건에서의 총제곱합 분해 | [`sst_split`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Likelihood.lean#L87), [`regression_sst`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Likelihood.lean#L93) |
| [12](CTDA/Chapter12.lean) | 12 | 정규방정식에서 최소제곱성 유도 | [`least_squares`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Likelihood.lean#L100) |
| [15](CTDA/Chapter15.lean) | 15.1–15.3 | 혼합모형의 공분산 원소 | [`mixed_covariance`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Connections.lean#L57) |
| [16](CTDA/Chapter16.lean) | 16.1, 16.3–16.5 | 경구 모형과 다변량 로그가능도 | [`bateman_solution`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/PK.lean#L75), [`concentration_parameterization`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/PK.lean#L92), [`multivariate_loglik`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Likelihood.lean#L114) |
| [17](CTDA/Chapter17.lean) | 17.1–17.3, 17.6 | 혼합오차, 양성 및 민감도 | [`combined_error`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Likelihood.lean#L122), [`individual_positive`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/PMx.lean#L13), [`concentration_sensitivity`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/PMx.lean#L18) |
| [21](CTDA/Chapter21.lean) | 21 | 로그 척도로 옮긴 비율 구간 | [`ratio_interval`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Likelihood.lean#L134) |
| [22](CTDA/Chapter22.lean) | 22.2 | 드리프트와 표본수의 대수 관계 | [`drift_sample_size`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Likelihood.lean#L139) |
| [23](CTDA/Chapter23.lean) | 23.6–23.7 | 두 베르누이 로그가능도가 같아지는 경계 | [`bernoulli_boundary`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Likelihood.lean#L143) |
