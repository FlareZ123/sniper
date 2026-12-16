import Std
import Init.Grind.Ring.Field
open Lean.Grind

/-! Scalar identities underlying the exact Koszul-chain reduction.
The geometric bundle arguments and vector-space dimension claims are in prose. -/
namespace RankElevenChains25
variable {F : Type} [Field F]

theorem multiplier_identity (b y0 y1 w p0 p1 : F)
    (h : (y1-b*y0)*w = p0+b*p1) :
    b*(y0*w+p1)=y1*w-p0 := by grind

theorem coefficient_rank_identity (a b x0 x1 y0 y1 w p0 p1 q0 q1 : F)
    (hp : (y1-b*y0)*w=p0+b*p1)
    (hq : (x1-a*x0)*w=q0+a*q1) :
    (x1*p0-y1*q0)+a*(-x0*p0-y1*q1)
      = -b*(x1-a*x0)*(y0*w+p1) ∧
    (x1*p1+y0*q0)+a*(-x0*p1+y0*q1)
      = (x1-a*x0)*(y0*w+p1) := by
  constructor <;> grind

theorem coefficient_relation_3 (b d0 d1 d2 c0 c1 c2 : F)
    (h : d0*c0+d1*c1+d2*c2=0) :
    d0*(-b*c0)+d1*(-b*c1)+d2*(-b*c2)=0 := by grind

theorem coefficient_relation_4 (b d0 d1 d2 d3 c0 c1 c2 c3 : F)
    (h : d0*c0+d1*c1+d2*c2+d3*c3=0) :
    d0*(-b*c0)+d1*(-b*c1)+d2*(-b*c2)+d3*(-b*c3)=0 := by grind

theorem one_sided_index (r k : Nat) (hr : 1 ≤ r ∧ r ≤ 3)
    (hk : 1 ≤ k ∧ k+1 ≤ r) :
    (k=1 ∧ 2≤r) ∨ (k=2 ∧ r=3) := by omega

theorem cubic_ratio_degree (d : Nat) (h : d ≤ 3) (hd : 7-d=4) : d=3 := by omega

theorem residual_length (l : Nat) (h : l+11=20) : l=9 := by omega

theorem polynomial_lift_budget (d e : Nat) (hd : d≤3) (he : e≤7) : d+e<11 := by omega

theorem graph_divisibility_budget (u v : Nat) (hu : u≤3) (hv : v≤1) : u+3*v<11 := by omega

theorem matrix_det_residual (d : Nat) (h : 11+d=12) : d=1 := by omega

theorem graph_cokernel_chern : (4+1*3 : Int) = (6+3+1)-3*1 := by decide

theorem aligned_rank_cap (d e : Nat) (hd : d≤3) (he : e≤5) : d+e+1≤9 := by omega

end RankElevenChains25
#print axioms RankElevenChains25.multiplier_identity
#print axioms RankElevenChains25.coefficient_rank_identity
#print axioms RankElevenChains25.coefficient_relation_3
#print axioms RankElevenChains25.coefficient_relation_4
#print axioms RankElevenChains25.one_sided_index
#print axioms RankElevenChains25.cubic_ratio_degree
#print axioms RankElevenChains25.residual_length
#print axioms RankElevenChains25.polynomial_lift_budget
#print axioms RankElevenChains25.graph_divisibility_budget
#print axioms RankElevenChains25.matrix_det_residual
#print axioms RankElevenChains25.graph_cokernel_chern
#print axioms RankElevenChains25.aligned_rank_cap
