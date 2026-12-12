import Std.Tactic

/-! Scalar inequalities for the sparse codegree-two edge lemma.
The graph incidence counts are justified in the accompanying manuscript. -/
namespace StrictSparseEdge71

theorem vertex_weight (d eps k p : Int)
    (he : 0 <= eps) (hk : 0 <= k) (hp : p = d-k)
    (hlo : k <= 2*eps) (hhi : 2*eps <= 4*k) :
    (eps-2)*p <= (eps-2)*(d-2) := by
  by_cases h : eps <= 1
  · have hh : d-2 <= p := by omega
    have hc : eps-2 <= 0 := by omega
    exact Int.mul_le_mul_of_nonpos_left hc hh
  · by_cases h' : eps = 2
    · subst eps
      simp
    · have hh : p <= d-2 := by omega
      have hc : 0 <= eps-2 := by omega
      exact Int.mul_le_mul_of_nonneg_left hh hc

theorem weighted_total (n m E S : Int)
    (hn : 7 <= n) (hm : 2*m <= 9*n)
    (hE : E <= m-3*n+3) (hS : S <= 7*E-4*m+4*n) :
    S < 0 := by omega

theorem orient_small (a b : Nat) (h : a+b <= 3) :
    (a <= 1 ∧ a <= b) ∨ (b <= 1 ∧ b <= a) := by omega

end StrictSparseEdge71
