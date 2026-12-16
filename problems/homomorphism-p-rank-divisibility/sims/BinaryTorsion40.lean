import Std

/-! Core checks for the binary skew-tensor proof.
The finite-module structure, group presentation, profile algebra and flag lattice
are analytic. These declarations check the binary scaling/twist arithmetic and
abstract diagonal-support/naturality steps. -/
namespace BinaryTorsion40

theorem lower_power_dvd (k l x : Nat) (h : k ≤ l) :
    2^k ∣ 2^l*x := by
  have he := Nat.pow_sub_mul_pow 2 h
  rw [← he]
  exact ⟨2^(l-k)*x, by ac_rfl⟩

/-- The polar term vanishes if either commutator label is below b. -/
theorem low_label_correction (h b x : Nat) (hh : h < b) :
    2^h ∣ 2^(b-1)*x := lower_power_dvd h (b-1) x (by omega)

/-- It also vanishes modulo 2^b if either coordinate is even. -/
theorem even_coordinate_correction (b x : Nat) (hb : 0 < b) (hx : 2 ∣ x) :
    2^b ∣ 2^(b-1)*x := by
  obtain ⟨y,hy⟩ := hx
  rw [hy]
  have he : (b-1).succ=b := by omega
  rw [← Nat.mul_assoc, ← Nat.pow_succ, he]
  exact Nat.dvd_mul_right _ _

/-- The coefficient of the class-two power correction is 2^(b-1) modulo 2^b:
its negative representative differs from the positive by a multiple of 2^b. -/
theorem correction_coefficient (b : Nat) (hb : 0 < b) :
    2^b ∣ 2^(b-1)*(2^b-1)+2^(b-1) := by
  have he : 0 < 2^b := Nat.pow_pos (by decide)
  have hh : 2^b-1+1=2^b := by omega
  have hf : 2^(b-1)*(2^b-1)+2^(b-1) = 2^(b-1)*2^b := by
    calc
      _ = 2^(b-1)*(2^b-1+1) := by rw [Nat.mul_add, Nat.mul_one]
      _ = _ := by rw [hh]
  rw [hf]
  exact Nat.dvd_mul_left _ _

/-- An order-two twist at label h is invisible at a lower tested power. -/
theorem twist_below (h b x : Nat) (hb : b < h) :
    2^b ∣ 2^(h-1)*x := lower_power_dvd b (h-1) x (by omega)

/-- At a higher tested power the same twist is annihilated in R_h. -/
theorem twist_above (h b x : Nat) (hh : 0 < h) (hb : h < b) :
    2^h ∣ 2^(b-h)*2^(h-1)*x := by
  rw [← Nat.pow_add]
  exact lower_power_dvd h (b-h+(h-1)) x (by omega)

/-- The diagonal parity condition is equivalent to a killed socle multiple. -/
theorem parity_socle (b x : Nat) (hb : 0 < b) :
    2^b ∣ 2^(b-1)*x ↔ 2 ∣ x := by
  constructor
  · intro h
    have he : (b-1).succ=b := by omega
    have hp : 2^b = 2^(b-1)*2 := by rw [← Nat.pow_succ, he]
    rw [hp] at h
    exact Nat.dvd_of_mul_dvd_mul_left (Nat.pow_pos (by decide)) h
  · exact even_coordinate_correction b x hb

/-- Abstract diagonal additivity for a skew bilinear form. -/
theorem diagonal_additive {V C : Type} (plusV : V → V → V)
    (plus : C → C → C) (zero : C) (q : V → V → C)
    (assoc : ∀ a b c, plus (plus a b) c = plus a (plus b c))
    (comm : ∀ a b, plus a b = plus b a)
    (rightZero : ∀ a, plus a zero = a)
    (leftLin : ∀ x y z, q (plusV x y) z = plus (q x z) (q y z))
    (rightLin : ∀ x y z, q x (plusV y z) = plus (q x y) (q x z))
    (skew : ∀ x y, plus (q x y) (q y x) = zero) (x y : V) :
    q (plusV x y) (plusV x y) = plus (q x x) (q y y) := by
  rw [leftLin, rightLin, rightLin]
  calc
    plus (plus (q x x) (q x y)) (plus (q y x) (q y y)) =
        plus (q x x) (plus (q x y) (plus (q y x) (q y y))) := assoc _ _ _
    _ = plus (q x x) (plus (plus (q x y) (q y x)) (q y y)) := by rw [assoc]
    _ = plus (q x x) (plus zero (q y y)) := by rw [skew]
    _ = plus (q x x) (q y y) := by rw [comm zero _, rightZero]

/-- The diagonal is in the image of contraction, by the double-annihilator
property of finite module duality. Here the property is an explicit hypothesis. -/
theorem diagonal_in_support {V D C : Type} (ev : D → V → C) (zero : C)
    (q : D → D → C) (c : D → V) (d : V)
    (contraction : ∀ a b, ev a (c b) = q a b)
    (diagonal : ∀ a, ev a d = q a a)
    (doubleAnn : ∀ x, (∀ a, (∀ b, ev a (c b) = zero) → ev a x = zero) → ∃ b, c b = x) :
    ∃ b, c b = d := by
  apply doubleAnn
  intro a ha
  rw [diagonal, ← contraction]
  exact ha a

/-- The diagonal is functorial under dual pullback, including quotients. -/
theorem diagonal_natural {V W D E C : Type} (evV : D → V → C)
    (evW : E → W → C) (f : V → W) (dual : E → D)
    (q : D → D → C) (q' : E → E → C) (d : V) (d' : W)
    (adj : ∀ a x, evW a (f x) = evV (dual a) x)
    (pullback : ∀ a b, q' a b = q (dual a) (dual b))
    (diagV : ∀ a, evV a d = q a a) (diagW : ∀ a, evW a d' = q' a a)
    (separate : ∀ x y, (∀ a, evW a x = evW a y) → x = y) :
    f d = d' := by
  apply separate
  intro a
  rw [adj, diagV, diagW, pullback]

#print axioms lower_power_dvd
#print axioms low_label_correction
#print axioms even_coordinate_correction
#print axioms correction_coefficient
#print axioms twist_below
#print axioms twist_above
#print axioms parity_socle
#print axioms diagonal_additive
#print axioms diagonal_in_support
#print axioms diagonal_natural
end BinaryTorsion40
