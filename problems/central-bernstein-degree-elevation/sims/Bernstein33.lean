import Std

namespace Bernstein33

-- The two products in the central-binomial ratio for even extension.
def num (s : Int) : Nat → Int
  | 0 => 1
  | k+1 => num s k * (s + 2*(k : Int) + 2)
def den (s : Int) : Nat → Int
  | 0 => 1
  | k+1 => den s k * (s + 2*(k : Int) + 1)

def sq (x : Int) : Int := x*x

theorem sq_nonneg (x : Int) : 0 ≤ sq x := by
  unfold sq
  by_cases h : 0 ≤ x
  · exact Int.mul_nonneg h h
  · exact Int.le_of_lt (Int.mul_pos_of_neg_of_neg (by omega) (by omega))

theorem sq_pos (x : Int) (h : x ≠ 0) : 0 < sq x := by
  unfold sq
  by_cases h' : 0 < x
  · exact Int.mul_pos h' h'
  · exact Int.mul_pos_of_neg_of_neg (by omega) (by omega)

theorem num_pos (s : Int) (k : Nat) (hs : 0 ≤ s) : 0 < num s k := by
  induction k with
  | zero => simp [num]
  | succ k ih =>
    rw [num]
    exact Int.mul_pos ih (by omega)

theorem den_pos (s : Int) (k : Nat) (hs : 0 ≤ s) : 0 < den s k := by
  induction k with
  | zero => simp [den]
  | succ k ih =>
    rw [den]
    exact Int.mul_pos ih (by omega)

-- Exact difference for a shift a=A/B, with denominators cleared.
theorem shift_identity (A B x : Int) :
    (A+B*(x-2))*sq x - (A+B*x)*sq (x-1) = (2*A-B)*x-A := by
  unfold sq
  grind

theorem combine_le (L M R P Q x y : Int)
    (h₁ : L*sq P ≤ M*sq Q) (h₂ : M*sq x ≤ R*sq y) :
    L*sq (P*x) ≤ R*sq (Q*y) := by
  have h₃ := Int.mul_le_mul_of_nonneg_right h₁ (sq_nonneg x)
  have h₄ := Int.mul_le_mul_of_nonneg_right h₂ (sq_nonneg Q)
  have h₅ : M*sq Q*sq x = M*sq x*sq Q := by unfold sq; grind
  have h₆ : L*sq P*sq x = L*sq (P*x) := by unfold sq; grind
  have h₇ : R*sq y*sq Q = R*sq (Q*y) := by unfold sq; grind
  omega

theorem combine_lt (L M R P Q x y : Int)
    (h₁ : L*sq P ≤ M*sq Q) (h₂ : M*sq x < R*sq y) (hq : Q ≠ 0) :
    L*sq (P*x) < R*sq (Q*y) := by
  have h₃ := Int.mul_le_mul_of_nonneg_right h₁ (sq_nonneg x)
  have h₄ := Int.mul_lt_mul_of_pos_right h₂ (sq_pos Q hq)
  have h₅ : M*sq Q*sq x = M*sq x*sq Q := by unfold sq; grind
  have h₆ : L*sq P*sq x = L*sq (P*x) := by unfold sq; grind
  have h₇ : R*sq y*sq Q = R*sq (Q*y) := by unfold sq; grind
  omega

-- A generic telescoping comparison; no division and no real approximation.
theorem ratio_le (s A B : Int) (k : Nat)
    (h : ∀ j : Nat, j < k → (2*A-B)*(s+2*(j : Int)+2) ≤ A) :
    (A+B*s)*sq (num s k) ≤ (A+B*(s+2*(k : Int)))*sq (den s k) := by
  induction k with
  | zero => simp [num,den,sq]
  | succ k ih =>
    have hp := ih (fun j hj => h j (by omega))
    have hn := h k (by omega)
    let x := s+2*(k : Int)+2
    have hi := shift_identity A B x
    have hx : x-2 = s+2*(k : Int) := by dsimp [x]; omega
    have hy : x-1 = s+2*(k : Int)+1 := by dsimp [x]; omega
    have hh : (A+B*(s+2*(k : Int)))*sq x ≤ (A+B*x)*sq (x-1) := by
      rw [hx] at hi
      change (2*A-B)*x ≤ A at hn
      omega
    have hc := combine_le (A+B*s) (A+B*(s+2*(k : Int))) (A+B*x) (num s k) (den s k) x (x-1) hp hh
    rw [hy] at hc
    simp only [num, den]
    have hz : s + 2*((k+1 : Nat) : Int) = x := by dsimp [x]; omega
    rw [hz]
    exact hc

theorem ratio_ge (s A B : Int) (k : Nat)
    (h : ∀ j : Nat, j < k → A ≤ (2*A-B)*(s+2*(j : Int)+2)) :
    (A+B*(s+2*(k : Int)))*sq (den s k) ≤ (A+B*s)*sq (num s k) := by
  induction k with
  | zero => simp [num,den,sq]
  | succ k ih =>
    have hp := ih (fun j hj => h j (by omega))
    have hn := h k (by omega)
    let x := s+2*(k : Int)+2
    have hi := shift_identity A B x
    have hx : x-2 = s+2*(k : Int) := by dsimp [x]; omega
    have hy : x-1 = s+2*(k : Int)+1 := by dsimp [x]; omega
    have hh : (A+B*x)*sq (x-1) ≤ (A+B*(s+2*(k : Int)))*sq x := by
      rw [hx] at hi
      change A ≤ (2*A-B)*x at hn
      omega
    -- Use the same multiplication argument with the inequalities reversed.
    have h₃ := Int.mul_le_mul_of_nonneg_right hp (sq_nonneg x)
    have h₄ := Int.mul_le_mul_of_nonneg_right hh (sq_nonneg (den s k))
    have h₅ : (A+B*(s+2*(k : Int)))*sq (den s k)*sq x = (A+B*(s+2*(k : Int)))*sq x*sq (den s k) := by unfold sq; grind
    have h₆ : (A+B*x)*sq (x-1)*sq (den s k) = (A+B*x)*sq (den s k*(x-1)) := by unfold sq; grind
    have h₇ : (A+B*s)*sq (num s k)*sq x = (A+B*s)*sq (num s k*x) := by unfold sq; grind
    have hh' : (A+B*x)*sq (den s k*(x-1)) ≤ (A+B*s)*sq (num s k*x) := by omega
    rw [hy] at hh'
    simp only [num,den]
    have hz : s + 2*((k+1 : Nat) : Int) = x := by dsimp [x]; omega
    rw [hz]
    exact hh'

-- The half-shift upper comparison is strict even for s=0.
theorem half_shift_strict (s : Int) (k : Nat) (hs : 0 ≤ s) :
    (1+2*s)*sq (num s (k+1)) < (1+2*(s+2*((k+1 : Nat) : Int)))*sq (den s (k+1)) := by
  have hp := ratio_le s 1 2 k (by intro j hj; omega)
  let x := s+2*(k : Int)+2
  have hi := shift_identity 1 2 x
  have hx : x-2 = s+2*(k : Int) := by dsimp [x]; omega
  have hy : x-1 = s+2*(k : Int)+1 := by dsimp [x]; omega
  rw [hx] at hi
  have hh : (1+2*(s+2*(k : Int)))*sq x < (1+2*x)*sq (x-1) := by omega
  have hq : den s k ≠ 0 := by have := den_pos s k hs; omega
  have hc := combine_lt (1+2*s) (1+2*(s+2*(k : Int))) (1+2*x) (num s k) (den s k) x (x-1) hp hh hq
  rw [hy] at hc
  simp only [num,den]
  have hz : s + 2*((k+1 : Nat) : Int) = x := by dsimp [x]; omega
  rw [hz]
  exact hc

-- a=(s+2)/(2s+3) is the smallest fixed shift dominating each one-step shift.
theorem initial_shift_lower (s : Int) (k : Nat) :
    ((s+2)+(2*s+3)*(s+2*(k : Int)))*sq (den s k) ≤
      ((s+2)+(2*s+3)*s)*sq (num s k) := by
  apply ratio_ge
  intro j hj
  have he : 2*(s+2)-(2*s+3) = 1 := by omega
  rw [he, Int.one_mul]
  omega

-- a=(s+2k)/(2(s+2k)-1) is the largest fixed shift dominated by each one-step shift.
theorem final_shift_upper (s : Int) (k : Nat) :
    ((s+2*(k : Int))+(2*(s+2*(k : Int))-1)*s)*sq (num s k) ≤
      ((s+2*(k : Int))+(2*(s+2*(k : Int))-1)*(s+2*(k : Int)))*sq (den s k) := by
  apply ratio_le
  intro j hj
  have he : 2*(s+2*(k : Int))-(2*(s+2*(k : Int))-1) = 1 := by omega
  rw [he, Int.one_mul]
  omega

#print axioms shift_identity
#print axioms ratio_le
#print axioms ratio_ge
#print axioms half_shift_strict
#print axioms initial_shift_lower
#print axioms final_shift_upper

end Bernstein33
