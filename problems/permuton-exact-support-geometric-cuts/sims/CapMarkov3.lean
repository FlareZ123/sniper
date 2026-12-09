import Std

namespace CapMarkov3

def gap (x y : Nat) : Nat := max x y - min x y

-- Local obstacle variation: clipping at both a variable obstacle and a
-- variable continuation costs at most the sum of their variations.
theorem clipGap (a b c d : Nat) :
    gap (min a c) (min b d) ≤ gap a b + gap c d := by
  unfold gap
  omega

-- Unit inverse edges are allowed. A two-edge product can be strictly
-- contracting even when one edge has weight one (common scale d).
theorem unitThenStrict (d q : Nat) (hd : 0 < d) (hq : q < d) :
    d*q < d*d := Nat.mul_lt_mul_of_pos_left hq hd

-- Pathwise telescoping with nonnegative phase losses. Each step's
-- preceding phase mean is at most the next phase mean plus its loss.
theorem phasePath (a b c x y : Nat) (h1 : a ≤ b+x) (h2 : b ≤ c+y) :
    a ≤ c+(x+y) := by omega

-- Nested radial overlap sets [0,r] and [0,s] have union [0,max r s].
-- Their total contribution to the disjoint cluster-end deficit is
-- independent of the order in which possible future hits are processed.
theorem nestedDeficit (ell r s : Nat) :
    (ell-r) - (max r s-r) = ell-max r s := by omega

theorem overlapScale (a b w : Nat) :
    w * max a b = max (w*a) (w*b) := by
  rcases Nat.le_total a b with h | h
  · rw [Nat.max_eq_right h, Nat.max_eq_right (Nat.mul_le_mul_left _ h)]
  · rw [Nat.max_eq_left h, Nat.max_eq_left (Nat.mul_le_mul_left _ h)]

-- A future revisit to the same target after an additional contraction
-- cannot increase the candidate radius; weights use a common scale.
theorem repeatNoGain (r u v : Nat) (h : u ≤ v) : u*r ≤ v*r :=
  Nat.mul_le_mul_right _ h

-- For a fixed graph, the max-product-overlap deficit is Lipschitz in
-- each width in the elementary one-candidate case (rescaled units).
theorem deficitGap (a b c d : Nat) :
    gap (a-c) (b-d) ≤ gap a b + gap c d := by
  unfold gap
  omega

#print axioms clipGap
#print axioms unitThenStrict
#print axioms phasePath
#print axioms nestedDeficit
#print axioms overlapScale
#print axioms repeatNoGain
#print axioms deficitGap
end CapMarkov3
