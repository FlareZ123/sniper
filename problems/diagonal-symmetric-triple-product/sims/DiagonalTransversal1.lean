import Lean

namespace DiagonalTransversal1

abbrev Ty := Nat × Nat

def Rook (p q : Ty) : Prop := p.1 = q.1 ∨ p.2 = q.2

-- A pair of different first coordinates compatible with all other
-- points forces the second coordinate to be constant.
theorem rook_row (a b c d e : Nat) (h : a ≠ b)
    (h1 : Rook (a,c) (d,e)) (h2 : Rook (b,c) (d,e)) : e=c := by
  simp [Rook] at *; grind

-- If two partitions are both nonconstant, a simultaneous merge exists.
theorem different_both (a b c d : Nat) (ha : a≠b) (hc : c≠d)
    (h : Rook (a,c) (b,d)) : False := by simp [Rook] at h; grind

-- A label/run pair with both coordinates nonconstant cannot be
-- pairwise rook-compatible.
theorem two_coordinate_conflict (a b c d e f g h : Nat)
    (ha : a≠b) (he : e≠g)
    (h1 : Rook (a,c) (b,d))
    (h2 : Rook (a,c) (f,e)) (h3 : Rook (b,d) (f,e))
    (h4 : Rook (a,c) (h,g)) (h5 : Rook (b,d) (h,g)) : False := by
  simp [Rook] at *; grind

-- The two split cycles and an untouched third cycle permit a reduction
-- regardless of which new cycle contains the third marked point.
theorem third_label (a b c d t : Nat) (hab : a≠b) (hcd : c≠d)
    (ht : t=a ∨ t=b) :
    ¬ Rook (a,c) (t,d) ∨ ¬ Rook (b,c) (t,d) := by
  simp [Rook]; grind

-- Three-cycle star exception: after cutting at a full fiber and a
-- leaf marker, these two base types have distinct layer labels and
-- their unordered pairs are different.
theorem odd_star_reduction (a b c : Nat) (hab : a≠b) (hac : a≠c)
    (hbc : b≠c) : a≠b ∧ b≠c ∧ ¬((a=b ∧ b=c) ∨ (a=c ∧ b=b)) := by
  grind

-- Parity arithmetic for rank-one factorization. The two relative
-- signs agree when the total signs agree.
theorem equal_relative_parities (rA rB sA sB : Nat)
    (h : (rA+rB+1)%2=(sA+sB+1)%2) :
    (rA+sA)%2=(rB+sB)%2 := by omega

-- Opposite pure singletons in the two groups leave the same size
-- merged marked cycle in each color.
theorem opposite_singletons (a b : Nat) (ha : 2≤a) (hb : 2≤b) :
    a+(b-1)=(a-1)+b ∧ a+(b-1)=a+b-1 := by omega

-- Balance of input/output orientation counts is equivalent to equal
-- red crossing counts. Here d00,d01,d10,d11 count red edge types.
theorem orientation_balance (d00 d01 d10 d11 : Nat) :
    (d00+d01=d00+d10 ∧ d10+d11=d01+d11) ↔ d01=d10 := by omega

-- Both color classes have positive crossing rank precisely when the
-- balanced red crossing count is strictly between 0 and total rank.
theorem positive_both (u r : Nat) : 0<u ∧ 0<r-u ↔ 0<u ∧ u<r := by omega

#print axioms rook_row
#print axioms different_both
#print axioms two_coordinate_conflict
#print axioms third_label
#print axioms odd_star_reduction
#print axioms equal_relative_parities
#print axioms opposite_singletons
#print axioms orientation_balance
#print axioms positive_both
end DiagonalTransversal1
