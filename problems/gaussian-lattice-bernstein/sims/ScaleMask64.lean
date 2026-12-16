import Std
namespace ScaleMask64

/-- A mask retains its own neighborhood and deletes every narrower foreign block. -/
def Mask (block : Nat → Nat) (D : Nat → α → Prop)
    (F : Nat → Nat → α → Prop) (i : Nat) (x : α) : Prop :=
  D i x ∧ ∀ j, j < i → block j ≠ block i → ¬ F j i x

/-- Inflation contains the original narrower neighborhood. -/
theorem masks_disjoint (block : Nat → Nat) (D : Nat → α → Prop)
    (F : Nat → Nat → α → Prop)
    (infl : ∀ j i x, j < i → D j x → F j i x)
    (i j : Nat) (x : α) (h : block i ≠ block j)
    (hi : Mask block D F i x) (hj : Mask block D F j x) : False := by
  rcases Nat.lt_trichotomy i j with hij | hij | hij
  · exact hj.2 i hij h (infl i j x hij hi.1)
  · subst j
    exact h rfl
  · exact hi.2 j hij (Ne.symm h) (infl j i x hij hj.1)

/-- The union of masks in each block is disjoint from every other block union. -/
def BlockMask (block : Nat → Nat) (D : Nat → α → Prop)
    (F : Nat → Nat → α → Prop) (b : Nat) (x : α) : Prop :=
  ∃ i, block i = b ∧ Mask block D F i x

theorem block_masks_disjoint (block : Nat → Nat) (D : Nat → α → Prop)
    (F : Nat → Nat → α → Prop)
    (infl : ∀ j i x, j < i → D j x → F j i x)
    (b c : Nat) (x : α) (h : b ≠ c)
    (hb : BlockMask block D F b x) (hc : BlockMask block D F c x) : False := by
  obtain ⟨i, hi, hmi⟩ := hb
  obtain ⟨j, hj, hmj⟩ := hc
  apply masks_disjoint block D F infl i j x _ hmi hmj
  intro heq
  exact h (hi.symm.trans (heq.trans hj))

/-- A mask is included in its block union, even if block levels interleave. -/
theorem mask_in_block (block : Nat → Nat) (D : Nat → α → Prop)
    (F : Nat → Nat → α → Prop) (i : Nat) (x : α)
    (h : Mask block D F i x) : BlockMask block D F (block i) x :=
  ⟨i, rfl, h⟩

/-- Consequently the complement of the block mask is in every member-mask complement. -/
theorem block_complement (block : Nat → Nat) (D : Nat → α → Prop)
    (F : Nat → Nat → α → Prop) (i : Nat) (x : α)
    (h : ¬ BlockMask block D F (block i) x) : ¬ Mask block D F i x := by
  intro hm
  exact h (mask_in_block block D F i x hm)

/-- Strictly positive packing exponent remains after a sufficiently small inflation exponent:
    here the parameters are multiplied by a common denominator. -/
theorem inflation_budget (d a denom t : Nat)
    (h : a * denom + d*t < d*denom) : 0 < d*denom - (a*denom + d*t) := by
  omega

/-- A row of nonnegative interaction weights can be bounded termwise by a summable envelope. -/
theorem sum_le_of_pointwise (l : List Nat) (f g : Nat → Nat)
    (h : ∀ x ∈ l, f x ≤ g x) : (l.map f).sum ≤ (l.map g).sum := by
  induction l with
  | nil => simp
  | cons a as ih =>
    have ha := h a (by simp)
    have ht := ih (fun x hx => h x (by simp [hx]))
    simp
    omega

#print axioms masks_disjoint
#print axioms block_masks_disjoint
#print axioms mask_in_block
#print axioms block_complement
#print axioms inflation_budget
#print axioms sum_le_of_pointwise
end ScaleMask64
