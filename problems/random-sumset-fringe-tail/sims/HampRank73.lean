import Std

namespace HampRank73

/-- A nonzero entry in a balanced row needs another nonzero entry in the same
component. The list records the exact support of that row in the component. -/
theorem balanced_partner (s : List Nat) (c : Nat → Int) (a : Nat)
    (hn : s.Nodup) (ha : a ∈ s) (hca : c a ≠ 0)
    (hbal : (s.map c).sum = 0) : ∃ b ∈ s, b ≠ a := by
  apply Classical.byContradiction
  intro h
  have hall : ∀ b ∈ s, b = a := by
    intro b hb
    apply Classical.byContradiction
    intro hne
    exact h ⟨b, hb, hne⟩
  have heq : s = [a] := by
    cases s with
    | nil => simp at ha
    | cons b t =>
      have hb : b = a := hall b (by simp)
      subst b
      have ht : t = [] := by
        cases t with
        | nil => rfl
        | cons d u =>
          have hd : d = a := hall d (by simp)
          subst d
          simp at hn
      simp [ht]
  subst s
  simp at hbal
  exact hca hbal

theorem nodup_filter (s : List Nat) (p : Nat → Bool) (h : s.Nodup) :
    (s.filter p).Nodup := by
  induction s with
  | nil => simp
  | cons a t ih =>
    rw [List.nodup_cons] at h
    by_cases hp : p a = true
    · simp only [List.filter_cons, hp, ite_true, List.nodup_cons]
      exact ⟨fun hm => h.1 (List.mem_filter.mp hm).1, ih h.2⟩
    · simp [hp, ih h.2]

/-- Support of size at most three cannot meet two separately balanced
components. This is the key support-space lemma (coefficients can be scaled
by the original positive coordinates). -/
theorem three_support_one_component (s : List Nat) (c : Nat → Int)
    (comp : Nat → Nat) (hn : s.Nodup) (hsize : s.length ≤ 3)
    (hnz : ∀ i ∈ s, c i ≠ 0)
    (hbal : ∀ k, ((s.filter (fun i => comp i == k)).map c).sum = 0)
    {a b : Nat} (ha : a ∈ s) (hb : b ∈ s) : comp a = comp b := by
  apply Classical.byContradiction
  intro hne
  have ha' : a ∈ s.filter (fun i => comp i == comp a) := by simp [ha]
  have hb' : b ∈ s.filter (fun i => comp i == comp b) := by simp [hb]
  obtain ⟨a', ha'mem, haa'⟩ := balanced_partner _ c a (nodup_filter s _ hn)
    ha' (hnz a ha) (hbal (comp a))
  obtain ⟨b', hb'mem, hbb'⟩ := balanced_partner _ c b (nodup_filter s _ hn)
    hb' (hnz b hb) (hbal (comp b))
  have aa := List.mem_filter.mp ha'mem
  have bb := List.mem_filter.mp hb'mem
  have ca : comp a' = comp a := by simpa using aa.2
  have cb : comp b' = comp b := by simpa using bb.2
  have hab : a ≠ b := by intro h; exact hne (congrArg comp h)
  have hab' : a ≠ b' := by intro h; rw [← h] at cb; exact hne cb
  have ha'b : a' ≠ b := by intro h; rw [h] at ca; exact hne ca.symm
  have ha'b' : a' ≠ b' := by intro h; rw [h, cb] at ca; exact hne ca.symm
  have hfour : ([a,a',b,b'] : List Nat).Nodup := by
    simp [haa'.symm, hab, hab', ha'b, ha'b', hbb'.symm]
  have hs : ([a,a',b,b'] : List Nat) ⊆ s := by
    intro x hx
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
    rcases hx with rfl | rfl | rfl | rfl
    · exact ha
    · exact aa.1
    · exact hb
    · exact bb.1
  have hlen := hfour.length_le_of_subset hs
  simp at hlen
  omega

/-- Connected components can be exposed one overlapping support at a time.
Each new support of at most three indices introduces at most two new indices.
The union is represented by any duplicate-free list with the stated membership. -/
theorem overlap_union_bound (old edge u : List Nat) (a : Nat)
    (hu : u.Nodup) (ha : a ∈ old) (hae : a ∈ edge)
    (he : edge.length ≤ 3)
    (hsub : ∀ b ∈ u, b ∈ old ∨ b ∈ edge) : u.length ≤ old.length + 2 := by
  have hsub' : u ⊆ old ++ edge.erase a := by
    intro b hb
    rcases hsub b hb with h | h
    · simp [h]
    · by_cases eq : b = a
      · subst b; simp [ha]
      · exact List.mem_append.mpr (.inr ((List.mem_erase_of_ne eq).2 h))
  have hh := hu.length_le_of_subset hsub'
  rw [List.length_append, List.length_erase_of_mem hae] at hh
  omega

inductive ComponentBuild : Nat → List Nat → Prop where
  | first (s : List Nat) (h : s.length ≤ 3) : ComponentBuild 1 s
  | next {k : Nat} {s : List Nat} (old : ComponentBuild k s)
      (edge u : List Nat) (a : Nat) (hu : u.Nodup)
      (ha : a ∈ s) (hae : a ∈ edge) (he : edge.length ≤ 3)
      (hsub : ∀ b ∈ u, b ∈ s ∨ b ∈ edge) : ComponentBuild (k+1) u

theorem component_support_bound {k : Nat} {s : List Nat}
    (h : ComponentBuild k s) : s.length ≤ 2*k+1 := by
  induction h with
  | first s h => omega
  | next old edge u a hu ha hae he hsub ih =>
    have hb := overlap_union_bound _ _ _ a hu ha hae he hsub
    omega

/-- At least one vertex in every nonempty support component is not an addend
(the largest positive coordinate). Once that vertex is excluded, the number
of addend vertices is at most twice the component's basis-row count. -/
theorem component_addend_bound {k : Nat} {s j : List Nat} (h : ComponentBuild k s)
    (hn : j.Nodup) (a : Nat) (ha : a ∈ s) (hna : a ∉ j)
    (hsub : j ⊆ s) : j.length ≤ 2*k := by
  have hs : j ⊆ s.erase a := by
    intro b hb
    have hne : b ≠ a := by intro e; exact hna (e ▸ hb)
    exact (List.mem_erase_of_ne hne).2 (hsub hb)
  have hj := hn.length_le_of_subset hs
  rw [List.length_erase_of_mem ha] at hj
  have hlen := component_support_bound h
  omega

/-- Sum the bounds for separate components. -/
theorem sum_component_budget (pairs : List (Nat × Nat))
    (h : ∀ p ∈ pairs, p.1 ≤ 2*p.2) :
    (pairs.map Prod.fst).sum ≤ 2 * (pairs.map Prod.snd).sum := by
  induction pairs with
  | nil => simp
  | cons p ps ih =>
    have hp := h p (by simp)
    have ht := ih (fun q hq => h q (by simp [hq]))
    simp only [List.map_cons, List.sum_cons]
    omega

def maxLoss (r : Nat) : Nat := r*(r+1)

theorem maxLoss_succ (r : Nat) : maxLoss (r+1) = maxLoss r + 2*(r+1) := by
  simp only [maxLoss, Nat.add_mul, Nat.mul_add]
  omega

theorem maxLoss_mono {a b : Nat} (h : a ≤ b) : maxLoss a ≤ maxLoss b :=
  Nat.mul_le_mul h (Nat.add_le_add_right h 1)

/-- Exact induction step: deleting the minimum loses at most 2r collisions;
if any collision is lost the old collision rank drops by at least one. -/
theorem rank_loss_step {r q l d : Nat}
    (hq : q ≤ r) (hl : l ≤ maxLoss q) (hd : d ≤ 2*r)
    (hdrop : d > 0 → q < r) : l+d ≤ maxLoss r := by
  by_cases dz : d = 0
  · subst d; simpa using Nat.le_trans hl (maxLoss_mono hq)
  · have hlt : q < r := hdrop (by omega)
    cases r with
    | zero => omega
    | succ r =>
      rw [maxLoss_succ]
      have h := Nat.le_trans hl (maxLoss_mono (show q ≤ r by omega))
      omega

/-- Equality forces full loss at the preceding rank and a full star. -/
theorem maximal_step {r q l d : Nat}
    (hl : l ≤ maxLoss q) (hd : d ≤ 2*(r+1)) (hq : q ≤ r)
    (he : l+d = maxLoss (r+1)) : q=r ∧ l=maxLoss r ∧ d=2*(r+1) := by
  rw [maxLoss_succ] at he
  have hmono := maxLoss_mono hq
  have hl' : l = maxLoss r := by omega
  have hq' : q = r := by
    apply Classical.byContradiction
    intro hn
    have hlt : q < r := by omega
    cases r with
    | zero => omega
    | succ r =>
      have h := maxLoss_mono (show q ≤ r by omega)
      rw [maxLoss_succ] at hl'
      omega
  exact ⟨hq', hl', by omega⟩

/-- One below the maximum, for new rank at least two, has only the two
possible deletion patterns used in the analytic classification. -/
theorem near_maximal_step {r q l d : Nat} (hr : 1 ≤ r)
    (hl : l ≤ maxLoss q) (hd : d ≤ 2*(r+1)) (hq : q ≤ r)
    (he : l+d+1 = maxLoss (r+1)) :
    q=r ∧ ((l=maxLoss r ∧ d+1=2*(r+1)) ∨
             (l+1=maxLoss r ∧ d=2*(r+1))) := by
  rw [maxLoss_succ] at he
  have hmono := maxLoss_mono hq
  have hq' : q = r := by
    apply Classical.byContradiction
    intro hn
    have hlt : q < r := by omega
    cases r with
    | zero => omega
    | succ r =>
      have h := maxLoss_mono (show q ≤ r by omega)
      rw [maxLoss_succ] at he
      omega
  exact ⟨hq', by omega⟩

/-- The nonexceptional central model has at most three participating addends.
At rank >=3 this excludes the required near-maximal star. -/
theorem symmetric_star_gap (r d : Nat) (hr : 3 ≤ r)
    (h : d = 2*r ∨ d ≤ 3) : d+1 ≠ 2*r := by omega

/-- For k = r(r+1)+1 the adjacent-right bin cannot have a larger-cardinality
model of the same or higher affine dimension, even allowing rank r+1. -/
theorem right_bin_exclusion (r : Nat) (hr : 2 ≤ r) :
    2*(maxLoss r+1)-1 > maxLoss (r+1) := by
  rw [maxLoss_succ]
  have h : 2*r ≤ maxLoss r := by
    unfold maxLoss
    simpa [Nat.mul_comm] using Nat.mul_le_mul_left r (show 2 ≤ r+1 by omega)
  have h2 : 2*r+2 ≤ maxLoss r := by
    unfold maxLoss
    have := Nat.mul_le_mul_right (r+1) hr
    omega
  omega

/-- The affine join construction for the right bin uses 6r-4 points, which
fits in k+1 = r(r+1)+2 when r>=3. -/
theorem right_witness_fits (r : Nat) (hr : 3 ≤ r) : 6*r-4 ≤ maxLoss r+2 := by
  obtain ⟨q, rfl⟩ := Nat.exists_eq_add_of_le hr
  simp only [maxLoss, Nat.add_mul, Nat.mul_add]
  omega

/-- The next predicted divot's middle witness uses 2r+5 points. -/
theorem middle_witness_fits (r : Nat) (hr : 2 ≤ r) : 2*r+5 ≤ maxLoss r+3 := by
  obtain ⟨q, rfl⟩ := Nat.exists_eq_add_of_le hr
  simp only [maxLoss, Nat.add_mul, Nat.mul_add]
  omega

#print axioms balanced_partner
#print axioms three_support_one_component
#print axioms overlap_union_bound
#print axioms component_support_bound
#print axioms component_addend_bound
#print axioms sum_component_budget
#print axioms rank_loss_step
#print axioms maximal_step
#print axioms near_maximal_step
#print axioms symmetric_star_gap
#print axioms right_bin_exclusion
#print axioms right_witness_fits
#print axioms middle_witness_fits
end HampRank73
