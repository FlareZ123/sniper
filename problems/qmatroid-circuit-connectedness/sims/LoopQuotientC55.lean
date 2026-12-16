import Std

/-! Numerical/relational core for the all-field loop-quotient paving proof.
The manuscript supplies the subspace geometry and rank interpretation. -/
namespace LoopQuotientC55
set_option linter.unusedVariables false

-- A nonzero projected circuit/cocircuit intersection of dimension at most l+1
-- can be cut to a single line by a graph into the loop space.
theorem loopLiftForbidden (l t : Nat) (ht : 0 < t) (h : t <= l + 1) :
    exists a : Nat, a <= l /\ a + 1 = t := by
  exact ⟨t-1, by omega, by omega⟩

-- If a projected cocircuit cuts a rank-(R-1) flat in s>0 dimensions,
-- the smallest positive intersection with an R-space is max(1,R+s-a).
-- Under the loop-lift exclusion, the only nonzero cut is very large.
theorem pavingJump (l R a s t rho : Nat) (hl : 1 <= l)
    (ha : R <= a) (hs : 1 <= s) (hsa : s <= a)
    (ht : t = max 1 (R+s-a)) (hlarge : l+2 <= t)
    (hrho : rho+s = a+l) : rho + 2 <= R := by
  omega

-- The patch uses s=min(t,k+R-1) dimensions and a rank-(s-1)
-- difference map, keeping k prescribed independent images on W intersect L.
theorem patchDimensions (l R h t k : Nat) (hl : 1 <= l)
    (hR : 2 <= R) (hh : l+R <= h) (ht : t+l <= h) (hk : k < t) :
    let s := min t (k+R-1)
    k < s /\ s <= t /\ s-k <= R-1 /\ k <= s-1 /\
      t-s+1+R-1 <= h := by
  dsimp
  omega

-- All maximal flats contain A intersect L^perp; the common intersection
-- is L, so the loop space is at least as large as A/L.
theorem commonIntersection (l a h j : Nat) (hh : h = l+a)
    (hj : h <= j+l) (hle : j <= l) : a <= l := by omega

-- Uniform nonfree quotient: complementary dimensions give a two-cut.
theorem uniformTwoCut (m R d : Nat) (hR : 1 <= R) (hm : R+1 <= m)
    (hd : d+R = m+1) : 2 <= d /\ (R+1)+d = m+2 := by omega

-- Elementary hole bound: a hole E in a nonfree paving quotient can have
-- dimension at most one by extending E to an (R+1)-space.
theorem pavingHole (R d c : Nat) (hc : R <= c)
    (hdisjoint : d+c <= R+1) : d <= 1 := by omega

-- Global hole bound written without truncated subtraction.  If m=R+s,
-- and R basis cocircuits span m while each has size at most u+1,
-- where u+t=s, then R*t <= (R-1)*s.
theorem globalHoleBound (R s t u m : Nat) (hR : 1 <= R)
    (hm : m = R+s) (hu : u+t = s) (hspan : m <= R*(u+1)) :
    R*t <= (R-1)*s := by
  have hsum : R*u + R*t = R*s := by rw [← Nat.mul_add, hu]
  have hspan' : R+s <= R*u+R := by simpa [hm, Nat.mul_add] using hspan
  have hr : (R-1)+1 = R := by omega
  have hsplit : (R-1)*s+s = R*s := by
    calc
      (R-1)*s+s = (R-1)*s+1*s := by simp
      _ = R*s := by rw [← Nat.add_mul, hr]
  omega

-- For rank-three, corank-four with a nonfree loop quotient, every
-- nontrivial quotient atom gives t>=2. The global hole bound is tight.
theorem rankThreeSeven (l s t : Nat) (hl : 1 <= l)
    (hs : s+l = 4) (ht : 2 <= t) (hhole : 3*t <= 2*s) :
    l = 1 /\ s = 3 /\ t = 2 := by omega

theorem equalityThreeCocircuits (a b c : Nat) (ha : a <= 2)
    (hb : b <= 2) (hc : c <= 2) (hspan : 6 <= a+b+c) :
    a = 2 /\ b = 2 /\ c = 2 := by omega

-- Dual orientation (rank 4, corank 3) has only l=1,c=3 left after
-- the paving exclusion and small-circuit hole bound.
theorem rankFourSeven (l s c : Nat) (hl : 1 <= l) (hs : s+l = 3)
    (hc : 2 <= c) (hnotpaving : c <= 3)
    (hbound : c <= l+1 -> 4*c <= 3*s) : l = 1 /\ c = 3 := by
  by_cases h : c <= l+1
  · have := hbound h
    omega
  · omega

-- A quotient 3-circuit of a rank-4, corank-3 matroid with one loop
-- has preimage dimension 4 > 3; any cocircuit meeting it projects onto it.
theorem threeCircuitProjection (t d : Nat) (ht : 1 <= t)
    (hd : d <= 3) (hit : t <= d) (hlarge : 3 <= t) : t = 3 /\ d = 3 := by omega

-- In a six-dimensional quotient, a distinct circuit of dimension >=4
-- must meet the distinguished 3-circuit, but the permitted intersection
-- would contain the latter, contrary to minimality.
theorem sixDimensionalCut (c t : Nat) (hc : 4 <= c)
    (hmin : c+3 <= 6+t) (hnotSmall : t = 0 \/ 3 <= t)
    (hproper : t < 3) : False := by omega

#print axioms loopLiftForbidden
#print axioms pavingJump
#print axioms patchDimensions
#print axioms commonIntersection
#print axioms uniformTwoCut
#print axioms pavingHole
#print axioms globalHoleBound
#print axioms rankThreeSeven
#print axioms equalityThreeCocircuits
#print axioms rankFourSeven
#print axioms threeCircuitProjection
#print axioms sixDimensionalCut
end LoopQuotientC55
