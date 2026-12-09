import Lean
set_option maxRecDepth 10000

namespace ChebotarevCycleK3Agent108

-- Structurally recursive binary modular exponentiation; no external axioms.
def powModFuel : Nat → Nat → Nat → Nat → Nat
  | 0, _a, _e, m => 1 % m
  | fuel + 1, a, e, m =>
      if e = 0 then 1 % m else
        let z := powModFuel fuel a (e / 2) m
        if e % 2 = 0 then (z * z) % m else ((z * z) % m * (a % m)) % m

def powMod (a e m : Nat) : Nat := powModFuel (e + 1) a e m

def geomMod (q n m : Nat) : Nat :=
  match n with
  | 0 => 0
  | n + 1 => (geomMod q n m + powMod q n m) % m

def noDivisorsUpTo (n bound : Nat) : Bool :=
  (List.range (bound - 1)).all (fun j => n % (j + 2) != 0)

def PrimeSpec (n : Nat) : Prop :=
  2 ≤ n ∧ ∀ a b, n = a * b → a = 1 ∨ b = 1

theorem noDivisor_of_trialCheck {n bound d : Nat}
    (hcheck : noDivisorsUpTo n bound = true)
    (hd2 : 2 ≤ d) (hdb : d ≤ bound) : n % d ≠ 0 := by
  have hlt : d - 2 < bound - 1 := by omega
  have hmem : d - 2 ∈ List.range (bound - 1) := List.mem_range.mpr hlt
  have hval := (List.all_eq_true.mp hcheck) (d - 2) hmem
  have hval' : (n % d != 0) = true := by
    simpa [Nat.sub_add_cancel hd2] using hval
  exact of_decide_eq_true hval'

theorem trialCheck_prime {n bound : Nat}
    (hn : 2 ≤ n)
    (hlo : bound * bound ≤ n)
    (hhi : n < (bound + 1) * (bound + 1))
    (hcheck : noDivisorsUpTo n bound = true) : PrimeSpec n := by
  refine ⟨hn, ?_⟩
  intro a b hab
  by_cases ha : a = 1
  · exact Or.inl ha
  by_cases hb : b = 1
  · exact Or.inr hb
  have ha0 : a ≠ 0 := by
    intro h0
    rw [h0] at hab
    simp at hab
    omega
  have hb0 : b ≠ 0 := by
    intro h0
    rw [h0] at hab
    simp at hab
    omega
  have ha2 : 2 ≤ a := by omega
  have hb2 : 2 ≤ b := by omega
  rcases Nat.le_total a b with hab' | hba'
  · have hsmall : a ≤ bound := by
      by_cases hsmall : a ≤ bound
      · exact hsmall
      · have hba : bound + 1 ≤ a := by omega
        have hprod : (bound + 1) * (bound + 1) ≤ a * a := Nat.mul_le_mul hba hba
        have hsq : a * a ≤ n := by
          calc
            a * a ≤ a * b := Nat.mul_le_mul_left a hab'
            _ = n := hab.symm
        omega
    have hdiv := noDivisor_of_trialCheck hcheck ha2 hsmall
    have hmod : n % a = 0 := by rw [hab]; simp [Nat.mul_mod]
    exact False.elim (hdiv hmod)
  · have hsmall : b ≤ bound := by
      by_cases hsmall : b ≤ bound
      · exact hsmall
      · have hba : bound + 1 ≤ b := by omega
        have hprod : (bound + 1) * (bound + 1) ≤ b * b := Nat.mul_le_mul hba hba
        have hsq : b * b ≤ n := by
          calc
            b * b ≤ b * a := Nat.mul_le_mul_left b hba'
            _ = a * b := Nat.mul_comm b a
            _ = n := hab.symm
        omega
    have hdiv := noDivisor_of_trialCheck hcheck hb2 hsmall
    have hmod : n % b = 0 := by rw [hab]; simp [Nat.mul_comm, Nat.mul_mod]
    exact False.elim (hdiv hmod)

-- Exhaustive trial division through floor(sqrt n) certifies these primes.
example : 4 * 4 ≤ 17 ∧ 17 < 5 * 5 := by decide
example : 315 * 315 ≤ 99721 ∧ 99721 < 316 * 316 := by decide
example : 11 * 11 ≤ 137 ∧ 137 < 12 * 12 := by decide
example : noDivisorsUpTo 17 4 = true := by decide
example : noDivisorsUpTo 99721 315 = true := by decide
example : noDivisorsUpTo 137 11 = true := by decide
example : PrimeSpec 17 := by
  apply trialCheck_prime (n:=17) (bound:=4) (by decide) (by decide) (by decide) (by decide)
example : PrimeSpec 99721 := by
  apply trialCheck_prime (n:=99721) (bound:=315) (by decide) (by decide) (by decide) (by decide)
example : PrimeSpec 137 := by
  apply trialCheck_prime (n:=137) (bound:=11) (by decide) (by decide) (by decide) (by decide)
example : PrimeSpec 277 := by
  apply trialCheck_prime (n:=277) (bound:=16) (by decide) (by decide) (by decide) (by decide)
example : PrimeSpec 5 := by
  apply trialCheck_prime (n:=5) (bound:=2) (by decide) (by decide) (by decide) (by decide)
example : PrimeSpec 3 := by
  apply trialCheck_prime (n:=3) (bound:=1) (by decide) (by decide) (by decide) (by decide)
example : PrimeSpec 2 := by
  apply trialCheck_prime (n:=2) (bound:=1) (by decide) (by decide) (by decide) (by decide)

-- Exact-order test: d-th power is 1, and removing any prime factor of d
-- makes the power non-1. The accompanying PrimeSpec proofs certify the factors.
def exactOrderTest (a m d : Nat) (primeFactors : List Nat) : Bool :=
  (powMod a d m == 1) &&
    (primeFactors.all (fun ell => powMod a (d / ell) m != 1))

example : exactOrderTest 17 99721 1385 [5, 277] = true := by decide
example : exactOrderTest 99721 137 17 [17] = true := by decide
example : exactOrderTest 137 17 1 [] = true := by decide
example : exactOrderTest 99721 17 2 [2] = true := by decide
example : exactOrderTest 137 99721 16620 [2, 3, 5, 277] = true := by decide
example : exactOrderTest 17 137 68 [2, 17] = true := by decide

-- Congruences and exact 2-adic valuations (q-1 and r-1 have v2 exactly 3).
example : 17 % 8 = 1 := by decide
example : 99721 % 8 = 1 := by decide
example : 99721 % 16 = 9 := by decide
example : 137 % 8 = 1 := by decide
example : 137 % 16 = 9 := by decide
example : 99721 % 17 = 16 := by decide
example : 137 % 17 = 1 := by decide
example : 99720 = 2^3 * 3^2 * 5 * 277 := by decide
example : 136 = 2^3 * 17 := by decide

-- Higher-power residue conditions.
example : powMod 17 12465 99721 = 1 := by decide
example : powMod 137 49860 99721 = 1 := by decide
example : powMod 137 24930 99721 ≠ 1 := by decide
example : powMod 17 68 137 = 1 := by decide
example : powMod 17 34 137 ≠ 1 := by decide

-- Alternating-tree weights and their gcd with 8.
def lcmNat (a b : Nat) : Nat := a / Nat.gcd a b * b
def treeWeights : List Nat :=
  [lcmNat 68 1385, lcmNat 2 17, lcmNat 1 16620, 2 * 1, 1385 * 16620, 68 * 17]
def treeGcd : Nat := treeWeights.foldl Nat.gcd 8
example : treeWeights = [94180, 34, 16620, 2, 23018700, 1156] := by decide
example : treeWeights.all (fun w => w % 2 = 0) = true := by decide
example : treeGcd = 2 := by decide

-- Corrected group-count prefactor q^((p-1)f), with p=f=17.
def lambdaModEight : Nat :=
  (((137 % 8) * powMod 99721 272 8 % 8) *
    ((2 * geomMod 99721 289 8 - geomMod 99721 17 8) % 8)) % 8
example : geomMod 99721 289 8 = 1 := by decide
example : geomMod 99721 17 8 = 1 := by decide
theorem lambda_mod_eight : lambdaModEight = 1 := by decide
#print axioms lambda_mod_eight
#print axioms (trialCheck_prime (n:=99721) (bound:=315) (by decide) (by decide) (by decide) (by decide))

end ChebotarevCycleK3Agent108
