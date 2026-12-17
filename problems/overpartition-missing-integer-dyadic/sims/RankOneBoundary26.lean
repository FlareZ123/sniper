import Lean
set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace RankOneBoundary26

def powMod (a n m : Nat) : Nat :=
  match n with
  | 0 => 1 % m
  | n + 1 => (a * powMod a n m) % m

def factMod (p n : Nat) : Nat :=
  match n with
  | 0 => 1 % p
  | n + 1 => ((n + 1) * factMod p n) % p

def halfFactorial (p : Nat) : Nat := factMod p ((p - 1) / 2)

def chiNegative (p q : Nat) : Bool :=
  powMod p ((q - 1) / 2) q == q - 1

def halfFactorialNegative (p : Nat) : Bool :=
  powMod (halfFactorial p) ((p - 1) / 2) p == p - 1

def zResidue (p q : Nat) : Nat :=
  if chiNegative p q then
    (q - (powMod p (q - 1 - (q - 1) / 4) q * halfFactorial q) % q) % q
  else powMod p (q - 1 - (q - 1) / 4) q

def kResidue (p q h : Nat) : Int :=
  ((h : Int) *
    ((if chiNegative p q then -(if halfFactorialNegative p then (-1 : Int) else 1) else 0)
      + 1 - (if zResidue p q = q - 1 then (-1 : Int) else 1))) % 4

def trialPrime (n : Nat) : Bool :=
  n >= 2 && (List.range (n - 2)).all (fun i =>
    let d := i + 2
    d == n || n % d != 0)

theorem primes : trialPrime 31 = true ∧ trialPrime 5521 = true ∧
    trialPrime 1511 = true ∧ trialPrime 113 = true := by decide

theorem inverse_powers :
    powMod 31 ((5521 - 1) / 4) 5521 *
      powMod 31 (5521 - 1 - (5521 - 1) / 4) 5521 % 5521 = 1 ∧
    powMod 1511 ((113 - 1) / 4) 113 *
      powMod 1511 (113 - 1 - (113 - 1) / 4) 113 % 113 = 1 := by decide

def isSquareMod7 (a : Nat) : Bool :=
  (List.range 7).any (fun x => x ^ 2 % 7 == a % 7)

theorem norm_171151 : 47^2 + 171151 * 7^2 = 2^23 := by decide
theorem norm_170743 : 149^2 + 170743 * 7^2 = 2^23 := by decide
theorem discriminants_large : 512 < 171151 ∧ 512 < 170743 := by decide

theorem factor_171151 : 31 * 5521 = 171151 := by decide
theorem factor_170743 : 1511 * 113 = 170743 := by decide

theorem residues_171151 : 171151 % 7 = 1 := by decide
theorem residues_170743 : 170743 % 7 = 6 := by decide

theorem square_residue_171151 : isSquareMod7 171151 = true := by decide
theorem nonsquare_residue_170743 : isSquareMod7 170743 = false := by decide

theorem chi_both_negative : chiNegative 31 5521 = true ∧ chiNegative 1511 113 = true := by decide

theorem z_values : zResidue 31 5521 = 5520 ∧ zResidue 1511 113 = 1 := by decide

theorem half_factorial_symbols : halfFactorialNegative 31 = false ∧ halfFactorialNegative 1511 = true := by decide

def legendreSign (a p : Nat) : Int :=
  if powMod a ((p - 1) / 2) p == p - 1 then -1 else 1

def reciprocityJacobi (p q P : Nat) : Int :=
  (if P % 4 == 3 then (-1 : Int) else 1) * legendreSign P p * legendreSign P q

theorem reciprocity_symbols :
    legendreSign 7 31 = 1 ∧ legendreSign 7 5521 = -1 ∧
    legendreSign 7 1511 = 1 ∧ legendreSign 7 113 = 1 := by decide

theorem reciprocity_jacobi_values :
    reciprocityJacobi 31 5521 7 = 1 ∧ reciprocityJacobi 1511 113 7 = -1 := by decide

def jacobiNegative7 (D : Nat) : Bool := powMod D 3 7 == 6

def rankOneBBit (D p q h : Nat) : Nat :=
  (1 + if (kResidue p q h % 2 == 1) && jacobiNegative7 D then 1 else 0) % 2

theorem opposite_jacobi_values :
    jacobiNegative7 171151 = false ∧ jacobiNegative7 170743 = true := by decide

theorem opposite_rank_one_B_bits :
    rankOneBBit 171151 31 5521 21 = 1 ∧
    rankOneBBit 170743 1511 113 21 = 0 := by decide

theorem same_K_residue : kResidue 31 5521 21 = 1 ∧ kResidue 1511 113 21 = 1 := by decide

theorem no_lower_norm (D U V h : Nat) (hD : 512 < D) (hV : 0 < V)
    (hh : h = 1 ∨ h = 3 ∨ h = 7) :
    U ^ 2 + D * V ^ 2 ≠ 2 ^ (h + 2) := by
  rcases hh with rfl | rfl | rfl
  · have hv2 : 1 ≤ V ^ 2 := Nat.one_le_pow 2 V hV
    have hdv : D ≤ D * V ^ 2 := by simpa using Nat.mul_le_mul_left D hv2
    omega
  · have hv2 : 1 ≤ V ^ 2 := Nat.one_le_pow 2 V hV
    have hdv : D ≤ D * V ^ 2 := by simpa using Nat.mul_le_mul_left D hv2
    omega
  · have hv2 : 1 ≤ V ^ 2 := Nat.one_le_pow 2 V hV
    have hdv : D ≤ D * V ^ 2 := by simpa using Nat.mul_le_mul_left D hv2
    omega

#print axioms primes
#print axioms norm_171151
#print axioms same_K_residue
#print axioms reciprocity_jacobi_values
#print axioms opposite_rank_one_B_bits
#print axioms no_lower_norm

end RankOneBoundary26
