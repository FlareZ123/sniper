import Std

/-! Arithmetic and finite-combinatorial kernel certificate for the unrestricted
mixed degree--Kirchhoff cubic upper bound. The graph/electrical/limit arguments
are supplied in the accompanying manuscript, not asserted as Lean theorems. -/
namespace MixedCubic25

private theorem sqNonneg (x : Rat) : 0 ≤ x*x := by
  by_cases h : 0 ≤ x
  · exact Rat.mul_nonneg h h
  · have hn : 0 ≤ -x := by grind
    have hs := Rat.mul_nonneg hn hn
    grind

/-- Edge expansion underlying the near-clique stability argument. -/
theorem edgeIdentity (x y : Rat) :
    1 = (1-x)*(1-y)+x+y-x*y := by grind

/-- Exact rooted inverse-degree quadratic and stability slack. -/
theorem rootCompletion (n A L D T : Rat)
    (h : T = L*(n-A-1/4) - 3*L*L/4 - D) :
    (n-A)*(n-A)/3-T = 3*(L-2*(n-A)/3)*(L-2*(n-A)/3)/4+L/4+D := by
  grind

/-- Quartic core-path term has this exact square deficit. -/
theorem quarticCompletion (n a L : Rat) :
    n*n*n*n/48 - a*a*(L*(n-a)-3*L*L/4) =
      (a-n/2)*(a-n/2)*(n*n/2-(a-n/2)*(a-n/2))/3 +
      3*a*a*(L-2*(n-a)/3)*(L-2*(n-a)/3)/4 := by
  grind

/-- The nonnegative factor appearing in the quartic square deficit. -/
theorem centeredSquareBound (n a : Rat) (ha : 0 ≤ a) (han : a ≤ n) :
    (a-n/2)*(a-n/2) ≤ n*n/4 := by
  have h := Rat.mul_nonneg ha (show 0 ≤ n-a by grind)
  grind

/-- Global quartic term bound, no extremal structural guess. -/
theorem quarticBound (n a L : Rat) (ha : 0 ≤ a) (han : a ≤ n) :
    a*a*(L*(n-a)-3*L*L/4) ≤ n*n*n*n/48 := by
  have hn := sqNonneg n
  have hz := sqNonneg (a-n/2)
  have hza := centeredSquareBound n a ha han
  have hb : 0 ≤ n*n/2-(a-n/2)*(a-n/2) := by grind
  have hp := Rat.mul_nonneg hz hb
  have hq := Rat.mul_nonneg (sqNonneg a) (sqNonneg (L-2*(n-a)/3))
  have h := quarticCompletion n a L
  grind

/-- Stability at the optimal half-core proportion, before path deficit. -/
theorem centeredStability (n a : Rat) (ha : 0 ≤ a) (han : a ≤ n) :
    n*n*(a-n/2)*(a-n/2)/12 ≤ n*n*n*n/48-a*a*(n-a)*(n-a)/3 := by
  have hza := centeredSquareBound n a ha han
  have hx : 0 ≤ n*n/4-(a-n/2)*(a-n/2) := by grind
  have hy := Rat.mul_nonneg (sqNonneg (a-n/2)) hx
  grind

/-- Internal high-degree vertices consume at least j/6 of the root slack. -/
theorem branchingSlack (j inv : Rat) (hj : 0 ≤ j) (hi : inv ≤ 1/3) :
    j/6 ≤ j/2-j*inv := by
  have h := Rat.mul_le_mul_of_nonneg_left hi hj
  grind

/-- A high-layer linear-degree hub consumes almost half the eccentricity. -/
theorem hubSlack (L K j inv eps : Rat)
    (_hL : 0 ≤ L) (hj : 0 ≤ j) (hjL : j ≤ L) (hjK : L-K ≤ j)
    (hi : inv ≤ eps) (he : 0 ≤ eps) :
    L/2-K/2-L*eps ≤ j/2-j*inv := by
  have h1 := Rat.mul_le_mul_of_nonneg_left hi hj
  have h2 := Rat.mul_le_mul_of_nonneg_right hjL he
  grind

/-- An off-path nonleaf or nonleaf terminal already costs half the radius. -/
theorem offPathSlack (L j inv : Rat) (hj : 0 ≤ j) (hjL : j ≤ L)
    (hi : inv ≤ 1/2) : L/2 ≤ L-j*inv := by
  have h1 := Rat.mul_le_mul_of_nonneg_left hi hj
  have h2 := Rat.mul_le_mul_of_nonneg_right hjL (show 0 ≤ (1/2 : Rat) by grind)
  grind

/-- Exact difference between the ideal rooted path budget and its refined
one-hub budget. -/
theorem oneHubBudget (m L : Rat) :
    (L*(m-L)+L*(L-1)/4+L)-L/2 = L*m-3*L*L/4+L/4 := by grind

/-- Pigeonhole bound for the degrees of finitely many candidate leaf hubs. -/
theorem listSumBound (xs : List Nat) (M : Nat)
    (h : ∀ x ∈ xs, x ≤ M) : xs.sum ≤ xs.length*M := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    simp only [List.sum_cons, List.length_cons, Nat.add_mul, Nat.one_mul]
    omega

theorem hubPigeonhole (xs : List Nat) (M : Nat) (h : xs.length*M < xs.sum) :
    ∃ x ∈ xs, M < x := by
  by_cases hn : ∃ x ∈ xs, M < x
  · exact hn
  · have hb : ∀ x ∈ xs, x ≤ M := by
      intro x hx
      by_cases hnx : M < x
      · exact False.elim (hn ⟨x,hx,hnx⟩)
      · omega
    have := listSumBound xs M hb
    omega

/-- Every neighbor's layer is one of three consecutive positions. -/
theorem neighborLayer (j p : Nat) (h1 : j ≤ p+1) (h2 : p ≤ j+1) :
    j=p ∨ j=p+1 ∨ p=j+1 := by omega

/-- Sum of integers 0,...,n-1 and ordered path-pair distances. -/
def triangular : Nat → Rat
  | 0 => 0
  | n+1 => triangular n + (n : Rat)

def pathDistance : Nat → Rat
  | 0 => 0
  | n+1 => pathDistance n + 2*triangular (n+1)

theorem triangularFormula (n : Nat) :
    2*triangular n = (n : Rat)*((n : Rat)-1) := by
  induction n with
  | zero => simp [triangular]
  | succ n ih =>
    simp only [triangular]
    have hc : ((n+1 : Nat) : Rat) = (n : Rat)+1 := by grind
    rw [hc]
    grind

theorem pathDistanceFormula (n : Nat) :
    3*pathDistance n = (n : Rat)*(n : Rat)*(n : Rat)-(n : Rat) := by
  induction n with
  | zero => simp [pathDistance]; grind
  | succ n ih =>
    simp only [pathDistance]
    have ht := triangularFormula (n+1)
    have hc : ((n+1 : Nat) : Rat) = (n : Rat)+1 := by grind
    rw [hc] at ht ⊢
    grind

/-- Ideal path and terminal atoms: the two cross-direction weights are 2c and c. -/
theorem outsideIdeal (L c : Nat) :
    pathDistance L + 2*(c : Rat)*triangular L + (c : Rat)*triangular L =
      ((L : Rat)*(L : Rat)*(L : Rat)-(L : Rat))/3+
      3*(c : Rat)*(L : Rat)*((L : Rat)-1)/2 := by
  have h1 := triangularFormula L
  have h2 := pathDistanceFormula L
  grind

/-- The normalized optimum cubic coefficients, by exact arithmetic. -/
theorem coreCubic :
    -(1/2 : Rat)*((1/3)*(1/2)-3*(1/3)*(1/3)/4)+(1/2)*(1/2)*(1/3)/4 = -1/48 := by grind

theorem outsideCubic :
    (1/3 : Rat)*(1/3)*(1/3)/3+3*(1/6)*(1/3)*(1/3)/2 = 13/324 := by grind

theorem fullCubic : -(1/48 : Rat)+13/324 = 25/1296 := by grind

/-- The order-n^2 shift-dependent part of the broom expansion. -/
def quarticBroom (a b c : Rat) : Rat := a*a*(b*b/4+b*c)
def cubicBroom (a b c : Rat) : Rat :=
    -a*a*b/4-a*b*b/4+a*a*c-a*b*c+b*b*b/3+3*c*b*b/2

def roundingQ (x y : Rat) : Rat :=
    -(36*x*x+36*x*y+36*x+27*y*y+29*y-166)/144

/-- The quartic plus cubic shift expansion, with its exact lower-degree terms. -/
theorem broomShiftExpansion (n x y : Rat) :
    quarticBroom (n/2+x) (n/3+y) (n/6-x-y) +
      cubicBroom (n/2+x) (n/3+y) (n/6-x-y) =
    n*n*n*n/48+25*n*n*n/1296+
      n*n*(roundingQ x y-83/72) +
      n*(-8*x*x*x-24*x*x*y-14*x*x-18*x*y*y-42*x*y-y*y)/24 +
      (-x*x*x*y-3*x*x*y*y/4-x*x*x-x*x*y/4-3*x*y*y/4-7*y*y*y/6) := by
  unfold quarticBroom cubicBroom roundingQ
  grind

/-- Completing the square converts exact integer rounding to a rank-two
lattice nearest-point problem. -/
theorem roundingDifference (x y u v : Rat) (hu : u=72*x+25) (hv : v=72*y+22) :
    roundingQ x y = roundingQ (-25/72) (-11/36) - ((2*u+v)*(2*u+v)+2*v*v)/(16*72*72) := by
  unfold roundingQ
  grind

/-- Residue-dependent candidate shifts A=a-3k and B=b-2k, n=6k+r. -/
def bestA (r : Int) : Int := if r<2 then 0 else if r<4 then 1 else 2
def bestB (r : Int) : Int := if r=0 then -1 else if r<3 then 0 else 1

def roundScore (r A B : Int) : Int :=
  let U := 72*A-36*r+25
  let V := 72*B-24*r+22
  (2*U+V)*(2*U+V)+2*V*V

private theorem intSqNonneg (x : Int) : 0 ≤ x*x := by
  by_cases h : 0 ≤ x
  · exact Int.mul_nonneg h h
  · have hn : 0 ≤ -x := by omega
    have hs := Int.mul_nonneg hn hn
    have he : (-x)*(-x)=x*x := by grind
    rw [he] at hs
    exact hs

/-- Any score at most the worst proposed score is in the small finite box. -/
theorem roundingBox (r A B : Int) (hr : 0 ≤ r) (hr6 : r<6)
    (h : roundScore r A B ≤ 5000) : -1 ≤ A ∧ A ≤ 2 ∧ -1 ≤ B ∧ B ≤ 2 := by
  let U := 72*A-36*r+25
  let V := 72*B-24*r+22
  let W := 2*U+V
  have hs : W*W+2*V*V ≤ 5000 := h
  have hs2 : W*W+2*(V*V) ≤ 5000 := by simpa [Int.mul_assoc] using hs
  have hw := intSqNonneg W
  have hv := intSqNonneg V
  have hv1 : V ≤ 50 := by
    by_cases hV : V ≤ 50
    · exact hV
    · have h51 : 51 ≤ V := by omega
      have hm := Int.mul_le_mul_of_nonneg_right h51 (show 0 ≤ V by omega)
      have hm2 := Int.mul_le_mul_of_nonneg_left h51 (show 0 ≤ (51 : Int) by omega)
      omega
  have hv2 : -50 ≤ V := by
    by_cases hV : -50 ≤ V
    · exact hV
    · have h51 : 51 ≤ -V := by omega
      have hm := Int.mul_le_mul_of_nonneg_right h51 (show 0 ≤ -V by omega)
      have hm2 := Int.mul_le_mul_of_nonneg_left h51 (show 0 ≤ (51 : Int) by omega)
      have hn : (-V)*(-V)=V*V := by grind
      rw [hn] at hm
      omega
  have hw1 : W ≤ 70 := by
    by_cases hW : W ≤ 70
    · exact hW
    · have h71 : 71 ≤ W := by omega
      have hm := Int.mul_le_mul_of_nonneg_right h71 (show 0 ≤ W by omega)
      have hm2 := Int.mul_le_mul_of_nonneg_left h71 (show 0 ≤ (71 : Int) by omega)
      omega
  have hw2 : -70 ≤ W := by
    by_cases hW : -70 ≤ W
    · exact hW
    · have h71 : 71 ≤ -W := by omega
      have hm := Int.mul_le_mul_of_nonneg_right h71 (show 0 ≤ -W by omega)
      have hm2 := Int.mul_le_mul_of_nonneg_left h71 (show 0 ≤ (71 : Int) by omega)
      have hn : (-W)*(-W)=W*W := by grind
      rw [hn] at hm
      omega
  dsimp [W,U,V] at hv1 hv2 hw1 hw2
  omega

/-- Exact, exhaustive lattice certificate for all six residues. This uses
arbitrary integers A,B and the proved finite-box reduction, not a bounded
search assumption. -/
theorem uniqueRounding (r A B : Int) (hr : 0 ≤ r) (hr6 : r<6)
    (h : roundScore r A B ≤ roundScore r (bestA r) (bestB r)) :
    A=bestA r ∧ B=bestB r := by
  have hrCases : r=0 ∨ r=1 ∨ r=2 ∨ r=3 ∨ r=4 ∨ r=5 := by omega
  have hbest : roundScore r (bestA r) (bestB r) ≤ 5000 := by
    rcases hrCases with h0|h1|h2|h3|h4|h5 <;> subst r <;> decide
  have hb := roundingBox r A B hr hr6 (by omega)
  have haCases : A= -1 ∨ A=0 ∨ A=1 ∨ A=2 := by omega
  have hbCases : B= -1 ∨ B=0 ∨ B=1 ∨ B=2 := by omega
  rcases hrCases with h0|h1|h2|h3|h4|h5 <;> subst r <;>
    rcases haCases with ha0|ha1|ha2|ha3 <;> subst A <;>
    rcases hbCases with hb0|hb1|hb2|hb3 <;> subst B <;>
    simp [roundScore,bestA,bestB] at h ⊢ <;> omega

#print axioms edgeIdentity
#print axioms rootCompletion
#print axioms quarticCompletion
#print axioms centeredSquareBound
#print axioms quarticBound
#print axioms centeredStability
#print axioms branchingSlack
#print axioms hubSlack
#print axioms offPathSlack
#print axioms oneHubBudget
#print axioms listSumBound
#print axioms hubPigeonhole
#print axioms neighborLayer
#print axioms triangularFormula
#print axioms pathDistanceFormula
#print axioms outsideIdeal
#print axioms coreCubic
#print axioms outsideCubic
#print axioms fullCubic
#print axioms broomShiftExpansion
#print axioms roundingDifference
#print axioms roundingBox
#print axioms uniqueRounding
end MixedCubic25
