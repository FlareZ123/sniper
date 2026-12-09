import Std

namespace PureBlock31

-- A zero-sum list of distinct nonzero elements in F2^3 has at most seven
-- positions; partitioning into circuits of length at most four gives >=ceil(o/4).
-- For the total number b of blocks, count quotient-zero singletons and
-- pairs, plus these circuits. Twice this count loses at most three positions.
theorem oddRemainderBound : ∀ o : Fin 8,
    o.val ≤ 2*((o.val+3)/4)+3 := by decide

theorem pureBlockCount (n ell k o b : Nat)
    (hsmall : ell+k ≤ n) (ho : o ≤ 7)
    (hcount : 38+n ≤ 2*b+ell+k+o-2*((o+3)/4)) : 18 ≤ b := by
  have hh : o ≤ 2*((o+3)/4)+3 := by
    exact oddRemainderBound ⟨o, by omega⟩
  omega

-- The all-inside five-position block from a nine-position fiber has
-- exactly three odd quotient types remaining, so also produces >=18 blocks.
theorem exceptionalFive (b : Nat) (h : 38+9 ≤ 2*b+5+5+3-2) : 18 ≤ b := by omega

#print axioms oddRemainderBound
#print axioms pureBlockCount
#print axioms exceptionalFive
end PureBlock31
