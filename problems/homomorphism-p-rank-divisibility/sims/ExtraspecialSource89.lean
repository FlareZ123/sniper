import Std

namespace ExtraspecialSource89

theorem square_ge_twice_sub_one (a : Nat) (ha : 1 ≤ a) : 2*a-1 ≤ a*a := by
  obtain ⟨x,rfl⟩ : ∃ x : Nat, a=x+1 := ⟨a-1, by omega⟩
  simp only [Nat.add_mul, Nat.mul_add, Nat.one_mul, Nat.mul_one]
  omega

theorem symplectic_nondegenerate_bound (a b h : Nat) (ha : 1 ≤ a) (hh : h ≤ b) :
    2*a+h-1 ≤ a*(a+2*b) := by
  have hsq := square_ge_twice_sub_one a ha
  have hm : 2*b ≤ a*(2*b) := by
    simpa using Nat.mul_le_mul_right (2*b) ha
  rw [Nat.mul_add]
  omega

theorem orthogonal_nondegenerate_bound (a b : Nat) (ha : 1 ≤ a) (hb : 1 ≤ b) :
    2*a+b-1 ≤ a*(a+2*b-1) := by
  obtain ⟨x,rfl⟩ : ∃ x : Nat, a=x+1 := ⟨a-1, by omega⟩
  obtain ⟨y,rfl⟩ : ∃ y : Nat, b=y+1 := ⟨b-1, by omega⟩
  have heq : x+1+2*(y+1)-1=x+2*y+2 := by omega
  rw [heq]
  simp only [Nat.mul_add, Nat.add_mul, Nat.one_mul, Nat.mul_one]
  omega

theorem symplectic_generator_budget (m : Nat) (hm : 2 ≤ m) :
    2*m ≤ m*m+2 := by
  obtain ⟨x,rfl⟩ : ∃ x : Nat, m=x+2 := ⟨m-2, by omega⟩
  simp only [Nat.add_mul, Nat.mul_add]
  omega

theorem orthogonal_generator_budget (m : Nat) (hm : 2 ≤ m) :
    2*m+m ≤ m*m+3 := by
  obtain ⟨x,rfl⟩ : ∃ x : Nat, m=x+2 := ⟨m-2, by omega⟩
  simp only [Nat.add_mul, Nat.mul_add]
  omega

theorem plateau (d j k a z t : Nat) (hjk : j+k=d) (hj : 1 ≤ j) (hk : 1 ≤ k)
    (ha : j-1 ≤ a) (hz : t+(k-1) ≤ z) :
    d-2 ≤ z-t+a := by omega

theorem small_rank_plateau (d j k a z t : Nat) (hjk : j+k=d) (hj : 1 ≤ j)
    (ha : j-1 ≤ a) (hz : t+k ≤ z) : d-1 ≤ z-t+a := by omega

theorem symplectic_strict_boundary (m b : Nat) (hm : 1 ≤ m) (hb : b<m) :
    2*m-1+b*b ≤ m*m := by
  have hsq : b*b ≤ (m-1)*(m-1) := Nat.mul_le_mul (by omega) (by omega)
  obtain ⟨x,rfl⟩ : ∃ x : Nat, m=x+1 := ⟨m-1, by omega⟩
  have heq : x+1-1=x := by omega
  rw [heq] at hsq
  simp only [Nat.add_mul, Nat.mul_add, Nat.one_mul, Nat.mul_one]
  omega

theorem orthogonal_strict_boundary (m b : Nat) (hm : 3 ≤ m) (hb : b+2 ≤ m) :
    2*m-1+b*(b-1) ≤ m*(m-1) := by
  have hsq : b*(b-1) ≤ (m-2)*(m-3) := Nat.mul_le_mul (by omega) (by omega)
  obtain ⟨x,rfl⟩ : ∃ x : Nat, m=x+3 := ⟨m-3, by omega⟩
  have h1 : x+3-1=x+2 := by omega
  have h2 : x+3-2=x+1 := by omega
  have h3 : x+3-3=x := by omega
  rw [h2,h3] at hsq
  rw [h1]
  simp only [Nat.add_mul, Nat.mul_add, Nat.one_mul, Nat.mul_one] at *
  omega

theorem restriction_strict (q s h zs t : Nat) (hq : 0 < q)
    (hgain : q*s+zs ≤ q*h+t) (hstrict : t<zs) : s<h := by
  by_cases hh : s<h
  · exact hh
  · have hmul : q*h ≤ q*s := Nat.mul_le_mul_left q (by omega)
    omega

theorem cyclic_orbit_no_cancellation (p N : Nat) (hp : 3 ≤ p)
    (hN : N%p=0 ∨ N%p=1) : (1+N)%p ≠ 0 := by
  rw [Nat.add_mod]
  rw [Nat.mod_eq_of_lt (show 1<p by omega)]
  cases hN with
  | inl h => rw [h]; simp; omega
  | inr h => rw [h]; have ht : 1+1<p := by omega
             rw [Nat.mod_eq_of_lt ht]; decide

#print axioms square_ge_twice_sub_one
#print axioms symplectic_nondegenerate_bound
#print axioms orthogonal_nondegenerate_bound
#print axioms symplectic_generator_budget
#print axioms orthogonal_generator_budget
#print axioms plateau
#print axioms small_rank_plateau
#print axioms symplectic_strict_boundary
#print axioms orthogonal_strict_boundary
#print axioms restriction_strict
#print axioms cyclic_orbit_no_cancellation

end ExtraspecialSource89
