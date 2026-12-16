import Std
set_option warningAsError true
namespace AdaptiveRank48

-- All quantities scaled to integers. e is the first excluded loss.
-- The basic completed-square identities (with y the size deviation).
theorem lowerIdentity (m B e y : Int) :
    4*e*(m+y) - 4*(B-y*y) = 4*e*m-4*B-e*e+(2*y+e)*(2*y+e) := by
  grind

theorem upperIdentity (m B e y : Int) :
    4*e*(m+y) - 4*(B-y*y) - 4*e*(2*y+e-1) =
      4*e*m-4*B-5*e*e+4*e+(2*y-e)*(2*y-e) := by
  grind

-- Twice the rank-centred variance gap after multiplication by 24.
theorem omittedBound (r m k : Int) (hr : 3 ≤ r) (hm : 0 ≤ m) (hk : 2 ≤ k)
    (heq : m+k=r) :
    2*k*(r*r+r*m+m*m-1)+6*r*(r+1) ≤ 9*k*r*r := by
  have h1 := Int.mul_nonneg (a := r-1-m) (b := 2*r-1+m) (by omega) (by omega)
  have h2 : r*r+r*m+m*m-1 ≤ 3*r*(r-1) := by grind
  have h3 := Int.mul_le_mul_of_nonneg_left h2 (show 0 ≤ 2*k by omega)
  have h4 := Int.mul_nonneg (a := 3*k-6) (b := r*(r+1)) (by omega) (Int.mul_nonneg (by omega) (by omega))
  have h5 := Int.mul_nonneg (a := k) (b := r) (by omega) (by omega)
  grind

-- e=floor(r/2). Uniform threshold high- and low-budget bounds.
theorem highCost (r e : Int) (hr : 3 ≤ r) (he : 2*e ≤ r ∧ r ≤ 2*e+1) :
    2*r*r+9*e*e ≤ 9*r*e := by
  have h := Int.mul_nonneg (a := 3*e-r) (b := 2*r-3*e) (by omega) (by omega)
  grind

theorem highCostStrict (r e : Int) (hr : 4 ≤ r) (he : 2*e ≤ r ∧ r ≤ 2*e+1) :
    2*r*r+9*e*e < 9*r*e := by
  have h := Int.mul_pos (a := 3*e-r) (b := 2*r-3*e) (by omega) (by omega)
  grind

theorem lowCost (r e : Int) (hr : 3 ≤ r) (he : 2*e ≤ r ∧ r ≤ 2*e+1) :
    3*r*r+18*e*e ≤ 15*r*e := by
  have h := Int.mul_nonneg (a := r-2*e) (b := 3*e-r) (by omega) (by omega)
  grind

theorem lowBadSmall (r k : Int) (hr : 3 ≤ r ∧ r ≤ 5) (hk : 2 ≤ k) :
    ¬ (9*k*r < 2*r*r+6*r+4) := by
  have h : r=3 ∨ r=4 ∨ r=5 := by omega
  rcases h with h|h|h <;> subst r <;> omega

theorem lowBadLarge (r k : Int) (hr : 6 ≤ r) (hk : 9*k*r < 2*r*r+6*r+4) :
    8*k < 3*r := by
  apply Classical.byContradiction
  intro h
  have h1 := Int.mul_nonneg (a := 8*k-3*r) (b := 9*r) (by omega) (by omega)
  have h2 := Int.mul_nonneg (a := r-6) (b := 11*(r-6)+84) (by omega) (by omega)
  grind

-- Quantile budget in exact scaled integer arithmetic.
-- B8=8B, y=a*r-n, and L=floor((k+2)/2). The proof handles any
-- r>0 and any energy B8 satisfying the two stated inequalities.
theorem quantileBudget (r n a D T e L B8 : Int)
    (hr : 0 < r) (he : 1 ≤ e) (hL : 1 ≤ L)
    (hgood : 8*(a*r-n)*(a*r-n)+8*r*r*D ≤ r*r*B8)
    (hmarkov : e*(a-T) ≤ D)
    (hcap : 8*e*n-B8*r-18*e*e*r > 8*e*r*(2*L-2)) :
    2*(e+L)-1 ≤ T ∧ (T-e-L+1)*r ≥ 2*(a*r-n)+(e-1)*r := by
  let y := a*r-n
  have hy : a*r=n+y := by grind
  have hgood' : 8*y*y+8*r*r*D ≤ r*r*B8 := by simpa [y] using hgood
  have hr8 : 0 < 8*r*r := Int.mul_pos (by omega) hr
  have hmark := Int.mul_le_mul_of_nonneg_left hmarkov (Int.le_of_lt hr8)
  have hplus : 0 ≤ (2*y+e*r)*(2*y+e*r) := by
    by_cases h : 0 ≤ 2*y+e*r
    · exact Int.mul_nonneg h h
    · have hp := Int.mul_nonneg (a := -(2*y+e*r)) (b := -(2*y+e*r)) (by omega) (by omega)
      grind
  have hminus : 0 ≤ (2*y-e*r)*(2*y-e*r) := by
    by_cases h : 0 ≤ 2*y-e*r
    · exact Int.mul_nonneg h h
    · have hp := Int.mul_nonneg (a := -(2*y-e*r)) (b := -(2*y-e*r)) (by omega) (by omega)
      grind
  have hcap' := Int.mul_lt_mul_of_pos_left hcap hr
  have hT : 8*e*r*r*(2*e+2*L-2) < 8*e*r*r*T := by grind
  have he8 : 0 < 8*e*r*r := Int.mul_pos (Int.mul_pos (by omega) hr) hr
  have hT' := (Int.mul_lt_mul_left he8).mp hT
  have hT2 : 8*e*r*(r*(2*e+2*L-2)) < 8*e*r*(r*T-2*y) := by grind
  have he8' : 0 < 8*e*r := Int.mul_pos (by omega) hr
  have hT2' := (Int.mul_lt_mul_left he8').mp hT2
  have hLr := Int.mul_nonneg (a := L) (b := r) (by omega) (by omega)
  constructor
  · omega
  · grind

-- All-good maximum representative shift: y is r times the deviation,
-- b is r times an upper bound on its energy radius, and n is r times mean.
theorem maxShift (r n a D s b : Int)
    (hr : 0 < r) (ha : 0 < a) (hs : 0 ≤ s)
    (hy : a*r-n ≤ b) (hcap : b+r*r ≤ n)
    (hgood : (a*r-n)*(a*r-n)+r*r*D ≤ b*b)
    (hmin : a*s ≤ D) :
    (2*(a*r-n)+r*s+r*r)*s ≤ r*D := by
  let y := a*r-n
  have hy' : y ≤ b := hy
  have hg : y*y+r*r*D ≤ b*b := by simpa [y] using hgood
  have hn : n+y=a*r := by grind
  have hpos : 0 < n+y := by rw [hn]; exact Int.mul_pos ha hr
  have hb : 0 ≤ b-y := by omega
  have hnb : 0 ≤ n-b := by
    have hrr := Int.mul_nonneg (a := r) (b := r) (by omega) (by omega)
    omega
  have h1 := Int.mul_nonneg hb hnb
  have hr2 : 0 ≤ r*r := Int.mul_nonneg (by omega) (by omega)
  have h2 := Int.mul_le_mul_of_nonneg_left hmin hr2
  have h3 : (n+y)*(r*s) ≤ (n+y)*(b-y) := by grind
  have h4 := Int.le_of_mul_le_mul_left h3 hpos
  have h5 : 2*y+r*s+r*r ≤ a*r := by omega
  have h6 := Int.mul_le_mul_of_nonneg_left h5 hs
  have h7 := Int.mul_le_mul_of_nonneg_left hmin (Int.le_of_lt hr)
  grind

-- The rational lower bound 9/32 on the difference of the asymptotic
-- constants beats the low-budget bad-class upper bound for r>=12.
theorem asymBad (r k : Int) (hr : 12 ≤ r) (hk : 9*k*r < 2*r*r+6*r+4) :
    32*k < 9*r := by
  apply Classical.byContradiction
  intro h
  have h1 := Int.mul_nonneg (a := 32*k-9*r) (b := 9*r) (by omega) (by omega)
  have h2 := Int.mul_nonneg (a := r-12) (b := 17*(r-12)+216) (by omega) (by omega)
  grind

theorem radicals : 2*(53:Int)^2 < 9*25^2 ∧
    8*(147:Int)^2 > 27*80^2 ∧ 32*(53:Int)-10*147 > 225 := by decide

#print axioms lowerIdentity
#print axioms upperIdentity
#print axioms omittedBound
#print axioms highCost
#print axioms highCostStrict
#print axioms lowCost
#print axioms lowBadSmall
#print axioms lowBadLarge
#print axioms quantileBudget
#print axioms maxShift
#print axioms asymBad
#print axioms radicals
end AdaptiveRank48
