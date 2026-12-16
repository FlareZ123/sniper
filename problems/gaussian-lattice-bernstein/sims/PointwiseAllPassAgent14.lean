import Std

namespace PointwiseAllPassAgent14

-- A dual moment family can remove any finite list of prescribed moments.
-- The analytic proof constructs this family using a positive moment Gram matrix.
def momentCorrection (a : Nat → Rat) (b : Nat → Nat → Rat) : Nat → Nat → Rat
  | 0, _ => 0
  | n+1, k => momentCorrection a b n k + a n * b n k

theorem correction_below (a : Nat → Rat) (b : Nat → Nat → Rat)
    (hb : ∀ i j, b i j = if i=j then 1 else 0) (n k : Nat) (hk : k<n) :
    momentCorrection a b n k = a k := by
  induction n with
  | zero => omega
  | succ n ih =>
    rw [momentCorrection,hb]
    by_cases h : n=k
    · subst k
      have hout : ∀ j, j ≤ n → momentCorrection a b j n=0 := by
        intro j hj
        induction j with
        | zero => rfl
        | succ j ihj =>
          rw [momentCorrection, hb, ite_eq_right (by omega), Rat.mul_zero, Rat.add_zero]
          exact ihj (by omega)
      rw [hout n (by omega), ite_eq_left rfl, Rat.mul_one, Rat.zero_add]
    · rw [ite_eq_right h,Rat.mul_zero,Rat.add_zero,ih (by omega)]

theorem correction_at_or_above (a : Nat → Rat) (b : Nat → Nat → Rat)
    (hb : ∀ i j, b i j = if i=j then 1 else 0) (n k : Nat) (hk : n≤k) :
    momentCorrection a b n k = 0 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [momentCorrection,hb,ite_eq_right (by omega),Rat.mul_zero,Rat.add_zero]
    exact ih (by omega)

theorem corrected_moment_zero (a : Nat → Rat) (b : Nat → Nat → Rat)
    (hb : ∀ i j, b i j = if i=j then 1 else 0) (n k : Nat) (hk : k<n) :
    a k-momentCorrection a b n k=0 := by
  rw [correction_below a b hb n k hk,Rat.sub_self]

-- The total large-pole phase-space budget costs at most the d-th power of the pole count.
theorem add_pow_superadditive (a b : Rat) (ha : 0 ≤ a) (hb : 0 ≤ b) (d : Nat) :
    a^(d+1)+b^(d+1) ≤ (a+b)^(d+1) := by
  induction d with
  | zero => simp [Rat.pow_succ]
  | succ d ih =>
    have hp : 0 ≤ a^(d+1) := Rat.pow_nonneg ha
    have hq : 0 ≤ b^(d+1) := Rat.pow_nonneg hb
    have hs : 0 ≤ a+b := Rat.add_nonneg ha hb
    have h := Rat.mul_le_mul_of_nonneg_right ih hs
    have hcross1 := Rat.mul_nonneg hp hb
    have hcross2 := Rat.mul_nonneg hq ha
    rw [Rat.pow_succ a (d+1),Rat.pow_succ b (d+1),Rat.pow_succ (a+b) (d+1)]
    apply Rat.le_trans _ h
    rw [Rat.add_mul,Rat.mul_add,Rat.mul_add]
    have hcross : 0 ≤ a^(d+1)*b+b^(d+1)*a := Rat.add_nonneg hcross1 hcross2
    have ht : a^(d+1)*a+b^(d+1)*b ≤ (a^(d+1)*a+b^(d+1)*b)+(a^(d+1)*b+b^(d+1)*a) := by
      have ht := (Rat.add_le_add_left (c := a^(d+1)*a+b^(d+1)*b)).mpr hcross
      simpa only [Rat.add_zero] using ht
    simpa only [Rat.add_assoc,Rat.add_comm,Rat.add_left_comm] using ht

def total : List Rat → Rat
  | [] => 0
  | a::xs => a+total xs

def totalPow (d : Nat) : List Rat → Rat
  | [] => 0
  | a::xs => a^(d+1)+totalPow d xs

theorem total_nonneg (xs : List Rat) (h : ∀ a ∈ xs, 0 ≤ a) : 0 ≤ total xs := by
  induction xs with
  | nil => simp [total]
  | cons a xs ih =>
    exact Rat.add_nonneg (h a (by simp)) (ih (by intro b hb; exact h b (by simp [hb])))

theorem total_pow_budget (xs : List Rat) (h : ∀ a ∈ xs, 0 ≤ a) (d : Nat) :
    totalPow d xs ≤ total xs^(d+1) := by
  induction xs with
  | nil => simp [totalPow,total,Rat.pow_succ]
  | cons a xs ih =>
    have ha := h a (by simp)
    have ht : ∀ b ∈ xs, 0 ≤ b := by intro b hb; exact h b (by simp [hb])
    have h1 := (Rat.add_le_add_left (c := a^(d+1))).mpr (ih ht)
    have h2 := add_pow_superadditive a (total xs) ha (total_nonneg xs ht) d
    exact Rat.le_trans h1 h2

-- Local delay threshold absorbs the derivative loss of the all-pass phase.
theorem delay_absorption (m u : Rat) (hm : 1 ≤ m) (hu : m ≤ u) (k : Nat) :
    m^k ≤ u^k := by
  have hm0 : 0 ≤ m := by grind
  have hu0 : 0 ≤ u := by grind
  induction k with
  | zero => simp
  | succ k ih =>
    rw [Rat.pow_succ,Rat.pow_succ]
    exact Rat.le_trans (Rat.mul_le_mul_of_nonneg_right ih hm0)
      (Rat.mul_le_mul_of_nonneg_left hu (Rat.pow_nonneg hu0))

#print axioms correction_below
#print axioms correction_at_or_above
#print axioms corrected_moment_zero
#print axioms add_pow_superadditive
#print axioms total_nonneg
#print axioms total_pow_budget
#print axioms delay_absorption
end PointwiseAllPassAgent14
