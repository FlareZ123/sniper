import Std

namespace LengthCaps9

structure Atom where
  size : Nat
  mark : Option Nat

def total (w : List Atom) : Nat := (w.map Atom.size).sum

def tags (w : List Atom) : List Nat := w.filterMap Atom.mark

def allowed (cap : Nat → Nat) (k : Nat) (w : List Atom) : Prop :=
  (tags w).length ≤ k ∧
  (∀ a ∈ tags w, ∀ b ∈ tags w, a = b) ∧
  (∀ j ∈ tags w, total w ≤ cap j)

-- Local pattern replacement never increases the size and can only retain
-- the original marker or erase it. No marker emerges from a base atom.
def admissible (p : Atom × List Atom) : Prop :=
  total p.2 ≤ p.1.size ∧ (tags p.2).Sublist (tags [p.1])

theorem total_append (a b : List Atom) : total (a ++ b) = total a + total b := by
  simp [total, List.map_append, List.sum_append]

theorem tags_append (a b : List Atom) : tags (a ++ b) = tags a ++ tags b := by
  simp [tags, List.filterMap_append]

theorem replacement (ps : List (Atom × List Atom))
    (h : ∀ p ∈ ps, admissible p) :
    total (ps.flatMap Prod.snd) ≤ total (ps.map Prod.fst) ∧
    (tags (ps.flatMap Prod.snd)).Sublist (tags (ps.map Prod.fst)) := by
  induction ps with
  | nil => simp [total, tags]
  | cons p ps ih =>
    have hp := h p (by simp)
    have htail := ih (fun q hq => h q (by simp [hq]))
    constructor
    · simp only [List.flatMap_cons, total_append, List.map_cons]
      have he : total (p.1 :: ps.map Prod.fst) = p.1.size + total (ps.map Prod.fst) := rfl
      rw [he]
      exact Nat.add_le_add hp.1 htail.1
    · have h' := List.Sublist.append hp.2 htail.2
      change (tags (p.2 ++ ps.flatMap Prod.snd)).Sublist (tags ([p.1] ++ ps.map Prod.fst))
      rw [tags_append, tags_append]
      exact h'

theorem hereditary_of_replacement (ps : List (Atom × List Atom))
    (h : ∀ p ∈ ps, admissible p) (cap : Nat → Nat) (k : Nat)
    (hw : allowed cap k (ps.map Prod.fst)) :
    allowed cap k (ps.flatMap Prod.snd) := by
  have hr := replacement ps h
  refine ⟨Nat.le_trans hr.2.length_le hw.1, ?_, ?_⟩
  · intro a ha b hb
    exact hw.2.1 a (hr.2.mem ha) b (hr.2.mem hb)
  · intro j hj
    exact Nat.le_trans hr.1 (hw.2.2 j (hr.2.mem hj))

-- If there are at most k atoms and every undistinguished atom has length
-- at most t, their total length is at most k*t.
theorem bounded_sum (xs : List Nat) (t : Nat) (h : ∀ a ∈ xs, a ≤ t) :
    xs.sum ≤ xs.length * t := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := h a (by simp)
    have ht := ih (fun b hb => h b (by simp [hb]))
    simp only [List.sum_cons, List.length_cons, Nat.add_mul, Nat.one_mul]
    omega

theorem small_atom_total (xs : List Nat) (k t : Nat)
    (hk : xs.length ≤ k) (h : ∀ a ∈ xs, a ≤ t) : xs.sum ≤ k*t :=
  Nat.le_trans (bounded_sum xs t h) (Nat.mul_le_mul_right t hk)

#print axioms replacement
#print axioms hereditary_of_replacement
#print axioms bounded_sum
#print axioms small_atom_total
end LengthCaps9
