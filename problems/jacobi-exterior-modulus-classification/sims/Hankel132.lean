import Lean
namespace Hankel132

-- A_j = i^{-j} C_j^lambda(i), written exactly over Q.
def a1 (l : Rat) : Rat := 2*l
def a2 (l : Rat) : Rat := l*(2*l+3)
def a3 (l : Rat) : Rat := 2*l*(l+1)*(2*l+7)/3
def a4 (l : Rat) : Rat := l*(l+1)*(4*l*l+32*l+51)/6
def a5 (l : Rat) : Rat := l*(l+1)*(l+2)*(4*l*l+48*l+123)/15

def det3 (l : Rat) : Rat :=
  a1 l*(a3 l*a5 l-a4 l*a4 l) - a2 l*(a2 l*a5 l-a3 l*a4 l) + a3 l*(a2 l*a4 l-a3 l*a3 l)

theorem recurrence_moments (l : Rat) :
  2*a2 l=2*(1+l)*a1 l+2*l ∧
  3*a3 l=2*(2+l)*a2 l+(1+2*l)*a1 l ∧
  4*a4 l=2*(3+l)*a3 l+(2+2*l)*a2 l ∧
  5*a5 l=2*(4+l)*a4 l+(3+2*l)*a3 l := by
  unfold a1 a2 a3 a4 a5
  grind

theorem exact_det3 (l : Rat) :
  det3 l= -l*l*l*(l-1)*(l+1)*(16*l*l*l*l-8*l*l-719)/270 := by
  unfold det3 a1 a2 a3 a4 a5
  grind

theorem det3_negative (l : Rat) (hl : 0<l) (hu : l<1) : det3 l<0 := by
  have h0 := Rat.mul_pos hl hl
  have h1 := Rat.mul_le_mul_of_nonneg_right (show l≤1 by grind) (show 0≤l by grind)
  have h2 := Rat.mul_le_mul_of_nonneg_right (show l*l≤1 by grind) (show 0≤l*l by grind)
  have hp : 0 < 719+8*l*l-16*l*l*l*l := by grind
  have hf := Rat.mul_pos (Rat.mul_pos (Rat.mul_pos (Rat.mul_pos h0 hl) (show 0<1-l by grind)) (show 0<l+1 by grind)) hp
  rw [exact_det3]
  grind

theorem exact_det2 (l : Rat) : a1 l*a3 l-a2 l*a2 l = -l*l*(2*l-1)*(2*l+1)/3 := by
  unfold a1 a2 a3
  grind

theorem det2_negative (l : Rat) (hl : 1/2<l) : a1 l*a3 l-a2 l*a2 l<0 := by
  rw [exact_det2]
  have h0 := Rat.mul_pos (show 0<l by grind) (show 0<l by grind)
  have hp := Rat.mul_pos (Rat.mul_pos h0 (show 0<2*l-1 by grind)) (show 0<2*l+1 by grind)
  grind

theorem det3_positive (l : Rat) (hl : 1<l) (hq : 16*l*l*l*l-8*l*l-719<0) : 0<det3 l := by
  have h0 := Rat.mul_pos (show 0<l by grind) (show 0<l by grind)
  have hp := Rat.mul_pos (Rat.mul_pos (Rat.mul_pos (Rat.mul_pos h0 (show 0<l by grind)) (show 0<l-1 by grind)) (show 0<l+1 by grind)) (show 0<719+8*l*l-16*l*l*l*l by grind)
  rw [exact_det3]
  grind

-- Hook-content negative counts for a rectangle of width >= m-1.
-- At row j, exactly max(j-L-1,0) contents are negative.
def negCount (L : Nat) : Nat → Nat
  | 0 => 0
  | m+1 => negCount L m + (m-L)

theorem negCount_diff (L m : Nat) : negCount L (m+1)-negCount L m = m-L := by simp [negCount]

theorem negCount_zero (L m : Nat) (h : m≤L+1) : negCount L m=0 := by
  induction m with
  | zero => rfl
  | succ m ih =>
    have h1 := ih (by omega)
    simp [negCount,h1,show m-L=0 by omega]

-- The j-th LDL pivot has sign parity (j-1)+(j-L-1)_+.
def pivotParity (L j : Nat) : Nat := ((j-1)+(j-L-1))%2

theorem pivot_first (L j : Nat) (_hj : 1≤j) (h : j≤L+1) : pivotParity L j=(j-1)%2 := by
  unfold pivotParity; omega

theorem pivot_tail (L j : Nat) (h : L+1≤j) : pivotParity L j=L%2 := by
  unfold pivotParity; omega

-- Count opposite-sign pivots before the constant-sign tail.
def oppositeCount (L : Nat) : Nat → Nat
  | 0 => 0
  | j+1 => oppositeCount L j + (if pivotParity L (j+1) != L%2 then 1 else 0)

def alternatingCount (p : Nat) : Nat → Nat
  | 0 => 0
  | j+1 => alternatingCount p j + (if j%2 != p%2 then 1 else 0)

theorem alternating_formula (p n : Nat) : alternatingCount p n = if p%2=0 then n/2 else (n+1)/2 := by
  induction n with
  | zero => simp [alternatingCount]
  | succ n ih =>
    rw [alternatingCount,ih]
    have hp : p%2=0 ∨ p%2=1 := by omega
    have hn : n%2=0 ∨ n%2=1 := by omega
    rcases hp with hp|hp <;> rcases hn with hn|hn <;> rw [hp,hn] <;> simp <;> omega

theorem opposite_initial (L n : Nat) (h : n≤L+1) : oppositeCount L n=alternatingCount L n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [oppositeCount, alternatingCount, ih (by omega), pivot_first L (n+1) (by omega) h]
    simp

theorem opposite_stable (L n : Nat) (h : L+1≤n) : oppositeCount L n=(L+1)/2 := by
  induction n with
  | zero => omega
  | succ n ih =>
    by_cases h1 : n=L
    · subst n
      rw [opposite_initial L (L+1) (by omega), alternating_formula]
      split <;> omega
    · have h2 : L+1≤n := by omega
      rw [oppositeCount, ih h2, pivot_tail L (n+1) (by omega)]
      simp

-- For 3/2<lambda<2, the signs at 1 and infinity are opposite.
theorem sign_gap_1_3 (m : Nat) (hm : 3≤m) : negCount 1 m % 2 ≠ negCount 3 m % 2 := by
  induction m with
  | zero => omega
  | succ m ih =>
    by_cases h : m=2
    · subst m; decide
    · have h3 : 3≤m := by omega
      have hh := ih h3
      rw [negCount,negCount]
      omega

-- The leading/next-leading coefficient relation from Schur branching.
theorem next_coefficient (l w m D c : Rat) (he : (D+4*c)*(l+w-m)=l*D) :
    4*c*(l+w-m)=D*(m-w) := by grind

-- Endpoint factors in the contour argument are integrable.
theorem endpoint_exponent (L d : Nat) (l : Rat) (hl : l < (L : Rat)+1)
    (hd : L≤2*d) : -1 < 2*(d : Rat)-l := by
  have h : (L : Rat) ≤ ((2*d : Nat) : Rat) := by exact_mod_cast hd
  simp [Rat.natCast_mul] at h
  grind

#print axioms recurrence_moments
#print axioms exact_det3
#print axioms det3_negative
#print axioms exact_det2
#print axioms det2_negative
#print axioms det3_positive
#print axioms negCount_diff
#print axioms negCount_zero
#print axioms pivot_first
#print axioms pivot_tail
#print axioms alternating_formula
#print axioms opposite_initial
#print axioms opposite_stable
#print axioms sign_gap_1_3
#print axioms next_coefficient
#print axioms endpoint_exponent
end Hankel132
