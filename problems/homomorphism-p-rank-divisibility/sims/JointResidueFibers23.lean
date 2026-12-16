import Std

def bitI (x : Bool) : Int := if x then 1 else 0

theorem gateProduct (x y : Bool) :
  bitI x * bitI y = bitI x + bitI y - bitI (x || y) := by
  cases x <;> cases y <;> decide

theorem sameFiberWeight (a b u : Int) :
  a*u + b - (a+b) = a*(u-1) := by grind

theorem replicatedCorrection (a u n : Int) (m : Int) (h : m ∣ n) :
    m ∣ n*(u-1)*a := by
  obtain ⟨k,hk⟩ := h
  exact ⟨k*(u-1)*a, by rw [hk]; grind⟩

-- A column having zeros below its pivot can be scaled by an explicit inverse.
theorem solvePivot (a b r v M : Int) (h : (a*v-1) % M = 0) :
  (b+a*(v*(r-b))-r)%M=0 := by
  have he : b+a*(v*(r-b))-r=(a*v-1)*(r-b) := by grind
  rw [he, Int.mul_emod, h]
  simp

-- A two-primary cyclic order is the lcm; the coefficient on its divisor diagonal
-- is gcd, so convolution in the raw divisor algebra has the hom count diagonal.
theorem gcdOfLcmFixed (a b : Nat) (h : Nat.lcm a b=b) : Nat.gcd a b=a := by
  have hd : a ∣ b := h ▸ Nat.dvd_lcm_left a b
  exact Nat.gcd_eq_left hd

#print axioms gateProduct
#print axioms sameFiberWeight
#print axioms replicatedCorrection
#print axioms solvePivot
#print axioms gcdOfLcmFixed
