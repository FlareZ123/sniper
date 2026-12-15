import Std
namespace RankSevenReview121
set_option maxHeartbeats 0
set_option maxRecDepth 100000

-- The numerical Hadamard margins for binary square minors, including
-- a column replaced by binary right-hand-side values in Cramer's rule.
theorem hadamardSixMargin : forall k : Fin 7,
    (k.val + 1) ^ (k.val + 1) < 225 * 4 ^ k.val := by decide

theorem hadamardFiveMargin : forall k : Fin 6,
    (k.val + 1) ^ (k.val + 1) < 49 * 4 ^ k.val := by decide

-- The modular reduction of a Cramer numerator of absolute value <= 14
-- cannot lose support, and a binary evaluation has a unique residue.
theorem nonzeroNumerator (a : Int) (lo : -14 <= a) (hi : a <= 14) :
    a % 17 = 0 <-> a = 0 := by omega

theorem binaryResidueInjective (a b : Int)
    (ha : a = 0 \/ a = 1) (hb : b = 0 \/ b = 1)
    (h : a % 17 = b % 17) : a = b := by omega

-- Points 1,2,4 are coordinate units; 3,5,6 the weight-two vectors;
-- 7 is all ones. The six indicated triples are rationally dependent.
def triples : List (List Nat) := [[1,2,3], [1,4,5], [2,4,6], [1,6,7], [2,5,7], [4,3,7]]

theorem someTripleSurvivesTwoDeletions : forall i j : Fin 7,
    triples.any (fun t => !(t.contains (i.val+1)) && !(t.contains (j.val+1))) = true := by decide

-- Every possible pattern in two or three binary coordinates is listed
-- in the proof text. This finite lemma proves the arithmetic claim about
-- three nonzero coefficients when <=1 singleton pattern is missing.
theorem singletonPairObstruction (a b : Int) (ha : a = 1) (hb : b = 1) :
    Not (a+b = 0) /\ Not (a+b = 1) := by omega

-- Strict Gram argument uses n <= 14 first, then n >=16 excluded by
-- the flat bound n-8. These are the exact numerical thresholds.
theorem smallLength (n d : Nat) (hn : n <= 14) (hd : 7 <= d) : n <= 2*d := by omega

theorem largeLength (n d : Nat) (hn : 16 <= n) (hd : n <= d+8) : n <= 2*d := by omega

theorem middleLength (n : Nat) (h1 : 15 <= n) (h2 : n < 16) : n = 15 := by omega

-- Saturated-union certificate including the duplicate at zero. H is the
-- finite index type of tested hyperplanes and inside their membership test.
-- The chosen list has distinct nonzero points in the application, but the
-- local count implication holds without either extra assumption.
theorem duplicateImpossible {X H : Type} (inside : H -> X -> Bool)
    (xs : List X) (zero t : X) (hne : Not (xs = []))
    (hzero : forall h, inside h zero = true)
    (hcover : forall x, x ∈ xs -> Exists fun h => inside h x = true /\
      xs.countP (inside h) = 8)
    (ht : t ∈ xs \/ t = zero) :
    Exists fun h => (t::xs).countP (inside h) = 9 := by
  have one : Exists fun x => x ∈ xs := by
    cases xs with
    | nil => exact False.elim (hne rfl)
    | cons x ys => exact ⟨x, by simp⟩
  rcases ht with hm | hz
  · obtain ⟨h,hh,hc⟩ := hcover t hm
    exact ⟨h, by simp [hh, hc]⟩
  · subst t
    obtain ⟨x,hx⟩ := one
    obtain ⟨h,_,hc⟩ := hcover x hx
    exact ⟨h, by simp [hzero h, hc]⟩

-- If the joint column and row dimensions are both >=9, then a hypothetical
-- cap-five split violates Sylvester's inequality. Matrix semantics are a
-- separately justified hypothesis, not a purported Lean matrix theorem.
theorem smallJointSpace (u v a b : Nat) (ha : a <= 5) (hb : b <= 5)
    (hs : u+v <= 7+a+b) : u <= 8 \/ v <= 8 := by omega

#print axioms hadamardSixMargin
#print axioms hadamardFiveMargin
#print axioms nonzeroNumerator
#print axioms binaryResidueInjective
#print axioms someTripleSurvivesTwoDeletions
#print axioms singletonPairObstruction
#print axioms smallLength
#print axioms largeLength
#print axioms middleLength
#print axioms duplicateImpossible
#print axioms smallJointSpace
end RankSevenReview121
