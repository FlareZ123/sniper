import Std
namespace FactorTwo136

/-- Integer allowance-protected choice of the minimum rank-one payment. -/
def chooseX (v w c e b : Int) : Int :=
  max 0 (max (c - (v + w / 2) / 2) ((2*c - v - e - b + 2) / 3))

def chooseZ (w c e b x : Int) : Int :=
  min (2*(c-x)) (min (w/2) (e+x+b))

/-- Once x fits available rank one, the prescribed integer allocation is legal. -/
theorem protected_allocation (a v w c e b : Int)
    (ha : 0 ≤ a) (hv : 0 ≤ v) (hw : 0 ≤ w) (hc : 0 ≤ c)
    (_hb : 0 ≤ b) (he : -b ≤ e)
    (hx : chooseX v w c e b ≤ min c a) :
    let x := chooseX v w c e b
    let z := chooseZ w c e b x
    let y := 2*(c-x)-z
    0 ≤ x ∧ x ≤ a ∧ 0 ≤ y ∧ y ≤ v ∧ 0 ≤ 2*z ∧ 2*z ≤ w ∧
      2*x+y+z=2*c ∧ -b ≤ e+x-z := by
  dsimp [chooseX, chooseZ] at *
  omega

/-- Credit identity for one-, two-, and three-b leaves. -/
theorem credit_identity (x y z c e : Int) (h : 2*x+y+z=2*c) :
    e + 2*c - (x+y+2*z) = e+x-z := by omega

/-- The canonical head pays the one-credit allowance. -/
theorem head_pays (m b s l : Int) (hm : b ≤ m) (h : -b ≤ 2*s-l) :
    m+l ≤ 2*(m+s) := by omega

/-- Six clean first-b rows supply twice the cumulative source bound. -/
theorem six_rows (k n T : Int) (hn : 12*k+42 ≤ n) (hT : 4*T ≤ 11*n) :
    2*T ≤ 6*n-6*k-21 := by omega

/-- Offset rank-one quota never exceeds available clean rows. -/
theorem rank_one_quota (k n q : Int) (hq : q ≤ n) (hn : k+6 ≤ n) :
    max 0 (q-k-6) ≤ n-k-6 := by omega

/-- All terminal depths at most thirteen give the same additive bound. -/
theorem additive_constant (k : Int) (hk : k ≤ 13) :
    (12*k+42)+k+7 ≤ 218 := by omega

#print axioms protected_allocation
#print axioms credit_identity
#print axioms head_pays
#print axioms six_rows
#print axioms rank_one_quota
#print axioms additive_constant
end FactorTwo136
