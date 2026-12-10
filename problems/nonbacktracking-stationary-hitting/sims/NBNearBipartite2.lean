import Std
namespace NBNearBipartite2

-- Signed vector action uses the opposite sign on every neighbor.
theorem signed_row (f z : Rat) : f*z+(-f)*(-z)=2*f*z := by grind

-- The first-order degree coefficient after expanding the weighted inverse.
-- t=1/(2m), a=pm, c=a/(a-2), p+q=1.
theorem linear_coeff (a p q c t : Rat)
    (h1 : p+q=1) (h2 : 2*a*t=p) (h3 : c*(a-2)=a) :
    a*(1-t)*c-2*a*a*t-c+c*a*t-a*q-c*q=c*p := by grind

-- The second-order diagonal and product terms cancel apart from q and
-- O(1/m) coefficients, and the W*s terms cancel identically.
theorem quadratic_coeff (j c p s2 prod ws : Rat) :
    j*c*s2+c*prod-p/2*(s2+ws)-p/2*(s2-ws)-p*prod =
    (j*c-p)*s2+(c-p)*prod := by grind

-- Row squared norm of centered Bernoulli entries: r missing, m-r present.
theorem row_square (m r p q : Rat) (h : p+q=1) :
    q*q*(m-r)+p*p*r=m*p*q+(p-q)*(r-m*q) := by grind

-- Third-order one-off-diagonal-factor expansion.
theorem cubic_entry (u v q w3 : Rat) :
    w3+u*u*q+u*q*v+q*v*v=w3+q*(u*u+u*v+v*v) := by grind

-- Signed-mode rank corrections in K1 and K2, with common denominator 4m.
theorem k1_cross (m w fu fv mean : Rat) :
    4*m*w+2*(fu+fv)-mean=4*m*w+2*fu+2*fv-mean := by grind
theorem k2_product (fu fv mean : Rat) :
    (2*fu-mean)*(2*fv-mean)=4*fu*fv-2*mean*fu-2*mean*fv+mean*mean := by grind

-- Union patterns for the cubic-square fluctuation.
theorem cubic_variance_budget (f g e v : Nat)
    (_hf : f=6 ∨ f=7) (_hg : g=6 ∨ g=7)
    (he : 2*e≤f+g) (hmin : 3≤e) (hv : v≤e+1)
    (hc : f=7 ∨ g=7 → 4≤e ∧ v≤e) :
    (f=6 ∧ g=6 → 3≤e ∧ e≤6 ∧ v≤e+1) ∧
    (f=7 ∨ g=7 → 4≤e ∧ e≤7 ∧ v≤e) := by omega

-- Union patterns for linear-cubic cross covariance.
theorem mixed_variance_budget (f g e v : Nat)
    (_hf : f=4 ∨ f=5) (_hg : g=4 ∨ g=5)
    (he : 2*e≤f+g) (hmin : 3≤e) (hv : v≤e+1)
    (hc : f=5 ∨ g=5 → 4≤e ∧ v≤e) :
    (f=4 ∧ g=4 → 3≤e ∧ e≤4 ∧ v≤e+1) ∧
    (f=5 ∨ g=5 → 4≤e ∧ e≤5 ∧ v≤e) := by omega

-- Matching complement: full centered degree norm, cleared denominator.
theorem matching_full (m b : Rat) :
    m*b*(m-b)*(m-b)+m*(m-b)*b*b=m*m*b*(m-b) := by grind

#print axioms signed_row
#print axioms linear_coeff
#print axioms quadratic_coeff
#print axioms row_square
#print axioms cubic_entry
#print axioms k1_cross
#print axioms k2_product
#print axioms cubic_variance_budget
#print axioms mixed_variance_budget
#print axioms matching_full
end NBNearBipartite2
