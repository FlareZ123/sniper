import Std

namespace PQLocalGap55

-- Vertex cover deletion leaves the other vertices independent.
theorem residual_independent {V : Type} (adj : V → V → Prop) (Z C : V → Prop)
    (cover : ∀ u v, Z u → Z v → adj u v → C u ∨ C v) :
    ∀ u v, Z u → ¬ C u → Z v → ¬ C v → ¬ adj u v := by
  intro u v zu ncu zv ncv e
  rcases cover u v zu zv e with hu|hv
  · exact ncu hu
  · exact ncv hv

-- Canonical excluded-color pinning: after fixed and opposite-side bans,
-- vertices selected for pinning form an independent set and every other
-- variable neighbor avoids the chosen color.
theorem safe_pin {V C : Type} [DecidableEq V] [DecidableEq C]
    (adj : V → V → Prop) (P : V → Bool) (col : V → C) (t : C)
    (proper : ∀ u v, adj u v → col u ≠ col v)
    (indep : ∀ u v, adj u v → P u = true → P v = true → False)
    (banL : ∀ u v, adj u v → P u = true → P v = false → col v ≠ t)
    (banR : ∀ u v, adj u v → P u = false → P v = true → col u ≠ t) :
    ∀ u v, adj u v → (if P u then t else col u) ≠ (if P v then t else col v) := by
  intro u v e
  cases hu : P u <;> cases hv : P v
  · simpa [hu,hv] using proper u v e
  · simpa [hu,hv] using banR u v e hu hv
  · simpa [hu,hv] using (Ne.symm (banL u v e hu hv))
  · exact False.elim (indep u v e hu hv)

-- The cover color is checked against every neighboring palette group in its
-- own local block, using the same fixed color at both boundary transfers.
theorem cover_edges_checked {V C : Type} (adj : V → V → Prop)
    (K A B S : V → Prop) (col : V → C)
    (exhaust : ∀ z v, K z → adj z v → K v ∨ A v ∨ B v ∨ S v)
    (kk : ∀ z v, K z → K v → adj z v → col z ≠ col v)
    (ka : ∀ z v, K z → A v → adj z v → col z ≠ col v)
    (kb : ∀ z v, K z → B v → adj z v → col z ≠ col v)
    (ks : ∀ z v, K z → S v → adj z v → col z ≠ col v) :
    ∀ z v, K z → adj z v → col z ≠ col v := by
  intro z v hz e
  rcases exhaust z v hz e with h|h|h|h
  · exact kk z v hz h e
  · exact ka z v hz h e
  · exact kb z v hz h e
  · exact ks z v hz h e

-- For a crossing between a left-assigned z and a right-assigned z', the
-- left endpoint sees the first right common-color witness w.
theorem cross_assigned_before {z w r ez hz hw hr : Nat}
    (hzord : z < w) (hwr : w < r) (reach : r ≤ ez)
    (edgeheight : hz < hr) (rightlow : hr < hw) : w ≤ ez ∧ hz < hw := by omega

theorem cross_assigned_after {w z q ew hw hz : Nat}
    (hwz : w < z) (hzq : z < q) (reach : q ≤ ew)
    (high : hw < hz) : z ≤ ew ∧ hw < hz := by omega

-- A boundary gap belongs to the right run's original-anchor block.
theorem boundary_charge {p z q r : Nat} (hpz : p < z) (hzq : z < q) (hqr : q ≤ r) :
    ¬ z ≤ p ∧ p < z ∧ z ≤ r := by omega

theorem local_branch_load {incoming outgoing internal k : Nat}
    (h : incoming + outgoing + internal ≤ k) :
    incoming ≤ k ∧ outgoing ≤ k ∧ internal ≤ k ∧ incoming+outgoing ≤ k := by omega

#print axioms residual_independent
#print axioms safe_pin
#print axioms cover_edges_checked
#print axioms cross_assigned_before
#print axioms cross_assigned_after
#print axioms boundary_charge
#print axioms local_branch_load
end PQLocalGap55
