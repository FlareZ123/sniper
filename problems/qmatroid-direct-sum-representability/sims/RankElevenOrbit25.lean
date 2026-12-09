import Std
import Init.Grind.Ring.Field
open Lean.Grind

/-! Scalar and finite degree computations used in the rank-eleven orbit argument.
The geometric intersection bounds and determinantal incidence constructions are
proved in the accompanying manuscript, not assumed as Lean theorems. -/
namespace RankElevenOrbit25

theorem residual_degree (s t : Fin 4) (hs : 0 < s.val) (ht : 0 < t.val) :
    (4-s.val)*t.val + (4-t.val)*s.val ≤ 10 := by decide +revert

theorem repeated_factor (s t : Nat) (hs : 0 < s) (ht : 0 < t)
    (hg : 2*s ≤ 3) (hh : 2*t ≤ 3) : s = 1 ∧ t = 1 := by omega

theorem distinct_factor_intersection (s t u v : Fin 4)
    (hs : 0 < s.val) (ht : 0 < t.val) (hu : 0 < u.val) (hv : 0 < v.val)
    (hg : s.val+u.val ≤ 3) (hh : t.val+v.val ≤ 3) :
    s.val*v.val+t.val*u.val < 11 := by decide +revert

theorem reduced_of_length (m : Nat) (hm : 0 < m) (h : 11*m ≤ 20) : m = 1 := by omega

theorem simple_purity_zero (m d : Nat) (hm : 0 < m) (hd : d ≤ 8)
    (h : 11*m ≤ 2*d) : m = 1 := by omega

theorem rank_correction (d r : Nat) (hr : 1 ≤ r ∧ r ≤ 2)
    (h : d+3+r=6) : (d=2 ∧ r=1) ∨ (d=1 ∧ r=2) := by omega

theorem projection_incidence_degree : 18 - 9 = (9 : Nat) := by decide

theorem contraction_incidence_degree : (4*5/2)*2 = (20 : Nat) := by decide

variable {F : Type} [Field F]

theorem regular_lift (a b u v : F) (hb : b ≠ 0) (h : a*u+b*v=0) :
    ∃ w : F, u=b*w ∧ v=-(a*w) := by
  refine ⟨u/b, ?_, ?_⟩ <;> grind

theorem regular_lift_other (a b u v : F) (ha : a ≠ 0) (h : a*u+b*v=0) :
    ∃ w : F, u=b*w ∧ v=-(a*w) := by
  refine ⟨-v/a, ?_, ?_⟩ <;> grind

theorem lift_unique (a b w w' : F) (h : a ≠ 0 ∨ b ≠ 0)
    (h₁ : b*w=b*w') (h₂ : -(a*w)=-(a*w')) : w=w' := by grind

theorem split_chain_identity (b z0 z1 w0 w1 r0 r1 s0 s1 q0 q1 : F)
    (hr : b*w0=r0+b*r1) (hs : w0-b*w1=s0+b*s1) (hq : w1=q0+b*q1) :
    b*(z0*(z0*w0+z1*w1)-(z0*z0*r1-z0*z1*s1-z1*z1*q1))
      = z1*(z0*w0+z1*w1)+(z0*z0*r0-z0*z1*s0-z1*z1*q0) := by grind

end RankElevenOrbit25
#print axioms RankElevenOrbit25.residual_degree
#print axioms RankElevenOrbit25.repeated_factor
#print axioms RankElevenOrbit25.distinct_factor_intersection
#print axioms RankElevenOrbit25.reduced_of_length
#print axioms RankElevenOrbit25.simple_purity_zero
#print axioms RankElevenOrbit25.rank_correction
#print axioms RankElevenOrbit25.projection_incidence_degree
#print axioms RankElevenOrbit25.contraction_incidence_degree
#print axioms RankElevenOrbit25.regular_lift
#print axioms RankElevenOrbit25.regular_lift_other
#print axioms RankElevenOrbit25.lift_unique
#print axioms RankElevenOrbit25.split_chain_identity
