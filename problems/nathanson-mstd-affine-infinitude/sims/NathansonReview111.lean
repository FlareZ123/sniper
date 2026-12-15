import Std
open Lean.Grind
set_option warningAsError true
set_option maxRecDepth 8192
namespace NathansonReview111

-- All rank minors have size at most nine, and row norm squared at most eight.
theorem hadamard_numeric : (8 : Nat)^9 < 65521^2 := by decide
-- The divisors tested include every possible least nontrivial divisor.
theorem trial_divisors : (List.range 255).all (fun i => 65521 % (i+2) != 0) = true := by decide

theorem prime_bound : (65521 : Nat) < 256^2 := by decide

variable {R : Type} [CommRing R]
theorem sum_diff_equiv (a b c d : R) : a+b=c+d ↔ a-c=d-b := by grind

theorem four_merges (a b c d : R) (h : a+b=c+d) :
  a-c=d-b ∧ c-a=b-d ∧ a-d=c-b ∧ d-a=b-c := by grind

theorem shared_endpoint (a b c : R) (h : a+b=a+c) : b=c := by grind

theorem doubles_collapse {K : Type} [Field K] (a b : K) (h2 : (2 : K) ≠ 0)
    (h : a+a=b+b) : a=b := by grind

-- With at least two singleton difference classes the energy lower bounds
-- contradict MSTD unless a sum class has three off-diagonal representations.
theorem seed_nine (delta sigma E : Int)
    (h1 : E ≥ 2*36+2-3*delta) (h2 : E ≥ 3*36+6-6*delta)
    (hu : E ≤ 2*(45-sigma)) (hm : sigma ≥ 2*delta+2) : False := by omega

theorem seed_ten (delta sigma E : Int)
    (h1 : E ≥ 2*45+2-3*delta) (h2 : E ≥ 3*45+6-6*delta)
    (hu : E ≤ 2*(55-sigma)) (hm : sigma ≥ 2*delta+2) : False := by omega

theorem safe_terminal_prune (s d g s' d' : Int)
    (h : 4*g ≤ d-s) (hs : s'≤s) (hd : d-4*g≤d') : s'≤d' := by omega

def witness : List (Int × Int) :=
  [(0,0),(2,0),(4,0),(0,1),(1,1),(2,1),(6,1),(7,1),(3,2),(5,2),(7,2)]
def pairSums (A : List (Int × Int)) : List (Int × Int) :=
  (A.flatMap (fun a => A.map (fun b => (a.1+b.1,a.2+b.2)))).eraseDups

def pairDiffs (A : List (Int × Int)) : List (Int × Int) :=
  (A.flatMap (fun a => A.map (fun b => (a.1-b.1,a.2-b.2)))).eraseDups

theorem witness_size : witness.eraseDups.length = 11 := by decide

theorem witness_sum_count : (pairSums witness).length = 48 := by decide

theorem witness_diff_count : (pairDiffs witness).length = 47 := by decide

theorem witness_mstd : (pairSums witness).length > (pairDiffs witness).length := by decide

-- Any two points in the same row contribute a unit difference.
theorem witness_unit_diff : (1,0) ∈ pairDiffs witness := by decide

end NathansonReview111
