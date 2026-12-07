import Std

/-! Arithmetic part of the multiplication-chain decomposition. The vector-space
filtration and completeness of the finite C++ search are proved separately in
prose. All declarations below use the ordinary Lean kernel, not native_decide. -/
namespace ChainDecomposition39

def chainCounts : List Int → List Int
  | [] => []
  | x :: xs => (x - 2 * xs.headD 0 + xs.tail.headD 0) :: chainCounts xs

def weightedCount : List Int → Int
  | [] => 0
  | x :: xs => x + xs.sum + weightedCount xs

-- The total number of chains telescopes to the first dimension drop.
theorem chain_count (ds : List Int) :
    (chainCounts ds).sum = ds.headD 0 - ds.tail.headD 0 := by
  induction ds with
  | nil => simp [chainCounts]
  | cons x xs ih =>
    simp only [chainCounts, List.sum_cons, ih, List.headD_cons, List.tail_cons]
    omega

-- Summing chain lengths counts the original dimension.
theorem total_chain_length (ds : List Int) :
    weightedCount (chainCounts ds) = ds.headD 0 := by
  induction ds with
  | nil => simp [chainCounts, weightedCount]
  | cons x xs ih =>
    simp only [chainCounts, weightedCount, chain_count, ih, List.headD_cons]
    omega

theorem two_chains_six (a b : Nat) (ha : b ≤ a) (hb : 0 < b)
    (hs : a + b = 6) : (a = 5 ∧ b = 1) ∨ (a = 4 ∧ b = 2) ∨ (a = 3 ∧ b = 3) := by
  omega

theorem two_chains_five (a b : Nat) (ha : b ≤ a) (hb : 0 < b)
    (hs : a + b = 5) : (a = 4 ∧ b = 1) ∨ (a = 3 ∧ b = 2) := by
  omega

-- Non-ground slopes split into free PGL2(2) x Frobenius orbits.
theorem generator_count : (2^13 - 2 : Nat) = 105 * 6 * 13 := by decide
-- For two equal length-3 chains, exactly 5 non-ground slope orbits
-- correspond to rank-deficient sums: ratios of independent P2 elements.
theorem equal_chain_cases : (2^13 - 2 : Nat) / 6 - 5 = 1360 := by decide
-- For chains of lengths 4,2, u is taken modulo the dimension-3 space P2;
-- exactly four cosets produce rank-deficient sums.
theorem unequal_chain_cases : (2^13 : Nat) / 2^3 - 4 = 1020 := by decide

def bitDegree (x : Nat) : Nat := x.log2

def polyRemFuel (y : Nat) : Nat → Nat → Nat
  | 0, x => x
  | fuel + 1, x =>
    if y = 0 ∨ x = 0 ∨ bitDegree x < bitDegree y then x
    else polyRemFuel y fuel (x ^^^ (y <<< (bitDegree x - bitDegree y)))

def polyRem (x y : Nat) : Nat := polyRemFuel y 14 x

def monicDivisors : List Nat := (List.range 126).map (· + 2)

theorem modulus_no_small_factor :
    monicDivisors.all (fun d => polyRem 8219 d != 0) = true := by decide

#print axioms chain_count
#print axioms total_chain_length
#print axioms two_chains_six
#print axioms two_chains_five
#print axioms generator_count
#print axioms equal_chain_cases
#print axioms unequal_chain_cases
#print axioms modulus_no_small_factor

end ChainDecomposition39
