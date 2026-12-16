import Std
set_option warningAsError true

namespace TripleCollisionBicirculant40

/-- A periodic correction of period multiplicity h cannot cancel a
single nonzero ternary digit in total mass. -/
theorem periodic_mass_zero (h d z : Int) (hh : 3≤h)
    (hd : -1≤d ∧ d≤1) (hz : d+h*z=0) : d=0 := by
  by_cases hz0 : z=0
  · simp [hz0] at hz
    exact hz
  · have hs : 1≤z ∨ z≤ -1 := by omega
    rcases hs with hs|hs
    · have h' := Int.mul_le_mul_of_nonneg_left hs (show 0≤h by omega)
      rw [Int.mul_one] at h'
      omega
    · have h' := Int.mul_le_mul_of_nonneg_left hs (show 0≤h by omega)
      rw [Int.mul_neg, Int.mul_one] at h'
      omega

/-- Equal ternary difference zero and parity of layer-sum digit force
an even trace. -/
theorem even_trace_from_layers (r s L : Int) (hd : r-s=0) (hL : r+s = -L) :
    L%2=0 := by omega

/-- In a square convolution over an odd-order group, all off-diagonal
ordered pairs contribute twice. If the total coefficient is even,
the unique diagonal contribution d*d must be even. A ternary d is zero. -/
theorem diagonal_square_parity (d paired : Int)
    (hd : d= -1 ∨ d=0 ∨ d=1) (h : (d*d+2*paired)%2=0) : d=0 := by
  rcases hd with hd|hd|hd <;> simp [hd] at * <;> omega

/-- For an odd modulus the doubling map is injective on residues:
if two doubled values are congruent, their original residues agree. -/
theorem odd_double_injective (n a b : Nat) (hn : n%2=1)
    (ha : a<n) (hb : b<n) (h : (2*a)%n=(2*b)%n) : a=b := by
  have hn0 : 0<n := by omega
  by_cases hab : a≤b
  · have h₁ : 2*a<n ∨ n≤2*a := by omega
    have h₂ : 2*b<n ∨ n≤2*b := by omega
    rcases h₁ with h₁|h₁ <;> rcases h₂ with h₂|h₂
    · rw [Nat.mod_eq_of_lt h₁, Nat.mod_eq_of_lt h₂] at h
      omega
    · have h₃ : 2*b-n<n := by omega
      rw [Nat.mod_eq_sub_mod h₂, Nat.mod_eq_of_lt h₃, Nat.mod_eq_of_lt h₁] at h
      omega
    · omega
    · have h₃ : 2*a-n<n := by omega
      have h₄ : 2*b-n<n := by omega
      rw [Nat.mod_eq_sub_mod h₁, Nat.mod_eq_of_lt h₃, Nat.mod_eq_sub_mod h₂,
        Nat.mod_eq_of_lt h₄] at h
      omega
  · have h₁ : 2*a<n ∨ n≤2*a := by omega
    have h₂ : 2*b<n ∨ n≤2*b := by omega
    rcases h₁ with h₁|h₁ <;> rcases h₂ with h₂|h₂
    · rw [Nat.mod_eq_of_lt h₁, Nat.mod_eq_of_lt h₂] at h
      omega
    · omega
    · have h₃ : 2*a-n<n := by omega
      rw [Nat.mod_eq_sub_mod h₁, Nat.mod_eq_of_lt h₃, Nat.mod_eq_of_lt h₂] at h
      omega
    · have h₃ : 2*a-n<n := by omega
      have h₄ : 2*b-n<n := by omega
      rw [Nat.mod_eq_sub_mod h₁, Nat.mod_eq_of_lt h₃, Nat.mod_eq_sub_mod h₂,
        Nat.mod_eq_of_lt h₄] at h
      omega

#print axioms periodic_mass_zero
#print axioms even_trace_from_layers
#print axioms diagonal_square_parity
#print axioms odd_double_injective
end TripleCollisionBicirculant40
