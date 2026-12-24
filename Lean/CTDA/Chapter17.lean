module

public import Series

public section
namespace CTDA.Chapter17

/- 17.1–17.3, 17.6 · Combined error, positivity and sensitivity -/
alias combined_error := Series.combined_error
alias individual_positive := Series.individual_positive
alias concentration_sensitivity := Series.concentration_sensitivity

/- 17.5 · Bounds and initial calibration of transformed parameters -/
alias estimate_between := Series.estimate_between
alias calibrate_estimate := Series.calibrate_estimate

end CTDA.Chapter17
end
