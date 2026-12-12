import Std

namespace CompactNewtonian53

-- Algebraic part of the compact-ray construction. No analysis axioms.
def axisMap (a u : Rat) : Rat := (a*u-1)/(a-u)

theorem axisMap_clear (a u : Rat) (h : a-u ≠ 0) :
    axisMap a u * (a-u) = a*u-1 := by
  unfold axisMap
  exact Rat.div_mul_cancel h

theorem axisMap_affine (a u : Rat) (h : a-u ≠ 0) :
    axisMap a u = (a*a-1) * (a-u)⁻¹ - a := by
  have hi := Rat.mul_inv_cancel (a-u) h
  have hc := axisMap_clear a u h
  grind [axisMap, Rat.div_def]

theorem axisMap_square (a u : Rat) (h : a-u ≠ 0) :
    (1-axisMap a u*axisMap a u)*(a-u)*(a-u) = (a*a-1)*(1-u*u) := by
  have hc := axisMap_clear a u h
  grind

theorem axisMap_bounds (a u : Rat) (ha : 1 < a) (hu : -1 ≤ u ∧ u ≤ 1) :
    -1 ≤ axisMap a u ∧ axisMap a u ≤ 1 := by
  have hp : 0 < a-u := by grind
  have hn : a-u ≠ 0 := by grind
  have hc := axisMap_clear a u hn
  have hl := Rat.mul_nonneg (show 0 ≤ a-1 by grind) (show 0 ≤ u+1 by grind)
  have hr := Rat.mul_nonneg (show 0 ≤ a+1 by grind) (show 0 ≤ 1-u by grind)
  constructor
  · by_cases hb : -1 ≤ axisMap a u
    · exact hb
    · have hlt : axisMap a u < -1 := by grind
      have hm := Rat.mul_lt_mul_of_pos_right hlt hp
      grind
  · by_cases hb : axisMap a u ≤ 1
    · exact hb
    · have hlt : 1 < axisMap a u := by grind
      have hm := Rat.mul_lt_mul_of_pos_right hlt hp
      grind

theorem axisMap_endpoints (a : Rat) (ha : 1 < a) :
    axisMap a (-1) = -1 ∧ axisMap a 1 = 1 := by
  have h1 : a-(-1) ≠ 0 := by grind
  have h2 : a-1 ≠ 0 := by grind
  have hl := axisMap_clear a (-1) h1
  have hr := axisMap_clear a 1 h2
  have hi1 := Rat.mul_inv_cancel (a-(-1)) h1
  have hi2 := Rat.mul_inv_cancel (a-1) h2
  grind [axisMap, Rat.div_def]

-- Polynomial coefficients in increasing order and exact Horner evaluation.
def polyEval : List Rat → Rat → Rat
  | [], _ => 0
  | c::cs, x => c+x*polyEval cs x

def polyAdd : List Rat → List Rat → List Rat
  | [], bs => bs
  | as, [] => as
  | a::as, b::bs => (a+b)::polyAdd as bs

def polyScale (a : Rat) : List Rat → List Rat
  | [] => []
  | c::cs => (a*c)::polyScale a cs

def mulAffine (A B : Rat) (cs : List Rat) : List Rat :=
  polyAdd (polyScale B cs) (0::polyScale A cs)

theorem evalAdd (as bs : List Rat) (x : Rat) :
    polyEval (polyAdd as bs) x = polyEval as x + polyEval bs x := by
  induction as generalizing bs with
  | nil => simp [polyAdd, polyEval] <;> grind
  | cons a as ih =>
    cases bs with
    | nil => simp [polyAdd, polyEval] <;> grind
    | cons b bs =>
      simp only [polyAdd, polyEval, ih]
      grind

theorem evalScale (cs : List Rat) (a x : Rat) :
    polyEval (polyScale a cs) x = a*polyEval cs x := by
  induction cs with
  | nil => simp [polyScale, polyEval]
  | cons c cs ih => simp only [polyScale, polyEval, ih]; grind

theorem evalAffine (cs : List Rat) (A B x : Rat) :
    polyEval (mulAffine A B cs) x = (A*x+B)*polyEval cs x := by
  simp only [mulAffine, evalAdd, evalScale, polyEval]
  grind

theorem lenAdd (as bs : List Rat) :
    (polyAdd as bs).length ≤ max as.length bs.length := by
  induction as generalizing bs with
  | nil => simp [polyAdd]
  | cons a as ih =>
    cases bs with
    | nil => simp [polyAdd]
    | cons b bs =>
      simp only [polyAdd, List.length_cons]
      have h := ih bs
      omega

theorem lenScale (cs : List Rat) (a : Rat) :
    (polyScale a cs).length = cs.length := by
  induction cs with
  | nil => rfl
  | cons c cs ih => simp [polyScale, ih]

theorem lenAffine (cs : List Rat) (A B : Rat) :
    (mulAffine A B cs).length ≤ cs.length+1 := by
  unfold mulAffine
  have h := lenAdd (polyScale B cs) (0::polyScale A cs)
  simp only [lenScale, List.length_cons] at h
  omega

def chebT : Nat → Rat → Rat
  | 0, _ => 1
  | 1, x => x
  | m+2, x => 2*x*chebT (m+1) x - chebT m x

def chebCoeffs : Nat → Rat → Rat → List Rat
  | 0, _, _ => [1]
  | 1, A, B => [B,A]
  | m+2, A, B => polyAdd (polyScale 2 (mulAffine A B (chebCoeffs (m+1) A B)))
      (polyScale (-1) (chebCoeffs m A B))

theorem chebCoeffCorrect (m : Nat) (A B x : Rat) :
    polyEval (chebCoeffs m A B) x = chebT m (A*x+B) := by
  induction m using Nat.strongRecOn with
  | ind m ih =>
    match m with
    | 0 => simp [chebCoeffs, chebT, polyEval] <;> grind
    | 1 => simp [chebCoeffs, chebT, polyEval]; grind
    | k+2 =>
      simp only [chebCoeffs, chebT, evalAdd, evalScale, evalAffine]
      rw [ih (k+1) (by omega), ih k (by omega)]
      grind

theorem chebCoeffLength (m : Nat) (A B : Rat) :
    (chebCoeffs m A B).length ≤ m+1 := by
  induction m using Nat.strongRecOn with
  | ind m ih =>
    match m with
    | 0 => simp [chebCoeffs]
    | 1 => simp [chebCoeffs]
    | k+2 =>
      simp only [chebCoeffs]
      have h := lenAdd (polyScale 2 (mulAffine A B (chebCoeffs (k+1) A B)))
          (polyScale (-1) (chebCoeffs k A B))
      simp only [lenScale] at h
      have h1 := lenAffine (chebCoeffs (k+1) A B) A B
      have h2 := ih (k+1) (by omega)
      have h3 := ih k (by omega)
      omega

-- The exact universal m+1 dimensional rational-power span identity for
-- the new axis map. W is any common weight (analytic weight is external).
theorem weightedSpan (m : Nat) (a : Rat) :
    ∃ cs : List Rat, cs.length ≤ m+1 ∧ ∀ u W : Rat, a-u ≠ 0 →
      W * polyEval cs (a-u)⁻¹ = W * chebT m (axisMap a u) := by
  refine ⟨chebCoeffs m (a*a-1) (-a), chebCoeffLength m _ _, ?_⟩
  intro u W h
  rw [chebCoeffCorrect, axisMap_affine a u h]
  congr 2
  grind

#print axioms axisMap_clear
#print axioms axisMap_affine
#print axioms axisMap_square
#print axioms axisMap_bounds
#print axioms axisMap_endpoints
#print axioms evalAdd
#print axioms evalScale
#print axioms evalAffine
#print axioms lenAdd
#print axioms lenScale
#print axioms lenAffine
#print axioms chebCoeffCorrect
#print axioms chebCoeffLength
#print axioms weightedSpan
end CompactNewtonian53
