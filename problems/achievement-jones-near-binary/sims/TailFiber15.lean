import Std

namespace TailFiber15

-- Unary vertices in an active-prefix trie may be contracted. The remaining
-- finite full binary tree has at most 2^h leaves at split-height h.
inductive SplitTree where
  | leaf
  | branch (l r : SplitTree)

namespace SplitTree

def leaves : SplitTree → Nat
  | leaf => 1
  | branch l r => l.leaves + r.leaves

def height : SplitTree → Nat
  | leaf => 0
  | branch l r => max l.height r.height + 1

theorem leaves_le_pow (T : SplitTree) : T.leaves ≤ 2 ^ T.height := by
  induction T with
  | leaf => decide
  | branch l r hl hr =>
    simp only [leaves, height, Nat.pow_succ]
    have h₁ : 2 ^ l.height ≤ 2 ^ max l.height r.height :=
      Nat.pow_le_pow_right (by decide) (Nat.le_max_left _ _)
    have h₂ : 2 ^ r.height ≤ 2 ^ max l.height r.height :=
      Nat.pow_le_pow_right (by decide) (Nat.le_max_right _ _)
    omega

end SplitTree

-- Exact local accounting through two events. First event a gap annihilates
-- the only active prefix and cannot be followed by a second event.
inductive Trace where
  | noEvent
  | gap
  | overlap
  | overlapGap
  | overlapOverlap

def gaps : Trace → Nat
  | .gap | .overlapGap => 1
  | _ => 0

def overlaps : Trace → Nat
  | .overlap | .overlapGap => 1
  | .overlapOverlap => 2
  | _ => 0

def secondaryGaps : Trace → Nat
  | .overlapGap => 1
  | _ => 0

def secondaryOverlaps : Trace → Nat
  | .overlapOverlap => 1
  | _ => 0

def fiber (t : Trace) : Nat := 1 + overlaps t - gaps t

def ind (b : Bool) : Nat := if b then 1 else 0

theorem profile_zero (t : Trace) :
    ind (fiber t == 0) = gaps t - secondaryGaps t := by
  cases t <;> decide

theorem profile_two (t : Trace) :
    ind (fiber t == 2) = overlaps t - secondaryGaps t - 2 * secondaryOverlaps t := by
  cases t <;> decide

theorem profile_three (t : Trace) :
    ind (fiber t == 3) = secondaryOverlaps t := by
  cases t <;> decide

theorem profile_one (t : Trace) :
    (ind (fiber t == 1) : Int) =
      1 - (gaps t : Int) - (overlaps t : Int) +
        2 * (secondaryGaps t : Int) + (secondaryOverlaps t : Int) := by
  cases t <;> decide

-- Number of positive odd dyadic midpoints strictly below 14/15.
-- The analytic proof identifies this as floor((14*2^t+15)/30).
def midpointCount (t : Nat) : Nat := (14 * 2 ^ t + 15) / 30

theorem count_periodic_error (t : Nat) :
    midpointCount (t + 4) = midpointCount t + 7 * 2 ^ t := by
  unfold midpointCount
  rw [Nat.pow_add]
  change (14 * (2 ^ t * 16) + 15) / 30 = (14 * 2 ^ t + 15) / 30 + 7 * 2 ^ t
  omega

theorem count_seed :
    midpointCount 1 = 1 ∧ midpointCount 2 = 2 ∧
    midpointCount 3 = 4 ∧ midpointCount 4 = 7 := by decide

theorem two_pow_mod_five (j : Nat) : 2 ^ j % 5 ≠ 0 := by
  induction j with
  | zero => decide
  | succ j ih =>
    rw [Nat.pow_succ, Nat.mul_mod]
    change ((2 ^ j % 5) * 2) % 5 ≠ 0
    have hb : 2 ^ j % 5 < 5 := Nat.mod_lt _ (by decide)
    omega

-- Truncating the P3 overlap width to its first two terms gives
-- (882 * 2^j - 930) / (945 * 2^(3*j)). No finer dyadic equals it:
-- the numerator has a persistent factor-5 obstruction to divisibility.
theorem truncated_width_nondyadic (j u k : Nat) :
    882 * 2 ^ (j + u) ≠ 930 * 2 ^ u + 945 * k := by
  intro h
  have hn := two_pow_mod_five (j + u)
  omega

-- Unnormalized fractions use exact integer cross-multiplication. All
-- displayed denominators are positive; no floating or native_decide step.
abbrev Q := Int × Int
def q (n : Int) (d : Int := 1) : Q := (n,d)
def plus (x y : Q) : Q := (x.1*y.2+y.1*x.2,x.2*y.2)
def minus (x y : Q) : Q := (x.1*y.2-y.1*x.2,x.2*y.2)
def times (x y : Q) : Q := (x.1*y.1,x.2*y.2)
def over (x y : Q) : Q := (x.1*y.2,x.2*y.1)
abbrev qe (x y : Q) : Prop := x.1*y.2=y.1*x.2
local infixl:65 " +q " => plus
local infixl:65 " -q " => minus
local infixl:70 " *q " => times
local infixl:70 " /q " => over
local infix:50 " =q " => qe

-- Closed forms of the positive odd midpoint sums.
-- Each error residue (15*b_t - 7*2^t)/15 repeats after four steps.
def Sodd : Q := q 7 15 *q (q 1 2 /q (q 1 -q q 1 4)) +q
  (q 1 15 /q q 4 +q q 4 15 /q q 64) /q (q 1 -q q 1 256)
def Seven : Q := q 7 15 *q (q 1 4 /q (q 1 -q q 1 4)) +q
  (q 2 15 /q q 16 -q q 7 15 /q q 256) /q (q 1 -q q 1 256)

theorem midpoint_sums : Sodd =q q 254 765 ∧ Seven =q q 124 765 := by decide

theorem secondary_coefficients :
    q 4 15 *q Sodd =q q 1016 11475 ∧ q 14 15 *q Seven =q q 1736 11475 := by decide

def rawOverlapCoeff (b : Int) : Q := q (2*(b*b-2)) ((b*b-1)*(b*b-4))

theorem raw_coefficients :
    rawOverlapCoeff 4 =q q 7 45 ∧ rawOverlapCoeff 8 =q q 31 945 ∧
    rawOverlapCoeff 16 =q q 127 16065 ∧ rawOverlapCoeff 32 =q q 511 260865 := by decide

theorem p3_interaction_coefficients :
    (q (-127) 16065 +q q 1016 11475 /q q 63 =q q (-4699) 722925) ∧
    (q 127 16065 -q (q 1016 11475 +q q 2 *q q 1736 11475) /q q 63 =q q 1227 722925) ∧
    (q 1736 11475 /q q 63 =q q 1736 722925) := by decide

theorem denominator_positive :
    0 < Sodd.2 ∧ 0 < Seven.2 ∧ 0 < (rawOverlapCoeff 4).2 ∧
    0 < (rawOverlapCoeff 8).2 ∧ 0 < (rawOverlapCoeff 16).2 ∧
    0 < (rawOverlapCoeff 32).2 := by decide

#print axioms SplitTree.leaves_le_pow
#print axioms profile_zero
#print axioms profile_one
#print axioms profile_two
#print axioms profile_three
#print axioms count_periodic_error
#print axioms count_seed
#print axioms two_pow_mod_five
#print axioms truncated_width_nondyadic
#print axioms midpoint_sums
#print axioms secondary_coefficients
#print axioms raw_coefficients
#print axioms p3_interaction_coefficients
#print axioms denominator_positive

end TailFiber15
