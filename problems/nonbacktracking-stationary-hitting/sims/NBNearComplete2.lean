import Std
namespace NBNearComplete2

-- Conductance ratio numerators for paired and singleton vertices.
theorem matching_ratio_plus (g : Rat) :
    (g-1)*(g-2) = (g*g-3*g+1)+1 := by grind
theorem matching_ratio_minus (g : Rat) :
    g*(g-3) = (g*g-3*g+1)-1 := by grind

-- Cleared numerator for the universal-target port contrast.
theorem universal_contrast (g b : Rat) :
    g*((g+1)*g-b)* (g*g-3*g+1) -
      (g*g-b)*((g+1)*(g*g-3*g+1)+b) =
      b*(b-3*g+1) := by grind

-- The degree sum identity for a matching complement.
theorem matching_degree_identity (g b : Rat) :
    (g-1)*(g+2) = ((g+1)*g-b)+(b-2) := by grind

-- The two linear coefficients in the paired-target balance equation.
theorem paired_contrast_factor (n b k : Rat) :
    (n-2)*(1-k)-(n-(n-b)*k) = -2-(b-2)*k := by grind
theorem paired_partner_factor (n b k : Rat) :
    (n-2)*(1-k)-((n-2)-(n-b)*k) = -(b-2)*k := by grind

-- Cancellation of the first-order degree error after clearing common
-- denominators: a=pn and q=1-p.
theorem linear_cancellation (p q : Rat) (h : p+q=1) :
    1-p-q=0 := by grind

-- Numerator in the quadratic resolvent term on a present edge.
theorem quadratic_entry (su sv q w2 : Rat) :
    w2+su*q+q*sv = w2+q*(su+sv) := by grind

-- Covariance pattern bounds in the complement regime.
theorem covariance_budget (f g e v : Nat)
    (hf : f=4 ∨ f=5) (hg : g=4 ∨ g=5)
    (he : 2*e≤f+g) (hmin : 2≤e) (hv : v≤e+1)
    (hc : f=5 ∨ g=5 → 3≤e ∧ v≤e) :
    (f=4 ∧ g=4 → 2≤e ∧ e≤4 ∧ v≤e+1) ∧
    ((f=4 ∧ g=5) ∨ (f=5 ∧ g=4) → 3≤e ∧ e≤4 ∧ v≤e) ∧
    (f=5 ∧ g=5 → 3≤e ∧ e≤5 ∧ v≤e) := by omega

-- For an overlapping union of distinct missing wedges, each component
-- has >=2 edges and one has >=3; v<=e+c gives a negative n-exponent.
theorem overlapping_wedge_exponent (e c v : Nat)
    (he : 2*c+1≤e) (hv : v≤e+c) : 2*v+1≤3*e := by omega

#print axioms matching_ratio_plus
#print axioms matching_ratio_minus
#print axioms universal_contrast
#print axioms matching_degree_identity
#print axioms paired_contrast_factor
#print axioms paired_partner_factor
#print axioms linear_cancellation
#print axioms quadratic_entry
#print axioms covariance_budget
#print axioms overlapping_wedge_exponent
end NBNearComplete2
