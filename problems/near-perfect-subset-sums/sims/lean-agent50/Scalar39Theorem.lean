import Scalar39Even
import Scalar39Profile

namespace Scalar39Agent50
set_option maxRecDepth 100000
set_option maxHeartbeats 0
set_option exponentiation.threshold 10000

-- The actual mathematical assertion, not a census of an assumed moment model.
-- Every list is a set of indexed occurrences; equal residue labels remain distinct.
theorem scalar39_uniform (xs : List Nat) (hm:xs.length=78) (hv:∀ a∈xs,a<11)
    (hU:∀ y<11,countAt xs 39 y=target) : ∃ c<11,∀ x<11,xs.count x=(if x=c then 8 else 7) := by
  obtain ⟨t,ht,hcenter⟩ := center_exists xs hm
  let C := xs.map (affine 1 t)
  obtain ⟨s,hs,hS,hcan⟩ := canonical_scale (oddMoment C)
  let D := C.map (affine s 0)
  have hDsize : D.length=78 := by simp [D,C,hm]
  have hDvalid : ∀ a∈D,a<11 := affine_valid C s 0
  have hDU : ∀ y<11,countAt D 39 y=target := affine_uniform C s 0 hs hS (affine_uniform xs 1 t (by decide) (by decide) hU)
  have hDc : mm D 1=0 := by
    change labelMoment (C.map (affine s 0)) 1%11=0
    rw [scale_moment,Nat.mul_mod,show labelMoment C 1%11=0 from hcenter]
    simp
  have hDcan : canon (oddMoment D)=true := by unfold D; rw [oddMoment_scale]; exact hcan
  have hM := moments_match D hDsize hDc hDU
  have hD := centered_canonical_balanced D hDsize hDvalid hDcan hM hDU
  refine ⟨(11-t)%11,Nat.mod_lt _ (by decide),?_⟩
  intro x hx
  let y := affine 1 t x
  let z := affine s 0 y
  have hy : y<11 := Nat.mod_lt _ (by decide)
  have hz : z<11 := Nat.mod_lt _ (by decide)
  have he1 : C.count y=xs.count x := affine_count xs 1 t x (by decide) (by decide) hx hv
  have he2 : D.count z=C.count y := affine_count C s 0 y hs hS hy (affine_valid xs 1 t)
  rw [← he1,← he2,← getD_profile D z hz,hD]
  have hzero : z=0 ↔ x=(11-t)%11 := by
    have he := affine_inj s 0 y 0 hs hS hy (by decide)
    change affine s 0 y=0 ↔ x=(11-t)%11
    have h0 : affine s 0 0=0 := by simp [affine]
    rw [h0] at he
    rw [he]
    unfold y affine
    omega
  by_cases h : z=0
  · have hx' := hzero.mp h
    simp [h,hx',balanced]
  · have hx' : x≠(11-t)%11 := fun e => h (hzero.mpr e)
    have hg : ∀ w:Nat, w<11 → w≠0 → balanced.getD w 0=7 := by
      intro w hw hn
      cases w with
      | zero => contradiction
      | succ w =>
        change (List.replicate 10 7).getD w 0=7
        simp only [List.getD_eq_getElem?_getD,List.getElem?_replicate,if_pos (show w<10 by omega),Option.getD_some]
    rw [hg z hz h,if_neg hx']

#print axioms scalar39_uniform
end Scalar39Agent50
