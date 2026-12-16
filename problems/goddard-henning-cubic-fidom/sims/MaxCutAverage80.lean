import Std

namespace MaxCutAverage80

def sden : Nat := 8000000000000000000000000000000
def d : Int := 16000000000000000000000000000000

def singleMax : List (Nat × Nat) := [
  (6397717529600000000000000000000,799994),
  (6399948989240000000000000000000,799994),
  (6188900104239171380000000000000,773994),
  (5740315675579774843505000000000,773994)]

def excessMax : List (Int × Int × Int) := [
  (-105260249032000000000000000000000000,-105260249032000000000000000000000000,
   -184189673040000000000000000000000000),
  (-270237873881440000000000000000000000,-2101535704355200000000000000000000,
   -224969066748960000000000000000000000),
  (-123134182588960000000000000000000000,-123134182588960000000000000000000000,
   -421844344047193920000000000000000000)]

theorem single_strict_bounds : singleMax.all (fun (a,b) =>
    decide (1000000*a ≤ b*sden)) = true := by decide

theorem pair_strict_bounds : excessMax.all (fun (a,b,c) =>
    decide (a ≤ -6*d ∧ b ≤ -6*d ∧ c ≤ -12*d)) = true := by decide

theorem budgets : 412997+386997=2*399997 ∧ 399997*5 < 2000000 := by decide

-- Integrally scaled budget averaging over an arbitrary equally sized pair
-- of matched/unmatched states and any number of ordinary states.
theorem average_budget (ordinary special : Nat) :
    399997*ordinary+412997*special+386997*special =
      399997*(ordinary+2*special) := by omega

-- In the coarse scaled excess certificate, reduce each endpoint budget
-- by 3 / 10^6. Here D is the probability polynomial denominator and
-- scores are scaled by 1000*D. This checks the algebra without floats.
theorem excess_tighten (s D b : Int) (h : 1000*s-b*1000*D ≤ -6*D) :
    1000000*s ≤ (1000*b-6)*1000*D := by
  have h' : 1000*s ≤ b*1000*D-6*D := by omega
  calc
    1000000*s = 1000*(1000*s) := by omega
    _ ≤ 1000*(b*1000*D-6*D) := Int.mul_le_mul_of_nonneg_left h' (by decide)
    _ = (1000*b-6)*1000*D := by
      simp only [Int.mul_sub, Int.sub_mul, Int.mul_assoc]
      ac_rfl

theorem prism_target : (10 : Nat) * 2 = 4 * 5 := by decide

#print axioms single_strict_bounds
#print axioms pair_strict_bounds
#print axioms budgets
#print axioms average_budget
#print axioms excess_tighten
#print axioms prism_target
end MaxCutAverage80
