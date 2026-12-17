import Std
set_option warningAsError true
namespace TaperedCarry104

theorem digit_carry (A n q r x s M : Int)
    (hn : n = A*q+r) (_hr : 0 < r) :
    n*M*(x+s) =
      ((A-1)*q+r-1)*M*x + q*M*(x+A*s) + M*(x+r*s) := by
  subst n
  grind

theorem zero_carry (A q x s M : Int) :
    A*q*M*(x+s) = (A-1)*q*M*x + q*M*(x+A*s) := by
  grind

theorem digit_weights (A r : Nat) (hA : 2 <= A) (hr : 1 <= r) (hrA : r < A) :
    r <= A-1 ∧ A-r <= A-1 := by omega

def sumPrefix (f : Nat → Int) : Nat → Int
  | 0 => 0
  | n+1 => sumPrefix f n + f n

theorem telescope (f g : Nat → Int) (n : Nat)
    (h : ∀ i, g (i+1) = g i + f i) :
    g n = g 0 + sumPrefix f n := by
  induction n with
  | zero => simp [sumPrefix]
  | succ n ih => rw [h, ih, sumPrefix]; grind

theorem round_nonnegative (den reserve f charge h : Int)
    (hd : 0 < den) (hf : reserve*den <= f)
    (hc : charge < (reserve+1)*den)
    (he : f = h*den+charge) : 0 <= h := by
  by_cases hn : 0 <= h
  · exact hn
  · have hh : h <= -1 := by omega
    have hm : h*den <= -1*den := Int.mul_le_mul_of_nonneg_right hh (by omega)
    grind

theorem pair_lower (A s t : Int) (hA : 2 <= A)
    (hs : 1 <= s) (hs' : s < A) (ht : 1 <= t) (ht' : t < A) :
    A <= s*(A-t)+(A-s)*t := by
  have h1 : 0 <= (s-1)*(A-t-1) := Int.mul_nonneg (by omega) (by omega)
  have h2 : 0 <= (A-s-1)*(t-1) := Int.mul_nonneg (by omega) (by omega)
  grind

theorem pair_strict (A s t : Int) (hA : 3 <= A)
    (hs : 1 <= s) (hs' : s < A) (ht : 1 <= t) (ht' : t < A) :
    A < s*(A-t)+(A-s)*t := by
  have h1 : 0 <= (s-1)*(A-t-1) := Int.mul_nonneg (by omega) (by omega)
  have h2 : 0 <= (A-s-1)*(t-1) := Int.mul_nonneg (by omega) (by omega)
  grind

#print axioms digit_carry
#print axioms zero_carry
#print axioms digit_weights
#print axioms telescope
#print axioms round_nonnegative
#print axioms pair_lower
#print axioms pair_strict
end TaperedCarry104
