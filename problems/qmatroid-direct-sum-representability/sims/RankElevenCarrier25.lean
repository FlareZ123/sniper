import Std
import Init.Grind.Ring.Field
open Lean.Grind

/-! Coordinate classification in the exact basis
(p00,p10,p01,p11,Xp10,Xp01,Xp11) of the polynomial carrier.
The degree/gcd argument establishing that this is the full multiplier
space and basis is given in the companion mathematical manuscript. -/
namespace RankElevenCarrier25
variable {F : Type} [Field F]

def cVec (r l0 l1 s t : F) : Fin 7 → F :=
  fun i => match i.val with
  | 0 => s*r
  | 1 => t*r
  | 2 => s*l0
  | 3 => t*l0
  | 4 => 0
  | 5 => s*l1
  | _ => t*l1

def dVec (r l0 l1 s t : F) : Fin 7 → F :=
  fun i => match i.val with
  | 0 => s*r
  | 1 => s*l0
  | 2 => t*r
  | 3 => t*l0
  | 4 => s*l1
  | 5 => 0
  | _ => t*l1

theorem c_mul_identity (p0 p1 p2 p3 r l : F) :
    p0*(r*p1+l*p3)-p1*(r*p0+l*p2)=l*(p0*p3-p1*p2) := by grind

theorem d_mul_identity (p0 p1 p2 p3 r l : F) :
    p0*(r*p2+l*p3)-p2*(r*p0+l*p1)=l*(p0*p3-p1*p2) := by grind

-- The equations of a common vector in the displayed coordinate basis.
theorem intersection_outside_Q (r l0 l1 R L0 L1 s t S T : F)
    (hl : l1 ≠ 0) (hL : L1 ≠ 0) (hn : s ≠ 0 ∨ t ≠ 0)
    (h1 : t*r=S*L0) (h2 : s*l0=T*R)
    (h3 : t*l0=T*L0) (h4 : 0=S*L1)
    (h5 : s*l1=0) (h6 : t*l1=T*L1) :
    s=0 ∧ S=0 ∧ r=0 ∧ R=0 ∧ l0*L1=L0*l1 := by
  have hs : s=0 := by grind
  have hS : S=0 := by grind
  have ht : t≠0 := by grind
  have hT : T≠0 := by grind
  have hr : r=0 := by grind
  have hR : R=0 := by grind
  have hmul : t*(l0*L1-L0*l1)=0 := by grind
  have hdiff : l0*L1-L0*l1=0 := by grind
  grind

theorem intersection_mixed (l1 L1 s t T : F)
    (hl : l1 ≠ 0) (hL : L1=0) (hn : s≠0 ∨ t≠0)
    (h5 : s*l1=0) (h6 : t*l1=T*L1) : False := by grind

theorem vector_intersection_outside_Q (r l0 l1 R L0 L1 s t S T : F)
    (hl : l1 ≠ 0) (hL : L1 ≠ 0) (hn : s ≠ 0 ∨ t ≠ 0)
    (h : cVec r l0 l1 s t = dVec R L0 L1 S T) :
    s=0 ∧ S=0 ∧ r=0 ∧ R=0 ∧ l0*L1=L0*l1 := by
  apply intersection_outside_Q r l0 l1 R L0 L1 s t S T hl hL hn
  · exact congrFun h 1
  · exact congrFun h 2
  · exact congrFun h 3
  · exact congrFun h 4
  · exact congrFun h 5
  · exact congrFun h 6

theorem vector_intersection_mixed (r l0 l1 R L0 L1 s t S T : F)
    (hl : l1 ≠ 0) (hL : L1=0) (hn : s≠0 ∨ t≠0)
    (h : cVec r l0 l1 s t = dVec R L0 L1 S T) : False := by
  apply intersection_mixed l1 L1 s t T hl hL hn
  · exact congrFun h 5
  · exact congrFun h 6

-- Standard Q-contained ruling intersection: use coefficient pairs (r,l), (R,L).
theorem standard_common (r l R L : F) :
    R*r=r*R ∧ L*r=r*L ∧ R*l=l*R ∧ L*l=l*L := by grind

theorem degree_multiplier (a b : Nat) (hab : a+b≤12) (hb : b=11) : a≤1 := by omega

theorem dimension_budget (q w : Nat) (hq : q=4) (hw : w=3) : q+w=7 := by omega

end RankElevenCarrier25
#print axioms RankElevenCarrier25.c_mul_identity
#print axioms RankElevenCarrier25.d_mul_identity
#print axioms RankElevenCarrier25.intersection_outside_Q
#print axioms RankElevenCarrier25.intersection_mixed
#print axioms RankElevenCarrier25.standard_common
#print axioms RankElevenCarrier25.degree_multiplier
#print axioms RankElevenCarrier25.dimension_budget
#print axioms RankElevenCarrier25.vector_intersection_outside_Q
#print axioms RankElevenCarrier25.vector_intersection_mixed
