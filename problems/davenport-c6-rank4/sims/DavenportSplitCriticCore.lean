import Std
open Lean.Grind

namespace DavenportSplitCritic

-- Bits 0,...,11 correspond to the twelve binary types 4,...,15.
abbrev Mask := BitVec 12

def dualWords : List Mask :=
  [2730, 3276, 1638, 3855, 1445, 963, 2409, 4080,
   1370, 828, 2454, 255, 2645, 3123, 1689]

def unique3 (J : Mask) : Bool :=
  dualWords.all (fun w => decide (2 * (J &&& w).cpop < w.cpop))

-- All twelve within-row triples and sixteen cross-row zero-sum triples.
def goodTriples : List Mask :=
  [7,11,13,273,545,1089,2177,14,530,290,2114,1154,1044,2084,324,644,2072,1064,584,392,112,176,208,224,1792,2816,3328,3584]

-- Enumerate the dual words from binary dot products, rather than trusting
-- the literal mask list alone.
def generatedDual : List Mask := (List.range 15).map fun i =>
  BitVec.ofNat 12 ((List.range 12).foldl (fun s j =>
    if ((BitVec.ofNat 4 (i+1) &&& BitVec.ofNat 4 (j+4)).cpop.toNat % 2 == 1)
    then s + 2^j else s) 0)

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem dual_words_literal : generatedDual = dualWords := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem good_triples_unique :
    goodTriples.all (fun J => (J.cpop == 3) && unique3 J) = true := by decide

def disjointCount (g h : Nat) : Nat :=
  (goodTriples.filter (fun J => !(J.getLsbD g || J.getLsbD h))).length

theorem good_triple_counts : goodTriples.length = 28 ∧
    disjointCount 0 0 = 21 ∧ disjointCount 0 1 = 16 ∧
    disjointCount 0 4 = 15 := by decide

-- Exact uniqueness criterion is unchanged if one selected position is
-- added for each expanded pair, and two columns of that type are added.
theorem cancel_expanded_pairs (s t w : Nat) :
    2 * (s + t) < w + 2*t ↔ 2*s < w := by omega

-- Scalar core of the anisotropic orthogonal split test:
-- the two complement coordinates cannot both be nonzero.
theorem complement_obstruction {R : Type} [Field R]
    (a b c d r s t : R) (hr : r ≠ 0) (hs : s ≠ 0) (ht : t ≠ 0)
    (h1 : a*(1-a)*r - b*b*t = 0)
    (h2 : c*(1-c)*s - d*d*t = 0)
    (hcross : b*d*t = 0) :
    (b=0 ∧ (a=0 ∨ a=1)) ∨ (d=0 ∧ (c=0 ∨ c=1)) := by
  have hbd : b*d=0 := by grind
  have hb : b=0 ∨ d=0 := by grind
  rcases hb with hb | hd
  · left
    refine ⟨hb, ?_⟩
    have ha : a*(1-a)=0 := by grind
    grind
  · right
    refine ⟨hd, ?_⟩
    have hc : c*(1-c)=0 := by grind
    grind

-- For five vectors in four-space, a nonzero coefficient relation has
-- lambda_i * (diagonal_i - c) = -c*sum(lambda). This lemma shows the
-- Gram diagonal is fixed by that relation if its coefficient sum is nonzero.
theorem common_gram_diagonal {R : Type} [Field R]
    (l S c d d' : R) (hS : S ≠ 0) (hc : c ≠ 0)
    (h1 : l*(d-c) = -c*S) (h2 : l*(d'-c) = -c*S) :
    l ≠ 0 ∧ d = d' ∧ d ≠ c := by
  have hl : l ≠ 0 := by grind
  have hd : d = d' := by grind
  have hdc : d ≠ c := by grind
  exact ⟨hl,hd,hdc⟩

#print axioms dual_words_literal
#print axioms good_triples_unique
#print axioms good_triple_counts
#print axioms cancel_expanded_pairs
#print axioms complement_obstruction
#print axioms common_gram_diagonal
end DavenportSplitCritic
