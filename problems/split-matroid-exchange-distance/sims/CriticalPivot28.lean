import Std

namespace CriticalPivot28

-- A feasible subset of a color-monotone batch remains in the interval
-- between the original and final count for that color.
theorem monotone_decrease (initial removed totalRemoved cap : Nat)
    (hi : initial <= cap) (hr : removed <= totalRemoved)
    (ht : totalRemoved <= initial) :
    initial - totalRemoved <= initial - removed ∧ initial - removed <= cap := by omega

theorem monotone_increase (initial added totalAdded cap : Nat)
    (ha : added <= totalAdded) (hf : initial + totalAdded <= cap) :
    initial <= initial + added ∧ initial + added <= cap := by omega

-- At the strict critical margin the tight H and nearly-tight J exhaust
-- the row; all other colors have count zero.
theorem critical_exhaustion (r u v n other : Nat)
    (hs : r + 1 <= u + v) (_hv : 0 < v) (hn : n + 1 = v)
    (hr : u + n + other = r) :
    u + v = r + 1 ∧ other = 0 := by omega

-- The two-excursion switch: H -> J, then J -> K. K may equal H.
theorem switch_and_restore (r u v : Nat) (hu : 0 < u) (hv : 0 < v)
    (h : u + v = r + 1) :
    u + (v - 1) = r ∧ (u - 1) + v = r ∧
    u - 1 < u ∧ v - 1 < v ∧ (u - 1) + (v - 1) + 1 = r := by omega

-- A matching of excursion endpoints contains either H->non-J or two
-- distinct pairs H->J and J->non-J, when every outgoing is H or J.
theorem excursion_dichotomy {α : Type} (xs : List α) (outJ inJ : α → Bool)
    (hH : ∃ a ∈ xs, outJ a = false)
    (hN : ∃ b ∈ xs, inJ b = false) :
    (∃ a ∈ xs, outJ a = false ∧ inJ a = false) ∨
    (∃ a ∈ xs, ∃ b ∈ xs, a ≠ b ∧
      outJ a = false ∧ inJ a = true ∧ outJ b = true ∧ inJ b = false) := by
  obtain ⟨a, ha, hao⟩ := hH
  obtain ⟨b, hb, hbi⟩ := hN
  cases hai : inJ a with
  | false => exact Or.inl ⟨a, ha, hao, hai⟩
  | true =>
    cases hbo : outJ b with
    | false => exact Or.inl ⟨b, hb, hbo, hbi⟩
    | true =>
      apply Or.inr
      refine ⟨a, ha, b, hb, ?_, hao, hai, hbo, hbi⟩
      intro e
      subst b
      simp_all

-- Literal membership updates on Boolean sets; no occurrence clones.
def rep (s : Nat → Bool) (out inc : Nat) : Nat → Bool :=
  fun a => if a = inc then true else if a = out then false else s a

def sameExcept (a b : Nat → Bool) (x y : Nat) : Prop :=
  ∀ z, z ≠ x → z ≠ y → a z = b z

theorem rep_mem (s : Nat → Bool) (x y : Nat) (hne : x ≠ y) :
    rep s x y x = false ∧ rep s x y y = true ∧ sameExcept (rep s x y) s x y := by
  simp [rep, hne, sameExcept]
  intro z hx hy
  simp [hx, hy]

-- Bad block, boundary y absent at the first donor: its exact subcycle
-- temporarily inserts y, then the pivot swap gives x as originally desired.
theorem absent_boundary_restore (s : Nat → Bool) (a x y : Nat)
    (_hax : a ≠ x) (hay : a ≠ y) (hxy : x ≠ y) (hy : s y = false) :
    rep (rep s a y) y x = rep s a x := by
  funext z
  by_cases hz : z = y
  · subst z; simp [rep, Ne.symm hxy, Ne.symm hay, hy]
  · simp [rep, hz]

-- Boundary y present at the first donor: exchange x for y at the pivot
-- first (same color), then restore y by the donor subcycle. The donor
-- ends with precisely its original designated replacement a -> x.
theorem present_boundary_restore (s : Nat → Bool) (a x y : Nat)
    (hax : a ≠ x) (hay : a ≠ y) (hxy : x ≠ y) (hy : s y = true) :
    rep (rep s y x) a y = rep s a x := by
  funext z
  by_cases hz : z = y
  · subst z; simp [rep, Ne.symm hxy, Ne.symm hay, hy]
  · simp [rep, hz]
    by_cases hza : z = a <;> by_cases hzx : z = x <;> simp_all

-- A block with n anchors uses n+1 star edges, and the donor subcycle
-- has n+1 slots, hence n swaps plus one boundary swap suffice.
theorem block_budget (n : Nat) : (n + 1 - 1) + 1 = n + 1 := by omega

-- Total sharp bound accounting from the focused pivot.
theorem focused_budget (r k W dp T cp E : Nat)
    (hw : W + T = r*k) (hp : dp + cp = r) (he : E + cp <= T)
    (hk : 1 <= k) (hdp : dp <= W) : W - dp + E <= r * (k-1) := by
  have hsplit : r * k = r * (k-1) + r := by
    calc
      r * k = r * ((k-1)+1) := by congr 1 <;> omega
      _ = r * (k-1) + r := by rw [Nat.mul_add, Nat.mul_one]
  omega

#print axioms monotone_decrease
#print axioms monotone_increase
#print axioms critical_exhaustion
#print axioms switch_and_restore
#print axioms excursion_dichotomy
#print axioms rep_mem
#print axioms absent_boundary_restore
#print axioms present_boundary_restore
#print axioms block_budget
#print axioms focused_budget

end CriticalPivot28
