import Std

namespace CodeOvercrowd112

/-! Exact combinatorial and rational identities used in the small-disk
Gaussian overcrowding law. The analytic Kac--Rice and divided-difference
estimates are proved separately in the manuscript. -/

def fact : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fact n

def prodFacts : Nat → Nat
  | 0 => 1
  | n+1 => prodFacts n * fact (n+1)

-- The reciprocal leading constant, with the factor 1/3 from the central
-- atom kept separate. invK n = product_{j=2}^{n+1} j^(j-1).
def invK : Nat → Nat
  | 0 => 1
  | n+1 => invK n * (n+2)^(n+1)

theorem factorial_ratio_clear (n : Nat) :
    prodFacts n * invK n = (fact (n+1))^n := by
  induction n with
  | zero => decide
  | succ n ih =>
    change (prodFacts n * fact (n+1)) * (invK n * (n+2)^(n+1)) = (fact (n+2))^(n+1)
    calc
      _ = (prodFacts n * invK n) * fact (n+1) * (n+2)^(n+1) := by ac_rfl
      _ = (fact (n+1))^n * fact (n+1) * (n+2)^(n+1) := by rw [ih]
      _ = (fact (n+1))^(n+1) * (n+2)^(n+1) := by rw [← Nat.pow_succ (fact (n+1)) n]
      _ = ((n+2)*fact (n+1))^(n+1) := by rw [Nat.mul_pow, Nat.mul_comm]
      _ = (fact (n+2))^(n+1) := rfl

theorem invK_pos (n : Nat) : 0 < invK n := by
  induction n with
  | zero => decide
  | succ n ih =>
    change 0 < invK n * (n+2)^(n+1)
    exact Nat.mul_pos ih (Nat.pow_pos (by omega))

theorem first_constants : invK 1 = 2 ∧ invK 2 = 18 ∧ invK 3 = 1152 ∧ invK 4 = 720000 := by decide

-- The higher falling factorial bounds the excess contribution from counts
-- strictly larger than the fixed order under consideration.
def falling (n : Nat) : Nat → Nat
  | 0 => 1
  | k+1 => falling n k * (n-k)

theorem falling_excess (n k : Nat) (h : k < n) :
    falling n k ≤ falling n (k+1) := by
  change falling n k ≤ falling n k * (n-k)
  have h1 : 1 ≤ n-k := by omega
  calc
    falling n k = falling n k * 1 := by simp
    _ ≤ falling n k * (n-k) := Nat.mul_le_mul_left _ h1

-- Exact formal series arithmetic through order s^3, s=r^2.
-- The three series have common denominator 24, cleared before replay.
def expCoeff : Nat → Int
  | 0 => 24
  | 1 => 24
  | 2 => 12
  | 3 => 4
  | _ => 0

def divExpCoeff : Nat → Int
  | 0 => 24
  | 1 => 12
  | 2 => 4
  | 3 => 1
  | _ => 0

def ratioCoeff : Nat → Int
  | 0 => 24
  | 1 => 12
  | 2 => 2
  | _ => 0

def conv (a b : Nat → Int) (j : Nat) : Int :=
  ((List.range (j+1)).map (fun i => a i * b (j-i))).sum

theorem mean_series : ∀ j : Fin 4,
    conv divExpCoeff ratioCoeff j.val = 24 * expCoeff j.val := by decide

-- The central branch has probability 1/3. Its noncentral factorial
-- second moment starts at s^3/9; the other branch is exponentially small.
-- Conditional mu and fac2 coefficients are scaled by 36. Mixing by 1/3
-- gives unconditional mean and second moment coefficients over 108.
def mu : Nat → Int
  | 1 => 18
  | 2 => 3
  | _ => 0

def fac2 : Nat → Int
  | 3 => 4
  | _ => 0

def totalMean (j : Nat) : Int := (if j=0 then 36 else 0)+mu j
def totalSecond (j : Nat) : Int := (if j=0 then 36 else 0)+3*mu j+fac2 j
def noncentralMean (j : Nat) : Int := mu j
def noncentralSecond (j : Nat) : Int := mu j+fac2 j
-- Clear denominator 108^2 = 11664 for the variance coefficients.
def totalVar (j : Nat) : Int := 108*totalSecond j-conv totalMean totalMean j
def noncentralVar (j : Nat) : Int := 108*noncentralSecond j-conv noncentralMean noncentralMean j

theorem total_variance_coefficients : totalVar 0=2592 ∧ totalVar 1=4536 ∧ totalVar 2=432 ∧ totalVar 3=324 := by decide

theorem noncentral_variance_coefficients : noncentralVar 0=0 ∧ noncentralVar 1=1944 ∧ noncentralVar 2=0 ∧ noncentralVar 3=324 := by decide

end CodeOvercrowd112

#print axioms CodeOvercrowd112.factorial_ratio_clear
#print axioms CodeOvercrowd112.invK_pos
#print axioms CodeOvercrowd112.first_constants
#print axioms CodeOvercrowd112.falling_excess
#print axioms CodeOvercrowd112.mean_series
#print axioms CodeOvercrowd112.total_variance_coefficients
#print axioms CodeOvercrowd112.noncentral_variance_coefficients
