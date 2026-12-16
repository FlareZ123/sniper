import Std

namespace UnshiftedCritic

-- The central line bundle has degree g-1+n; at every k >= 2 its
-- degree exceeds the canonical degree 2g-2.
theorem central_vanishing (g n k : Int)
    (hg : 1 <= g) (hn : 1 <= n) (hk : 2 <= k) :
    2*g-2 < k*(g-1+n) := by
  have h := Int.mul_le_mul_of_nonneg_right hk
    (show 0 <= g-1+n by omega)
  omega

-- Row restriction to the 2n intersection jets is surjective:
-- the degree after subtracting the jet divisor exceeds 2g-2.
theorem row_jet_vanishing (g n k : Int)
    (hg : 1 <= g) (hn : 1 <= n) (hk : 2 <= k) :
    2*g-2 < k*(2*g-2+2*n)-2*n := by
  have h := Int.mul_le_mul_of_nonneg_right hk
    (show 0 <= 2*g-2+2*n by omega)
  omega

-- A second check for the degree on the row itself.
theorem row_vanishing (g n k : Int)
    (hg : 1 <= g) (hn : 1 <= n) (hk : 2 <= k) :
    2*g-2 < k*(2*g-2+2*n) := by
  have h := row_jet_vanishing g n k hg hn hk
  omega

-- For W of complete-intersection type (a,b) in a degree N surface,
-- W.W_i=-(N-a-b)e_i. This is the componentwise degree of -2W-K.
theorem envelope_ample (N a b e : Int)
    (hN : 2*a+2*b-4 < N) (he : 0 < e) :
    0 < -2 * (-(N-a-b)*e) - (N-4)*e := by
  have h : 0 < (N-2*a-2*b+4)*e :=
    Int.mul_pos (by omega) he
  have hEq : -2 * (-(N-a-b)*e) - (N-4)*e =
      (N-2*a-2*b+4)*e := by
    grind
  rw [hEq]
  exact h

-- Degree of omega_W tensor O_W(W-G) for G.W_i=0 is negative.
theorem envelope_dual_vanishing (N a b e : Int)
    (hN : 2*a+2*b-4 < N) (he : 0 < e) :
    (a+b-4)*e - (N-a-b)*e < 0 := by
  rw [<- Int.sub_mul]
  exact Int.mul_neg_of_neg_of_pos (by omega) he

-- Exact Euler-characteristic bookkeeping for the star: each of r rows
-- has chi=g_j-1+2n; intersection length is 2rn.
theorem star_h1 (r n G hnull : Int) :
    (G+hnull) - (n+G-r) = r-n+hnull := by omega

theorem square_star_h1 (n G hnull : Int) :
    (G+hnull) - (n+G-n) = hnull := by omega

-- Correct the zero slice at its origin, where h^2 need not vanish.
theorem origin_correction (chiS chiW : Int) :
    chiS + 1 - chiW + (chiW-chiS) = 1 := by omega

-- The shear replacing D0 by D0+aA is an integral lattice automorphism.
def shear (a : Int) (x : Int × Int) : Int × Int :=
  (x.1, x.2+a*x.1)

def unshear (a : Int) (x : Int × Int) : Int × Int :=
  (x.1, x.2-a*x.1)

theorem unshear_shear (a : Int) (x : Int × Int) :
    unshear a (shear a x) = x := by
  apply Prod.ext
  · rfl
  · simp [shear, unshear]

theorem shear_unshear (a : Int) (x : Int × Int) :
    shear a (unshear a x) = x := by
  apply Prod.ext
  · rfl
  · simp [shear, unshear]

-- All non-polynomial terms of the unshifted family are confined to
-- the zero slice (rational lattice series) and the literal k=1 jump.
theorem all_slices {Z : Type} (h rr : Nat -> Z -> Int)
    (base jump : Z -> Int)
    (h0 : forall z, h 0 z = rr 0 z + base z)
    (h1 : forall z, h 1 z = rr 1 z + jump z)
    (h2 : forall k z, 2 <= k -> h k z = rr k z) :
    forall k z, h k z = rr k z +
      (if k = 0 then base z else if k = 1 then jump z else 0) := by
  intro k z
  by_cases hk0 : k = 0
  · subst k
    simpa using h0 z
  · by_cases hk1 : k = 1
    · subst k
      simpa using h1 z
    · simp [hk0, hk1, h2 k z (by omega)]

#print axioms central_vanishing
#print axioms row_jet_vanishing
#print axioms row_vanishing
#print axioms envelope_ample
#print axioms envelope_dual_vanishing
#print axioms star_h1
#print axioms square_star_h1
#print axioms origin_correction
#print axioms unshear_shear
#print axioms shear_unshear
#print axioms all_slices

end UnshiftedCritic
