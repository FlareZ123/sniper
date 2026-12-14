import Std

-- The single exceptional capacity chamber's normalized discriminant.
theorem exceptionalDiscriminant (x v : Int) (hx : 0 <= x) (hv : 0 <= v) :
    0 < 4*x*x - 12*x*(x+3+v) - 88*x + 9*(x+3+v)*(x+3+v) + 60*(x+3+v) - 92 := by
  have h1 : 0 <= (x-5)*(x-5) := by
    by_cases h : 0 <= x-5
    · exact Int.mul_nonneg h h
    · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)
  have h2 : 0 <= v*v := Int.mul_nonneg hv hv
  have h3 : 0 <= x*v := Int.mul_nonneg hx hv
  have h4 : 4*x*x - 12*x*(x+3+v) - 88*x + 9*(x+3+v)*(x+3+v) + 60*(x+3+v) - 92 =
      (x-5)*(x-5) + 144 + 9*(v*v) + 6*(x*v) + 114*v := by grind
  omega

-- Capacity follows from the index of the first cutoff element and gap sum.
theorem gapCapacity (m w x h t g : Nat)
    (firstIndex : w + 4 + x <= m + 1)
    (gapPartition : g + h + t + w = m + 1) : 4 + x <= g + h + t := by omega

#print axioms exceptionalDiscriminant
#print axioms gapCapacity
