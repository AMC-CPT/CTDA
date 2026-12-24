module

public import Series

public section
namespace CTDA.Chapter05

/- 5.1–5.3 · Affine expectation and two variance identities -/
alias expect_affine := Series.expect_affine
alias variance_shortcut := Series.variance_shortcut
alias variance_affine := Series.variance_affine

/- 5.4–5.5 · Two variables without an independence assumption -/
alias expect_affine_pair := Series.expect_affine_pair
alias variance_affine_pair := Series.variance_affine_pair

end CTDA.Chapter05
end
