import Std

namespace FixedHubProbes

structure Coord (q r : Nat) where
  xs : List Nat
  size : xs.length = q
  increasing : xs.Pairwise (· < ·)
  within : ∀ i ∈ xs, i < r

def probe {q r : Nat} (c : Coord q r) (i : Nat) : Nat :=
  if i ∈ c.xs then c.xs.idxOf i else 0

theorem probe_bounded {q r : Nat} (hq : 0 < q) (c : Coord q r) (i : Nat) :
    probe c i < q := by
  unfold probe
  split
  next h => have h1 := List.idxOf_lt_length_of_mem h; have h2 := c.size; omega
  next _ => exact hq

noncomputable def missing {q r : Nat} (f : Coord q r → Nat) : List Nat := by
  classical
  exact (List.range r).filter (fun i => decide (∀ c, probe c i ≠ f c))

theorem mem_missing {q r : Nat} {f : Coord q r → Nat} {i : Nat} :
    i ∈ missing f ↔ i < r ∧ ∀ c, probe c i ≠ f c := by
  classical
  simp [missing]

theorem missing_increasing {q r : Nat} (f : Coord q r → Nat) : (missing f).Pairwise (· < ·) := by
  classical
  unfold missing
  exact List.Pairwise.filter _ List.pairwise_lt_range

theorem missing_lt {q r : Nat} (_hq : 0 < q) (f : Coord q r → Nat)
    (hf : ∀ c, f c < q) : (missing f).length < q := by
  classical
  apply Classical.byContradiction
  intro hn
  have hlen : q ≤ (missing f).length := by omega
  let xs := (missing f).take q
  have hsize : xs.length = q := by simp [xs, List.length_take, Nat.min_eq_left hlen]
  have hinc : xs.Pairwise (· < ·) := List.Pairwise.take (missing_increasing f)
  have hnd : xs.Nodup := hinc.imp (fun h => Nat.ne_of_lt h)
  have hwithin : ∀ i ∈ xs, i < r := by
    intro i hi
    exact (mem_missing.mp (List.mem_of_mem_take hi)).1
  let c : Coord q r := ⟨xs, hsize, hinc, hwithin⟩
  have hj : f c < xs.length := by rw [hsize]; exact hf c
  let i := xs[f c]
  have hi : i ∈ xs := List.getElem_mem hj
  have hmi : i ∈ missing f := List.mem_of_mem_take hi
  have hne := (mem_missing.mp hmi).2 c
  apply hne
  have heq : probe c i = c.xs.idxOf i := by
    unfold probe
    have hci : i ∈ c.xs := hi
    simp [hci]
  rw [heq]
  exact hnd.idxOf_getElem (f c) hj

private theorem flatMap_bound {α β : Type} (L : List α) (F : α → List β)
    (b : Nat) (h : ∀ i ∈ L, (F i).length ≤ b) :
    (L.flatMap F).length ≤ L.length * b := by
  induction L with
  | nil => simp
  | cons a t ih =>
    simp only [List.flatMap_cons, List.length_append, List.length_cons, Nat.add_mul,
      Nat.one_mul]
    have h1 := h a (by simp)
    have h2 := ih (fun i hi => h i (by simp [hi]))
    omega

-- Coordinates are exactly increasing lists of q distinct probe labels in [r].
theorem compressed_probes {q k r : Nat} (hq : 0 < q) (hr : k * (q - 1) < r)
    (f : Nat → Coord q r → Nat) (hf : ∀ j < k, ∀ c, f j c < q) :
    ∃ i < r, ∀ j < k, ∃ c, probe c i = f j c := by
  classical
  apply Classical.byContradiction
  intro hn
  have hsub : List.range r ⊆ (List.range k).flatMap (fun j => missing (f j)) := by
    intro i hi
    have hir := List.mem_range.mp hi
    have hbad : ¬ (∀ j < k, ∃ c, probe c i = f j c) := by
      intro hall
      exact hn ⟨i, hir, hall⟩
    have hex : ∃ j, j < k ∧ ∀ c, probe c i ≠ f j c := by
      apply Classical.byContradiction
      intro hno
      apply hbad
      intro j hj
      apply Classical.byContradiction
      intro hnone
      apply hno
      refine ⟨j, hj, ?_⟩
      intro c heq
      exact hnone ⟨c, heq⟩
    obtain ⟨j, hj, hm⟩ := hex
    exact List.mem_flatMap.mpr ⟨j, List.mem_range.mpr hj, mem_missing.mpr ⟨hir, hm⟩⟩
  have hcover := List.Nodup.length_le_of_subset List.nodup_range hsub
  have hbound := flatMap_bound (List.range k) (fun j => missing (f j)) (q - 1) (by
    intro j hj
    have h := missing_lt hq (f j) (hf j (List.mem_range.mp hj))
    omega)
  simp only [List.length_range] at hcover hbound
  omega

#print axioms probe_bounded
#print axioms missing_lt
#print axioms compressed_probes

end FixedHubProbes
