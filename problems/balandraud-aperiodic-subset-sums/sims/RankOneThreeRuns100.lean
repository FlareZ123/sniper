import Std

namespace RankOneThreeRuns100

-- All lengths are integers. No imported group-theoretic result is formalized here.
theorem four_cosets (s a b h : Int)
    (hs : 14 ≤ s) (ha : 1 ≤ a) (hb : 1 ≤ b)
    (hsum : a + 2*b = 2*s+1) (hh : s+2 ≤ h)
    (hA : a < h) (hB : b < h) :
    min h (2*max a b-1) + 2*min h (a+b-1) + min h (2*b-1) > 2*a+4*b+1 := by
  omega

theorem three_cosets (s a b U : Int)
    (hs : 14 ≤ s) (ha : 1 ≤ a) (hb : 1 ≤ b)
    (hsum : a+2*b = 2*s+1)
    (hU : U = a+2*b-max a b+1)
    (h1 : a+b-1 ≤ U) (h2 : 2*b-1 ≤ U) :
    a-b ≤ 2 ∧ b-a ≤ 2 ∧ U < a+3*b-2 ∧
      2*U-(a+b-1)-(2*b-1) ≤ 4 ∧
      3*(a-1) ≤ 2*(s+1) ∧ 3*(b-1) ≤ 2*s := by
  omega

theorem two_cosets_disjoint (s a b : Int)
    (hs : 14 ≤ s) (_ha : 1 ≤ a) (hb : 1 ≤ b)
    (hsum : a+2*b = 2*s+1)
    (h0 : 2*max a b-1 ≤ 2*b+3) :
    b ≥ 3 ∧ 2*max a b-1+(2*b-1) > 2*b+3 := by
  omega

theorem two_cosets_overlap (s r b v : Int)
    (hs : 14 ≤ s) (hr : 0 ≤ r) (hb : 1 ≤ b)
    (hsum : s = r+b) (hv : 0 ≤ v)
    (hU : 2*v+2*b-1 ≤ 2*b+3) :
    v ≤ 2*r+b-1 := by
  omega

theorem two_cosets_radius (s r b v : Int)
    (_hr : 0 ≤ r) (hb : 1 ≤ b)
    (hsum : s = r+b) (_hv : 0 ≤ v) (hov : v ≤ 2*r+b-1) :
    max (2*r) (v+b-1) ≤ 2*s-2 := by
  omega

-- Doubled radii: R=2r, B=b-1=2 beta. The possible overlap
-- differences k=1,2,3,4 are exactly the four positive differences
-- of indices in {-2,-1,0,1,2}.
theorem cyclic_radii (s R B : Int)
    (hR : 0 ≤ R) (hB : 0 ≤ B) (hs : R+2*B = 2*s-2) :
    max (3*R+2*B) (R+4*B) ≤ 8*s-8 ∧
    max (2*R+4*B) (6*B) ≤ 8*s-8 ∧
    R+6*B ≤ 8*s-8 ∧ 8*B ≤ 8*s-8 ∧ 4*R ≤ 8*s-8 := by
  omega

theorem quarter_room (s n : Int) (hs : 14 ≤ s) (hn : s*(s+1) ≤ n) :
    16*s-16 < n := by
  have h : 0 ≤ (s-14)*(s-1) := Int.mul_nonneg (by omega) (by omega)
  simp only [Int.sub_mul, Int.mul_sub, Int.mul_add] at h hn
  omega

#check four_cosets
#print axioms four_cosets
#print axioms three_cosets
#print axioms two_cosets_disjoint
#print axioms two_cosets_overlap
#print axioms two_cosets_radius
#print axioms cyclic_radii
#print axioms quarter_room

end RankOneThreeRuns100
