import Std

namespace BothAxisGap35

/-- The coefficient of the inserted rank-one parameter in the reduced
    two-by-two determinant is unaffected by an additive endpoint kernel.
    This checks the scalar algebra underlying the adjugate sandwich. -/
theorem additive_sandwich (a fu fe gu ge s : Rat) :
    (1+a*fu)*(1+a*ge+s*fe) - a*fe*(a*gu+s*fu)
      = ((1+a*fu)*(1+a*ge)-a*fe*(a*gu)) + s*fe := by
  grind

/-- The corresponding formula for one separated endpoint product. -/
theorem product_sandwich (f w u v t : Rat) :
    f*(1+t*w) - t*u*v = f + t*(f*w-u*v) := by
  grind

/-- Grouping two normalized pure-a powers by their shared residue does not
    change the boundary gap after an equal compensating shift. -/
theorem marker_shift (i j m k r : Nat) :
    i + j + m*(k+r) = (i+m*r)+j+m*k := by
  simp [Nat.mul_add]
  omega

/-- A high-gap reallocation between two positions with the same boundary
    coefficient cancels exactly, while different internal coefficients are
    detected by scalar completeness. -/
theorem tail_reallocation (p q d c1 c2 : Rat)
    (h : p*c1+q*c2=(p+d)*c1+(q-d)*c2) (hd : d ≠ 0) : c1=c2 := by
  grind

/-- Same-cycle derivative denominators can be grouped by equality of their
    normalized perturbation slopes.  This is the finite algebra used in
    the partial-fraction certificate. -/
theorem linear_forms (d e l k t : Rat) (h : l*e=k*d) : e*(d+t*l)=d*(e+t*k) := by
  grind

#print axioms additive_sandwich
#print axioms product_sandwich
#print axioms marker_shift
#print axioms tail_reallocation
#print axioms linear_forms
end BothAxisGap35
