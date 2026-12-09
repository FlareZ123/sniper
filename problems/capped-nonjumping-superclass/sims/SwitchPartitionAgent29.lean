import Std

namespace SwitchPartitionAgent29

def flip (a b : Bool) : Nat := if a = b then 0 else 1

theorem flip_triangle (a b c : Bool) : flip a c ≤ flip a b + flip b c := by
  cases a <;> cases b <;> cases c <;> decide

def greedyCost : Bool → List (Option Bool) → Nat
  | _, [] => 0
  | s, none :: xs => greedyCost s xs
  | s, some t :: xs => flip s t + greedyCost t xs

def traceCost : Bool → List Bool → Nat
  | _, [] => 0
  | s, t :: ts => flip s t + traceCost t ts

def feasible : List (Option Bool) → List Bool → Prop
  | [], [] => True
  | none :: xs, _ :: ts => feasible xs ts
  | some b :: xs, t :: ts => t = b ∧ feasible xs ts
  | _, _ => False

def greedyTrace : Bool → List (Option Bool) → List Bool
  | _, [] => []
  | s, none :: xs => s :: greedyTrace s xs
  | s, some t :: xs => t :: greedyTrace t xs

theorem greedy_lipschitz (xs : List (Option Bool)) (a b : Bool) :
    greedyCost a xs ≤ flip a b + greedyCost b xs := by
  induction xs with
  | nil => simp [greedyCost]
  | cons x xs ih =>
    cases x with
    | none => simpa [greedyCost] using ih
    | some c =>
      simp only [greedyCost]
      have h := flip_triangle a b c
      omega

theorem greedy_minimal (xs : List (Option Bool)) (s : Bool) (ts : List Bool)
    (h : feasible xs ts) : greedyCost s xs ≤ traceCost s ts := by
  induction xs generalizing s ts with
  | nil => simp [greedyCost]
  | cons x xs ih =>
    cases ts with
    | nil => cases x <;> simp [feasible] at h
    | cons t ts =>
      cases x with
      | none =>
        simp only [feasible] at h
        simp only [greedyCost, traceCost]
        have h1 := greedy_lipschitz xs s t
        have h2 := ih t ts h
        omega
      | some b =>
        simp only [feasible] at h
        obtain ⟨rfl, h⟩ := h
        simp only [greedyCost, traceCost]
        exact Nat.add_le_add_left (ih t ts h) _

theorem greedy_feasible (xs : List (Option Bool)) (s : Bool) :
    feasible xs (greedyTrace s xs) := by
  induction xs generalizing s with
  | nil => trivial
  | cons x xs ih => cases x <;> simp [greedyTrace, feasible, ih]

theorem greedy_exact (xs : List (Option Bool)) (s : Bool) :
    traceCost s (greedyTrace s xs) = greedyCost s xs := by
  induction xs generalizing s with
  | nil => rfl
  | cons x xs ih => cases x <;> simp [greedyTrace, traceCost, greedyCost, flip, ih]

-- A swap changes no block image when both exchanged positions have the same membership.
def swapIndex (a b i : Nat) : Nat := if i = a then b else if i = b then a else i

theorem swap_involution (a b i : Nat) : swapIndex a b (swapIndex a b i) = i := by
  unfold swapIndex
  split <;> rename_i h
  · subst i
    by_cases hab : b = a <;> simp [hab]
  · split <;> rename_i h'
    · subst i
      simp
    · simp [h, h']

theorem swap_membership (B : Nat → Prop) (a b : Nat)
    (h : B a ↔ B b) (i : Nat) : B (swapIndex a b i) ↔ B i := by
  unfold swapIndex
  split <;> rename_i hi
  · subst i; exact h.symm
  · split <;> rename_i hj
    · subst i; exact h
    · rfl

theorem swap_block_image {α : Type} (f : Nat → α) (B : Nat → Prop)
    (a b : Nat) (h : B a ↔ B b) (x : α) :
    (∃ i, B i ∧ f (swapIndex a b i) = x) ↔ (∃ i, B i ∧ f i = x) := by
  constructor
  · rintro ⟨i, hi, hx⟩
    exact ⟨swapIndex a b i, (swap_membership B a b h i).2 hi, hx⟩
  · rintro ⟨i, hi, hx⟩
    refine ⟨swapIndex a b i, (swap_membership B a b h i).2 hi, ?_⟩
    simpa [swap_involution] using hx

-- Exactly one residue of a shift can put a boundary between adjacent positions.
theorem adjacent_boundary (i a k : Nat) :
    (i + a) / k ≠ (i + a + 1) / k ↔ k ∣ i + a + 1 := by
  rw [Nat.succ_div]
  by_cases h : k ∣ i + a + 1 <;> simp [h]

theorem boundary_residue (i k : Nat) (hk : 0 < k) :
    ∃ a, a < k ∧ (k ∣ i + a + 1) ∧
      ∀ b, b < k → (k ∣ i + b + 1) → b = a := by
  let r := i % k
  have hr : r < k := Nat.mod_lt _ hk
  let a := k - 1 - r
  have ha : a < k := by omega
  have heq : r + (a + 1) = k := by omega
  refine ⟨a, ha, ?_, ?_⟩
  · rw [Nat.dvd_iff_mod_eq_zero, Nat.add_assoc, Nat.add_mod i (a+1) k]
    have ha1 : a + 1 ≤ k := by omega
    by_cases h : a + 1 = k
    · have h0 : r = 0 := by omega
      simp [h, r, h0]
    · have ha1' : a + 1 < k := by omega
      rw [Nat.mod_eq_of_lt ha1']
      change (r + (a + 1)) % k = 0
      rw [heq, Nat.mod_self]
  · intro b hb hd
    have hb1 : b + 1 ≤ k := by omega
    rw [Nat.dvd_iff_mod_eq_zero, Nat.add_assoc, Nat.add_mod i (b+1) k] at hd
    by_cases h : b + 1 = k
    · rw [h, Nat.mod_self, Nat.add_zero, Nat.mod_mod] at hd
      have h0 : r = 0 := hd
      omega
    · have hb1' : b + 1 < k := by omega
      rw [Nat.mod_eq_of_lt hb1'] at hd
      change (r + (b + 1)) % k = 0 at hd
      have hp : 0 < r + (b + 1) := by omega
      have hlt : r + (b + 1) < k + k := by omega
      have hge : k ≤ r + (b + 1) := by
        by_cases hn : k ≤ r + (b + 1)
        · exact hn
        · have hsmall : r + (b + 1) < k := by omega
          rw [Nat.mod_eq_of_lt hsmall] at hd
          omega
      rw [Nat.mod_eq_sub_mod hge, Nat.mod_eq_of_lt (by omega : r + (b+1) - k < k)] at hd
      omega

-- Interval stabbing is the product of two exact one-dimensional partitions.
theorem stabbing_product (P : Nat → Nat → Prop) (Q : Nat → Nat → Nat → Prop)
    (s e t : Nat)
    (hp : s ≤ t ↔ ∃ i, P i s)
    (hq : ∀ i, t ≤ e ↔ ∃ j, Q i j e)
    (up : ∀ i i', P i s → P i' s → i = i')
    (uq : ∀ i j j', Q i j e → Q i j' e → j = j') :
    ((s ≤ t ∧ t ≤ e) ↔ ∃ i j, P i s ∧ Q i j e) ∧
    (∀ i j i' j', P i s → Q i j e → P i' s → Q i' j' e → i = i' ∧ j = j') := by
  constructor
  · constructor
    · rintro ⟨hs, he⟩
      obtain ⟨i, hi⟩ := hp.mp hs
      obtain ⟨j, hj⟩ := (hq i).mp he
      exact ⟨i, j, hi, hj⟩
    · rintro ⟨i, j, hi, hj⟩
      exact ⟨hp.mpr ⟨i, hi⟩, (hq i).mpr ⟨j, hj⟩⟩
  · intro i j i' j' hi hj hi' hj'
    have he := up i i' hi hi'
    subst i'
    exact ⟨rfl, uq i j j' hj hj'⟩

-- Different disjoint lifetimes of one row cannot occur in a used canonical subset.
theorem disjoint_lifetimes (s e s' e' t : Nat)
    (hd : e < s' ∨ e' < s) :
    ¬ ((s ≤ t ∧ t ≤ e) ∧ (s' ≤ t ∧ t ≤ e')) := by omega

#print axioms greedy_minimal
#print axioms greedy_feasible
#print axioms greedy_exact
#print axioms swap_block_image
#print axioms adjacent_boundary
#print axioms boundary_residue
#print axioms stabbing_product
#print axioms disjoint_lifetimes

end SwitchPartitionAgent29
