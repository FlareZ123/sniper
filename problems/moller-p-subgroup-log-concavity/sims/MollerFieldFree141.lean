import Lean

/-! Integer-cleared algebraic ingredients for the composite-q extension.
The geometric-event identity, weighted Boolean-lattice incidence count,
Stirling expansion, and finite-field proof are not formalized here. -/
namespace MollerAlternating141

def alt : List Int → Int
  | [] => 0
  | a :: xs => a - alt xs

def descNonneg : List Int → Prop
  | [] => True
  | a :: xs => 0 ≤ a ∧ xs.headD 0 ≤ a ∧ descNonneg xs

theorem alt_bounds (xs : List Int) (h : descNonneg xs) :
    0 ≤ alt xs ∧ alt xs ≤ xs.headD 0 := by
  induction xs with
  | nil => simp [alt]
  | cons a xs ih =>
    change 0 ≤ a ∧ xs.headD 0 ≤ a ∧ descNonneg xs at h
    have hb := ih h.2.2
    simp only [alt, List.headD_cons]
    omega

theorem alt_two_term_bounds (a : Int) (xs : List Int)
    (h : descNonneg (a :: xs)) :
    a - xs.headD 0 ≤ alt (a :: xs) ∧ alt (a :: xs) ≤ a := by
  change 0 ≤ a ∧ xs.headD 0 ≤ a ∧ descNonneg xs at h
  have hb := alt_bounds xs h.2.2
  simp only [alt]
  omega

-- A ratio bound with a common integer denominator forces consecutive terms down.
theorem ratio_forces_descent (a b k n e : Nat)
    (hn : 0 < n) (he : e ≤ n) (h : (k + 1) * n * b ≤ e * a) : b ≤ a := by
  have hkn : n ≤ (k + 1) * n := by
    simp [Nat.add_mul, Nat.one_mul]
  have h1 := Nat.mul_le_mul_right b hkn
  have h2 := Nat.mul_le_mul_right a he
  exact Nat.le_of_mul_le_mul_left (Nat.le_trans h1 (Nat.le_trans h h2)) hn

-- Product domination used in the ratio of successive falling factorials.
theorem one_factor_ratio (q a b j : Nat) (hq : 1 ≤ q)
    (h : q * b ≤ a) : q * (b - j) ≤ a - j := by
  by_cases hj : b ≤ j
  · simp [Nat.sub_eq_zero_of_le hj]
  · have hb : j ≤ b := by omega
    have hqj : j ≤ q * j := by
      simpa using Nat.mul_le_mul_right j hq
    have hx : q * (b - j) + q * j = q * b := by
      rw [← Nat.mul_add, Nat.sub_add_cancel hb]
    omega

-- Strict transfer margin after clearing denominators: (2d+1)^2>4d(d+1).
theorem strict_margin (d : Nat) : 4 * d * (d + 1) < (2 * d + 1)^2 := by
  rw [Nat.pow_two]
  simp only [Nat.mul_add, Nat.add_mul, Nat.mul_one, Nat.one_mul]
  have h : (2 * d) * (2 * d) = (4 * d) * d := by
    calc
      (2 * d) * (2 * d) = (2 * 2) * d * d := by ac_rfl
      _ = (4 * d) * d := rfl
  rw [h]
  omega

#print axioms alt_bounds
#print axioms alt_two_term_bounds
#print axioms ratio_forces_descent
#print axioms one_factor_ratio
#print axioms strict_margin
end MollerAlternating141

namespace MollerFieldFree141

-- The loss from alternating falling-factorial conversion on all three indices.
theorem combined_loss (e f y : Rat) (he : 0 ≤ e) (hf : 0 ≤ f)
    (hx : 2*e+f ≤ 1/2) (hy : 2*(2*e+f) < y) :
    1 < (1-e)^2 * (1-f) * (1+y) := by
  let x := 2*e+f
  have hx0 : 0 ≤ x := by dsimp [x]; grind
  have hx1 : x ≤ 1/2 := hx
  have hyx : 2*x < y := hy
  have hf1 : 0 ≤ 1-f := by grind
  have h1 : 1-2*e ≤ (1-e)^2 := by
    have := Rat.mul_nonneg he he
    grind [Rat.pow_succ]
  have h2 := Rat.mul_le_mul_of_nonneg_right h1 hf1
  have h3 : 1-x ≤ (1-2*e)*(1-f) := by
    have hh := Rat.mul_nonneg he hf
    dsimp [x]
    grind
  have h4 : 1-x ≤ (1-e)^2*(1-f) := Rat.le_trans h3 h2
  have hy0 : 0 ≤ 1+y := by grind
  have h5 := Rat.mul_le_mul_of_nonneg_right h4 hy0
  have hp : 0 < 1-x := by grind
  have hh := Rat.mul_lt_mul_of_pos_right hyx hp
  have h6 : (2*x)*(1-x) ≥ x := by
    have hb : 1 ≤ 2*(1-x) := by grind
    have hc := Rat.mul_le_mul_of_nonneg_right hb hx0
    grind
  grind

-- A closed symbolic m=3, d=2 residual: ordinary binomial factors are cleared.
def a3 (q : Rat) : Rat := (q+1)*(q^2+q+1)
def c3 (q : Rat) : Rat := 2*q*(q^2+q+1)
def b2 (x : Rat) : Rat := x*(x-1)/2
def b3 (x : Rat) : Rat := x*(x-1)*(x-2)/6
def s2 (q : Rat) : Rat := a3 q*b2 (q^3)-c3 q*b2 (q^2)
def s3 (q : Rat) : Rat := a3 q*b3 (q^3)-c3 q*b3 (q^2)
def p3 (q : Rat) : Rat := 2*q^7-q^5-5*q^4-3*q^3+6*q^2+2*q-2

theorem m3_d2_factor (q : Rat) :
    2*(s2 q^2*2*(q^3-2)-q^6*s3 q*3*(q^3-1)) =
      q^6*(q-1)^2*(q+1)*(q^2+q+1)^2*p3 q := by
  unfold s2 s3 a3 c3 b2 b3 p3
  grind [Rat.pow_succ]

theorem p3_pos (q : Rat) (hq : 2 ≤ q) : 0 < p3 q := by
  have hq0 : 0 ≤ q := by grind
  have hq1 : 0 < q := by grind
  have hsq := Rat.mul_le_mul_of_nonneg_right hq hq0
  have hq2 : 4 ≤ q^2 := by grind [Rat.pow_succ]
  have hq4 := Rat.mul_le_mul_of_nonneg_right hq2 (Rat.pow_nonneg (n := 2) hq0)
  have hi : 0 < 2*q^4-q^2-5*q-3 := by grind [Rat.pow_succ]
  have hp := Rat.mul_pos (Rat.pow_pos (n := 3) hq1) hi
  unfold p3
  grind [Rat.pow_succ]

theorem m3_d2_pos (q : Rat) (hq : 2 ≤ q) :
    0 < s2 q^2*2*(q^3-2)-q^6*s3 q*3*(q^3-1) := by
  have hq1 : 0 < q := by grind
  have hm : 0 < q-1 := by grind
  have hp : 0 < q+1 := by grind
  have hpoly : 0 < q^2+q+1 := by
    have := Rat.pow_nonneg (n := 2) (Rat.le_of_lt hq1)
    grind
  have H := Rat.mul_pos (Rat.mul_pos (Rat.mul_pos (Rat.mul_pos
      (Rat.pow_pos (n := 6) hq1) (Rat.pow_pos (n := 2) hm)) hp)
      (Rat.pow_pos (n := 2) hpoly)) (p3_pos q hq)
  rw [← m3_d2_factor] at H
  grind

#print axioms combined_loss
#print axioms m3_d2_factor
#print axioms p3_pos
#print axioms m3_d2_pos
end MollerFieldFree141
