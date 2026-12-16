import Std
import ExactReserve76

namespace MultiReserve28

def coinMass (ranks : List Nat) : Nat :=
  (ranks.map (fun r => 2^r)).sum

theorem high_mass_multiple (a : Nat) :
    ∀ ranks : List Nat, (∀ r ∈ ranks, a ≤ r) → 2^a ∣ coinMass ranks := by
  intro ranks
  induction ranks with
  | nil =>
      intro h
      simp [coinMass]
  | cons r rs ih =>
      intro h
      have hr : a ≤ r := h r (by simp)
      have hrs : ∀ x ∈ rs, a ≤ x := by
        intro x hx
        exact h x (by simp [hx])
      have hpow : 2^a ∣ 2^r := by
        refine ⟨2^(r-a), ?_⟩
        rw [← Nat.pow_add, Nat.add_sub_of_le hr]
      have htail : 2^a ∣ coinMass rs := ih hrs
      simpa [coinMass, List.map_cons, List.sum_cons] using Nat.dvd_add hpow htail

-- A low-rank inventory can refund any integral number of threshold-sized
-- high-token exchanges, provided its total mass is sufficient.
theorem extract_low_multiple (a n : Nat) (ranks : List Nat)
    (h : ∀ r ∈ ranks, r < a)
    (hs : n * 2^a ≤ coinMass ranks) :
    ∃ U V : List Nat,
      (ranks.map (fun r => 2^r)).Perm (U ++ V) ∧ U.sum = n * 2^a := by
  apply ExactReserve76.extract_multiple a n (ranks.map (fun r => 2^r))
  · intro x hx
    rcases List.mem_map.mp hx with ⟨r, hr, rfl⟩
    have hlt : r < a := h r hr
    exact ⟨r, Nat.le_of_lt hlt, rfl⟩
  · exact hs

#print axioms high_mass_multiple
#print axioms extract_low_multiple

end MultiReserve28
