import Std

namespace BridgelessSparse112
variable {A : Type} [Lean.Grind.CommRing A]

-- Determinant fiber with two disjoint matching monomials.
theorem two_monomial_fiber (l a b : A) :
    b*(l*a-(l-1)*b) + (a-b)*(l-1)*b + b*b*(l-2) =
      a*b*(2*l-1)-l*b*b := by grind

-- A normalized path count, with L*r=L-1.
theorem path_interpolation (l r s x y z : A) (h : l*r=l-1) :
    (l*x+(l-1)*y+(2*l-1-l*(s*r))*z) -
      (l*x+(l-1)*y+(2*l-1-l*s)*z) = s*z := by
  calc
    _ = s*(l-l*r)*z := by grind
    _ = s*z := by rw [h]; grind

-- Consecutive cycle factors recover the first nonzero stratum.
theorem cycle_extraction (l t u x y : A) :
    (l*(2*t-u)*x+(l-1)*t*y)-t*(l*x+(l-1)*y) =
      l*(t-u)*x := by grind

theorem cycle_consecutive (l t u x : A) :
    l*(l*t-(l-1)*u)*x - l*(l*(t-u)*x) = l*u*x := by grind

-- Bridge obstruction if every vertex in one side has degree three.
theorem cycle_correction (l : A) (k : Nat) :
    l^(k+3)*(l-1)^(k+1) + l^3*(l-1)^(k+1)*(l^k-(l-1)^k) =
      2*l^(k+3)*(l-1)^(k+1)-l^3*(l-1)^(2*k+1) := by
  have hp : (l-1)^(k+1) * (l-1)^k = (l-1)^(2*k+1) := by
    rw [← pow_add]
    congr 1
    omega
  rw [hp]
  ring

theorem cycle_unit_difference (l : A) (m : Nat) :
    (2*l^(m+1)-(l-1)^(m+1)) - l*(2*l^m-(l-1)^m) = (l-1)^m := by
  rw [pow_succ, pow_succ]
  ring

theorem no_full_side (r c : Int) (s : Int) (h : s=1 ∨ s= -1) :
    3*(r-c) ≠ s := by omega

theorem opposite_spare (r1 c1 r2 c2 : Nat)
    (h1 : r1+c1>0) (h2 : r2+c2>0) (hbal : r1+r2=c1+c2) :
    (r1>0 ∧ c2>0) ∨ (c1>0 ∧ r2>0) := by omega

#print axioms two_monomial_fiber
#print axioms path_interpolation
#print axioms cycle_extraction
#print axioms cycle_consecutive
#print axioms no_full_side
#print axioms opposite_spare
end BridgelessSparse112
