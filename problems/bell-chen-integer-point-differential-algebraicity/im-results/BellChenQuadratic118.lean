import Std

namespace BellChenQuadratic118

def sumSquares (xs : List Int) : Int := (xs.map (fun x => x*x)).sum

/-- The non-dominant part of a polynomial coefficient with all indices at most B. -/
theorem cappedSquares (xs : List Int) (B : Int)
    (h : ∀ x ∈ xs, 0 ≤ x ∧ x ≤ B) :
    sumSquares xs ≤ B*xs.sum := by
  induction xs with
  | nil => simp [sumSquares]
  | cons a xs ih =>
    have ha := h a (by simp)
    have hb : ∀ x ∈ xs, 0 ≤ x ∧ x ≤ B := by
      intro x hx
      exact h x (by simp [hx])
    have ht := ih hb
    have hp := Int.mul_nonneg ha.1 (show 0 ≤ B-a by omega)
    simp [sumSquares] at ht ⊢
    grind

theorem sumNonneg (xs : List Int) (h : ∀ x ∈ xs, 0 ≤ x) : 0 ≤ xs.sum := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := h a (by simp)
    have hb : ∀ x ∈ xs, 0 ≤ x := by
      intro x hx
      exact h x (by simp [hx])
    simp
    exact Int.add_nonneg ha (ih hb)

/-- With nonnegative indices, sum of squares is bounded by the square of the sum. -/
theorem squaresSum (xs : List Int) (h : ∀ x ∈ xs, 0 ≤ x) :
    sumSquares xs ≤ xs.sum * xs.sum := by
  induction xs with
  | nil => simp [sumSquares]
  | cons a xs ih =>
    have ha := h a (by simp)
    have hb : ∀ x ∈ xs, 0 ≤ x := by
      intro x hx
      exact h x (by simp [hx])
    have ht := ih hb
    have hs := sumNonneg xs hb
    have hp := Int.mul_nonneg ha hs
    simp [sumSquares] at ht ⊢
    grind

/-- Above N/2, there is only one possible dominant index. -/
theorem uniqueLarge (N n m rest : Int) (hn : N < 2*n) (hm : N < 2*m)
    (hr : 0 ≤ rest) (hs : n+m+rest ≤ N) : False := by omega

/-- The maximal quadratic degree among smaller dominant indices occurs at U. -/
theorem dominantMonotone (N n U : Int) (hn : N ≤ 2*n) (hU : n ≤ U) :
    n*n+(N-n)*(N-n) ≤ U*U+(N-U)*(N-U) := by
  have hp := Int.mul_nonneg (show 0 ≤ U-n by omega) (show 0 ≤ U+n-N by omega)
  grind

/-- The isolated leading coefficient eventually beats every smaller large index. -/
theorem dominantGap (N m D d : Int)
    (h : (m+1)*(m+1)+D-d+1 < 2*(N-m)) :
    (N-m-1)*(N-m-1)+(m+1)*(m+1)+D < (N-m)*(N-m)+d := by
  grind

/-- The isolated leading coefficient beats the all-small part for large N. -/
theorem smallGap (N m D d : Int) (hn : 0 ≤ N) (_hm : 0 ≤ m)
    (h : 4*m ≤ N) (hD : 16*(D-d) < N*N) :
    N*N+2*D < 2*((N-m)*(N-m)+d) := by
  have hp := Int.mul_nonneg (show 0 ≤ N-4*m by omega) (show 0 ≤ N+2*(N-m) by omega)
  have hq := Int.mul_nonneg (show 0 ≤ N-4*m by omega) (show 0 ≤ 7*N-4*m by omega)
  grind

/-- Parameter difference and squared difference cannot both stay bounded at infinity. -/
theorem boundedShiftUnique (n m B : Int) (_hB : 0 ≤ B) (hn : 2*B+1 < n)
    (hd1 : -B ≤ n-m) (hd2 : n-m ≤ B)
    (hs1 : -B ≤ n*n-m*m) (hs2 : n*n-m*m ≤ B) : n=m := by
  by_cases hne : n = m
  · exact hne
  · exfalso
    have hpos : B < n+m := by omega
    by_cases h : n < m
    · have hp := Int.mul_nonneg (show 0 ≤ m-n-1 by omega) (show 0 ≤ n+m by omega)
      grind
    · have hp := Int.mul_nonneg (show 0 ≤ n-m-1 by omega) (show 0 ≤ n+m by omega)
      grind

/-- Direct Euler heat eigenvalues for a general quadratic monomial parameter. -/
theorem quadraticEuler (a b c n : Int) :
    a*n*n+b*n+c = a*(n*n)+b*n+c := by grind

/-- Reconstructed elliptic constants satisfy the cubic first integral. -/
theorem recoverG2G3 (H C Hp Hpp : Int) :
    let P := C-H
    let g2 := 12*P*P+2*Hpp
    let g3 := 4*P*P*P-g2*P-Hp*Hp
    Hp*Hp = 4*P*P*P-g2*P-g3 := by
  dsimp
  grind

#print axioms cappedSquares
#print axioms sumNonneg
#print axioms squaresSum
#print axioms uniqueLarge
#print axioms dominantMonotone
#print axioms dominantGap
#print axioms smallGap
#print axioms boundedShiftUnique
#print axioms quadraticEuler
#print axioms recoverG2G3
end BellChenQuadratic118
