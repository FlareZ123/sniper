import WeightedFour50
import Weighted39Scalar5
open Lean.Grind Std
namespace Weighted39Network5
-- The network representation and algebraic reduction identities are imported
-- from Agent50's exact WeightedFour50.lean, not copied or reaxiomatized.
-- The induction below adapts that proof to the newly checked rational radius.
open WeightedFour50 (NormData Net cap direct Valid valid_cap ab eff zval cap_ser cap_direct edge_eff par_eff ser_eff norm_subone norm_nonzero norm_den_series norm_den_root eff_reconstruct mul_ne_zero')
open Weighted39Scalar5 (rad scale bound scale_spec bound_spec rad_nonneg rad_zero rad_parallel total_bound denominator_positive series_scalar root_denominator_positive)
set_option linter.unusedVariables false
set_option linter.unusedSectionVars false
set_option maxHeartbeats 3000000
section Network
variable {C : Type u} {R : Type v} [Field C] [Field R] [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]
variable (N : NormData C R)
-- Direct terminal edge capacity is separated from capacity carried by series branches.
def Good (M : R) (q : C) (H : Net C) : Prop :=
  (ab q H).2≠0 ∧ ∃ u e : C,
    eff q H=u+e ∧ N.val (1+u)≤1 ∧ N.val u≤direct N H ∧
    N.val e≤rad (scale M) (cap N H-direct N H)

theorem good_bound (M : R) (q : C) (H : Net C) (hM : 0<M) (hc : cap N H≤M) (h : Good N M q H) :
    N.val (eff q H)≤cap N H ∧ N.val (eff q H)≤bound M := by
  obtain ⟨hb,u,e,he,hu,hud,her⟩ := h
  obtain ⟨hd,hdt⟩ := cap_direct N H
  have htotal := total_bound M (cap N H) (direct N H) (N.val u) (N.val e) hM hc hd hdt (N.nonneg u) hud (norm_subone N u hu) her
  have hsum := N.add u e
  rw [he]
  exact ⟨le_trans hsum htotal.1,le_trans hsum htotal.2⟩

theorem good_edge (M : R) (q v : C) (h : N.val (1+v)≤1) : Good N M q (.edge v) := by
  obtain ⟨hb,hv⟩ := edge_eff q v
  refine ⟨hb,v,0,?_,h,?_,?_⟩
  · rw [hv,Semiring.add_zero]
  · exact le_refl _
  · simp [cap,direct,N.zero,AddCommGroup.sub_self,rad_zero,le_refl]

theorem good_par (M : R) (q : C) (a b : Net C) (hM : 0<M) (hc : cap N a+cap N b≤M)
    (ha : Good N M q a) (hb : Good N M q b) : Good N M q (.par a b) := by
  obtain ⟨haB,ua,ea,hae,hua,huad,hear⟩ := ha
  obtain ⟨hbB,ub,eb,hbe,hub,hubd,hebr⟩ := hb
  obtain ⟨hB,hv⟩ := par_eff q a b haB hbB
  let u := (1+ua)*(1+ub)-1
  let e := (1+ua)*eb+(1+ub)*ea+ea*eb
  refine ⟨hB,u,e,?_,?_,?_,?_⟩
  · dsimp [u,e]
    rw [hv,hae,hbe]; grind
  · have he : 1+u=(1+ua)*(1+ub) := by dsimp [u]; grind
    rw [he,N.mul]
    have h1 := OrderedRing.mul_le_mul_of_nonneg_right hua (N.nonneg (1+ub))
    grind
  · have he : u=ua+(1+ua)*ub := by dsimp [u]; grind
    rw [he]
    have h1 := N.add ua ((1+ua)*ub)
    rw [N.mul] at h1
    have h2 := OrderedRing.mul_le_mul_of_nonneg_right hua (N.nonneg ub)
    change N.val (ua+(1+ua)*ub)≤direct N a+direct N b
    grind
  · obtain ⟨hda,hda'⟩ := cap_direct N a
    obtain ⟨hdb,hdb'⟩ := cap_direct N b
    obtain ⟨hL,hML,hL2⟩ := scale_spec M hM
    let xa := cap N a-direct N a
    let xb := cap N b-direct N b
    have hx : 0≤xa := by dsimp [xa]; grind
    have hy : 0≤xb := by dsimp [xb]; grind
    have hxy : xa+xb≤scale M := by dsimp [xa,xb]; grind
    have hrad := rad_parallel (scale M) xa xb hL hx hy hxy
    have h1 := N.add ((1+ua)*eb+(1+ub)*ea) (ea*eb)
    have h2 := N.add ((1+ua)*eb) ((1+ub)*ea)
    rw [N.mul] at h1
    rw [N.mul,N.mul] at h2
    have h3 := OrderedRing.mul_le_mul_of_nonneg_right hua (N.nonneg eb)
    have h4 := OrderedRing.mul_le_mul_of_nonneg_right hub (N.nonneg ea)
    have h5 := OrderedRing.mul_le_mul_of_nonneg_right hear (N.nonneg eb)
    have hnra : 0≤rad (scale M) xa := rad_nonneg _ _ hL hx (by grind)
    have h6 := OrderedRing.mul_le_mul_of_nonneg_left hebr hnra
    change N.val e≤rad (scale M) (cap N a+cap N b-(direct N a+direct N b))
    have hex : cap N a+cap N b-(direct N a+direct N b)=xa+xb := by dsimp [xa,xb]; grind
    rw [hex]
    dsimp [e]
    change N.val ea≤rad (scale M) xa at hear
    change N.val eb≤rad (scale M) xb at hebr
    grind

theorem good_ser (M : R) (q : C) (a b : Net C) (hM : 0<M) (hQ : 39*M≤10*N.val q)
    (hca : cap N a≤M) (hcb : cap N b≤M) (ha : Good N M q a) (hb : Good N M q b) : Good N M q (.ser a b) := by
  have hba := good_bound N M q a hM hca ha
  have hbb := good_bound N M q b hM hcb hb
  let x := eff q a
  let y := eff q b
  let den := q+x+y
  have hden := norm_den_series N q x y
  have hdenpos := denominator_positive M (N.val q) (N.val x) (N.val y) (N.val den) hM hQ hba.2 hbb.2 hden
  have hdennz := norm_nonzero N den hdenpos
  obtain ⟨hB,hv⟩ := ser_eff q a b ha.1 hb.1 hdennz
  refine ⟨hB,0,eff q (.ser a b),?_,?_,?_,?_⟩
  · rw [AddCommMonoid.zero_add]
  · simp [Semiring.add_zero,N.one,le_refl]
  · simp [direct,N.zero,le_refl]
  · have hnorm := congrArg N.val hv
    rw [N.mul,N.mul] at hnorm
    have hsub : cap N (.ser a b)-direct N (.ser a b)=cap N (.ser a b) := by simp [direct]; grind
    rw [hsub,cap_ser]
    split
    · rename_i hle
      have hlam : 0≤cap N a := le_trans (cap_direct N a).1 (cap_direct N a).2
      exact (series_scalar M (N.val q) (cap N a) (N.val x) (N.val y) (N.val den) (N.val (eff q (.ser a b))) hM hQ hlam hca (N.nonneg x) (N.nonneg y) hba.1 hba.2 hbb.2 hden (N.nonneg _) hnorm).2
    · rename_i hle
      have hlam : 0≤cap N b := le_trans (cap_direct N b).1 (cap_direct N b).2
      have hden' : N.val q-N.val y-N.val x≤N.val den := by grind
      have hnorm' : N.val (eff q (.ser a b))*N.val den=N.val y*N.val x := by dsimp [den,x,y]; grind
      exact (series_scalar M (N.val q) (cap N b) (N.val y) (N.val x) (N.val den) (N.val (eff q (.ser a b))) hM hQ hlam hcb (N.nonneg y) (N.nonneg x) hbb.1 hbb.2 hba.2 hden' (N.nonneg _) hnorm').2

theorem good_all (M : R) (q : C) (H : Net C) (hM : 0<M) (hQ : 39*M≤10*N.val q) (h : Valid N M H) : Good N M q H := by
  induction h with
  | edge v h₁ h₂ => exact good_edge N M q v h₁
  | par a b ha hb hc ia ib => exact good_par N M q a b hM hc ia ib
  | ser a b ha hb ia ib => exact good_ser N M q a b hM hQ (valid_cap N ha) (valid_cap N hb) ia ib

-- Full abstract recursive partition polynomial theorem for all finite binary
-- series/parallel expressions and all field/norm instances satisfying the
-- stated standard algebraic norm laws. The graph-to-expression and flow
-- identities, and complex modulus instance, are the external bridges.
theorem zero_free (M : R) (q : C) (H : Net C) (hM : 0<M) (hQ : 39*M≤10*N.val q) (h : Valid N M H) : zval q H≠0 := by
  have hg := good_all N M q H hM hQ h
  have hB := hg.1
  have hb := (good_bound N M q H hM (valid_cap N h) hg).2
  have hden := root_denominator_positive M (N.val q) (N.val (eff q H)) (N.val (q+eff q H)) hM hQ hb (norm_den_root N q (eff q H))
  have hq := norm_nonzero N q (by grind)
  have hd := norm_nonzero N (q+eff q H) hden
  have he := eff_reconstruct q H hB
  have hz : zval q H=q*(ab q H).2*(q+eff q H) := by unfold zval; rw [he]; grind
  rw [hz]
  exact mul_ne_zero' _ _ (mul_ne_zero' _ _ hq hB) hd
end Network
#print axioms good_all
#print axioms zero_free
end Weighted39Network5
