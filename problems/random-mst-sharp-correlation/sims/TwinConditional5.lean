import Std

namespace TwinConditional5

/-- The probability budget of a succession of fair equality tests: at each
    test half the remaining histories stop, and the other half survive. -/
def budget : List Rat → Rat → Rat
  | [], z => z
  | x :: xs, z => (x + budget xs z) / 2

theorem budget_bounds (xs : List Rat) (z : Rat)
    (hx : ∀ x ∈ xs, 0 ≤ x ∧ x ≤ 1) (hz : 0 < z ∧ z ≤ 1) :
    0 < budget xs z ∧ budget xs z ≤ 1 := by
  induction xs with
  | nil => exact hz
  | cons x xs ih =>
    have hx0 := hx x (by simp)
    have htail : ∀ y ∈ xs, 0 ≤ y ∧ y ≤ 1 := fun y hy => hx y (by simp [hy])
    have h := ih htail
    simp only [budget]
    grind

/-- The exact total number of equality constraints made by merging groups
    of independent birth signs. The groups are nonempty in the application. -/
def merges (ws : List Nat) : Nat := (ws.map fun w => w-1).sum

theorem group_le_merges_add_one (ws : List Nat) (w : Nat) (hw : w ∈ ws) :
    w ≤ merges ws + 1 := by
  induction ws with
  | nil => simp at hw
  | cons a as ih =>
    simp only [List.mem_cons] at hw
    simp only [merges, List.map_cons, List.sum_cons]
    rcases hw with rfl | hw
    · omega
    · have h := ih hw
      unfold merges at h
      omega

theorem linear_le_dyadic (q : Nat) : q+1 ≤ 2^q := by
  induction q with
  | zero => decide
  | succ q ih => rw [Nat.pow_succ]; omega

theorem group_le_dyadic (ws : List Nat) (w : Nat) (hw : w ∈ ws) :
    w ≤ 2^(merges ws) :=
  Nat.le_trans (group_le_merges_add_one ws w hw) (linear_le_dyadic _)

/-- The degree-PGF polynomial H_(k+1)(p,r), with zero-based index. -/
def H (p r : Rat) : Nat → Rat
  | 0 => 1
  | k+1 => p^(k+1) + r * H p r k

theorem pow_unit_bound (p : Rat) (hp : 0 < p ∧ p ≤ 1) (k : Nat) :
    0 < p^k ∧ p^k ≤ 1 := by
  induction k with
  | zero => simp; decide
  | succ k ih =>
    rw [Rat.pow_succ]
    have h₁ := Rat.mul_le_mul_of_nonneg_right ih.2 (Rat.le_of_lt hp.1)
    constructor
    · exact Rat.mul_pos ih.1 hp.1
    · grind

theorem H_bounds (p r : Rat) (hp : 0 < p) (hr : 0 < r)
    (hs : p+r=1) (k : Nat) : 0 < H p r k ∧ H p r k ≤ 1 := by
  induction k with
  | zero => simp [H]; decide
  | succ k ih =>
    simp only [H]
    have hp1 : p ≤ 1 := by grind
    have hb := pow_unit_bound p ⟨hp,hp1⟩ k
    rw [Rat.pow_succ]
    have h1 := Rat.mul_le_mul_of_nonneg_right hb.2 (Rat.le_of_lt hp)
    have h2 := Rat.mul_le_mul_of_nonneg_left ih.2 (Rat.le_of_lt hr)
    have h3 := Rat.mul_pos hb.1 hp
    have h4 := Rat.mul_pos hr ih.1
    grind

theorem H_factor (p r : Rat) (k : Nat) :
    (p-r)*H p r k = p^(k+1)-r^(k+1) := by
  induction k with
  | zero => simp [H, Rat.pow_succ]
  | succ k ih =>
    simp only [H, Rat.pow_succ] at *
    grind

theorem group_probability (p r : Rat) (hp : 0 < p) (hr : 0 < r)
    (hs : p+r=1) (k : Nat) : 0 < p^(k+1)+r^(k+1) ∧ p^(k+1)+r^(k+1) ≤ 1 := by
  have hp1 : p ≤ 1 := by grind
  have hr1 : r ≤ 1 := by grind
  have h1 := pow_unit_bound p ⟨hp,hp1⟩ k
  have h2 := pow_unit_bound r ⟨hr,hr1⟩ k
  rw [Rat.pow_succ, Rat.pow_succ]
  have h3 := Rat.mul_le_mul_of_nonneg_right h1.2 (Rat.le_of_lt hp)
  have h4 := Rat.mul_le_mul_of_nonneg_right h2.2 (Rat.le_of_lt hr)
  have h5 := Rat.mul_pos h1.1 hp
  have h6 := Rat.mul_pos h2.1 hr
  grind

/-- Product of two independent group-sign probabilities. -/
def groupProduct (p r : Rat) : List Nat → Rat
  | [] => 1
  | k::ks => (p^(k+1)+r^(k+1))*groupProduct p r ks

theorem groupProduct_bounds (p r : Rat) (hp : 0 < p) (hr : 0 < r)
    (hs : p+r=1) (ks : List Nat) : 0 < groupProduct p r ks ∧ groupProduct p r ks ≤ 1 := by
  induction ks with
  | nil => simp [groupProduct]; decide
  | cons k ks ih =>
    simp only [groupProduct]
    have h := group_probability p r hp hr hs k
    have h1 := Rat.mul_le_mul_of_nonneg_right h.2 (Rat.le_of_lt ih.1)
    have h2 := Rat.mul_pos h.1 ih.1
    grind

/-- Independent fair sign groups: the unnormalized sum of products of
    powers over the two choices for each independent sign. -/
def groupMoment : List Nat → Int
  | [] => 1
  | k::ks => ((1:Int)^k+(-1:Int)^k)*groupMoment ks

theorem neg_one_pow_parity (k : Nat) : (-1:Int)^k = if k%2=0 then 1 else -1 := by
  induction k with
  | zero => decide
  | succ k ih =>
    rw [Int.pow_succ, ih]
    split <;> split <;> first | omega | decide

theorem groupMoment_eq (ks : List Nat) :
    groupMoment ks = if ks.all (fun k => k%2==0) then (2:Int)^ks.length else 0 := by
  induction ks with
  | nil => decide
  | cons k ks ih =>
    simp only [groupMoment, List.all_cons, List.length_cons, Int.one_pow,
      neg_one_pow_parity, ih, Int.pow_succ]
    by_cases h : k%2=0 <;> by_cases ht : ks.all (fun k => k%2==0) = true <;>
      simp [h, ht, Int.mul_comm]

#print axioms budget_bounds
#print axioms group_le_dyadic
#print axioms H_bounds
#print axioms H_factor
#print axioms groupProduct_bounds
#print axioms groupMoment_eq

end TwinConditional5
