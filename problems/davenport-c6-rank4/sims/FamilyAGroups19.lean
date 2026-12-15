import FamilyAPolar19
open Lean.Grind

/-! Simultaneous matching polarization across eight actual odd fibers. -/
namespace DavenportFamilyAGroups19
open DavenportCoefficient117 DavenportFamilyAAffine19 DavenportFamilyAPolar19 DavenportExact42 DavenportLiteralCoefficient117

structure Group where
  i : Fin 8
  sel : List V
  rem : List V

structure Matching where
  i : Fin 8
  ps : List Pair
  y : V

def selected (gs : List Group) : List V := gs.flatMap Group.sel

def pairSums (ms : List Matching) : List V := ms.flatMap (fun m => pairValues m.ps)

def valid (g : Group) (m : Matching) : Prop := g.i=m.i ∧ (g.sel++g.rem).Perm (pairLabels m.ps++[m.y])

def validAll : List Group → List Matching → Prop
  | [], [] => True
  | g::gs, m::ms => valid g m ∧ validAll gs ms
  | _, _ => False

def balanced (gs : List Group) : Prop := ∀ g ∈ gs, g.rem.length=g.sel.length+1

theorem valid_pair_count (g : Group) (m : Matching) (hv : valid g m)
    (hb : g.rem.length=g.sel.length+1) : m.ps.length=g.sel.length := by
  have h := hv.2.length_eq
  simp only [List.length_append,pairLabels_length,List.length_cons,List.length_nil] at h
  omega

theorem selected_length (gs : List Group) (ms : List Matching) (hv : validAll gs ms) (hb : balanced gs) :
    (pairSums ms).length=(selected gs).length := by
  induction gs generalizing ms with
  | nil => cases ms <;> simp [validAll,selected,pairSums] at hv ⊢
  | cons g gs ih =>
    cases ms with
    | nil => simp [validAll] at hv
    | cons m ms =>
      obtain ⟨hm,hms⟩ := hv
      have h := valid_pair_count g m hm (hb g List.mem_cons_self)
      have ht := ih ms hms (fun g hg => hb g (List.mem_cons_of_mem _ hg))
      simp [selected,pairSums,pairValues,h] at ht ⊢
      omega

theorem halfPow_add (a b : Nat) : halfPow (a+b)=halfPow a*halfPow b := by
  induction b with
  | zero => simp [halfPow,Fin.mul_one]
  | succ b ih => rw [Nat.add_succ,halfPow,ih,halfPow]; grind

-- All simultaneous matchings can be replaced by individual selected factors.
theorem polar_groups (gs : List Group) (rest : List V) (c : F) (hb : balanced gs)
    (hlen : (selected gs).length+rest.length=16)
    (h : ∀ ms, validAll gs ms → phi (pairSums ms++rest)=c) :
    phi (selected gs++rest)=halfPow (selected gs).length*c := by
  induction gs generalizing rest with
  | nil => simpa [selected,pairSums,halfPow,Fin.one_mul] using h [] trivial
  | cons g gs ih =>
    have hb' : balanced gs := fun g hg => hb g (List.mem_cons_of_mem _ hg)
    have hlen' : g.sel.length+((selected gs)++rest).length=16 := by simpa [selected,List.length_append,Nat.add_assoc] using hlen
    have hi : ∀ ps y, (g.sel++g.rem).Perm (pairLabels ps++[y]) →
        phi (pairValues ps++((selected gs)++rest))=halfPow (selected gs).length*c := by
      intro ps y hp
      let m : Matching := ⟨g.i,ps,y⟩
      have hv : valid g m := ⟨rfl,hp⟩
      have hc := valid_pair_count g m hv (hb g List.mem_cons_self)
      have hr : (selected gs).length+(pairValues ps++rest).length=16 := by
        simp [pairValues,m] at hc ⊢; simp at hlen'; omega
      have hh : ∀ ms, validAll gs ms → phi (pairSums ms++(pairValues ps++rest))=c := by
        intro ms hm
        have he := h (m::ms) (And.intro hv hm)
        have hperm : (pairSums ms++(pairValues ps++rest)).Perm ((pairValues ps++pairSums ms)++rest) := by
          rw [←List.append_assoc]; exact List.perm_append_comm.append_right _
        rw [phi_perm hperm]
        exact he
      have he := ih (pairValues ps++rest) hb' hr hh
      have hperm : (pairValues ps++(selected gs++rest)).Perm (selected gs++(pairValues ps++rest)) := by
        simp only [←List.append_assoc]; exact List.perm_append_comm.append_right _
      rw [phi_perm hperm,he]
    have he := polar_unmarked g.sel g.rem (selected gs++rest) (halfPow (selected gs).length*c) (hb g List.mem_cons_self) hlen' hi
    change phi ((g.sel++selected gs)++rest)=_
    rw [List.append_assoc,he]
    simp only [selected,List.flatMap_cons,List.length_append,halfPow_add]
    grind

def groupList (g : Group) : List CRTVec := (g.sel++g.rem).map (fun v => (abin g.i,v))
def fullList (gs : List Group) : List CRTVec := gs.flatMap groupList

def pairBlocks (m : Matching) : List (List CRTVec) :=
    m.ps.map fun (a,b) => [(abin m.i,a),(abin m.i,b)]
def allBlocks (ms : List Matching) : List (List CRTVec) := ms.flatMap pairBlocks

def singletonTail (ms : List Matching) : List CRTVec := ms.map fun m => (abin m.i,m.y)

theorem pairBlocks_flat (m : Matching) : (pairBlocks m).flatten=(pairLabels m.ps).map (fun v => (abin m.i,v)) := by
  unfold pairBlocks
  induction m.ps with
  | nil => rfl
  | cons p ps ih => rcases p with ⟨a,b⟩; simp [pairLabels,ih]

theorem valid_group_perm (g : Group) (m : Matching) (hv : valid g m) :
    (groupList g).Perm ((pairBlocks m).flatten++[(abin m.i,m.y)]) := by
  unfold groupList
  rw [hv.1,pairBlocks_flat]
  simpa only [List.map_append,List.map_cons,List.map_nil] using hv.2.map (fun v => (abin m.i,v))

theorem valid_full_perm (gs : List Group) (ms : List Matching) (hv : validAll gs ms) :
    (fullList gs).Perm ((allBlocks ms).flatten++singletonTail ms) := by
  induction gs generalizing ms with
  | nil => cases ms <;> simp [validAll,fullList,allBlocks,singletonTail] at hv ⊢
  | cons g gs ih =>
    cases ms with
    | nil => simp [validAll] at hv
    | cons m ms =>
      obtain ⟨hm,hms⟩ := hv
      have h := (valid_group_perm g m hm).append (ih ms hms)
      simp only [fullList,List.flatMap_cons,allBlocks,List.flatten_append,singletonTail,List.map_cons] at h ⊢
      apply h.trans
      simp only [List.append_assoc,List.singleton_append]
      exact List.perm_middle.symm.append_left _

theorem valid_keys (gs : List Group) (ms : List Matching) (hv : validAll gs ms) :
    gs.map Group.i=ms.map Matching.i := by
  induction gs generalizing ms with
  | nil => cases ms <;> simp [validAll] at hv ⊢
  | cons g gs ih => cases ms with
    | nil => simp [validAll] at hv
    | cons m ms => simp only [List.map_cons,hv.1.1,ih ms hv.2]

theorem block_odd (g : Vec 2) (a b : V) : (blockSumCRT [(g,a),(g,b)]).2=addV a b := by
  funext k; apply Fin.ext
  simp [blockSumCRT,blockSum,coordSum,addV,Fin.val_add]

theorem pairBlocks_values (m : Matching) : ((pairBlocks m).map blockSumCRT).map Prod.snd=pairValues m.ps := by
  simp only [pairBlocks,List.map_map,Function.comp_def,pairValues]
  apply List.map_congr_left
  intro p hp
  exact block_odd _ _ _

theorem blocks_values (ms : List Matching) : ((allBlocks ms).map blockSumCRT).map Prod.snd=pairSums ms := by
  induction ms with
  | nil => rfl
  | cons m ms ih =>
    change ((pairBlocks m++allBlocks ms).map blockSumCRT).map Prod.snd=pairValues m.ps++pairSums ms
    rw [List.map_append,List.map_append,pairBlocks_values,ih]

theorem blocks_good (ms : List Matching) (q : List CRTVec) (hq : q∈allBlocks ms) :
    q.length=2 ∧ (blockSumCRT q).1=fun _ => 0 := by
  obtain ⟨m,hm,hq⟩ := List.mem_flatMap.mp hq
  obtain ⟨p,hp,rfl⟩ := List.mem_map.mp hq
  exact ⟨rfl,pair_binary_zero _ _ rfl⟩

-- A singleton list indexed once by each of the eight types can be put in
-- canonical order without altering the underlying occurrences.
theorem singleton_canonical (ms : List Matching) (hk : (ms.map Matching.i).Perm aidxs) :
    ∃ ys : Fin 8 → V, (singletonTail ms).Perm (aSingletons ys) ∧ ∀ m ∈ ms, ys m.i=m.y := by
  have hnd : (ms.map Matching.i).Nodup := hk.nodup_iff.mpr (by decide : aidxs.Nodup)
  classical
  let ys (i : Fin 8) : V := ((ms.find? (fun m => m.i=i)).map Matching.y).getD zeroV
  have he : ∀ m ∈ ms, ys m.i=m.y := by
    clear hk
    intro m hm
    induction ms with
    | nil => simp at hm
    | cons x ms ih =>
      have hn := List.nodup_cons.mp hnd
      rcases List.mem_cons.mp hm with rfl|hm
      · simp [ys,List.find?_cons]
      · have hne : x.i≠m.i := fun h => hn.1 (h ▸ List.mem_map.mpr ⟨m,hm,rfl⟩)
        simp [ys,List.find?_cons,hne]
        exact ih hn.2 hm
  refine ⟨ys,?_,he⟩
  have hperm := hk.map (fun i => (abin i,ys i))
  have hmap : singletonTail ms = (ms.map Matching.i).map (fun i => (abin i,ys i)) := by
    simp only [singletonTail,List.map_map,Function.comp_def]
    apply List.map_congr_left
    intro m hm
    rw [he m hm]
  rw [hmap]
  exact hperm

-- Every actual pairing in every type yields the same top-form coefficient.
theorem matching_value (gs : List Group) (ms : List Matching) (hv : validAll gs ms)
    (hk : (gs.map Group.i).Perm aidxs) (ha : atomCRT (fullList gs)) (hlen : (fullList gs).length=38)
    (m : Matching) (hm : m∈ms) : phi (m.y::pairSums ms)=4 := by
  have hkeys := valid_keys gs ms hv
  rw [hkeys] at hk
  obtain ⟨ys,hys,hy⟩ := singleton_canonical ms hk
  have hperm := (valid_full_perm gs ms hv).trans (hys.append_left _)
  let blocks := allBlocks ms ++ (aSingletons ys).map (fun x => [x])
  have hflat : (fullList gs).Perm blocks.flatten := by
    simpa only [blocks,List.flatten_append,flatten_singletons] using hperm
  have hne : ∀ q ∈ blocks, q≠[] := by
    intro q hq
    simp only [blocks,List.mem_append,List.mem_map] at hq
    rcases hq with hq|⟨x,_,rfl⟩
    · have h := (blocks_good ms q hq).1
      intro hh; simp [hh] at h
    · simp
  have hatom := compression_of_perm (fullList gs) blocks hflat ha hne
  have hatom' : atomCRT ((allBlocks ms).map blockSumCRT++aSingletons ys) := by
    simpa only [blocks,List.map_append,map_singletons] using hatom
  have hzero : ∀ x ∈ (allBlocks ms).map blockSumCRT, x.1=fun _ => 0 := by
    intro x hx
    obtain ⟨q,hq,rfl⟩ := List.mem_map.mp hx
    exact (blocks_good ms q hq).2
  have hlength : ((allBlocks ms).flatten).length=2*(allBlocks ms).length := by
    have h : ∀ bs : List (List CRTVec), (∀ q ∈ bs, q.length=2) → bs.flatten.length=2*bs.length := by
      intro bs hb
      induction bs with
      | nil => rfl
      | cons q bs ih => simp only [List.flatten_cons,List.length_append,List.length_cons]; rw [hb q List.mem_cons_self,ih (fun q hq => hb q (List.mem_cons_of_mem _ hq))]; omega
    exact h _ (fun q hq => (blocks_good ms q hq).1)
  have htotal := hperm.length_eq
  simp [hlen,aSingletons,aidxs,hlength] at htotal
  have h15 : ((allBlocks ms).map blockSumCRT).length=15 := by simp; omega
  have he := full_affine _ ys hatom' hzero h15 m.i
  rw [hy m hm,blocks_values] at he
  exact he

-- Put the tested position in the marked group; all other groups remain
-- balanced. This is the simultaneous quota hyperplane conclusion.
theorem marked_groups (g : Group) (gs : List Group) (hb : g.sel.length=g.rem.length+1)
    (hbal : balanced gs) (hk : ((g::gs).map Group.i).Perm aidxs)
    (ha : atomCRT (fullList (g::gs))) (hlen : (fullList (g::gs)).length=38)
    (hs : g.sel.length+(selected gs).length=16) :
    phi (g.sel++selected gs)=halfPow 15*4 := by
  have he : ∀ ps y, (g.sel++g.rem).Perm (pairLabels ps++[y]) →
      phi (pairValues ps++y::selected gs)=halfPow (selected gs).length*4 := by
    intro ps y hp
    let m : Matching := ⟨g.i,ps,y⟩
    have hv : valid g m := ⟨rfl,hp⟩
    have hpl := hp.length_eq
    simp only [List.length_append,pairLabels_length,List.length_cons,List.length_nil] at hpl
    have hps : ps.length=g.rem.length := by omega
    have hrest : (selected gs).length+(pairValues ps++[y]).length=16 := by simp [pairValues,hps]; omega
    have hmatch : ∀ ms, validAll gs ms → phi (pairSums ms++(pairValues ps++[y]))=4 := by
      intro ms hms
      have h := matching_value (g::gs) (m::ms) (And.intro hv hms) hk ha hlen m List.mem_cons_self
      have hp' : (pairSums ms++(pairValues ps++[y])).Perm (y::pairSums (m::ms)) := by
        simp only [pairSums,List.flatMap_cons,m]
        have h1 : (pairSums ms++(pairValues ps++[y])).Perm ((pairValues ps++pairSums ms)++[y]) := by
          rw [←List.append_assoc]; exact List.perm_append_comm.append_right _
        exact h1.trans (by simpa only [List.append_nil,pairSums] using (List.perm_middle (a:=y) (l₁:=pairValues ps++pairSums ms) (l₂:=[])))
      rw [phi_perm hp',h]
    have hh := polar_groups gs (pairValues ps++[y]) 4 hbal hrest hmatch
    have hp' : (pairValues ps++y::selected gs).Perm (selected gs++(pairValues ps++[y])) := by
      have hh : pairValues ps++y::selected gs=(pairValues ps++[y])++selected gs := by simp [List.append_assoc]
      rw [hh]; exact List.perm_append_comm
    rw [phi_perm hp',hh]
  have h := polar_marked g.sel g.rem (selected gs) (halfPow (selected gs).length*4) hb hs he
  rw [h]
  have h15 : g.rem.length+(selected gs).length=15 := by omega
  rw [← Fin.mul_assoc,←halfPow_add,h15]

#print axioms polar_groups
#print axioms matching_value
#print axioms marked_groups
end DavenportFamilyAGroups19
