import Std

namespace RankLowAbelian89

theorem core_bound (r t z d : Nat) (ht : t ≤ r) (hd : 0 < d)
    (hz : t+d-1 ≤ z) : r+d-1 ≤ r-t+z := by omega

theorem boundary_core_bound (r t z d : Nat) (ht : t ≤ r) (hd : 1 < d)
    (hz : t+d-2 ≤ z) : r+d-1 ≤ r-t+z+1 := by omega

theorem determinant_to_cocycle (t s b d z : Nat)
    (hs : s ≤ t) (hd : 0 < d) (hb : s+d ≤ b+1)
    (hz : z=t-s+b) : t+d-1 ≤ z := by omega

theorem jordan_unit (p u v : Nat) (hp : 1 < p) (hu : 0 < u) (hv : 0 < v) :
    ¬ p ∣ p^u+p^v-1 := by
  have h1 : p ∣ p^u := by
    obtain ⟨k,rfl⟩ : ∃ k, u=k+1 := ⟨u-1, by omega⟩
    rw [Nat.pow_succ]; exact Nat.dvd_mul_left _ _
  have h2 : p ∣ p^v := by
    obtain ⟨k,rfl⟩ : ∃ k, v=k+1 := ⟨v-1, by omega⟩
    rw [Nat.pow_succ]; exact Nat.dvd_mul_left _ _
  intro h
  have hpos : 0 < p^u+p^v := Nat.add_pos_left (Nat.pow_pos (by omega)) _
  have heq : (p^u+p^v-1)+1=p^u+p^v := by omega
  have hm : p ∣ (p^u+p^v-1)+1 := by rw [heq]; exact Nat.dvd_add h1 h2
  rw [Nat.dvd_iff_mod_eq_zero] at h hm
  rw [Nat.add_mod, h, Nat.zero_add] at hm
  have hlt : 1 < p := hp
  rw [Nat.mod_eq_of_lt hlt, Nat.mod_eq_of_lt hlt] at hm
  omega

theorem mixed_unit (p a b : Nat) (hp : 2 < p) :
    ¬ p ∣ p*a+p*b+(p-2) := by
  rw [Nat.dvd_iff_mod_eq_zero, Nat.add_mod, Nat.add_mod]
  have hlt : p-2 < p := by omega
  simp [Nat.mod_eq_of_lt hlt]
  omega

theorem tuple_identity (u b : Nat) (hu : 2 ≤ u) :
    1+(u-1)*(1+2*b)+(u-1)*(u-2)*b = u*(1+(u-1)*b) := by
  obtain ⟨k,rfl⟩ : ∃ k, u=k+2 := ⟨u-2, by omega⟩
  simp
  grind

#print axioms core_bound
#print axioms boundary_core_bound
#print axioms determinant_to_cocycle
#print axioms jordan_unit
#print axioms mixed_unit
#print axioms tuple_identity
end RankLowAbelian89
