import Std
/-! Finite and universal algebraic core of the common-planar-row exclusion.
    The real convex-geometric and Hilbert/Bézout arguments are in the manuscript. -/
namespace PlanarRowCompression35

abbrev E := Nat × Nat × Nat

def quadMonoms : List E := [(2,0,0),(1,1,0),(1,0,1),(0,2,0),(0,1,1),(0,0,2)]
def eadd (a b : E) : E := (a.1+b.1,a.2.1+b.2.1,a.2.2+b.2.2)
def products : List E := (quadMonoms.flatMap fun a => quadMonoms.map fun b => eadd a b).eraseDups

theorem quadratic_dimension : quadMonoms.length = 6 := by decide +kernel
theorem hankel_dimension : products.length = 15 := by decide +kernel
-- The symmetric matrix ambient dimension and the Hankel codimension.
theorem hankel_codim : 6*7/2 - products.length = 6 := by decide +kernel
-- Even using all 7 invariant action coordinates and one mass constraint,
-- an extreme feasible matrix cannot have rank >= 5.
theorem rank_cap (r : Nat) (h : r*(r+1) <= 2*(6+7+1)) : r <= 4 := by
  apply Nat.le_of_not_gt
  intro hn
  have h5 : 5 <= r := by omega
  have h6 : 6 <= r+1 := by omega
  have h30 : 30 <= r*(r+1) := by
    exact Nat.le_trans (Nat.mul_le_mul_right 6 h5) (Nat.mul_le_mul_left r h6)
  omega

-- Support-restricted action uses only six angular homogeneous quadratic coordinates.
theorem rank_cap_restricted (r : Nat) (h : r*(r+1) <= 2*(6+6+1)) : r <= 4 := by
  apply rank_cap r
  omega

-- Every row node evaluation can be recovered from the first row's k evaluations
-- and three coefficients per other row; identity holds universally over Int.
-- It is the coefficient-level reconstruction used for the real dimension bound.
theorem row_reconstruction (s x y a b c a0 b0 c0 common : Int) :
    common + s*s*a + s*x*b + s*y*c =
    (common + s*s*a0 + s*x*b0 + s*y*c0) +
      s*s*(a-a0) + s*x*(b-b0) + s*y*(c-c0) := by
  rw [Int.mul_sub, Int.mul_sub, Int.mul_sub]
  omega

theorem product_rank_cap (m k : Nat) (hm : 1 <= m) (hm' : m <= 5) (hk : k <= 4) :
    3*(m-1)+k <= 16 := by omega

theorem sharp_grid_cutoff (m : Nat) (hm : 6 <= m) : 16 < 3*m := by omega

end PlanarRowCompression35
#print axioms PlanarRowCompression35.rank_cap
#print axioms PlanarRowCompression35.row_reconstruction
#print axioms PlanarRowCompression35.product_rank_cap
