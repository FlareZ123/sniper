import Std

namespace MPFSparse98

-- A finite collection of disjoint lists of correct target positions.
-- Each incidence contributes at least t correct positions.
theorem flatten_length_lower {α : Type} (L : List (List α)) (t : Nat)
    (h : ∀ l ∈ L, t ≤ l.length) : L.length * t ≤ L.flatten.length := by
  induction L with
  | nil => simp
  | cons l ls ih =>
    have hl := h l (by simp)
    have hs := ih (fun a ha => h a (by simp [ha]))
    simp only [List.length_cons, List.flatten_cons, List.length_append, Nat.add_mul]
    omega

-- If the intermediate witnesses in a cell are unique, lists for distinct
-- incidences are disjoint. The following packages the resulting global count.
theorem flatten_nodup_of_disjoint {α : Type} (L : List (List α))
    (hn : ∀ l ∈ L, l.Nodup)
    (hd : L.Pairwise (fun a b => ∀ x ∈ a, ∀ y ∈ b, x ≠ y)) :
    L.flatten.Nodup := by
  induction L with
  | nil => simp
  | cons l ls ih =>
    have hp := List.pairwise_cons.mp hd
    have hl := hn l (by simp)
    have hs := ih (fun a ha => hn a (by simp [ha])) hp.2
    rw [List.flatten_cons, List.nodup_append]
    refine ⟨hl, hs, ?_⟩
    intro x hx y hy
    obtain ⟨a, ha, hay⟩ := List.mem_flatten.mp hy
    exact hp.1 a ha x hx y hay

theorem summed_incidence_budget {α : Type} (L : List (List α))
    (ones : List α) (t : Nat)
    (hl : ∀ l ∈ L, t ≤ l.length)
    (hn : ∀ l ∈ L, l.Nodup)
    (hd : L.Pairwise (fun a b => ∀ x ∈ a, ∀ y ∈ b, x ≠ y))
    (hs : ∀ l ∈ L, l ⊆ ones) :
    L.length * t ≤ ones.length := by
  apply Nat.le_trans (flatten_length_lower L t hl)
  apply List.Nodup.length_le_of_subset (flatten_nodup_of_disjoint L hn hd)
  intro x hx
  obtain ⟨l, hL, hxl⟩ := List.mem_flatten.mp hx
  exact hs l hL hxl

-- Clearing the dyadic denominator in tau*n/2 yields the incidence cap.
theorem incidence_bound_cleared (a s k qn n lam : Nat)
    (h : a * qn ≤ 512 * k * s)
    (hs : s ≤ 2 * lam * qn * n)
    (hq : 0 < qn) :
    a ≤ 1024 * lam * k * n := by
  have h1 : a * qn ≤ 512 * k * (2 * lam * qn * n) :=
    Nat.le_trans h (Nat.mul_le_mul_left _ hs)
  have he : 512 * k * (2 * lam * qn * n) = (1024 * lam * k * n) * qn := by
    simp only [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]
  rw [he] at h1
  exact Nat.le_of_mul_le_mul_right h1 hq

#print axioms flatten_length_lower
#print axioms flatten_nodup_of_disjoint
#print axioms summed_incidence_budget
#print axioms incidence_bound_cleared

end MPFSparse98
