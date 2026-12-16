import Std

namespace AdaptiveMomentAgent14

def potential (m E : Rat) (l : Nat) : Rat := E + m * (1/4 : Rat)^l

theorem potential_step (m E : Rat) (hm : 0 ≤ m) (l : Nat) :
    potential m E (l+1) ≤ potential m E l := by
  have hp : 0 ≤ (1/4 : Rat)^l := Rat.pow_nonneg (by grind)
  have hq : (1/4 : Rat) ≤ 1 := by grind
  have ht := Rat.mul_le_mul_of_nonneg_left hq hp
  rw [Rat.mul_one] at ht
  unfold potential
  rw [Rat.pow_succ]
  exact Rat.add_le_add_left.mpr (Rat.mul_le_mul_of_nonneg_left ht hm)

theorem potential_antitone (m E : Rat) (hm : 0 ≤ m) (l j : Nat) :
    potential m E (l+j) ≤ potential m E l := by
  induction j with
  | zero => simp
  | succ j ih =>
    rw [Nat.add_succ]
    exact Rat.le_trans (potential_step m E hm (l+j)) ih

theorem low_is_suffix (m E u : Rat) (hm : 0 ≤ m) (l j : Nat)
    (hl : potential m E l ≤ u) : potential m E (l+j) ≤ u :=
  Rat.le_trans (potential_antitone m E hm l j) hl

theorem square_le_dyadic (h : Nat) : h*h ≤ 4 * 2^h := by
  induction h with
  | zero => decide
  | succ h ih =>
    by_cases hs : h < 3
    · have hc : h = 0 ∨ h = 1 ∨ h = 2 := by omega
      rcases hc with h0 | h1 | h2
      · subst h; decide
      · subst h; decide
      · subst h; decide
    · have hstep : (h+1)*(h+1) ≤ 2*(h*h) := by
        have hh : 3 ≤ h := by omega
        have hmul : 3*h ≤ h*h := Nat.mul_le_mul_right h hh
        simp [Nat.mul_add, Nat.add_mul]
        omega
      rw [Nat.pow_succ]
      calc
        (h+1)*(h+1) ≤ 2*(h*h) := hstep
        _ ≤ 2*(4*2^h) := Nat.mul_le_mul_left 2 ih
        _ = 4*(2^h*2) := by omega

def forward (a : Rat) (u : Rat) : List Rat → Rat
  | [] => u
  | e::es => forward a (a*u+e) es

theorem forward_append (a u e : Rat) (es : List Rat) :
    forward a u (es ++ [e]) = a*forward a u es+e := by
  induction es generalizing u with
  | nil => simp [forward]
  | cons b es ih => simp [forward, ih]

def backward (a : Rat) : List Rat → Rat
  | [] => 0
  | e::es => (backward a es-e)/a

theorem backward_step (a e : Rat) (es : List Rat) (ha : a ≠ 0) :
    a*backward a (e::es)+e=backward a es := by
  rw [backward, Rat.mul_comm a, Rat.div_mul_cancel ha]
  grind

#print axioms potential_step
#print axioms potential_antitone
#print axioms low_is_suffix
#print axioms square_le_dyadic
#print axioms forward_append
#print axioms backward_step
end AdaptiveMomentAgent14
