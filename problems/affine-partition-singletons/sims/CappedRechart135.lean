
import Lean
set_option maxHeartbeats 0

namespace CappedRechart135

private theorem incidence_bound (U F umax : Int)
    (hu : U ≤ umax) (hf : 0 ≤ F)
    (hi : (324-U)*F ≤ 17*U) :
    (324-umax)*F ≤ 17*umax := by
  have h := Int.mul_le_mul_of_nonneg_right (show 324-umax ≤ 324-U by omega) hf
  omega

/-- Scalar contradiction for a capped mass-170 plane-blocking chart,
    assuming the no-unit zero-pencil theorem and the exact dual identities. -/
theorem mass170_J72 (e J S V U F : Int)
    (he : 0 ≤ e) (hj : 0 ≤ J ∧ J ≤ 72) (hs : 0 ≤ S)
    (hv : 0 ≤ V) (hu : 0 ≤ U ∧ U ≤ 307) (hf : 0 ≤ F)
    (hS : S ≤ 79 + J - 8*e)
    (hV : V = S + e*(e-1)-J)
    (hT : V ≤ 8*(10+18*e-U))
    (hinc : (324-U)*F ≤ 17*U)
    (hW : 180+17*e ≤ S+9*F)
    (hzero : e ≤ 8 → F=0)
    (hcross : 32*(307-U) ≤ S*S) : False := by
  by_cases hsmall : e ≤ 8
  · have hF := hzero hsmall
    omega
  have hecases : e=9 ∨ e=10 ∨ e=11 ∨ e=12 ∨ e=13 ∨ e=14 ∨ e=15 ∨ e=16 ∨ e=17 ∨ e=18 := by omega
  rcases hecases with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · have hU : U ≤ 172 := by omega
    have hF0 := incidence_bound U F 172 hU hf hinc
    have hF : F ≤ 19 := by omega
    omega
  · have hU : U ≤ 187 := by omega
    have hF0 := incidence_bound U F 187 hU hf hinc
    have hF : F ≤ 23 := by omega
    omega
  · have hU : U ≤ 203 := by omega
    have hF0 := incidence_bound U F 203 hU hf hinc
    have hF : F ≤ 28 := by omega
    omega
  · have hU : U ≤ 218 := by omega
    have hF0 := incidence_bound U F 218 hU hf hinc
    have hF : F ≤ 34 := by omega
    omega
  · have hU : U ≤ 233 := by omega
    have hB : S ≤ 47 := by omega
    have hsq := Int.mul_self_le_mul_self hs hB
    omega
  · have hU : U ≤ 248 := by omega
    have hB : S ≤ 39 := by omega
    have hsq := Int.mul_self_le_mul_self hs hB
    omega
  · have hU : U ≤ 262 := by omega
    have hB : S ≤ 31 := by omega
    have hsq := Int.mul_self_le_mul_self hs hB
    omega
  · have hU : U ≤ 277 := by omega
    have hB : S ≤ 23 := by omega
    have hsq := Int.mul_self_le_mul_self hs hB
    omega
  · have hU : U ≤ 291 := by omega
    have hB : S ≤ 15 := by omega
    have hsq := Int.mul_self_le_mul_self hs hB
    omega
  · have hU : U ≤ 304 := by omega
    have hB : S ≤ 7 := by omega
    have hsq := Int.mul_self_le_mul_self hs hB
    omega

/-- Necessary lower bounds for any nonunit-bearing normal class of mass187. -/
theorem bad_normal_187 (e S : Int)
    (he : 0 ≤ e ∧ e ≤ 5) (hs : S ≤ 72)
    (hbad : 146-9*e ≤ S ∨ 123-8*e ≤ S ∨
            142-11*e ≤ S ∨ 138-11*e ≤ S) : False := by omega

/-- The extension of A5's minimum-line incidence contradiction to e=5.
    The local bound of nine minimum lines through each simple point is
    an external geometric hypothesis proved in the cited Frobenius-gap lemma. -/
theorem e5_simple_rich (J V N : Int)
    (hj : 0 ≤ J) (hv : 0 ≤ V) (hV : V=20-J)
    (hlower : 1470-17*J ≤ 5*(N-24))
    (hupper : 5*N ≤ 909+9*V) : False := by omega

/-- Equality in the selected-centre-lines union bound cannot hold for
    every subset when (q,C)=(10,21) or (11,15). Here h is the number
    of the seventeen centre lines through a repeated point of weight w. -/
theorem heavy_equality_range (q C h w : Int)
    (hq : (q=10 ∧ C=21) ∨ (q=11 ∧ C=15))
    (hh : 0 ≤ h ∧ h ≤ 17)
    (hw : 2 ≤ w) (hcap : w ≤ 7)
    (hmin : w ≤ max 0 (h-(17-q)))
    (hmax : min h q ≤ w+1) : False := by omega

/-- Exact row-pair identities. -/
theorem heavy34_cost_one : 17*25+17 < (34*33/2 : Nat) := by decide
theorem heavy34_cost_eight : 17*53+17 = (34*33/2 : Nat)+17*21 := by decide
theorem heavy51_cost_nine : 17*87+51 = (51*50/2 : Nat)+17*15 := by decide
theorem heavy34_union : 100-(10*9/2 : Nat)-21=34 := by decide
theorem heavy51_union : 121-(11*10/2 : Nat)-15=51 := by decide

#print axioms mass170_J72
#print axioms bad_normal_187
#print axioms e5_simple_rich
#print axioms heavy_equality_range
#print axioms heavy34_cost_one
#print axioms heavy34_cost_eight
#print axioms heavy51_cost_nine
#print axioms heavy34_union
#print axioms heavy51_union
end CappedRechart135
