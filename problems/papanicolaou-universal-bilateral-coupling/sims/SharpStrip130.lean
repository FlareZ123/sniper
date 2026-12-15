import Std

namespace SharpStrip130

inductive Tree where
  | minusTwo
  | plusOne
  | fork (left right : Tree)
  deriving Repr, DecidableEq

def leaves : Tree → Nat
  | .minusTwo => 1
  | .plusOne => 1
  | .fork a b => leaves a + leaves b

def negLeaves : Tree → Nat
  | .minusTwo => 1
  | .plusOne => 0
  | .fork a b => negLeaves a + negLeaves b

def posLeaves : Tree → Nat
  | .minusTwo => 0
  | .plusOne => 1
  | .fork a b => posLeaves a + posLeaves b

def internal : Tree → Nat
  | .minusTwo => 0
  | .plusOne => 0
  | .fork a b => internal a + internal b + 1

def frequency : Tree → Int
  | .minusTwo => -2
  | .plusOne => 1
  | .fork a b => frequency a + frequency b

theorem leaf_split (t : Tree) : leaves t = negLeaves t + posLeaves t := by
  induction t with
  | minusTwo => decide
  | plusOne => decide
  | fork a b ha hb => simp only [leaves, negLeaves, posLeaves]; omega

theorem frequency_identity (t : Tree) : frequency t = (leaves t : Int) - 3 * (negLeaves t : Int) := by
  induction t with
  | minusTwo => decide
  | plusOne => decide
  | fork a b ha hb => simp only [frequency, leaves, negLeaves]; omega

theorem internal_identity (t : Tree) : internal t + 1 = leaves t := by
  induction t with
  | minusTwo => decide
  | plusOne => decide
  | fork a b ha hb => simp only [internal, leaves]; omega

theorem return_counts (t : Tree) (h : frequency t = 0) :
    leaves t = 3 * negLeaves t ∧ posLeaves t = 2 * negLeaves t ∧ 0 < negLeaves t := by
  have h1 := frequency_identity t
  have h2 := leaf_split t
  have h3 := internal_identity t
  omega

theorem return_root_denominator_counts (t : Tree) (h : frequency t = 0) :
    internal t - 1 = 3 * negLeaves t - 2 := by
  have h1 := (return_counts t h).1
  have h2 := internal_identity t
  omega


-- Degree-indexed dynamic lists of ordered full binary trees, with two
-- possible leaf labels. Degree n+1 uses all positive splits i+1,n-i.
def degreeLists : Nat → List (List Tree)
  | 0 => [[]]
  | n+1 =>
    let prev := degreeLists n
    let next := if n = 0 then [Tree.minusTwo, Tree.plusOne] else
      (List.range n).flatMap (fun i =>
        (prev[i+1]?.getD []).flatMap (fun a =>
          (prev[n-i]?.getD []).map (fun b => Tree.fork a b)))
    prev ++ [next]

def trees (n : Nat) : List Tree := (degreeLists n)[n]?.getD []

def returns (n : Nat) : List Tree := (trees n).filter (fun t => frequency t == 0)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem exact_low_degree_counts : (returns 3).length = 6 ∧ (returns 6).length = 630 := by decide

-- Sum of frequencies over every node; the first correction in the
-- product of inverse Fourier multipliers is i times this sum.
def nodeFrequencySum : Tree → Int
  | .minusTwo => -2
  | .plusOne => 1
  | .fork a b => nodeFrequencySum a + nodeFrequencySum b + frequency (.fork a b)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem exact_six_first_correction : ((returns 6).map nodeFrequencySum).sum = 0 := by decide

-- The degree-nine tree coefficient and the inversion coefficients.
theorem degree_nine_count : (1430 : Nat) * 84 = 120120 := by decide

theorem inverse_series_coefficients : (1260 : Nat)*105 = 120120 + 6*2030 ∧ 30 = 6*5 := by decide

theorem modulus_second_coefficient : (360 : Int) - 4060 + 11025 = 7325 := by decide

-- Clear all denominators in the second-order strip optimization, using
-- t=p/q. The identity is polynomial and hence also holds over the reals.
theorem quadratic_complete_square (p q m : Int) (hm : m*m = 1) :
    180*p*p - 1260*m*p*q + 7325*q*q =
      45*(2*p-7*m*q)*(2*p-7*m*q) + 5120*q*q := by
  have h : m*m*q*q = q*q := by grind
  grind

theorem sharp_second_constant : (5120 : Nat)*9 = 640*72 ∧ 640 = 5*128 := by decide

-- The coefficient-count ratio: binom(3(l+1),l+1)/binom(3l,l)
-- is 3(3l+1)(3l+2)/((2l+1)(2l+2)) < 27/4.
theorem binomial_ratio_cleared (l : Nat) :
    12 * (3*l+1) * (3*l+2) < 27 * (2*l+1) * (2*l+2) := by
  have h1 : 12 * (3*l+1) * (3*l+2) = 108*l*l + 108*l + 24 := by grind
  have h2 : 27 * (2*l+1) * (2*l+2) = 108*l*l + 162*l + 54 := by grind
  omega

-- C_(n+1)/C_n = (4n+2)/(n+2) < 4.
theorem catalan_ratio_cleared (n : Nat) : 4*n+2 < 4*(n+2) := by omega

theorem return_ratio_constant : (64 : Nat) * 27 = 432 * 4 := by decide

theorem first_and_second_counts : (2 : Nat)*3 = 6 ∧ 42*15 = 630 ∧ 630/6 = 105 := by decide

-- Cleared-denominator equality and strict inequalities (all denominators positive).
theorem explicit_tail_margin :
    2 * 3 * 105 * 568 = (315 : Nat) * 2 * (1000-432) ∧
    315 < (568 : Nat) ∧ 6 * (568+315) < 10 * 568 ∧ 432 < (1000 : Nat) := by decide

-- The exponents in the relative estimate after pairing the leaf denominators.
theorem relative_exponent (l : Nat) (hl : 2 ≤ l) :
    (3*l-2) + (l-2) + (2*l-2) = 6*(l-1) := by omega

-- The exact cubic mean's numerator cancellation, checked in polynomial
-- coefficient form. At K and i: (K+i) + 2(K-2i) = 3(K-i).
theorem cubic_mean_linear_cancel (x y : Int) : (x+y) + 2*(x-2*y) = 3*(x-y) := by omega

#print axioms leaf_split
#print axioms frequency_identity
#print axioms internal_identity
#print axioms return_counts
#print axioms return_root_denominator_counts
#print axioms binomial_ratio_cleared
#print axioms catalan_ratio_cleared
#print axioms return_ratio_constant
#print axioms first_and_second_counts
#print axioms exact_low_degree_counts
#print axioms exact_six_first_correction
#print axioms degree_nine_count
#print axioms inverse_series_coefficients
#print axioms modulus_second_coefficient
#print axioms quadratic_complete_square
#print axioms sharp_second_constant
#print axioms explicit_tail_margin
#print axioms relative_exponent
#print axioms cubic_mean_linear_cancel

end SharpStrip130
