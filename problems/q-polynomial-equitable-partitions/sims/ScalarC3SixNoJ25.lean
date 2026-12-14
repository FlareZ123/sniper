import Std

/- Arithmetic cores for the six-primary no-singleton-private theorem.
For three covering sets of a six-element universe, a,b,c count the
coordinates private to each set, while overlap counts all others.
The two-mask cap implies a,b,c >= 2.  The set interpretation and all
spectral/Fourier arguments are supplied in the handwritten proof. -/
namespace ScalarC3SixNoJ25

theorem private_packing (a b c overlap : Nat)
    (ha : 2 ≤ a) (hb : 2 ≤ b) (hc : 2 ≤ c)
    (hcover : a + b + c + overlap = 6) :
    a = 2 ∧ b = 2 ∧ c = 2 ∧ overlap = 0 := by omega

-- t is the size of another mask, and i,j,k count its intersections with
-- the three pairs of a perfect matching.  If t >= 4 some whole pair lies
-- in it; then the previous cover packing applies to that mask and the
-- other two matching edges.
theorem large_mask_contains_pair (t i j k : Nat)
    (ht : 4 ≤ t) (hs : i + j + k = t)
    (hi : i ≤ 2) (hj : j ≤ 2) (hk : k ≤ 2) :
    i = 2 ∨ j = 2 ∨ k = 2 := by omega

-- The three anchors of the enlarged shared-pair slab are disjoint from
-- its fixed pair.  A first witness at all three anchors would violate
-- the two-mask cap.
theorem shared_pair_cap (unionSize : Nat)
    (hUnion : 3 + 2 ≤ unionSize) (hCap : unionSize ≤ 4) : False := by omega

-- In the mixed grade-two argument, two factor masks cover the four
-- anchors of Q.  Their union is exactly those anchors by the cap.
theorem complement_union (unionSize : Nat)
    (hCover : 4 ≤ unionSize) (hCap : unionSize ≤ 4) : unionSize = 4 := by omega

#print axioms private_packing
#print axioms large_mask_contains_pair
#print axioms shared_pair_cap
#print axioms complement_union
end ScalarC3SixNoJ25
