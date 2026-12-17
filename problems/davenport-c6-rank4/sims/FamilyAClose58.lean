import FamilyACounts19
import CapacityQuota58
open Lean.Grind

/-! Close the literal normalized Family A atom case using the quota
hyperplane on selected actual labels, not another matching construction. -/
namespace DavenportFamilyAClose58
open DavenportCoefficient117 DavenportFamilyALinear19 DavenportFamilyABasis19
open DavenportFamilyACapacity19 DavenportFamilyACounts19 DavenportFamilyAAffine19
open DavenportFamilyASpan19 DavenportFamilyAQuota19 DavenportFamilyAPolar19 DavenportFamilyAGroups19
open DavenportCover19 DavenportLiteral19 DavenportNormalize19 DavenportCompression19 DavenportExact42

abbrev C : F := halfPow 15*4

theorem C_ne : C≠0 := by decide

theorem affine_basis_contradiction (P : G→W→Prop) (B : TaggedBasis P)
    (ha : ∀ i,B.vec i=aug (odd (B.vec i))) (a : List V) (hl : a.length=15)
    (hv : ∀ i,phi (odd (B.vec i)::a)=C) : False := by
  let f : W→F := fun w => phi (odd w::a)-C*w 4
  have hf : LinearF f := by
    constructor
    · intro x y
      change phi (odd (av x y)::a)-C*(x 4+y 4)=f x+f y
      rw [odd_add]
      change phi (addV (odd x) (odd y)::a)-C*(x 4+y 4)=f x+f y
      rw [phi_add_head a hl]
      dsimp [f]
      grind
    · intro c x
      change phi (odd (sv c x)::a)-C*(c*x 4)=c*f x
      rw [odd_scale]
      change phi (smulV c (odd x)::a)-C*(c*x 4)=c*f x
      rw [phi_scale_head a hl]
      dsimp [f]
      grind
  have hz : ∀ i,f (B.vec i)=0 := by
    intro i
    have hlast : B.vec i 4=1 := by rw [ha i]; rfl
    dsimp [f]
    rw [hv i,hlast]
    grind
  have hnon : f (unit 4)≠0 := by
    dsimp [f]
    rw [odd_unit4,phi_zero_head]
    change (0:F)-C*1≠0
    have h := C_ne
    grind
  let w : W := unit 4
  let z := vsum ((inds 5).map (fun i => sv (B.T.toFun w i) (B.vec i)))
  have he : B.T.toFun z=B.T.toFun w := by
    unfold z
    rw [iso_sum,List.map_map]
    have he' : (inds 5).map (B.T.toFun ∘ fun i => sv (B.T.toFun w i) (B.vec i)) =
        (inds 5).map (fun i => sv (B.T.toFun w i) (unit i)) := by
      apply List.map_congr_left
      intro i _
      simp only [Function.comp_apply,B.T.scale,B.unit_eq]
    rw [he',decompose]
  have hzw : z=w := by
    have h := congrArg B.T.invFun he
    simpa only [B.T.left] using h
  have hzero : f z=0 := by
    unfold z
    rw [linear_sum hf]
    apply sumF_all_zero
    intro b hb
    obtain ⟨x,hx,rfl⟩ := List.mem_map.mp hb
    obtain ⟨i,_,rfl⟩ := List.mem_map.mp hx
    rw [hf.scale,hz]
    exact Fin.mul_zero _
  rw [hzw] at hzero
  exact hnon hzero

theorem literal_no_familyA (xs : List CRTVec) (hc : Canonical 8 xs)
    (ha : atomCRT xs) (hl : xs.length=38) : False := by
  classical
  let labels : G→List V := labelsA xs
  let m : G→Nat := fun g => (labels g).length/2
  have hsize : ∀ g,(labels g).length=2*m g+1 := by
    intro g
    have hg : keyA g∈keys 8 := by
      rw [keys8_map]
      exact List.mem_map.mpr ⟨g,by change g∈inds 8; exact inds_mem 8 g,rfl⟩
    have h := canonical_fiber_odd 8 (Or.inr rfl) xs hc (keyA g) hg
    change (fiber xs (keyA g)).length%2=1 at h
    have he : (labels g).length=(fiber xs (keyA g)).length := by simp [labels,labelsA]
    change (labels g).length=2*((labels g).length/2)+1
    omega
  let P : G→W→Prop := fun g w => ∃ y∈labels g,w=aug y
  have hP : Spans (fun w => ∃ g,P g w) := by
    intro f hf hn
    obtain ⟨x,hx,hfx⟩ := no_aug_annihilator xs hc ha hl f hf hn
    have hp := canonical_partition 8 (Or.inr rfl) xs hc
    obtain ⟨l,hl',hxl⟩ := List.mem_flatten.mp (hp.mem_iff.mp hx)
    obtain ⟨b,hb,rfl⟩ := List.mem_map.mp hl'
    rw [keys8_map] at hb
    obtain ⟨g,_,rfl⟩ := List.mem_map.mp hb
    exact ⟨aug x.2,⟨g,x.2,List.mem_map.mpr ⟨x,hxl,rfl⟩,rfl⟩,hfx⟩
  obtain ⟨B,hmin⟩ := minimal_basis P m (tagged_exists P hP)
  let v : I→V := fun i => odd (B.vec i)
  have hB : ∀ i,B.vec i=aug (v i) ∧ v i∈labels (B.tag i) := by
    intro i
    obtain ⟨y,hy,he⟩ := B.mem i
    have hv : v i=y := by dsimp [v]; rw [he,odd_aug]
    rw [hv]
    exact ⟨he,hy⟩
  have hinj : ∀ i j,v i=v j → i=j := by
    intro i j h
    have he : B.vec i=B.vec j := by rw [(hB i).1,(hB j).1,h]
    have hu : unit i=unit j := by rw [←B.unit_eq i,←B.unit_eq j,he]
    by_cases hn : i=j
    · exact hn
    · have h' := congrFun hu i
      simp [unit,Ne.symm hn] at h'
  have hmem : ∀ i,v i∈labels (B.tag i) := fun i => (hB i).2
  have hquota : ∀ q : CapacityQuota58.Quotas m labels, (CapacityQuota58.all q).length=15 ∧
      ∀ g y,y∈q.rem g → phi (y::CapacityQuota58.all q)=C := by
    intro q
    let gs : List Group := aidxs.map (fun g => ⟨g,q.sel g,q.rem g⟩)
    have hk : gs.map Group.i=aidxs := by simp [gs,List.map_map,Function.comp_def]
    have hb : balanced gs := by
      intro g hg
      obtain ⟨j,_,rfl⟩ := List.mem_map.mp hg
      change (q.rem j).length=(q.sel j).length+1
      rw [q.remLen,q.selLen]
    have hparts : ∀ g∈gs,(labelsA xs g.i).Perm (g.sel++g.rem) := by
      intro g hg
      obtain ⟨j,_,rfl⟩ := List.mem_map.mp hg
      exact q.perm j
    have hq := literal_quota_hyperplane xs hc ha hl gs hk hb hparts
    have he : selected gs=CapacityQuota58.all q := by
      simp only [selected,gs,List.flatMap_map,CapacityQuota58.all]
      rfl
    rw [he] at hq
    refine ⟨hq.1,?_⟩
    intro g y hy
    exact hq.2 ⟨g,q.sel g,q.rem g⟩ (List.mem_map.mpr ⟨g,by change g∈inds 8; exact inds_mem 8 g,rfl⟩) y hy
  have hcap : ∀ g,occ B.tag g≤2*m g+1 := by
    intro g
    have hr := CapacityQuota58.req_props B.tag v labels hinj hmem g
    have h := OccurrenceQuota58.required_length (CapacityQuota58.required B.tag v g) (labels g) hr.1 hr.2.1
    rw [hr.2.2,hsize] at h
    exact h
  have hmass : ((inds 8).map m).sum=15 := by
    obtain ⟨q,_⟩ := CapacityQuota58.build_quotas m labels (fun _ => []) hsize (by simp) (by simp) (by simp)
    have h := (hquota q).1
    change ((inds 8).flatMap q.sel).length=15 at h
    rw [CapacityQuota58.length_flatMap] at h
    have he : (inds 8).map (fun j => (q.sel j).length)=(inds 8).map m := by
      apply List.map_congr_left; intro j _; exact q.selLen j
    rwa [he] at h
  apply CapacityQuota58.capacity_contradiction m labels B.tag v hsize hinj hmem Span phi C C_ne hquota
  · exact affine_basis_contradiction P B (fun i => (hB i).1)
  · intro l r h; exact phi_perm h
  · exact phi_span_vanish
  · intro g hg y hy
    have h := under_span P m B hmin g hg (aug y) ⟨y,hy,rfl⟩
    rwa [odd_aug] at h
  · exact spare_length m B.tag hcap
  · exact under_mass m B.tag hmass

theorem atom38_familyB_only (xs : List CRTVec) (hl : xs.length=38) (ha : atomCRT xs) :
    ∃ m : Nat, IsIso m ∧ atomCRT (xs.map (normalize m)) ∧ (xs.map (normalize m)).length=38 ∧
      Canonical 4 (xs.map (normalize m)) := by
  obtain ⟨m,hi,ha',hl',hc⟩ := atom38_canonical DavenportClassification19.finiteOracle xs hl ha
  rcases hc with hA|hB
  · exact False.elim (literal_no_familyA _ hA ha' hl')
  · exact ⟨m,hi,ha',hl',hB⟩

theorem atom38_familyB_compressed (xs : List CRTVec) (hl : xs.length=38) (ha : atomCRT xs) :
    ∃ (m : Nat) (ys : B→V) (ps : List (List CRTVec)), IsIso m ∧ Canonical 4 (xs.map (normalize m)) ∧
      ps.length=13 ∧ (xs.map (normalize m)).Perm (ps.flatten++canonicalSingletons 4 ys) ∧
      (∀ q∈ps,q.length=2 ∧ (blockSumCRT q).1=fun _=>0) ∧ atomCRT (ps.map blockSumCRT++canonicalSingletons 4 ys) := by
  obtain ⟨m,hi,ha',hl',hc⟩ := atom38_familyB_only xs hl ha
  obtain ⟨ys,ps,hp,hperm,hpair,hatom⟩ := compress_canonical 4 (Or.inl rfl) _ hc ha' hl'
  exact ⟨m,ys,ps,hi,hc,by omega,hperm,hpair,hatom⟩

#print axioms affine_basis_contradiction
#print axioms literal_no_familyA
#print axioms atom38_familyB_only
#print axioms atom38_familyB_compressed
end DavenportFamilyAClose58
