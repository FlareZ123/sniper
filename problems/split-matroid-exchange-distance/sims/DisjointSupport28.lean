import Std

namespace DisjointSupport28

-- A list means literal labels, not copies of a label in one row.
theorem filter_partition {α : Type} (p : α → Bool) (xs : List α) :
    (xs.filter p).length + (xs.filter fun x => !(p x)).length = xs.length := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    cases h : p x <;> simp [h, ← ih] <;> omega

theorem difference_lower (R O : List Nat) (hR : R.Nodup) (r h : Nat)
    (hr : R.length = r) (ho : O.length + h = r) :
    h ≤ (R.filter fun x => !O.contains x).length := by
  have sub : R.filter O.contains ⊆ O := by
    intro x hx
    exact List.contains_iff_mem.mp (List.mem_filter.mp hx).2
  have nd := List.Nodup.sublist (List.filter_sublist (p := O.contains)) hR
  have hl := nd.length_le_of_subset sub
  have hp := filter_partition O.contains R
  omega

theorem initial_list_budget (h l o i : Nat) (hl : h ≤ l)
    (ho : o ≤ h) (hi : i ≤ h) : max o i ≤ l := by omega

theorem root_after_precolor (h l d : Nat) (hh : 1 ≤ h)
    (hl : h ≤ l) (hd : d < h) : max (h-1) d ≤ l-1 := by omega

theorem other_after_precolor (h l i o : Nat) (hh : 1 ≤ h)
    (hl : h ≤ l) (hi : i ≤ h) (ho : o < h) : max o (i-1) ≤ l-1 := by omega

-- The auxiliary edge-order induction: if a new seen edge is added,
-- both endpoint degrees have increased by one. Otherwise the old
-- seen count remains bounded when either endpoint degree increases.
theorem seen_budget (a b s x y z : Nat) (hs : s < max a b)
    (hx : x ≤ 1) (hy : y ≤ 1) (hz : z ≤ 1)
    (hxy : z=1 → x=1 ∧ y=1) : s+z < max (a+x) (b+y) := by
  omega

-- Removing a color after its chosen matching removes a seen edge.
theorem residual_list_budget (l s d : Nat) (hl : s < l)
    (hd : 1 ≤ d) (hs : d ≤ s) : s-d < l-1 := by omega

def replace (row : List Nat) (a b : Nat) : List Nat := b :: row.erase a

theorem replacement_literal (row : List Nat) (a b : Nat)
    (nd : row.Nodup) (ha : a ∈ row) (hb : b ∉ row) :
    (replace row a b).Nodup ∧ (replace row a b).length = row.length ∧
    a ∉ replace row a b ∧ b ∈ replace row a b ∧
    (∀ x, x ≠ a → x ≠ b → (x ∈ replace row a b ↔ x ∈ row)) := by
  have hab : a ≠ b := by intro h; exact hb (h ▸ ha)
  have hb' : b ∉ row.erase a := fun h => hb (List.erase_subset h)
  have hp := List.perm_cons_erase ha
  have he := hp.length_eq
  refine ⟨List.nodup_cons.mpr ⟨hb', nd.erase a⟩, ?_, ?_, ?_, ?_⟩
  · simpa [replace] using he.symm
  · simp [replace, hab, nd.not_mem_erase]
  · simp [replace]
  · intro x hxa hxb
    simp [replace, hxb, List.mem_erase_of_ne hxa]

theorem red_counts (red : Nat → Bool) (U V : List Nat) (a b : Nat)
    (ha : a ∈ U) (hb : b ∈ V) (hra : red a = true) (hrb : red b = false) :
    (replace U a b).countP red + 1 = U.countP red ∧
    (replace V b a).countP red = V.countP red + 1 := by
  have hp := (List.perm_cons_erase ha).countP_eq red
  have hq := (List.perm_cons_erase hb).countP_eq red
  simp [hra, hrb] at hp hq
  simp [replace, hra, hrb, hp, hq]

-- A swap preserves the total multiplicity of every actual label.
theorem multiplicities (U V : List Nat) (a b : Nat)
    (ha : a ∈ U) (hb : b ∈ V) (x : Nat) :
    (replace U a b).count x + (replace V b a).count x = U.count x + V.count x := by
  have hp := (List.perm_cons_erase ha).countP_eq (fun z => z == x)
  have hq := (List.perm_cons_erase hb).countP_eq (fun z => z == x)
  simp [List.countP_cons] at hp hq
  simp [replace, List.count_eq_countP, List.countP_cons]
  by_cases h : a = x <;> by_cases k : b = x <;> simp [h,k] at hp hq ⊢ <;> omega

-- The load of an initially occupied row never falls below its final
-- indegree; initially empty receivers never exceed their final load.
theorem transfer_load (h o i sent received u : Nat)
    (hi : h = o+i) (hs : sent ≤ o) (hr : received ≤ i) (hu : h ≤ u) :
    i ≤ h-sent ∧ h-sent ≤ u ∧ received ≤ u := by omega

-- The root's mixed-outside witness, once received, stays in its row;
-- its initial core is never removed during A alignment.
theorem retained_witness (U : List Nat) (a b x y : Nat)
    (hx : x ∈ U) (hy : y ∈ U) (hxa : x ≠ a) (hya : y ≠ a) :
    x ∈ replace U a b ∧ y ∈ replace U a b := by
  simp [replace, List.mem_erase_of_ne hxa, List.mem_erase_of_ne hya, hx, hy]

theorem sharp_budget (r k n m u : Nat) (hk : 1 ≤ k)
    (hn : m ≤ n) (hr : r ≤ u) (hu : u+n=r*k) : m+(u-r) ≤ r*(k-1) := by
  have hk' : k-1+1=k := by omega
  have hp : r*k=r*(k-1)+r := by
    calc
      r*k = r*(k-1+1) := by rw [hk']
      _ = r*(k-1)+r := by simp [Nat.mul_add]
  omega

#print axioms filter_partition
#print axioms difference_lower
#print axioms initial_list_budget
#print axioms root_after_precolor
#print axioms other_after_precolor
#print axioms seen_budget
#print axioms residual_list_budget
#print axioms replacement_literal
#print axioms red_counts
#print axioms multiplicities
#print axioms transfer_load
#print axioms retained_witness
#print axioms sharp_budget
end DisjointSupport28
