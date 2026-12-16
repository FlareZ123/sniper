import Std

namespace QuaternaryDirector

-- The cubic amplification factor is at least e^2/4 for e=t+3.
theorem oddAmplification (t : Nat) :
    3*(t+3)*(t+3) ≤ 12+8*(t+2)*(t+1) := by
  simp [Nat.add_mul, Nat.mul_add, Nat.mul_assoc]
  omega

-- The positive denominator gap underlying the strict telescoping comparison.
theorem oddTelescoping (j : Nat) :
    4*(j+1)*(j+2) < (2*j+3)*(2*j+3) := by
  have h : (2*j+3)*(2*j+3) = 4*(j*j)+12*j+9 := by
    simp [Nat.mul_add, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]
    omega
  rw [h]
  simp [Nat.add_mul, Nat.mul_add, Nat.mul_assoc]
  omega

-- A partial occupancy has at least 2M-1 preimage multiplicity.
theorem pairRepair (a b : Nat) (ha : 1 ≤ a) (hb : 1 ≤ b) :
    2*(a+b) ≤ 2+2*a*b := by
  obtain ⟨x, rfl⟩ : ∃ x, a=x+1 := ⟨a-1, by omega⟩
  obtain ⟨y, rfl⟩ : ∃ y, b=y+1 := ⟨b-1, by omega⟩
  simp [Nat.add_mul, Nat.mul_add, Nat.mul_assoc]
  omega

-- Swap degree after parameterizing M=L+x.
theorem swapIdentity (L j x : Int) :
    8*(j*(x+j)+(L-j)*(2*(L+x)-j))-7*(L+x)*L =
      (4*j-3*L)*(4*j-3*L)+x*(9*L-8*j) := by
  grind

-- At the parity-odd endpoint the remaining swap degree is at least 16/25 ML.
theorem oddEndpointDegree (x y : Nat) :
    16*(x+5)*(y+5) ≤ 25*(x+4)*(y+4) := by
  simp [Nat.add_mul, Nat.mul_add, Nat.mul_assoc]
  omega

-- The lower constants in the two parity cases exceed the tail threshold.
theorem evenRatio : 9*63 > 20*23 := by decide
theorem oddRatio : 9*88 > 20*37 := by decide
theorem evenSmall : 9*1792 > 20*495 := by decide
theorem oddSmall : 9*25902 > 20*3003 := by decide

-- The exceptional n=k=12 residue split; c3 is -1 or 2.
theorem boundary12 (c : Int) (h : c = -1 ∨ c = 2) :
    220+4*c > 0 ∧ 220+4*c+2*(94+4*c) > 0 ∧
      220+4*c-2*(94+4*c)>0 := by omega

#print axioms oddAmplification
#print axioms oddTelescoping
#print axioms pairRepair
#print axioms swapIdentity
#print axioms oddEndpointDegree
#print axioms evenRatio
#print axioms oddRatio
#print axioms evenSmall
#print axioms oddSmall
#print axioms boundary12
end QuaternaryDirector
