import Std
namespace SparseAffine48

theorem transitive_gap (p q : Nat) (hp : p >= 3) (hq : q >= 3) :
    p*q + 1 <= 2*(q-1)*(2*p-2) := by
  obtain ⟨a, rfl⟩ : ∃ a : Nat, p = a+3 := ⟨p-3, by omega⟩
  obtain ⟨b, rfl⟩ : ∃ b : Nat, q = b+3 := ⟨q-3, by omega⟩
  have h1 : a+3-1 = a+2 := by omega
  have h2 : b+3-1 = b+2 := by omega
  have h3 : 2*(a+3)-2 = 2*a+4 := by omega
  rw [h2,h3]
  grind

theorem type_gap (p q : Nat) (hp : p >= 3) (hq : q >= 3)
    (hne : p ≠ 3 ∨ q ≠ 3) :
    3*(p*q-1) < 2*(q-1)*(4*p-6) := by
  obtain ⟨a, rfl⟩ : ∃ a : Nat, p = a+3 := ⟨p-3, by omega⟩
  obtain ⟨b, rfl⟩ : ∃ b : Nat, q = b+3 := ⟨q-3, by omega⟩
  have h1 : b+3-1 = b+2 := by omega
  have h2 : 4*(a+3)-6 = 4*a+6 := by omega
  have h3 : (a+3)*(b+3)-1 = a*b+3*a+3*b+8 := by
    simp only [Nat.add_mul,Nat.mul_add]; omega
  rw [h1,h2,h3]
  grind

theorem translation_gap_large (p q : Nat) (hp : p >= 9) (hq : q >= 3) :
    p*q-1 < 2*(q-1)*(p-2) := by
  obtain ⟨a, rfl⟩ : ∃ a : Nat, p = a+9 := ⟨p-9, by omega⟩
  obtain ⟨b, rfl⟩ : ∃ b : Nat, q = b+3 := ⟨q-3, by omega⟩
  have h1 : b+3-1 = b+2 := by omega
  have h2 : a+9-2 = a+7 := by omega
  rw [h1,h2]
  grind

theorem congruence_gap (b t : Nat) (hb : b >= 3) (ht : t >= 3)
    (hne : b ≠ 3 ∨ t ≠ 3) :
    b*t-1 < 2*(t-2)*(2*b-2) := by
  obtain ⟨a, rfl⟩ : ∃ a : Nat, b = a+3 := ⟨b-3, by omega⟩
  obtain ⟨c, rfl⟩ : ∃ c : Nat, t = c+3 := ⟨t-3, by omega⟩
  have h1 : c+3-2 = c+1 := by omega
  have h2 : 2*(a+3)-2 = 2*a+4 := by omega
  rw [h1,h2]
  grind

#print axioms transitive_gap
#print axioms type_gap
#print axioms translation_gap_large
#print axioms congruence_gap
end SparseAffine48
