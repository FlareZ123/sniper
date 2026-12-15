import Lean

namespace PS4Perturbation139

-- The one-unit transfer equation forces the removed leaf to be at the
-- opposite penultimate site (its geometric profile is -1/3).
theorem one_transfer (u v : Rat) (hu : u ≠ 1)
    (h : 2-2*u = (3/2 : Rat)*(1+u*v-u-v)) : v = -(1/3 : Rat) := by
  have hf : (1-u)*(1+3*v)=0 := by grind
  have hu' : 1-u ≠ 0 := by grind
  grind

-- Two endpoint additions are impossible given the uniform product bounds.
theorem two_transfer_positive (b z t : Rat)
    (hb : -(1/3 : Rat) ≤ b) (hz : z ≤ (1/27 : Rat))
    (ht : t ≤ (20/81 : Rat)) : 0 < 2-2*z+4*b-t := by
  grind

-- The ellipsoid bound gives 16*P <= 11+12*e, where e is the number
-- of positive endpoint coordinates and P the total positive mass.
theorem positive_mass (P e : Int) (he0 : 0 ≤ e) (he2 : e ≤ 2)
    (heP : e ≤ P) (h : 16*P ≤ 11+12*e) : P=e := by omega

-- The recurrence at a primitive cube root of unity admits a positive
-- step-four recurrence, with no possible late zeros.
theorem recurrence_step (a b c d e : Int)
    (h1 : d=c-b+3*a) (h2 : e=d-c+3*b) : e=2*b+3*a := by omega

theorem recurrence_positive (a b : Int) (ha : 0<a) (hb : 0<b) : 0<2*b+3*a := by omega

-- Nonzero residue factors at the two exceptional prefix lengths.
theorem exceptional_coeffs : (-4 : Int) ≠ 0 ∧ (-45 : Int) ≠ 0 := by decide

#print axioms one_transfer
#print axioms two_transfer_positive
#print axioms positive_mass
#print axioms recurrence_step
#print axioms recurrence_positive
#print axioms exceptional_coeffs

end PS4Perturbation139
