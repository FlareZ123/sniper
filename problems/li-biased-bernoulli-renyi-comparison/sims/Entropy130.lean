import Std

namespace Agent130Entropy

theorem sum_nonneg (xs : List Rat) (h : ∀ x ∈ xs, 0 ≤ x) : 0 ≤ xs.sum := by
  induction xs with
  | nil => exact Rat.le_refl
  | cons x xs ih =>
    rw [List.sum_cons]
    exact Rat.add_nonneg (h x (by simp)) (ih (fun y hy => h y (by simp [hy])))

theorem mul_complements (x y : Rat) :
    (1-x)*(1-y) = (1-(x+y)) + x*y := by
  simp only [Rat.sub_eq_add_neg, Rat.mul_add, Rat.add_mul, Rat.one_mul,
    Rat.mul_one, Rat.mul_neg, Rat.neg_mul, Rat.neg_neg, Rat.neg_add]
  ac_rfl

theorem product_complements (xs : List Rat)
    (h : ∀ x ∈ xs, 0 ≤ x ∧ x ≤ 1) :
    1 - xs.sum ≤ (xs.map (fun x => 1-x)).prod := by
  induction xs with
  | nil => simp [Rat.sub_eq_add_neg, Rat.neg_zero, Rat.add_zero]
  | cons x xs ih =>
    have hx := h x (by simp)
    have hs : ∀ y ∈ xs, 0 ≤ y ∧ y ≤ 1 := fun y hy => h y (by simp [hy])
    have hsn := sum_nonneg xs (fun y hy => (hs y hy).1)
    have hx1 : 0 ≤ 1-x := (Rat.le_iff_sub_nonneg x 1).mp hx.2
    rw [List.sum_cons, List.map_cons, List.prod_cons]
    calc
      1 - (x + xs.sum) ≤ (1-(x+xs.sum)) + x*xs.sum := by
        have h0 := Rat.mul_nonneg hx.1 hsn
        simpa only [Rat.add_zero] using
          (Rat.add_le_add_left (c := 1-(x+xs.sum))).mpr h0
      _ = (1-x)*(1-xs.sum) := (mul_complements x xs.sum).symm
      _ ≤ (1-x)*(xs.map (fun y => 1-y)).prod :=
        Rat.mul_le_mul_of_nonneg_left (ih hs) hx1

theorem marginal_product (p : Rat) (ms : List Rat)
    (hp : 0 ≤ p) (h : ∀ q ∈ ms, p ≤ q) : p ^ ms.length ≤ ms.prod := by
  induction ms with
  | nil => simp [Rat.pow_zero]
  | cons q qs ih =>
    have hq := h q (by simp)
    have ht : ∀ x ∈ qs, p ≤ x := fun x hx => h x (by simp [hx])
    have hqp : 0 ≤ q := Rat.le_trans hp hq
    rw [List.length_cons, Rat.pow_succ, List.prod_cons, Rat.mul_comm (p ^ qs.length) p]
    calc
      p * p ^ qs.length ≤ q * p ^ qs.length :=
        Rat.mul_le_mul_of_nonneg_right hq (Rat.pow_nonneg hp)
      _ ≤ q * qs.prod := Rat.mul_le_mul_of_nonneg_left (ih ht) hqp

theorem selected_budget (eta s peak : Rat) (k : Nat)
    (hs : s - peak ≥ (k : Rat)*eta) :
    1 - s + peak ≤ 1 - (k : Rat)*eta := by
  have h := (Rat.add_le_add_left (c := (1 : Rat))).mpr (Rat.neg_le_neg hs)
  simpa only [Rat.sub_eq_add_neg, Rat.neg_add, Rat.neg_neg, ← Rat.add_assoc] using h

#print axioms sum_nonneg
#print axioms mul_complements
#print axioms product_complements
#print axioms marginal_product
#print axioms selected_budget
end Agent130Entropy

namespace Agent130Toggle

def flip {I : Type} (mask x : I → Bool) : I → Bool := fun i => xor (x i) (mask i)

theorem flip_involutive {I : Type} (mask x : I → Bool) : flip mask (flip mask x) = x := by
  funext i
  unfold flip
  cases x i <;> cases mask i <;> rfl

theorem flip_bijective {I : Type} (mask : I → Bool) :
    ∀ y : I → Bool, ∃ x : I → Bool, flip mask x = y ∧
      ∀ z : I → Bool, flip mask z = y → z = x := by
  intro y
  refine ⟨flip mask y, flip_involutive mask y, ?_⟩
  intro x hx
  rw [← hx, flip_involutive]

def bit (b : Bool) : Int := if b then 1 else 0

theorem signed_bit_delta (b m : Bool) (g : Int) :
    g * bit (xor b m) - g * bit b = bit m * ((1 - 2*bit b)*g) := by
  cases b <;> cases m <;> simp [bit] <;> omega

theorem derivative_identity (u : Int) :
    (2*u-1)*(4*u-3) = 8*u*u-10*u+3 := by
  grind

theorem endpoint_exp_certificate : (16 : Nat)+24+18+9 > 64 := by decide

#print axioms flip_involutive
#print axioms flip_bijective
#print axioms signed_bit_delta
#print axioms derivative_identity
#print axioms endpoint_exp_certificate
end Agent130Toggle
