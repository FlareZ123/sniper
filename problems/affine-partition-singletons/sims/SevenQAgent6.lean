import Std

namespace SevenQAgent6

-- A pair of plane moments forces at least two residue-zero directions.
theorem twoZeroClasses (a b c x : Nat)
    (hp : 12*a+10*b+6*c=138)
    (ht : x+133=14*a+15*b+11*c)
    (hc : 3*x ≤ 210) : 2 ≤ a := by omega

-- Enumerate sorted three-element subsets of the prime field F_7.
def triples : List (List Nat) :=
  (List.range 7).flatMap fun a => (List.range 7).flatMap fun b =>
    ((List.range 7).filter fun c => a < b && b < c).map fun c => [a,b,c]

def sumSize (A B : List Nat) (l : Nat) : Nat :=
  ((A.flatMap fun a => B.map fun b => (a+l*b)%7).eraseDups).length

def good (A B : List Nat) : Bool :=
  (List.range 6).any fun l => let s := sumSize A B (l+1); 4 ≤ s && s ≤ 6

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem allSevenSumsets : triples.all (fun A => triples.all (good A)) = true := by decide

-- The sorted enumeration contains any ascending field triple.
theorem triple_mem (a b c : Nat) (hab : a<b) (hbc : b<c) (hc : c<7) : [a,b,c] ∈ triples := by
  unfold triples
  simp only [List.mem_flatMap, List.mem_map, List.mem_filter, List.mem_range, Bool.and_eq_true, decide_eq_true_eq]
  exact ⟨a, by omega, b, by omega, c, ⟨hc,hab,hbc⟩, rfl⟩

-- Turn the checked Boolean certificate into a universal existence statement.
theorem sevenSumset (a b c u v w : Nat)
    (hab : a<b) (hbc : b<c) (hc : c<7)
    (huv : u<v) (hvw : v<w) (hw : w<7) :
    ∃ l : Nat, 1 ≤ l ∧ l ≤ 6 ∧
      4 ≤ sumSize [a,b,c] [u,v,w] l ∧ sumSize [a,b,c] [u,v,w] l ≤ 6 := by
  have h1 := List.all_eq_true.mp allSevenSumsets [a,b,c] (triple_mem a b c hab hbc hc)
  have h2 := List.all_eq_true.mp h1 [u,v,w] (triple_mem u v w huv hvw hw)
  unfold good at h2
  obtain ⟨i, hi, hh⟩ := List.any_eq_true.mp h2
  simp only [List.mem_range] at hi
  simp only [Bool.and_eq_true, decide_eq_true_eq] at hh
  exact ⟨i+1, by omega, by omega, hh.1, hh.2⟩

end SevenQAgent6
#print axioms SevenQAgent6.twoZeroClasses
#print axioms SevenQAgent6.allSevenSumsets
#print axioms SevenQAgent6.sevenSumset
