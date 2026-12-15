import Std

namespace Franel144

-- Integer representatives of congruences in Z_(p)/(p^e).
def Cong (n a b : Int) : Prop := n ∣ a - b

theorem congTrans {n a b c : Int} (h₁ : Cong n a b) (h₂ : Cong n b c) : Cong n a c := by
  rcases h₁ with ⟨x, hx⟩
  rcases h₂ with ⟨y, hy⟩
  exact ⟨x+y, by grind⟩

theorem congMulLeft {n a b : Int} (c : Int) (h : Cong n a b) : Cong n (c*a) (c*b) := by
  rcases h with ⟨x, hx⟩
  exact ⟨c*x, by grind⟩

-- The cancellations in the normalized p >= 5 recurrence, for all p and R.
theorem normalizedSecond (p R a₁ a₂ : Int)
    (h₁ : Cong (p^3) a₁ (1+R*p+R^2*p^2))
    (h₂ : Cong (p^3) a₂ ((1-R*p+R*p^2)*a₁)) :
    Cong (p^3) a₂ (1+R*p^2) := by
  apply congTrans h₂
  apply congTrans (congMulLeft (1-R*p+R*p^2) h₁)
  exact ⟨R^2-R^3+R^3*p, by grind [Cong]⟩

theorem normalizedThird (p R a₂ a₃ : Int)
    (h₂ : Cong (p^3) a₂ (1+R*p^2))
    (h₃ : Cong (p^3) a₃ ((1-R*p^2)*a₂)) : Cong (p^3) a₃ 1 := by
  apply congTrans h₃
  apply congTrans (congMulLeft (1-R*p^2) h₂)
  exact ⟨-R^2*p, by grind [Cong]⟩

theorem normalizedStable (p R t a b : Int)
    (ha : Cong (p^3) a 1)
    (hb : Cong (p^3) b ((1-R*p^3*t)*a)) : Cong (p^3) b 1 := by
  apply congTrans hb
  apply congTrans (congMulLeft (1-R*p^3*t) ha)
  exact ⟨-R*t, by grind [Cong]⟩

-- Pascal recursion, with zeros at both ends of a row.
def pascalStep : List Nat → Nat → List Nat
  | [], a => [a]
  | b::bs, a => (a+b)::pascalStep bs b

def pascal : Nat → List Nat
  | 0 => [1]
  | n+1 => pascalStep (pascal n) 0

def choose (n k : Nat) : Nat := (pascal n).getD k 0

theorem stepLength (xs : List Nat) (a : Nat) : (pascalStep xs a).length = xs.length+1 := by
  induction xs generalizing a with
  | nil => rfl
  | cons b bs ih => simp [pascalStep, ih]

theorem pascalLength (n : Nat) : (pascal n).length = n+1 := by
  induction n with
  | zero => rfl
  | succ n ih => simp [pascal, stepLength, ih]

theorem stepHead (xs : List Nat) (a : Nat) : (pascalStep xs a).getD 0 0 = a+xs.getD 0 0 := by
  cases xs <;> simp [pascalStep]

theorem stepSucc (xs : List Nat) (a k : Nat) :
    (pascalStep xs a).getD (k+1) 0 = xs.getD k 0 + xs.getD (k+1) 0 := by
  induction xs generalizing a k with
  | nil => simp [pascalStep]
  | cons b bs ih =>
    cases k with
    | zero =>
      change (pascalStep bs b).getD 0 0 = b + bs.getD 0 0
      exact stepHead bs b
    | succ k => simpa [pascalStep] using ih b k

theorem chooseZeroZero : choose 0 0 = 1 := rfl

theorem chooseZeroSucc (k : Nat) : choose 0 (k+1) = 0 := by simp [choose, pascal]

theorem chooseSuccZero (n : Nat) : choose (n+1) 0 = choose n 0 := by
  unfold choose
  rw [pascal, stepHead, Nat.zero_add]

theorem choosePascal (n k : Nat) : choose (n+1) (k+1) = choose n k + choose n (k+1) := by
  unfold choose
  rw [pascal, stepSucc]

def franel (n R : Nat) : Nat := ((pascal n).map (fun a => a^R)).sum

-- Kernel-friendly modular powering: exponent p^m, not a huge exact power.
def towerMod (a p M : Nat) : Nat → Nat
  | 0 => a % M
  | m+1 => towerMod a p M m ^ p % M

theorem towerMod_correct (a p M m : Nat) : towerMod a p M m = a^(p^m) % M := by
  induction m with
  | zero => simp [towerMod]
  | succ m ih =>
    rw [towerMod, ih, Nat.pow_succ p m, Nat.pow_mul]
    exact (Nat.pow_mod (a^(p^m)) p M).symm

def rowResidue (n p m M : Nat) : Nat :=
  ((pascal n).map (fun a => (towerMod a p M m * (a % M)) % M)).sum % M

theorem sum_mod_congr (xs : List Nat) (M : Nat) (f g : Nat → Nat)
    (h : ∀ a, f a % M = g a % M) :
    (xs.map f).sum % M = (xs.map g).sum % M := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    simp only [List.map_cons, List.sum_cons]
    rw [Nat.add_mod (f a), Nat.add_mod (g a), h a, ih]

theorem rowResidue_correct (n p m M : Nat) : rowResidue n p m M = franel n (p^m+1) % M := by
  unfold rowResidue franel
  apply sum_mod_congr
  intro a
  rw [Nat.mod_mod, towerMod_correct, Nat.pow_succ]
  exact (Nat.mul_mod (a^(p^m)) a M).symm

-- Exact source-level counterexample to the fixed binary threshold.
-- The source claims valuation 42 for q=5,m=30; actual valuation is 31.
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem binaryResidue : rowResidue 31 2 30 (2^32) = 2^31 := by decide

theorem binaryActualResidue : franel 31 (2^30+1) % 2^32 = 2^31 := by
  rw [← rowResidue_correct]
  exact binaryResidue

theorem binaryExact : (2^31 ∣ franel 31 (2^30+1)) ∧ ¬ (2^32 ∣ franel 31 (2^30+1)) := by
  constructor
  · apply Nat.dvd_of_mod_eq_zero
    rw [← Nat.mod_mod_of_dvd _ (Nat.pow_dvd_pow 2 (show 31 ≤ 32 by decide)), binaryActualResidue]
  · intro h
    have hz := Nat.mod_eq_zero_of_dvd h
    rw [binaryActualResidue] at hz
    omega

theorem binaryNotClaimed : ¬ (2^42 ∣ franel 31 (2^30+1)) := by
  intro h
  have h' : 2^32 ∣ franel 31 (2^30+1) := Nat.dvd_trans (Nat.pow_dvd_pow 2 (by decide)) h
  have hz := Nat.mod_eq_zero_of_dvd h'
  rw [binaryActualResidue] at hz
  omega

-- Examples of the stronger odd-prime residue, computed by the same proven checker.
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem oddP5Q3M1 : rowResidue (5^3-1) 5 1 (5^7) = 5^7-5^4 := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem oddP3Q2M1 : rowResidue (3^2-1) 3 1 (3^5) = 3^5-4*3^3 := by decide

#print axioms pascalLength
#print axioms choosePascal
#print axioms binaryExact
#print axioms normalizedSecond
#print axioms normalizedThird
#print axioms normalizedStable
#print axioms towerMod_correct
#print axioms rowResidue_correct
#print axioms binaryNotClaimed
#print axioms oddP5Q3M1
#print axioms oddP3Q2M1

end Franel144
