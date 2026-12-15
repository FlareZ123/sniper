import Std

namespace PrimeBase49

def sign (e : Nat) : Int := if e % 2 = 0 then 1 else -1

def tri (e : Nat) : Nat := ((e + 1) / 2) % 2

-- All natural valuations, not a bounded e check.
theorem unweighted_local (e : Nat) :
    ((1 : Int) + 2 * (e : Int)) % 8 =
      (sign e + 4 * (tri e : Int)) % 8 := by
  unfold sign tri
  split <;> omega

-- Every q is 1 or -1 mod 8; j=(D/q).  These are the four
-- Euler-factor residues after the geometric sum is reduced.
def weightedLocal (qPlus jPlus : Bool) (e : Nat) : Int :=
  if qPlus then (if jPlus then 1 else 1 + 2 * (e : Int))
  else (if jPlus then 1 else sign e)

def jacSign (jPlus : Bool) (e : Nat) : Int := if jPlus then 1 else sign e

theorem weighted_local (qPlus jPlus : Bool) (e : Nat) :
    weightedLocal qPlus jPlus e % 8 =
      (jacSign jPlus e + (if qPlus && !jPlus then 4 * (tri e : Int) else 0)) % 8 := by
  cases qPlus <;> cases jPlus <;> simp [weightedLocal, jacSign, unweighted_local]

-- Explicit product rule for the two possible signs and triangular bits.
def pm (b : Bool) : Int := if b then 1 else -1

def bit (b : Bool) : Int := if b then 1 else 0

theorem two_factor_strip (s t a b : Bool) :
    ((pm s + 4 * bit a) * (pm t + 4 * bit b)) % 8 =
      (pm s * pm t + 4 * (bit a + bit b)) % 8 := by
  cases s <;> cases t <;> cases a <;> cases b <;> decide

-- Universal four-corner sign identity, with no probabilistic assumptions.
theorem four_corner (l a b c : Int) :
    l * (a*b*c-a-b+1) = l*((a-1)*(b-1)+a*b*(c-1)) := by
  -- A small ring calculation via the distributivity lemmas in core Lean.
  simp only [Int.sub_eq_add_neg, Int.mul_add, Int.add_mul, Int.mul_neg, Int.neg_mul,
    Int.mul_one, Int.one_mul]
  omega

-- Composite W=H_D R_D J_D(1) is even.  Here A at a strictly older
-- birth is either 0 or +/-2; the sign is irrelevant after multiplication
-- by the even W and an odd multiplier.
theorem old_pure_vanish (w sigma a : Int) (hw : w % 2 = 0)
    (ha : a = 0 ∨ a = 2 ∨ a = -2) : (2*sigma*w*a) % 8 = 0 := by
  obtain ⟨k, rfl⟩ : ∃ k : Int, w = 2*k := ⟨w/2, by omega⟩
  rcases ha with h | h | h <;> subst a
  · simp
  · rw [show 2*sigma*(2*k)*2 = (2*2*2)*(sigma*k) by ac_rfl]
    simp
  · rw [show 2*sigma*(2*k)*(-2) = (2*2*(-2))*(sigma*k) by ac_rfl]
    rw [show (2*2*(-2) : Int) = -8 by decide]
    rw [show (-8 : Int)*(sigma*k) = 8*(-(sigma*k)) by omega]
    simp

-- Encode the nine exhaustive relative birth categories:
-- 0 = before B, 1..7 = B..B+6, 8 = after B+6.
-- At an older selected exponent, +/-2 give the same residue for even W.
def age (k : Fin 9) (j : Fin 4) : Nat :=
  if k.val == 0 then 2 else
  if k.val <= 2*j.val+1 then
    if k.val == 2*j.val+1 then 1 else 2
  else 0

def aval (epsPlus : Bool) (a : Nat) : Int :=
  if a == 0 then 0 else if a == 1 then 1 else if epsPlus then 0 else 2

def strip (k : Fin 9) (mixed epsPlus deltaPlus sigmaThree : Bool) (w : Fin 4) : Int :=
  let sigma : Int := if sigmaThree then 3 else 1
  let W : Int := 2*w.val
  let S := aval epsPlus (age k 0) + aval epsPlus (age k 1) +
           aval epsPlus (age k 2) + aval epsPlus (age k 3)
  if mixed then 5*sigma*W*S else sigma*W*(2+5*(pm deltaPlus-1))*S

def boundary (k : Fin 9) (mixed epsPlus deltaPlus sigmaThree : Bool) (w : Fin 4) : Int :=
  let sigma : Int := if sigmaThree then 3 else 1
  let W : Int := 2*w.val
  let born := k.val == 1 || k.val == 3 || k.val == 5 || k.val == 7
  let olderOdd := k.val == 1 || k.val == 2 || k.val == 5 || k.val == 6
  if mixed then 5*sigma*W*bit born + 4*bit (olderOdd && !epsPlus)*((w.val%2 : Nat) : Int)
  else 4*bit (born && deltaPlus)*((w.val%2 : Nat) : Int)

-- Exact exhaustive boundary table.  The unbounded translation to these
-- nine categories is given in the manuscript (no finite order cutoff).
theorem boundary_table : ∀ (k : Fin 9) (m e d s : Bool) (w : Fin 4),
    strip k m e d s w % 8 = boundary k m e d s w % 8 := by
  decide

#print axioms unweighted_local
#print axioms weighted_local
#print axioms two_factor_strip
#print axioms four_corner
#print axioms old_pure_vanish
#print axioms boundary_table

end PrimeBase49
