import OccurrenceQuota58

/-! Final combinatorial assembly of the quota/capacity obstruction. The
algebraic interfaces are explicit parameters, not axioms. -/
namespace CapacityQuota58
open OccurrenceQuota58
abbrev G := Fin 8
abbrev I := Fin 5
abbrev F := Fin 5

def inds (n : Nat) : List (Fin n) := List.ofFn fun i => i

theorem inds_mem (n : Nat) (i : Fin n) : i∈inds n := by simp [inds]
theorem inds_nd (n : Nat) : (inds n).Nodup := by
  unfold inds
  rw [List.nodup_iff_pairwise_ne,List.pairwise_iff_getElem]
  intro i j hi hj hij h
  simp only [List.getElem_ofFn] at h
  have he := congrArg Fin.val h
  change i=j at he
  omega

def occ (tag : I→G) (g : G) : Nat := (inds 5).countP (fun i => decide (tag i=g))
def under (m : G→Nat) (tag : I→G) : List G := (inds 8).filter (fun g => decide (occ tag g<m g+1))
def spare (m : G→Nat) (tag : I→G) : List I := (inds 5).filter (fun i => decide (occ tag (tag i)≤m (tag i)+1))
def required {α : Type} (tag : I→G) (v : I→α) (g : G) := ((inds 5).filter (fun i => decide (tag i=g))).map v

theorem req_props {α : Type} (tag : I→G) (v : I→α) (labels : G→List α)
    (hinj : ∀ i j,v i=v j → i=j) (hmem : ∀ i,v i∈labels (tag i)) (g : G) :
    (required tag v g).Nodup ∧ (∀ y∈required tag v g,y∈labels g) ∧ (required tag v g).length=occ tag g := by
  exact required_tagged (inds 5) v tag g (labels g) (inds_nd 5) hinj (fun i _ h => h ▸ hmem i)

theorem req_contains {α : Type} (tag : I→G) (v : I→α) (i : I) : v i∈required tag v (tag i) := by
  apply List.mem_map.mpr
  exact ⟨i,List.mem_filter.mpr ⟨inds_mem 5 i,by simp⟩,rfl⟩

structure Quotas {α : Type} (m : G→Nat) (labels : G→List α) where
  sel : G→List α
  rem : G→List α
  perm : ∀ g,(labels g).Perm (sel g++rem g)
  selLen : ∀ g,(sel g).length=m g
  remLen : ∀ g,(rem g).length=m g+1

def all {α : Type} {m : G→Nat} {labels : G→List α} (q : Quotas m labels) : List α := (inds 8).flatMap q.sel

theorem build_quotas {α : Type} (m : G→Nat) (labels req : G→List α)
    (hsize : ∀ g,(labels g).length=2*m g+1)
    (hn : ∀ g,(req g).Nodup) (hm : ∀ g,∀ a∈req g,a∈labels g)
    (hcap : ∀ g,(req g).length≤m g+1) :
    ∃ q : Quotas m labels, ∀ g,∀ a∈req g,a∈q.rem g := by
  classical
  have h : ∀ g,∃ p : List α × List α, (labels g).Perm (p.1++p.2) ∧ p.2.length=m g+1 ∧ p.1.length=m g ∧ (∀ a∈req g,a∈p.2) := by
    intro g
    obtain ⟨s,r,hp,hr,hs,hm'⟩ := quota_partition (req g) (labels g) (m g+1) (hn g) (hm g) (hcap g) (by rw [hsize]; omega)
    refine ⟨(s,r),hp,hr,?_,hm'⟩
    simp only [hsize] at hs
    change s.length=m g
    omega
  let p (g : G) := Classical.choose (h g)
  have hp (g : G) := Classical.choose_spec (h g)
  exact ⟨⟨fun g => (p g).1,fun g => (p g).2,fun g => (hp g).1,fun g => (hp g).2.2.1,fun g => (hp g).2.1⟩,fun g => (hp g).2.2.2⟩

theorem flatMap_perm {α β : Type} (f : α→List β) {xs ys : List α} (hp : xs.Perm ys) : (xs.flatMap f).Perm (ys.flatMap f) := by
  induction hp with
  | nil => exact List.Perm.nil
  | cons a hp ih => simpa only [List.flatMap_cons] using ih.append_left (f a)
  | swap a b xs => simp only [List.flatMap_cons,←List.append_assoc]; exact List.perm_append_comm.append_right _
  | trans p q ihp ihq => exact ihp.trans ihq

theorem length_flatMap {α β : Type} (f : α→List β) (ls : List α) : (ls.flatMap f).length=(ls.map (fun x => (f x).length)).sum := by
  induction ls with
  | nil => rfl
  | cons a ls ih => simp [ih]

theorem capacity_contradiction {α : Type} (m : G→Nat) (labels : G→List α)
    (tag : I→G) (v : I→α) (hsize : ∀ g,(labels g).length=2*m g+1)
    (hinj : ∀ i j,v i=v j → i=j) (hmem : ∀ i,v i∈labels (tag i))
    (span : List α→α→Prop) (phi : List α→F) (C : F) (hC : C≠0)
    (hquota : ∀ q : Quotas m labels, (all q).length=15 ∧ ∀ g y,y∈q.rem g → phi (y::all q)=C)
    (hbasis : ∀ a : List α,a.length=15 → (∀ i,phi (v i::a)=C) → False)
    (hperm : ∀ {xs ys : List α},xs.Perm ys → phi xs=phi ys)
    (hvanish : ∀ bs xs rest : List α,(∀ x∈xs,span bs x) → xs.length+rest.length=16 → 4*bs.length<xs.length → phi (xs++rest)=0)
    (hunder : ∀ g∈under m tag,∀ y∈labels g,span ((spare m tag).map v) y)
    (hspare : ∀ g,m g+1<occ tag g → (spare m tag).length≤2)
    (hmass : ∀ g,m g+1<occ tag g → ((under m tag).map m).sum≥11) : False := by
  classical
  by_cases ho : ∃ g,m g+1<occ tag g
  · obtain ⟨g,hg⟩ := ho
    obtain ⟨q,_⟩ := build_quotas m labels (fun _ => []) hsize (by simp) (by simp) (by simp)
    let p : G→Bool := fun j => decide (occ tag j<m j+1)
    let us := (under m tag).flatMap q.sel
    let os := ((inds 8).filter (fun j => !p j)).flatMap q.sel
    have hp : (all q).Perm (us++os) := by
      have hh := flatMap_perm q.sel (List.filter_append_perm p (inds 8)).symm
      simpa only [all,us,os,under,p,List.flatMap_append] using hh
    have hu : us.length≥11 := by
      rw [length_flatMap]
      have he : (under m tag).map (fun j => (q.sel j).length)=(under m tag).map m := by
        apply List.map_congr_left; intro j _; exact q.selLen j
      rw [he]; exact hmass g hg
    have hs : ∀ y∈us,span ((spare m tag).map v) y := by
      intro y hy
      obtain ⟨j,hj,hsel⟩ := List.mem_flatMap.mp hy
      exact hunder j hj y ((q.perm j).mem_iff.mpr (List.mem_append_left _ hsel))
    have hlen := hp.length_eq
    have hq := hquota q
    rw [hq.1,List.length_append] at hlen
    have hne : q.rem 0≠[] := by
      intro h; have hh := q.remLen 0; rw [h] at hh; simp at hh
    obtain ⟨y,hy⟩ : ∃ y,y∈q.rem 0 := by
      cases h : q.rem 0 with
      | nil => exact False.elim (hne h)
      | cons a l => exact ⟨a,by simp⟩
    have hz := hvanish ((spare m tag).map v) us (y::os) hs (by simp; omega) (by simp; have hh := hspare g hg; omega)
    have hp' : (y::all q).Perm (us++y::os) := (hp.cons y).trans List.perm_middle.symm
    have hval := hq.2 0 y hy
    rw [hperm hp',hz] at hval
    exact hC hval.symm
  · have hc : ∀ g,occ tag g≤m g+1 := by
      intro g; apply Classical.byContradiction; intro hn; exact ho ⟨g,by omega⟩
    have hr := req_props tag v labels hinj hmem
    obtain ⟨q,hq⟩ := build_quotas m labels (required tag v) hsize (fun g => (hr g).1) (fun g => (hr g).2.1) (fun g => by rw [(hr g).2.2]; exact hc g)
    apply hbasis (all q) (hquota q).1
    intro i
    exact (hquota q).2 (tag i) (v i) (hq (tag i) (v i) (req_contains tag v i))

#print axioms req_props
#print axioms build_quotas
#print axioms capacity_contradiction
end CapacityQuota58
