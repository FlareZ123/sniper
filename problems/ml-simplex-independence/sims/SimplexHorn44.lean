import Std

namespace SimplexHorn44

-- A finite list of barycentric/weighted-exponent pairs.
private def sumS (xs : List (Rat × Rat)) : Rat := (xs.map Prod.fst).sum
private def sumE (xs : List (Rat × Rat)) : Rat := (xs.map Prod.snd).sum

-- The cross-multiplied tangential derivative identities sum exactly.
theorem cross_sum (xs : List (Rat × Rat)) (s e : Rat)
    (h : ∀ x ∈ xs, x.2 * s = x.1 * e) :
    sumE xs * s = sumS xs * e := by
  induction xs with
  | nil => simp [sumS, sumE]
  | cons x xs ih =>
    have hx : x.2 * s = x.1 * e := h x (by simp)
    have ht : ∀ y ∈ xs, y.2 * s = y.1 * e := by
      intro y hy
      exact h y (by simp [hy])
    simp only [sumS, sumE, List.map_cons, List.sum_cons]
    rw [Rat.add_mul, Rat.add_mul, hx]
    have hh := ih ht
    simp only [sumS, sumE] at hh
    rw [hh]

-- If the barycentric sum is 1, each coordinate is recovered from E.
theorem normalized_weight_identity (xs : List (Rat × Rat)) (s e : Rat)
    (hn : sumS xs = 1) (h : ∀ x ∈ xs, x.2 * s = x.1 * e) :
    e = s * sumE xs := by
  have hh := cross_sum xs s e h
  rw [hn, Rat.one_mul, Rat.mul_comm] at hh
  exact hh.symm

theorem inverse_coordinate (xs : List (Rat × Rat)) (s e : Rat)
    (hn : sumS xs = 1) (hd : sumE xs ≠ 0)
    (h : ∀ x ∈ xs, x.2 * s = x.1 * e) :
    e / sumE xs = s := by
  rw [normalized_weight_identity xs s e hn h, Rat.mul_div_cancel hd]

-- Kernel-check the uniqueness of a preimage from its common positive weights.
theorem same_weights_same_coordinate (xs ys : List (Rat × Rat))
    (s t e : Rat) (hx : sumS xs = 1) (hy : sumS ys = 1)
    (hs : ∀ x ∈ xs, x.2 * s = x.1 * e)
    (ht : ∀ y ∈ ys, y.2 * t = y.1 * e)
    (hw : sumE xs = sumE ys) (hd : sumE xs ≠ 0) : s = t := by
  have h1 := inverse_coordinate xs s e hx hd hs
  have h2 := inverse_coordinate ys t e hy (hw ▸ hd) ht
  rw [← hw] at h2
  exact h1.symm.trans h2

-- Positive denominator all the way to the boundary: the constant output
-- coordinates have a fixed sum c < 1 and nonconstant coordinates sum to 1-c.
theorem weighted_sum_positive (xs : List (Rat × Nat))
    (hpos : ∀ x ∈ xs, 0 ≤ x.1)
    (hdeg : ∀ x ∈ xs, 0 < x.2)
    (hsum : 0 < (xs.map Prod.fst).sum) :
    0 < (xs.map fun x => x.1 * (x.2 : Rat)).sum := by
  induction xs with
  | nil => simp at hsum
  | cons a xs ih =>
    have ha := hpos a (by simp)
    have hd := hdeg a (by simp)
    have hp : ∀ x ∈ xs, 0 ≤ x.1 := by
      intro x hx
      exact hpos x (by simp [hx])
    have hdt : ∀ x ∈ xs, 0 < x.2 := by
      intro x hx
      exact hdeg x (by simp [hx])
    have hnn : ∀ ys : List (Rat × Nat), (∀ x ∈ ys, 0 ≤ x.1) →
        0 ≤ (ys.map fun x => x.1 * (x.2 : Rat)).sum := by
      intro ys
      induction ys with
      | nil => simp
      | cons x ys ih' =>
        intro hh
        simp only [List.map_cons, List.sum_cons]
        exact Rat.add_nonneg (Rat.mul_nonneg (hh x (by simp)) Rat.natCast_nonneg)
          (ih' (fun y hy => hh y (by simp [hy])))
    simp only [List.map_cons, List.sum_cons] at hsum ⊢
    by_cases h : 0 < a.1
    · have h1 : 0 < a.1 * (a.2 : Rat) := Rat.mul_pos h (Rat.natCast_pos.mpr hd)
      have h2 := hnn xs hp
      have hle : a.1 * (a.2 : Rat) ≤ a.1 * (a.2 : Rat) + (xs.map fun x => x.1 * (x.2 : Rat)).sum := by
        simpa only [Rat.add_zero] using (Rat.add_le_add_left (c := a.1 * (a.2 : Rat))).mpr h2
      apply Rat.not_le.mp
      intro hbad
      exact (Rat.not_le.mpr h1) (Rat.le_trans hle hbad)
    · have hz : a.1 = 0 := Rat.le_antisymm (Rat.not_lt.mp h) ha
      rw [hz, Rat.zero_add] at hsum
      rw [hz, Rat.zero_mul, Rat.zero_add]
      exact ih hp hdt hsum

-- Column sum zero with exactly one negative row identifies its denominator
-- exponent without a choice of scaling.
theorem negative_row_degree (exponents : List Int) (b : Int)
    (h : exponents.sum + b = 0) : b = -exponents.sum := by omega

-- The weighted-energy identity proving affine-section injectivity.
private def energy (zq : Rat × Rat) : Rat :=
  (zq.2 - zq.1) * (zq.2 - zq.1) / zq.1
private def derivativeTerm (zq : Rat × Rat) : Rat :=
  zq.2 * (zq.2 - zq.1) / zq.1

theorem derivative_energy (z q : Rat) (hz : z ≠ 0) :
    derivativeTerm (z,q) = energy (z,q) + (q-z) := by
  have h : q = (q-z)+z := (Rat.sub_add_cancel (a := q) (b := z)).symm
  unfold derivativeTerm energy
  dsimp
  calc
    q * (q-z) / z = ((q-z)+z) * (q-z) / z := by
      exact congrArg (fun w : Rat => w * (q-z) / z) h
    _ = ((q-z)*(q-z) + z*(q-z))/z := by rw [Rat.add_mul]
    _ = (q-z)*(q-z)/z + (q-z) := by
      simp only [Rat.div_def, Rat.add_mul]
      have hc : z*(q-z)*z⁻¹ = q-z := by
        rw [Rat.mul_comm z (q-z), Rat.mul_assoc, Rat.mul_inv_cancel _ hz, Rat.mul_one]
      rw [hc]

-- Elementary finite sum versions, using the exact rational field.
private theorem sum_sub (xs : List (Rat × Rat)) :
    (xs.map fun x => x.2-x.1).sum = sumE xs - sumS xs := by
  induction xs with
  | nil => simp [sumS,sumE,Rat.sub_self]
  | cons x xs ih =>
    simp only [List.map_cons,List.sum_cons,sumS,sumE] at ih ⊢
    rw [ih]
    simp only [Rat.sub_eq_add_neg, Rat.neg_add, Rat.add_assoc, Rat.add_left_comm]

private theorem sum_derivative_energy (xs : List (Rat × Rat))
    (hz : ∀ x ∈ xs, x.1 ≠ 0) :
    (xs.map derivativeTerm).sum = (xs.map energy).sum + (xs.map fun x => x.2-x.1).sum := by
  induction xs with
  | nil => simp [Rat.add_zero]
  | cons x xs ih =>
    simp only [List.map_cons,List.sum_cons]
    have he := derivative_energy x.1 x.2 (hz x (by simp))
    have he' : derivativeTerm x = energy x + (x.2-x.1) := by
      cases x
      exact he
    clear he
    rw [he', ih (fun y hy => hz y (by simp [hy]))]
    simp only [Rat.add_assoc,Rat.add_left_comm]

private theorem energy_nonneg (x : Rat × Rat) (h : 0 < x.1) : 0 ≤ energy x := by
  unfold energy
  rw [Rat.div_def]
  apply Rat.mul_nonneg _ (Rat.le_of_lt (Rat.inv_pos.mpr h))
  by_cases hp : 0 ≤ x.2-x.1
  · exact Rat.mul_nonneg hp hp
  · have hn : 0 ≤ -(x.2-x.1) := by
      simpa only [Rat.neg_zero] using Rat.neg_le_neg (Rat.le_of_lt (Rat.not_le.mp hp))
    have hh := Rat.mul_nonneg hn hn
    rwa [Rat.neg_mul,Rat.mul_neg,Rat.neg_neg] at hh

private theorem energy_zero_eq (x : Rat × Rat) (h : 0 < x.1) (he : energy x = 0) : x.2 = x.1 := by
  unfold energy at he
  have hh := congrArg (· * x.1) he
  rw [Rat.div_mul_cancel (Rat.ne_of_gt h),Rat.zero_mul] at hh
  have hz : x.2-x.1 = 0 := (Rat.mul_eq_zero.mp hh).elim id id
  have hh2 := congrArg (· + x.1) hz
  simpa only [Rat.sub_add_cancel,Rat.zero_add] using hh2

private theorem sum_nonneg (xs : List Rat) (h : ∀ x ∈ xs, 0 ≤ x) : 0 ≤ xs.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.sum_cons]
    exact Rat.add_nonneg (h x (by simp)) (ih (fun y hy => h y (by simp [hy])))

private theorem sum_zero_nonneg (xs : List Rat) (h : ∀ x ∈ xs, 0 ≤ x)
    (hs : xs.sum = 0) : ∀ x ∈ xs, x = 0 := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := h a (by simp)
    have ht : ∀ x ∈ xs, 0 ≤ x := fun x hx => h x (by simp [hx])
    have hsum := sum_nonneg xs ht
    simp only [List.sum_cons] at hs
    have hle : a ≤ a+xs.sum := by
      simpa only [Rat.add_zero] using (Rat.add_le_add_left (c := a)).mpr hsum
    rw [hs] at hle
    have haz := Rat.le_antisymm hle ha
    rw [haz,Rat.zero_add] at hs
    intro x hx
    rcases List.mem_cons.mp hx with he | he
    · exact he.trans haz
    · exact ih ht hs x he

-- With z,q normalized, zero tangential derivative along q-z forces q=z.
-- This is the core of the affine-section monomial inverse.
theorem affine_section_energy_inverse (xs : List (Rat × Rat))
    (hz : ∀ x ∈ xs, 0 < x.1)
    (hs : sumS xs = 1) (hq : sumE xs = 1)
    (hd : (xs.map derivativeTerm).sum = 0) : ∀ x ∈ xs, x.2 = x.1 := by
  have he := sum_derivative_energy xs (fun x hx => Rat.ne_of_gt (hz x hx))
  rw [sum_sub, hs, hq,Rat.sub_self,Rat.add_zero,hd] at he
  have hnon : ∀ a ∈ xs.map energy, 0 ≤ a := by
    intro a ha
    obtain ⟨x,hx,rfl⟩ := List.mem_map.mp ha
    exact energy_nonneg x (hz x hx)
  have hzero := sum_zero_nonneg (xs.map energy) hnon he.symm
  intro x hx
  exact energy_zero_eq x (hz x hx) (hzero (energy x) (List.mem_map.mpr ⟨x,hx,rfl⟩))

#print axioms cross_sum
#print axioms normalized_weight_identity
#print axioms inverse_coordinate
#print axioms same_weights_same_coordinate
#print axioms weighted_sum_positive
#print axioms negative_row_degree
#print axioms derivative_energy
#print axioms affine_section_energy_inverse

end SimplexHorn44
