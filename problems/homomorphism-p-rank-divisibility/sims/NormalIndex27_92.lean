import Std

/-! Finite monomial and exponent certificates for the accompanying analytic
normal-extraspecial index-27 theorem. No group classification or imported
linear algebra library is assumed by these scalar checks. -/
namespace NormalIndex27_92

abbrev Exp := Nat × Nat × Nat

def deg (a : Exp) : Nat := a.1 + a.2.1 + a.2.2

def add (a b : Exp) : Exp := (a.1+b.1, a.2.1+b.2.1, a.2.2+b.2.2)

def sub (a b : Exp) : Exp := (a.1-b.1, a.2.1-b.2.1, a.2.2-b.2.2)

def le (a b : Exp) : Bool := decide (a.1≤b.1 ∧ a.2.1≤b.2.1 ∧ a.2.2≤b.2.2)

def exps : List Exp := (List.range 3).flatMap fun i =>
  (List.range 3).flatMap fun j => (List.range 3).map fun k => (i,j,k)

def divisors (g : Exp) : List Exp := exps.filter fun a => le a g && decide (0 < deg a ∧ deg a < deg g)

def gamma : Exp := (2,2,1)

-- All three degree-five monomials have sixteen proper nonconstant divisors;
-- the transformed-coordinate proof in the note needs just gamma, while the
-- graded-lex leading-term proof works for all three.
theorem top_divisor_count : (exps.filter (fun a => deg a == 5)).map
    (fun g => (divisors g).length) = [16,16,16] := by decide

theorem explicit_divisors : (divisors gamma).length = 16 := by decide

theorem complement_closed : (divisors gamma).all
    (fun a => (divisors gamma).contains (sub gamma a) &&
      decide (add a (sub gamma a) = gamma ∧ sub gamma (sub gamma a) = a)) = true := by decide

-- A proper nonzero divisor and its complement are unique; no self-complement
-- exists at odd total degree. This gives the signed permutation on the top
-- anti-diagonal of the sixteen by sixteen minor.
theorem complement_unique : (divisors gamma).all (fun a =>
    (divisors gamma).all (fun b => decide
      ((add a b = gamma ↔ b = sub gamma a) ∧ add a a ≠ gamma))) = true := by decide

-- For the three-variable ring there are no degree >= 7 monomials.
-- An even total degree six is killed by skew-adjointness + alternation;
-- all allowed odd totals >= 4 are therefore exactly degree five.
theorem degree5_only : ∀ a b c : Fin 3,
    4 ≤ a.val+b.val+c.val → (a.val+b.val+c.val)%2 = 1 →
    a.val+b.val+c.val = 5 := by decide

theorem degree2_ring_no_high_odd : ∀ a b : Fin 3,
    4 ≤ a.val+b.val → (a.val+b.val)%2 = 1 → False := by decide

-- Main projection bound: s is half the extraspecial symplectic dimension,
-- at least eight when a rank-three summand survives in class >= 4.
theorem rank_three_exponent_strict (s : Nat) (hs : 8 ≤ s) :
    (s-8)^2 + 6*s + 3 < (s-1)^2 + 7 := by
  obtain ⟨t, rfl⟩ : ∃ t, s = t+8 := ⟨s-8, by omega⟩
  simp only [Nat.add_sub_cancel]
  -- Polynomial normalization via elementary multiplication identities.
  have he : t+8-1 = t+7 := by omega
  rw [he]
  simp only [Nat.pow_succ, Nat.pow_zero, Nat.add_mul, Nat.mul_add, Nat.one_mul]
  omega

-- If the moved component is larger, the remaining centralizer half-rank is
-- only smaller; this is the dimension comparison used before the exponent.
theorem centralizer_exponent_bound (s u a : Nat) (hu : 8 ≤ u)
    (h : a+u ≤ s) : a^2 ≤ (s-8)^2 := by
  have ha : a ≤ s-8 := by omega
  simpa only [Nat.pow_succ, Nat.pow_zero, Nat.one_mul] using Nat.mul_le_mul ha ha

-- The target interval is nonempty for the claimed k range, and the square
-- threshold is above both +7 and +8 when k >= 4.
theorem next_square_window (k : Nat) (hk : 4 ≤ k) :
    k^2+7 < (k+1)^2 ∧ k^2+8 < (k+1)^2 := by
  simp only [Nat.pow_succ, Nat.pow_zero, Nat.add_mul, Nat.mul_add, Nat.mul_one, Nat.one_mul]
  omega

#print axioms top_divisor_count
#print axioms explicit_divisors
#print axioms complement_closed
#print axioms complement_unique
#print axioms degree5_only
#print axioms degree2_ring_no_high_odd
#print axioms rank_three_exponent_strict
#print axioms centralizer_exponent_bound
#print axioms next_square_window
end NormalIndex27_92
