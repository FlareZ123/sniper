import Std

namespace FidomGapCritic

-- A finite pigeonhole lemma, independent of graph representation.
theorem nodup_length_le_of_subset {α : Type} [DecidableEq α]
    (l r : List α) (nd : l.Nodup) (hs : ∀ a, a ∈ l → a ∈ r) :
    l.length ≤ r.length := by
  induction l generalizing r with
  | nil => simp
  | cons a l ih =>
    obtain ⟨hna, hnd⟩ := List.nodup_cons.mp nd
    have ha : a ∈ r := hs a (by simp)
    have hsub : ∀ b, b ∈ l → b ∈ r.erase a := by
      intro b hb
      have hne : b ≠ a := by
        intro heq
        subst b
        exact hna hb
      exact (List.mem_erase_of_ne hne).2 (hs b (by simp [hb]))
    have h := ih (r.erase a) hnd hsub
    rw [List.length_erase_of_mem ha] at h
    have hp := List.length_pos_of_mem ha
    simp only [List.length_cons]
    omega

-- k-1 pairwise distinct internal colors avoid both port colors. Therefore
-- the ports must agree. Here the list length + 1 = k is explicit.
theorem equality_clique_ports {k : Nat} (a b : Fin k)
    (colors : List (Fin k)) (hsize : colors.length + 1 = k)
    (hd : colors.Nodup) (ha : a ∉ colors) (hb : b ∉ colors) : a = b := by
  by_cases heq : a = b
  · exact heq
  · exfalso
    have hnd : (a :: b :: colors).Nodup := by
      apply List.nodup_cons.mpr
      constructor
      · intro h
        rcases List.mem_cons.mp h with h | h
        · exact heq h
        · exact ha h
      · exact List.nodup_cons.mpr ⟨hb, hd⟩
    have hlen := nodup_length_le_of_subset (a :: b :: colors) (List.finRange k) hnd
      (fun c _ => List.mem_finRange c)
    simp only [List.length_cons, List.length_finRange] at hlen
    omega

-- The numerical charging step after the expander cut and gadget arguments.
theorem majority_charge (external internal minority original : Nat)
    (hminor : minority ≤ 8 * internal)
    (hbad : original ≤ external + minority) :
    original ≤ 8 * (external + internal) := by omega

-- j = k-1. From the cloud size and coloring soundness estimates, obtain
-- the reciprocal deletion-gap denominator for the partial-coloring step.
theorem deletion_gap (n m q k delta j : Nat)
    (hsize : n ≤ 8 * (1 + 4*j) * m)
    (hbad : m ≤ 1600 * k * delta * q) :
    n ≤ (12800 * k * delta * (1+4*j)) * q := by
  calc
    n ≤ 8 * (1 + 4*j) * m := hsize
    _ ≤ 8 * (1 + 4*j) * (1600*k*delta*q) := Nat.mul_le_mul_left _ hbad
    _ = (12800*k*delta*(1+4*j))*q := by
      rw [show 12800 = 8*1600 by decide]
      ac_rfl

-- Cross-multiplied corona soundness; independent of the graph/LP argument.
theorem corona_soundness (t d c k eta : Rat)
    (hd : 0 ≤ d) (hdk : d * k = t * (k - 1))
    (hc : k ≤ c * (1-eta)) :
    (d*c) * (k-1+eta) ≤ (t*(k-1))*(c-1) := by
  have hn := Rat.neg_le_neg hc
  have h := (Rat.add_le_add_left (c := c*k)).2 hn
  have hL : c*k + -(c*(1-eta)) = c*(k-1+eta) := by grind
  have hR : c*k + -k = k*(c-1) := by grind
  rw [hL, hR] at h
  have hh := Rat.mul_le_mul_of_nonneg_left h hd
  rw [← Rat.mul_assoc, ← Rat.mul_assoc, hdk] at hh
  exact hh

end FidomGapCritic
#print axioms FidomGapCritic.nodup_length_le_of_subset
#print axioms FidomGapCritic.equality_clique_ports
#print axioms FidomGapCritic.majority_charge
#print axioms FidomGapCritic.deletion_gap
#print axioms FidomGapCritic.corona_soundness
