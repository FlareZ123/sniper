import Std
namespace NBSparseBipartite2

-- Squared centered Bernoulli and occupied closing-edge cancellation.
theorem centered_square (b p : Rat) (hb : b*b=b) :
    (b-p)^2=(1-2*p)*b+p^2 := by grind

theorem occupied_backtrack (b p : Rat) (hb : b*b=b) :
    (1-p)*(b-p)^2-b=(-3*p+2*p^2)*b+(1-p)*p^2 := by grind

theorem repeat_overlap (w x y z a b : Rat) :
    (w*x+w*y-w^3*z)-(a+b-z)=(w*x-a)+(w*y-b)+(1-w^3)*z := by grind

theorem covariance_vertices (f g e v : Nat)
    (_hf : f=6 ∨ f=7) (_hg : g=6 ∨ g=7)
    (he : 2*e≤f+g) (hv : v≤e+1) (hc : f=7 ∨ g=7 → v≤e) :
    (f=6 ∧ g=6 → e≤6 ∧ v≤7) ∧
    ((f=6 ∧ g=7) ∨ (f=7 ∧ g=6) → e≤6 ∧ v≤6) ∧
    (f=7 ∧ g=7 → e≤7 ∧ v≤7) := by omega

-- Exponents for the non-simple and diagonal walk tails.
theorem nonsimple_margin (j : Nat) (hj : 5≤j) : j+1+9≤5*(j-2) := by omega

theorem closed_margin (j : Nat) (hj : 4≤j) : j+1+10≤5*(j-1) := by omega

-- The exact fourth-factor moment groups (distinct fourth edge,
-- repeated first or middle edge). Sigma denotes centered variance.
theorem fourth_factor_group (m a b sigma p : Rat) :
    a*b*(m-2)*sigma^4+a*b*(2*(1-2*p))^2*sigma^3+2*a*b*sigma^4
    = a*b*(m*sigma^4+4*(1-2*p)^2*sigma^3) := by grind

theorem cubic_constant (p : Rat) : p*(p*(1-p))^3=p^4*(1-p)^3 := by grind

#print axioms centered_square
#print axioms occupied_backtrack
#print axioms repeat_overlap
#print axioms covariance_vertices
#print axioms nonsimple_margin
#print axioms closed_margin
#print axioms fourth_factor_group
#print axioms cubic_constant
end NBSparseBipartite2
