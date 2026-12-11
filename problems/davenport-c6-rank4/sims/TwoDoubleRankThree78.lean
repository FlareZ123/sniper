import Lean
open Lean.Grind

/-! Field-uniform scalar implications for the two-double rank-three theorem.
The companion manuscript proves the trilinear, rank, and quotient bridges. -/
namespace TwoDoubleRankThree78
variable {K : Type} [Field K]

theorem equal_diagonals (p q D : K)
    (hp : (1-p)*D=p) (hq : (1-q)*D=q) : p=q := by
  have hn : D+1 ≠ 0 := by grind
  have h : (D+1)*(p-q)=0 := by grind
  grind

theorem same_mean (b : K) (h : (2-b)*b=1) : b=1 := by
  have hs : (b-1)*(b-1)=0 := by grind
  grind

-- A nonzero difference contraction in the common antisymmetric axis case
-- forces the scale between the two difference vectors to be a sign.
theorem difference_sign (l p q r s : K)
    (hl : l ≠ 0) (hn : p ≠ 0 ∨ q ≠ 0 ∨ r ≠ 0 ∨ s ≠ 0)
    (h1 : p = -r*l) (h2 : -q = s*l)
    (h3 : q*l = -s) (h4 : -p*l = r) : l*l=1 := by
  have hp : p*(l*l-1)=0 := by grind
  have hq : q*(l*l-1)=0 := by grind
  grind

theorem difference_sign_diag (l p q r s : K)
    (hl : l ≠ 0) (hn : p ≠ 0 ∨ q ≠ 0 ∨ r ≠ 0 ∨ s ≠ 0)
    (h1 : p = r*l) (h2 : -q = -s*l)
    (h3 : p*l = r) (h4 : -q*l = -s) : l*l=1 := by
  have hp : p*(l*l-1)=0 := by grind
  have hq : q*(l*l-1)=0 := by grind
  grind

theorem mm_first (D u v : K) (h2 : (2:K) ≠ 0)
    (h0 : u+v=0) (h1 : D*u-v=0) (h3 : -u-D*v=0) :
    u=0 ∧ v=0 := by
  have hs : (2:K)*u=0 := by grind
  grind

theorem mm_second (D u v : K) (h2 : (2:K) ≠ 0)
    (h0 : v-u=0) (h1 : D*u+v=0) (h3 : u-D*v=0) :
    u=0 ∧ v=0 := by
  have hs : (2:K)*u=0 := by grind
  grind

theorem dd_first (A u v : K) (h2 : (2:K) ≠ 0)
    (h0 : u+v=0) (h1 : (A+1)*u+v=0) (h3 : u+(3-A)*v=0) :
    u=0 ∧ v=0 := by
  have hs : (2:K)*u=0 := by grind
  grind

theorem dd_second (A u v : K) (h2 : (2:K) ≠ 0)
    (h0 : u-v=0) (h1 : (A-1)*u+v=0) (h3 : u+(1-A)*v=0) :
    u=0 ∧ v=0 := by
  have hs : (2:K)*u=0 := by grind
  grind

#print axioms equal_diagonals
#print axioms same_mean
#print axioms difference_sign
#print axioms difference_sign_diag
#print axioms mm_first
#print axioms mm_second
#print axioms dd_first
#print axioms dd_second
end TwoDoubleRankThree78
