import Std

namespace GulatiTail122

-- Exact polynomial Taylor decomposition for every natural power, over Rat.
def t1 (a : Rat) : Nat -> Rat
  | 0 => 0
  | n+1 => a^n + a * t1 a n

def t2 (a : Rat) : Nat -> Rat
  | 0 => 0
  | n+1 => t1 a n + a * t2 a n

def rem3 (a h : Rat) : Nat -> Rat
  | 0 => 0
  | n+1 => t2 a n + (a+h) * rem3 a h n

theorem powerTaylor (a h : Rat) (n : Nat) :
    (a+h)^n = a^n + h*t1 a n + h^2*t2 a n + h^3*rem3 a h n := by
  induction n with
  | zero => simp [t1,t2,rem3] <;> grind
  | succ n ih =>
    rw [Rat.pow_succ, ih, Rat.pow_succ]
    simp only [t1,t2,rem3]
    grind

theorem t1_closed (a : Rat) (n : Nat) :
    t1 a (n+1) = ((n : Rat)+1)*a^n := by
  induction n with
  | zero => simp [t1] <;> grind
  | succ n ih =>
    change a^(n+1) + a*t1 a (n+1) = (((n+1 : Nat) : Rat)+1)*a^(n+1)
    rw [ih, Rat.pow_succ]
    grind

theorem t2_closed (a : Rat) (n : Nat) :
    t2 a (n+2) = (((n : Rat)+2)*((n : Rat)+1)/2)*a^n := by
  induction n with
  | zero => simp [t1,t2] <;> grind
  | succ n ih =>
    change t1 a (n+2) + a*t2 a (n+2) = (((((n+1 : Nat) : Rat)+2)*(((n+1 : Nat) : Rat)+1))/2)*a^(n+1)
    rw [t1_closed a (n+1), ih, Rat.pow_succ]
    grind

-- Use unnormalised splitting offsets -d and +c. They cancel exactly
-- in the weighted first moment. This parametrizes the same ordered pair
-- as the manuscript's normalized offsets, by rescaling v by c+d.
theorem weighted_center (a e u v c d : Rat) :
    c*(a+e*(e*u-d*v)) + d*(a+e*(e*u+c*v)) =
      (c+d)*a + e^2*(c+d)*u := by
  grind

theorem weighted_square_offset (e u v c d : Rat) :
    c*(e*u-d*v)^2 + d*(e*u+c*v)^2 =
      (c+d)*e^2*u^2 + c*d*(c+d)*v^2 := by
  grind

theorem pairTaylor (a e u v c d : Rat) (n : Nat) :
    c*(a+e*(e*u-d*v))^n + d*(a+e*(e*u+c*v))^n =
      (c+d)*a^n + e^2*((c+d)*u*t1 a n + c*d*(c+d)*v^2*t2 a n) +
      e^3*(e*(c+d)*u^2*t2 a n +
        c*(e*u-d*v)^3*rem3 a (e*(e*u-d*v)) n +
        d*(e*u+c*v)^3*rem3 a (e*(e*u+c*v)) n) := by
  rw [powerTaylor a (e*(e*u-d*v)) n, powerTaylor a (e*(e*u+c*v)) n]
  grind

-- A finite product of nonzero rational factors has the parity sign of
-- its negative factors. This is the arithmetic sign used for the
-- Hermite cardinal polynomials at zero.
def negativeCount : List Rat -> Nat
  | [] => 0
  | x :: xs => (if x < 0 then 1 else 0) + negativeCount xs

theorem productParity (xs : List Rat) (hn : ∀ x ∈ xs, x ≠ 0) :
    (0 < xs.prod ↔ negativeCount xs % 2 = 0) ∧
    (xs.prod < 0 ↔ negativeCount xs % 2 = 1) := by
  induction xs with
  | nil => simp [negativeCount, List.prod]; grind
  | cons x xs ih =>
    have hx : x ≠ 0 := hn x (by simp)
    have ht : ∀ y ∈ xs, y ≠ 0 := fun y hy => hn y (by simp [hy])
    obtain ⟨hp, hm⟩ := ih ht
    have hor := Nat.mod_two_eq_zero_or_one (negativeCount xs)
    simp only [negativeCount, List.prod_cons]
    by_cases h : x < 0
    · simp only [ite_eq_left h]
      rcases hor with h0 | h1
      · have hz := hp.mpr h0
        have pp : 0 < (-x)*xs.prod := Rat.mul_pos (by grind) hz
        have ps : x*xs.prod < 0 := by rw [Rat.neg_mul] at pp; grind
        have hnmod : (1+negativeCount xs)%2=1 := by omega
        grind
      · have hz := hm.mpr h1
        have pp : 0 < (-x)*(-xs.prod) := Rat.mul_pos (by grind) (by grind)
        have ps : 0 < x*xs.prod := by grind
        have hnmod : (1+negativeCount xs)%2=0 := by omega
        grind
    · have hpos : 0 < x := by grind
      simp only [ite_eq_right h, Nat.zero_add]
      rcases hor with h0 | h1
      · have hz := hp.mpr h0
        have pp := Rat.mul_pos hpos hz
        grind
      · have hz := hm.mpr h1
        have pp : 0 < x*(-xs.prod) := Rat.mul_pos hpos (by grind)
        have ps : x*xs.prod < 0 := by grind
        grind

#print axioms productParity
#print axioms powerTaylor
#print axioms t1_closed
#print axioms t2_closed
#print axioms weighted_center
#print axioms weighted_square_offset
#print axioms pairTaylor
end GulatiTail122
