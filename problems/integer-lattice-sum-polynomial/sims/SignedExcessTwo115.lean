import Std

/-!
The signed binary excess-two family.  Bits n is the set of all binary
n-tuples, and sumBits explicitly sums over every tuple.  The family in
rank n+1 has multiplicity 3-n at a, and multiplicity one at each of
b_i and b_i+a.  Its signed character weight is defined by those literal
coordinate evaluations.

All-rank weight/enumerator identities are formalized.  The separate
theorem that the balanced nonnegative construction is optimal is an
analytic/combinatorial result in the manuscript, not asserted here.
No native_decide, sorry, or additional axiom is used.
-/

set_option maxRecDepth 10000
set_option maxHeartbeats 4000000

namespace SignedExcessTwo115

def Bits : Nat → Type
  | 0 => Unit
  | n + 1 => Bool × Bits n

def bitN : Bool → Nat
  | false => 0
  | true => 1

def bitI : Bool → Int
  | false => 0
  | true => 1

def xorB : Bool → Bool → Bool
  | false, b => b
  | true, false => true
  | true, true => false

def ones : (n : Nat) → Bits n → Nat
  | 0, _ => 0
  | n + 1, (b, bs) => ones n bs + bitN b

/-- Literal contribution of the positive columns b_i and b_i+a. -/
def pairHits : (n : Nat) → Bool → Bits n → Int
  | 0, _, _ => 0
  | n + 1, a, (b, bs) => pairHits n a bs + bitI b + bitI (xorB b a)

/-- Literal signed dot-product weight of the family. -/
def signedWeight (n : Nat) (a : Bool) (bs : Bits n) : Int :=
  pairHits n a bs - ((n : Int) - 3) * bitI a

theorem pairHits_false (n : Nat) :
    ∀ bs : Bits n, pairHits n false bs = ((2 * ones n bs : Nat) : Int) := by
  induction n with
  | zero =>
      intro bs
      rfl
  | succ n ih =>
      intro bs
      rcases bs with ⟨b, tail⟩
      cases b <;> simp only [pairHits, ones, bitI, bitN, xorB, ih] <;> omega

theorem pairHits_true (n : Nat) :
    ∀ bs : Bits n, pairHits n true bs = (n : Int) := by
  induction n with
  | zero =>
      intro bs
      rfl
  | succ n ih =>
      intro bs
      rcases bs with ⟨b, tail⟩
      cases b <;> simp only [pairHits, bitI, xorB, ih] <;> omega

theorem signedWeight_false (n : Nat) (bs : Bits n) :
    signedWeight n false bs = ((2 * ones n bs : Nat) : Int) := by
  unfold signedWeight
  rw [pairHits_false] <;> simp [bitI]

theorem signedWeight_true (n : Nat) (bs : Bits n) :
    signedWeight n true bs = 3 := by
  unfold signedWeight
  rw [pairHits_true]
  simp only [bitI]
  omega

theorem signedWeight_nonnegative (n : Nat) (a : Bool) (bs : Bits n) :
    0 ≤ signedWeight n a bs := by
  cases a
  · rw [signedWeight_false]
    omega
  · rw [signedWeight_true]
    decide

theorem total_signed_mass (n : Nat) :
    2 * (n : Int) - ((n : Int) - 3) = (n : Int) + 3 := by
  omega

theorem negative_mass_positive (n : Nat) (hn : 4 ≤ n) :
    0 < (n : Int) - 3 := by
  omega

/-- Multiplication-recursive rational power. -/
def power (x : Rat) : Nat → Rat
  | 0 => 1
  | n + 1 => power x n * x

/-- Sum over every binary n-tuple, without sampling or truncation. -/
def sumBits : (n : Nat) → (Bits n → Rat) → Rat
  | 0, f => f ()
  | n + 1, f =>
      sumBits n (fun bs => f (false, bs)) +
      sumBits n (fun bs => f (true, bs))

theorem sumBits_congr (n : Nat) (f g : Bits n → Rat)
    (h : ∀ bs, f bs = g bs) : sumBits n f = sumBits n g := by
  exact congrArg (sumBits n) (funext h)

theorem sumBits_mul (n : Nat) (c : Rat) (f : Bits n → Rat) :
    sumBits n (fun bs => c * f bs) = c * sumBits n f := by
  induction n with
  | zero => rfl
  | succ n ih =>
      simp only [sumBits, ih]
      grind

theorem sumBits_const (n : Nat) (c : Rat) :
    sumBits n (fun _ => c) = power 2 n * c := by
  induction n with
  | zero =>
      simp [sumBits, power]
  | succ n ih =>
      simp only [sumBits, ih, power]
      grind

theorem power_two_step (x : Rat) (k : Nat) :
    power x (2 * (k + 1)) = (x * x) * power x (2 * k) := by
  have he : 2 * (k + 1) = Nat.succ (Nat.succ (2 * k)) := by omega
  rw [he, power, power]
  grind

/-- The binomial enumerator, derived from literal Boolean character sums. -/
theorem even_weight_sum (n : Nat) (x : Rat) :
    sumBits n (fun bs => power x (2 * ones n bs)) = power (1 + x * x) n := by
  induction n with
  | zero => rfl
  | succ n ih =>
      change
        sumBits n (fun bs => power x (2 * ones n bs)) +
        sumBits n (fun bs => power x (2 * (ones n bs + 1))) =
          power (1 + x * x) n * (1 + x * x)
      have ht :
          sumBits n (fun bs => power x (2 * (ones n bs + 1))) =
          sumBits n (fun bs => (x * x) * power x (2 * ones n bs)) := by
        apply sumBits_congr
        intro bs
        exact power_two_step x (ones n bs)
      rw [ht, sumBits_mul, ih]
      grind

/-- Unnormalised sum over all 2^(n+1) characters of the signed family. -/
def numerator (n : Nat) (x : Rat) : Rat :=
  sumBits n (fun bs => power x (signedWeight n false bs).toNat) +
  sumBits n (fun bs => power x (signedWeight n true bs).toNat)

/-- The all-rank exact enumerator; signed weights are proved nonnegative above. -/
theorem numerator_formula (n : Nat) (x : Rat) :
    numerator n x = power (1 + x * x) n + power 2 n * power x 3 := by
  unfold numerator
  have hf :
      sumBits n (fun bs => power x (signedWeight n false bs).toNat) =
      sumBits n (fun bs => power x (2 * ones n bs)) := by
    apply sumBits_congr
    intro bs
    rw [signedWeight_false]
    apply congrArg (power x)
    omega
  have ht :
      sumBits n (fun bs => power x (signedWeight n true bs).toNat) =
      sumBits n (fun _ => power x 3) := by
    apply sumBits_congr
    intro bs
    rw [signedWeight_true] <;> simp
  rw [hf, ht, even_weight_sum, sumBits_const]

def normalized (n : Nat) (x : Rat) : Rat :=
  numerator n x / power 2 (n + 1)

/- The comparison construction is literal as well.  Its seven generator
columns in F_2^5 are 1, 2, 27, 4, 28, 8, 16, where bits have weights
1,2,4,8,16.  Its two-dimensional relation kernel has coordinate-type
multiplicities 3,2,2 and is therefore a nonnegative optimum by the
separate balanced-kernel theorem. -/

def positiveFiveWeight : Bits 5 → Nat
  | (a, (b, (c, (d, (e, _))))) =>
      bitN a + bitN b + bitN (xorB (xorB (xorB a b) d) e) +
      bitN c + bitN (xorB (xorB c d) e) + bitN d + bitN e

def positiveFiveNumerator (x : Rat) : Rat :=
  sumBits 5 (fun bs => power x (positiveFiveWeight bs))

theorem positiveFive_formula (x : Rat) :
    positiveFiveNumerator x =
      1 + 5 * power x 2 + 12 * power x 3 + 7 * power x 4 +
      4 * power x 5 + 3 * power x 6 := by
  simp only [positiveFiveNumerator, sumBits, positiveFiveWeight, bitN, xorB, power]
  grind

def positiveFiveNormalized (x : Rat) : Rat :=
  positiveFiveNumerator x / 32

/-- Exact, all-x comparison of two explicitly enumerated character systems. -/
theorem rank_five_difference_factor (x : Rat) :
    numerator 4 x - positiveFiveNumerator x =
      (x * x) * (1 - x) * (1 - x) * (1 + x) *
        (power x 3 + x * x + 3 * x - 1) := by
  rw [numerator_formula, positiveFive_formula]
  simp only [power]
  grind

theorem rank_five_signed_value :
    normalized 4 (1 / 4) = 99905 / 2097152 := by
  unfold normalized
  rw [numerator_formula]
  simp only [power]
  grind

theorem rank_five_positive_value :
    positiveFiveNormalized (1 / 4) = 6275 / 131072 := by
  unfold positiveFiveNormalized
  rw [positiveFive_formula]
  simp only [power]
  grind

/-- A strict rational counterexample to signed extension of the positive optimum. -/
theorem rank_five_counterexample :
    normalized 4 (1 / 4) < positiveFiveNormalized (1 / 4) := by
  rw [rank_five_signed_value, rank_five_positive_value]
  grind

end SignedExcessTwo115

#print axioms SignedExcessTwo115.signedWeight_false
#print axioms SignedExcessTwo115.signedWeight_true
#print axioms SignedExcessTwo115.signedWeight_nonnegative
#print axioms SignedExcessTwo115.numerator_formula
#print axioms SignedExcessTwo115.positiveFive_formula
#print axioms SignedExcessTwo115.rank_five_difference_factor
#print axioms SignedExcessTwo115.rank_five_counterexample

