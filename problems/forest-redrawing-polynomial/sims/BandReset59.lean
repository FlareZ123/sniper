import Std

/- Rectangular-end model of the ordered band exchange in A55's frame-reset
   proof. The two endpoints have matching side order on an orientable
   annulus. This file checks one end; the other is identical. The existence
   of the collar joining the ends is a separate topological argument. -/
namespace BandReset59

abbrev Point := Rat × Rat

def OldLane (y : Rat) (p : Point) : Prop := p.2 = y

def Stub (y t : Rat) (p : Point) : Prop :=
    (p.2 = y ∧ 0 ≤ p.1 ∧ p.1 ≤ t) ∨
    (p.1 = t ∧ 0 ≤ p.2 ∧ p.2 ≤ y)

theorem stub_avoids_later_old (y z t : Rat) (p : Point)
    (hyz : y < z) : Stub y t p → ¬ OldLane z p := by
  intro h ho
  unfold OldLane at ho
  rcases h with ⟨hp, _, _⟩ | ⟨_, _, hp⟩ <;> grind

theorem ordered_stubs_disjoint (y z t u : Rat) (p : Point)
    (hyz : y < z) (htu : t < u) : Stub y t p → ¬ Stub z u p := by
  intro h h'
  rcases h with ⟨h1,h2,h3⟩ | ⟨h1,h2,h3⟩ <;>
    rcases h' with ⟨k1,k2,k3⟩ | ⟨k1,k2,k3⟩ <;> grind

def StateLane {n : Nat} (y t : Fin n → Rat) (cut : Nat)
    (i : Fin n) (p : Point) : Prop :=
    if i.val < cut then Stub (y i) (t i) p else OldLane (y i) p

/-- Every prefix-redrawn state is collision-free, including intermediate
    states with some lanes still wholly in the old band. -/
theorem prefix_state_disjoint {n : Nat} (y t : Fin n → Rat) (cut : Nat)
    (hy : ∀ i j : Fin n, i < j → y i < y j)
    (ht : ∀ i j : Fin n, i < j → t i < t j)
    (i j : Fin n) (hij : i < j) (p : Point) :
    StateLane y t cut i p → ¬ StateLane y t cut j p := by
  have hy' := hy i j hij
  have ht' := ht i j hij
  have hij' : i.val < j.val := hij
  by_cases hi : i.val < cut <;> by_cases hj : j.val < cut
  · simp only [StateLane, hi, hj, ite_true]
    exact ordered_stubs_disjoint _ _ _ _ p hy' ht'
  · simp only [StateLane, hi, hj, ite_true, ite_false]
    exact stub_avoids_later_old _ _ _ p hy'
  · omega
  · simp only [StateLane, hi, hj, ite_false, OldLane]
    grind

/-- Increasing the cut changes no lane other than the next one. -/
theorem step_local {n : Nat} (y t : Fin n → Rat) (cut : Nat)
    (i : Fin n) (h : i.val ≠ cut) (p : Point) :
    StateLane y t (cut+1) i p ↔ StateLane y t cut i p := by
  have he : i.val < cut+1 ↔ i.val < cut := by omega
  unfold StateLane
  by_cases hh : i.val < cut
  · simp [hh, he.mpr hh]
  · have hh2 : ¬ i.val < cut+1 := fun h2 => hh (he.mp h2)
    simp [hh, hh2]

#print axioms stub_avoids_later_old
#print axioms ordered_stubs_disjoint
#print axioms prefix_state_disjoint
#print axioms step_local
end BandReset59
