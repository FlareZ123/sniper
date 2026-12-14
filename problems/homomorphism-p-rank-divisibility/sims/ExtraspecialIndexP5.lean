import Std

namespace ExtraspecialIndexP5

-- The two exponents in the index-p extension formula differ by
-- (b-1)(2s-b-1), in a subtraction-free form.
theorem exponentDifference (s b : Nat) (hb : 1 ≤ b) (hs : b ≤ s) :
    s^2 = (s-b)^2 + (2*s-1) + (b-1)*(2*s-b-1) := by
  obtain ⟨a, rfl⟩ : ∃ a : Nat, b = a+1 := ⟨b-1, by omega⟩
  obtain ⟨t, rfl⟩ : ∃ t : Nat, s = a+1+t := ⟨s-(a+1), by omega⟩
  have h1 : a+1+t-(a+1)=t := by omega
  have h2 : a+1-1=a := by omega
  have h3 : 2*(a+1+t)-1 = 2*a+2*t+1 := by omega
  have h4 : 2*(a+1+t)-(a+1)-1=a+2*t := by omega
  rw [h1,h2,h3,h4]
  have hc := Nat.mul_comm a t
  simp [Nat.pow_two, Nat.two_mul, Nat.add_mul, Nat.mul_add]
  omega

theorem lowerExponentStrict (s b : Nat) (hb : 2 ≤ b) (hs : b ≤ s) :
    (s-b)^2 + (2*s-1) < s^2 := by
  have h := exponentDifference s b (by omega) hs
  have hp : 0 < (b-1)*(2*s-b-1) := Nat.mul_pos (by omega) (by omega)
  omega

theorem highGapBound (r b : Nat) (hb : 2 ≤ b) (hs : b ≤ r+1) :
    (r+1-b)^2 + (2*(r+1)-1) ≤ r^2+2 := by
  have hr : r+1-b ≤ r-1 := by omega
  have hm := Nat.mul_le_mul hr hr
  have he : (r-1)^2+(2*(r+1)-1)=r^2+2 := by
    obtain ⟨a, rfl⟩ : ∃ a : Nat, r=a+1 := ⟨r-1, by omega⟩
    simp [Nat.pow_two, Nat.two_mul, Nat.add_mul, Nat.mul_add]
    omega
  simp [Nat.pow_two] at hm he ⊢
  omega

theorem residualExponent (r : Nat) (hr : 1 ≤ r) :
    (r-1)^2+3+(2*r+2)=r^2+6 := by
  obtain ⟨a, rfl⟩ : ∃ a : Nat, r=a+1 := ⟨r-1, by omega⟩
  simp [Nat.pow_two, Nat.two_mul, Nat.add_mul, Nat.mul_add]
  omega

theorem stabilizationSquare (s t : Nat) :
    (s+t)^2=s^2+2*s*t+t^2 := by
  have hc := Nat.mul_comm s t
  simp [Nat.pow_two,Nat.two_mul,Nat.add_mul,Nat.mul_add]
  omega

theorem shearExponentIdentity (s r : Nat) (h : r ≤ s) :
    r*r + 2*r*(s-r) + (s-r)^2 = s^2 := by
  obtain ⟨t, rfl⟩ : ∃ t : Nat, s=r+t := ⟨s-r, by omega⟩
  have hc := Nat.mul_comm r t
  simp [Nat.pow_two,Nat.two_mul,Nat.add_mul,Nat.mul_add]
  omega

#print axioms exponentDifference
#print axioms lowerExponentStrict
#print axioms highGapBound
#print axioms residualExponent
#print axioms stabilizationSquare
#print axioms shearExponentIdentity

end ExtraspecialIndexP5
