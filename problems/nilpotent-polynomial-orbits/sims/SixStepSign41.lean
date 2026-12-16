import Std

namespace SixStepSign41

-- Twice the unique cubic through the first four orbit input/output pairs.
def P2 (A b x : Int) : Int :=
  2 - 4*x + (A-3)*x*(x-1) - 2*b*x*(x-1)*(x+1)

def coeff (b : Int) : Int := 32*b*b*b - 78*b + 43

-- First two Taylor expansions used in the A-adic restriction.
theorem first_taylor (A b : Int) :
  P2 A b A - 2 = A*(2*b-1) + A*A*(-4+(1-2*b)*A) := by
  unfold P2
  grind

theorem at_one (A b x : Int) :
  P2 A b x + 2 = (x-1)*(A-7-4*b) +
    (x-1)*(x-1)*(A-3-6*b-2*b*(x-1)) := by
  unfold P2
  grind

theorem at_neg_one (A b x : Int) :
  P2 A b x - 2*A = (x+1)*(5-3*A-4*b) +
    (x+1)*(x+1)*(A-3+6*b-2*b*(x+1)) := by
  unfold P2
  grind

-- Congruence elimination: if the sixth offset is divisible by A^2,
-- the integer coefficient below has to be divisible by A.
theorem coefficient_divisibility (A b u w k1 k2 k3 : Int)
    (h1 : 2*u = 2*b-1 + A*k1)
    (h2 : 2*w = u*(-7-4*b) + A*k2)
    (h3 : 0 = 2+w*(5-4*b) + A*k3) : A ∣ coeff b := by
  refine ⟨-(k1*(-7-4*b)*(5-4*b)+2*k2*(5-4*b)+4*k3), ?_⟩
  unfold coeff
  calc
    32*b*b*b - 78*b + 43 = 8+(2*b-1)*(-7-4*b)*(5-4*b) := by grind
    _ = 8+(2*u-A*k1)*(-7-4*b)*(5-4*b) := by grind
    _ = 8+(4*w-2*A*k2-A*k1*(-7-4*b))*(5-4*b) := by grind
    _ = A * (-(k1*(-7-4*b)*(5-4*b)+2*k2*(5-4*b)+4*k3)) := by grind

-- The coefficient cannot vanish in the positive-cubic case.
theorem coeff_bounds (b : Int) (hb : 2 ≤ b) : 0 < coeff b ∧ coeff b < 32*b*b*b := by
  unfold coeff
  have h0 : 0 ≤ (b-2)*(b-2) := Int.mul_nonneg (by omega) (by omega)
  have h1 : 0 ≤ b*((b-2)*(b-2)) := Int.mul_nonneg (by omega) h0
  grind

-- Modular residue of the sixth offset; the finite calculation in Python
-- enumerates all divisors of coeff b, not just prime powers.
def P (A b x : Int) : Int := P2 A b x / 2

def sixth (A b : Int) : Int := P A b (P A b (P A b A))

def candidates : List (Int × Int) := [
 (3,673), (4,593), (5,281), (7,10473), (10,17), (11,41777),
 (13,33), (13,121), (15,106873), (16,73), (16,593), (16,43289),
 (17,5377), (19,218049), (23,387593), (24,40049), (27,17),
 (27,36929), (27,627793), (28,233441), (31,481), (31,1977),
 (31,950937), (35,281), (35,4873), (35,1369313), (36,41),
 (36,1913), (36,78433), (39,1895209)]

theorem census_residues : candidates.all (fun (b,A) => sixth A b % (A*A*A) != 0) = true := by
  decide

#print axioms first_taylor
#print axioms at_one
#print axioms at_neg_one
#print axioms coefficient_divisibility
#print axioms coeff_bounds
#print axioms census_residues
end SixStepSign41
