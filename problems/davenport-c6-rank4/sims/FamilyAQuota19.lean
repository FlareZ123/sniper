import FamilyAGroups19
import CoverClassification19
open Lean.Grind

/-! Arbitrary quota complements in a normalized literal Family A atom. -/
namespace DavenportFamilyAQuota19
open DavenportCoefficient117 DavenportCover19 DavenportLiteral19 DavenportNormalize19 DavenportCompression19 DavenportExact42 DavenportFamilyAAffine19 DavenportFamilyAPolar19 DavenportFamilyAGroups19

theorem flatMap_perm {α β : Type} (f : α → List β) {xs ys : List α} (hp : xs.Perm ys) :
    (xs.flatMap f).Perm (ys.flatMap f) := by
  induction hp with
  | nil => exact List.Perm.nil
  | cons a hp ih => simpa only [List.flatMap_cons] using ih.append_left (f a)
  | swap a b xs => simp only [List.flatMap_cons,←List.append_assoc]; exact List.perm_append_comm.append_right _
  | trans p q ihp ihq => exact ihp.trans ihq

theorem full_length (gs : List Group) (hb : balanced gs) : (fullList gs).length=2*(selected gs).length+gs.length := by
  induction gs with
  | nil => rfl
  | cons g gs ih =>
    have h := ih (fun g hg => hb g (List.mem_cons_of_mem _ hg))
    have hg := hb g List.mem_cons_self
    simp only [fullList,List.flatMap_cons,List.length_append,groupList,List.length_map,selected,List.length_cons] at h ⊢
    omega

theorem quota_hyperplane (gs : List Group) (hb : balanced gs) (hk : (gs.map Group.i).Perm aidxs)
    (ha : atomCRT (fullList gs)) (hlen : (fullList gs).length=38) :
    (selected gs).length=15 ∧ ∀ g ∈ gs, ∀ y ∈ g.rem, phi (y::selected gs)=halfPow 15*4 := by
  have h8 := hk.length_eq
  simp [aidxs] at h8
  have htotal := full_length gs hb
  have h15 : (selected gs).length=15 := by omega
  refine ⟨h15,?_⟩
  intro g hg y hy
  obtain ⟨tail,ht⟩ := chosen_head gs g hg
  obtain ⟨us,hu⟩ := chosen_head g.rem y hy
  let marked : Group := ⟨g.i,y::g.sel,us⟩
  have hgu := hb g hg
  have hus := hu.length_eq
  have hmb : marked.sel.length=marked.rem.length+1 := by simp [marked] at hus ⊢; omega
  have hkeys : ((marked::tail).map Group.i).Perm aidxs := by
    change ((g::tail).map Group.i).Perm aidxs
    exact (ht.map Group.i).symm.trans hk
  have hbal : balanced tail := by
    intro q hq
    exact hb q (ht.mem_iff.mpr (List.mem_cons_of_mem _ hq))
  have hgroup : (groupList g).Perm (groupList marked) := by
    unfold groupList
    change ((g.sel++g.rem).map (fun v => (abin g.i,v))).Perm (((y::g.sel)++us).map (fun v => (abin g.i,v)))
    exact ((hu.append_left g.sel).trans List.perm_middle).map _
  have hfull : (fullList gs).Perm (fullList (marked::tail)) := by
    exact (flatMap_perm groupList ht).trans (hgroup.append_right (fullList tail))
  have hlen' : (fullList (marked::tail)).length=38 := hfull.length_eq.symm.trans hlen
  have ha' := atom_permCRT hfull ha
  have hsel := flatMap_perm Group.sel ht
  have hsel' : (selected gs).Perm (g.sel++selected tail) := hsel
  have hsl := hsel'.length_eq
  simp only [List.length_append] at hsl
  have hmarked : marked.sel.length+(selected tail).length=16 := by simp [marked]; omega
  have he := marked_groups marked tail hmb hbal hkeys ha' hlen' hmarked
  have hpp : (y::selected gs).Perm (marked.sel++selected tail) := hsel'.cons y
  rw [phi_perm hpp,he]

-- Convert actual canonical fibers to labeled groups; each requested chosen
-- remainder sublist is respected, not replaced with a canonical subset.
def keyA (i : Fin 8) : B := BitVec.ofNat 4 (i.val+8)

def labelsA (xs : List CRTVec) (i : Fin 8) : List V := (fiber xs (keyA i)).map Prod.snd

theorem keys8_map : keys 8=aidxs.map keyA := by decide

theorem labels_group_eq (xs : List CRTVec) (i : Fin 8) :
    (labelsA xs i).map (fun v => (abin i,v))=fiber xs (keyA i) := by
  simp only [labelsA,List.map_map,Function.comp_def]
  conv => rhs; rw [←List.map_id (fiber xs (keyA i))]
  apply List.map_congr_left
  intro x hx
  apply Prod.ext
  · exact (fiber_bin xs _ x hx).symm
  · rfl

theorem groups_partition (xs : List CRTVec) (hc : Canonical 8 xs) (gs : List Group)
    (hk : gs.map Group.i=aidxs)
    (hparts : ∀ g ∈ gs, (labelsA xs g.i).Perm (g.sel++g.rem)) : xs.Perm (fullList gs) := by
  have hp := canonical_partition 8 (Or.inr rfl) xs hc
  rw [keys8_map,List.map_map,Function.comp_def] at hp
  rw [←hk,List.map_map,Function.comp_def] at hp
  apply hp.trans
  clear hp hk hc
  induction gs with
  | nil => exact List.Perm.nil
  | cons g gs ih =>
    have h := (hparts g List.mem_cons_self).map (fun v => (abin g.i,v))
    rw [labels_group_eq] at h
    have ht := ih (fun g hg => hparts g (List.mem_cons_of_mem _ hg))
    simp only [List.map_cons,List.flatten_cons,fullList,List.flatMap_cons]
    exact h.append ht

theorem literal_quota_hyperplane (xs : List CRTVec) (hc : Canonical 8 xs) (ha : atomCRT xs) (hlen : xs.length=38)
    (gs : List Group) (hk : gs.map Group.i=aidxs) (hb : balanced gs)
    (hparts : ∀ g ∈ gs, (labelsA xs g.i).Perm (g.sel++g.rem)) :
    (selected gs).length=15 ∧ ∀ g ∈ gs, ∀ y ∈ g.rem, phi (y::selected gs)=halfPow 15*4 := by
  have hp := groups_partition xs hc gs hk hparts
  exact quota_hyperplane gs hb (hk ▸ List.Perm.refl _) (atom_permCRT hp ha) (hp.length_eq.symm.trans hlen)

#print axioms quota_hyperplane
#print axioms literal_quota_hyperplane
end DavenportFamilyAQuota19
