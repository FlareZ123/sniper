import Lean

/- Scalar arithmetic used in the prime-localized cluster proof. -/
namespace DesaiPrimeClusterAgent7

theorem commonGridTransfer (a b c d l : Nat) (h : a*b=c*d)
    (hb : b ∣ l) : c ∣ a*l := by
  obtain ⟨k,hk⟩ := hb
  refine ⟨d*k, ?_⟩
  rw [hk, ← Nat.mul_assoc, h, Nat.mul_assoc]

theorem mandatoryMass (k t : Int) (hk : 5 ≤ k) (ht : t ≤ 4) :
    5*k+t-1 < k*(k+1) := by
  have hp := Int.mul_nonneg (by omega : 0 ≤ k-5) (by omega : 0 ≤ k+1)
  grind

theorem smallCountEven (r s : Int) (hr : r % 2 = 1) (hs : s % 2 = r % 2) :
    (s-1) % 2 = 0 := by omega

theorem twoRequiredSigns (z : Int) (hz : z=1 ∨ z= -1) :
    (-z)*(-(z*z)) ≠ -(z*z*z) := by
  rcases hz with h | h <;> rw [h] <;> decide

theorem centralPair (x y : Rat) (hx : 0 < x) (hxy : x*y=1) :
    2 ≤ x+y := by
  have hp : 0 ≤ (x-1)*(x-1) := by
    by_cases h : 0 ≤ x-1
    · exact Rat.mul_nonneg h h
    · have h' := Rat.mul_nonneg (by grind : 0 ≤ 1-x) (by grind : 0 ≤ 1-x)
      grind
  by_cases h : 2 ≤ x+y
  · exact h
  · have hn := Rat.mul_pos hx (by grind : 0 < 2-x-y)
    grind

#print axioms commonGridTransfer
#print axioms mandatoryMass
#print axioms smallCountEven
#print axioms twoRequiredSigns
#print axioms centralPair
end DesaiPrimeClusterAgent7
