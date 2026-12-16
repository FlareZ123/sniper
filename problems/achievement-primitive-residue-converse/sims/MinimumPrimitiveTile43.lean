import Std

set_option maxHeartbeats 4000000
set_option maxRecDepth 65536

namespace MinimumPrimitiveTile43

/-- The two sums/differences of odd atoms cannot both avoid valuation 1. -/
theorem odd_pair (a b : Int) (ha : a % 2 = 1) (hb : b % 2 = 1) :
    (a+b) % 4 = 2 ∨ (a-b) % 4 = 2 := by omega

/-- The same argument one radix block higher. -/
theorem valuation_two_pair (a b : Int) (ha : a % 8 = 4) (hb : b % 8 = 4) :
    (a+b) % 16 = 8 ∨ (a-b) % 16 = 8 := by omega

/-- Subset sums with multiplicities, retaining the indexed-subset count. -/
def sumsMod (n : Nat) : List Nat → List Nat
  | [] => [0]
  | a :: xs => let t := sumsMod n xs; t ++ t.map (fun x => (x+a)%n)

def complete (n : Nat) (xs : List Nat) : Bool :=
  (List.range n).all (fun r => (sumsMod n xs).contains r)

def uniqueResidue (n : Nat) (xs : List Nat) : Bool :=
  (List.range n).any (fun r => ((sumsMod n xs).filter (· == r)).length == 1)

def tuples (alphabet : List Nat) : Nat → List (List Nat)
  | 0 => [[]]
  | k+1 => alphabet.flatMap (fun x => (tuples alphabet k).map (fun xs => x::xs))

/-- Three nonzero residues containing an odd one generate all of C4. -/
theorem c4_three_complete :
    ((tuples [1,2,3] 3).all (fun xs =>
      !(xs.any (fun x => x%2 == 1)) || complete 4 xs)) = true := by decide

/-- Odd complete triples in C4 have an indexed subset sum of multiplicity one. -/
theorem c4_complete_triple_unique :
    ((tuples [1,2,3] 3).all (fun xs =>
      !(complete 4 xs && (xs.all (fun a => a%2 == 1))) || uniqueResidue 4 xs)) = true := by decide

/-- Complete pairs in C4 have an indexed subset sum of multiplicity one. -/
theorem c4_complete_pair_unique :
    ((tuples [1,2,3] 2).all (fun xs =>
      !(complete 4 xs) || uniqueResidue 4 xs)) = true := by decide

/-- Necessary low-graph and multiplicity conditions for the shifted prime p
    and unshifted prime q of a nonstandard semiprime digit tile. -/
def shiftedGraph (p q : Nat) (xs : List Nat) : Bool :=
  let t := sumsMod (p*q) xs
  (xs.all (fun a => a%q != 0)) && (xs.any (fun a => a%p != 0)) &&
  (List.range q).all (fun r =>
    let fiber := t.filter (fun x => x%q == r)
    fiber.length >= p &&
    (fiber.all (fun x => x%p == fiber.head!%p)))

/-- All 8^4 possible ordered residue patterns at (p,q)=(2,5). -/
theorem semiprime_2_5_residual :
    ([1,2,3,4,6,7,8,9].all (fun a =>
      (tuples [1,2,3,4,6,7,8,9] 3).all (fun xs =>
        !(shiftedGraph 2 5 (a::xs))))) = true := by decide

#print axioms odd_pair
#print axioms valuation_two_pair
#print axioms c4_three_complete
#print axioms c4_complete_triple_unique
#print axioms c4_complete_pair_unique
#print axioms semiprime_2_5_residual

end MinimumPrimitiveTile43
