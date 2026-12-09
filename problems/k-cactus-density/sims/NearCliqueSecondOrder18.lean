import Std

/-! Finite algebraic and local intersection checks for the analytic second-order
marked-sieve theorem. No asymptotic or graph-counting theorem is claimed here. -/
namespace NearCliqueSecondOrder18

-- Exact cancellation of the exceptional three-mark anchor pair and star motifs.
theorem mark_cancellation (a i j t c d b p : Int) :
    ((a+i)*p^2 + (d*c-i+j)*p^3 + (b-j)*p^4)
      - (a*p^2 + t*p^3)
      = i*p^2 + (d*c+j-t)*p^3 + b*p^4 - i*p^3 - j*p^4 := by
  grind

-- Eight times the quadratic logarithm coefficient after discarding the
-- higher-order i*p^3 and j*p^4 terms.  2*b=c*(c-1) is the pair count.
theorem logarithm_cancellation (i j t c d b p : Int)
    (hb : 2*b = c*c-c) :
    2*i*p^2 + 2*(d*c+j-t)*p^3 + 2*b*p^4 - (d*p+c*p^2)^2
      = (2*i-d*d)*p^2 + 2*(j-t)*p^3 - c*p^4 := by
  grind

-- The degree-overlap upper bound is sufficient; no extra regularity of
-- the near-clique competitor is needed at the threshold step.
theorem threshold_bound (n d r c : Int) (hc : c <= r*(d-1)) :
    6*n*(d-2) - 12*c - n >= 6*(d-1)*(n-2*r) - 7*n := by
  have h : 0 <= 12*(r*(d-1)-c) := by omega
  grind

-- In units of 1/6, the limiting second-order contribution is -1.
theorem clique_second_order_constant : (6 : Int)*2-3-12+2 = -1 := by decide

-- Local mark geometry: three pairwise intersecting distinct edges of a
-- simple graph are a star or triangle. The following explicit form fixes
-- two intersecting edges as (x,a),(x,b); a third touching both either
-- contains x or is exactly {a,b}.
def incident (e : Nat × Nat) (v : Nat) : Prop := e.1 = v ∨ e.2 = v

theorem three_edge_geometry (x a b u v : Nat) (hab : a ≠ b)
    (_huv : u ≠ v)
    (h1 : incident (u,v) x ∨ incident (u,v) a)
    (h2 : incident (u,v) x ∨ incident (u,v) b) :
    incident (u,v) x ∨ (u=a ∧ v=b) ∨ (u=b ∧ v=a) := by
  unfold incident at *
  grind

#print axioms mark_cancellation
#print axioms logarithm_cancellation
#print axioms threshold_bound
#print axioms clique_second_order_constant
#print axioms three_edge_geometry
end NearCliqueSecondOrder18

namespace NearCliqueSecondOrder18
-- The exact identity behind the degree-deficit argument.
theorem degree_deficit_decomposition (n d s r c : Int) :
    n*(s-2)-2*c = n*(s-d)+(d-1)*(n-2*r)+(2*r*(d-1)-2*c)-n := by
  grind

-- The two endpoint singleton groups' cross term cancels from the logarithm.
theorem endpoint_cross_cancellation (x y i : Int) :
    2*(i+x*y)-(x+y)^2 = 2*i-x*x-y*y := by
  grind

-- Integer k is either 0 or 1 if alpha + k + 2 beta <= 7/6 + error,
-- with alpha,beta nonnegative and error < 5/6. This is the exact scaled form.
theorem competitor_shape_cutoff (k a b err scale : Int)
    (hk : 0 <= k) (ha : 0 <= a) (hb : 0 <= b) (hs : 0 < scale)
    (he : err < 5*scale) (hcomp : a+6*k*scale+b <= 7*scale+err) :
    k = 0 ∨ k = 1 := by
  by_cases hklt : k < 2
  · omega
  · have hk2 : 2 <= k := by omega
    have hm : 12*scale <= 6*k*scale := by
      have hmul := Int.mul_le_mul_of_nonneg_right hk2 (show 0 <= scale by omega)
      grind
    omega

-- If the removed clique is smaller than the largest admissible clique, the
-- residue is at least the clique's order; simple exact triangular arithmetic.
theorem triangular_residue (r h : Int) (hr : 2*r >= (h+1)*(h+2)) :
    2*r - h*(h+1) >= 2*(h+1) := by grind

#print axioms degree_deficit_decomposition
#print axioms endpoint_cross_cancellation
#print axioms competitor_shape_cutoff
#print axioms triangular_residue
end NearCliqueSecondOrder18
