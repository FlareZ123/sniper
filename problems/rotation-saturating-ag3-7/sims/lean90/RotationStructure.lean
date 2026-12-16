import RotationCore
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace RotationSaturation


abbrev I := Fin 16
abbrev Key := F × I

def zeroP : P := (0,0)
def rep (i : I) : P := #[(0,1),(0,3),(1,0),(1,1),(1,2),(1,3),(1,4),(1,5),(1,6),(3,0),(3,1),(3,2),(3,3),(3,4),(3,5),(3,6)][i]
def orb (i : I) : List P := [rep i, rotP (rep i), rotP (rotP (rep i))]
def fixed (a : F) : V := (a,zeroP)
def block (k : Key) : List V := (orb k.2).map fun p => (k.1,p)
def build (fs : List F) (os : List Key) : List V := fs.map fixed ++ os.flatMap block

def allKeys : List Key := (List.finRange 7).flatMap fun a => (List.finRange 16).map fun i => (a,i)

theorem allKeys_mem (k : Key) : k ∈ allKeys := by
  unfold allKeys
  exact List.mem_flatMap.mpr ⟨k.1,List.mem_finRange _,List.mem_map.mpr ⟨k.2,List.mem_finRange _,by cases k; rfl⟩⟩

theorem proj_nodup : (zeroP :: (List.finRange 16).flatMap orb).Nodup := by decide

theorem allBuild_nodup : (build (List.finRange 7) allKeys).Nodup := by
  have hproj := List.nodup_cons.mp proj_nodup
  have hmap (a : F) (l : List P) (h : l.Nodup) : (l.map fun p => (a,p)).Nodup := by
    apply List.pairwise_map.mpr
    exact h.imp (fun hn he => hn (congrArg Prod.snd he))
  have hf : ((List.finRange 7).map fixed).Nodup := by
    apply List.pairwise_map.mpr
    exact (List.nodup_finRange 7).imp (fun hn he => hn (congrArg Prod.fst he))
  have heq : allKeys.flatMap block = (List.finRange 7).flatMap (fun a => ((List.finRange 16).flatMap orb).map fun p => (a,p)) := by
    simp only [allKeys,List.flatMap_assoc,List.flatMap_map,List.map_flatMap,block]
  unfold build
  rw [heq,List.nodup_append]
  refine ⟨hf, ?_, ?_⟩
  · apply List.pairwise_flatMap.mpr
    refine ⟨?_, ?_⟩
    · intro a _
      exact hmap a _ hproj.2
    · apply (List.nodup_finRange 7).imp
      intro a b hab x hx y hy he
      obtain ⟨p,hp,rfl⟩ := List.mem_map.mp hx
      obtain ⟨q,hq,rfl⟩ := List.mem_map.mp hy
      exact hab (congrArg Prod.fst he)
  · intro x hx y hy he
    obtain ⟨a,ha,rfl⟩ := List.mem_map.mp hx
    obtain ⟨b,hb,hb'⟩ := List.mem_flatMap.mp hy
    obtain ⟨p,hp,rfl⟩ := List.mem_map.mp hb'
    have hp0 : zeroP = p := congrArg Prod.snd he
    exact hproj.1 (hp0.symm ▸ hp)

theorem orbit3 : ∀ b c : F, rotP (rotP (rotP (b,c))) = (b,c) := by decide

theorem orbitExhaust : ∀ b c : F, (b,c) = zeroP ∨ ∃ i : I, (b,c) ∈ orb i := by decide

theorem rep_in_reverse (p : P) (i : I) (h : p ∈ orb i) : rep i ∈ [p,rotP p,rotP (rotP p)] := by
  rcases p with ⟨b,c⟩
  revert b c i
  decide

theorem flatMap_sublist {α β : Type} (f : α → List β) {xs ys : List α} (h : xs.Sublist ys) : (xs.flatMap f).Sublist (ys.flatMap f) := by
  induction h with
  | slnil => exact List.Sublist.slnil
  | cons a h ih =>
    simp only [List.flatMap_cons]
    exact ih.trans (List.sublist_append_right _ _)
  | cons_cons a h ih =>
    simp only [List.flatMap_cons]
    exact (List.Sublist.refl _).append ih

theorem block_length (k : Key) : (block k).length = 3 := rfl

theorem off_length (os : List Key) : (os.flatMap block).length = 3 * os.length := by
  induction os with
  | nil => rfl
  | cons k ks ih => simp only [List.flatMap_cons,List.length_append,block_length,ih,List.length_cons]; omega

theorem build_length (fs : List F) (os : List Key) : (build fs os).length = fs.length + 3*os.length := by
  rw [build,List.length_append,List.length_map,off_length]

def selectedFixed (S : List V) : List F := (List.finRange 7).filter fun a => decide (fixed a ∈ S)
def selectedOrbits (S : List V) : List Key := allKeys.filter fun k => decide ((k.1,rep k.2) ∈ S)

theorem selected_nodup (S : List V) : (build (selectedFixed S) (selectedOrbits S)).Nodup := by
  apply List.Nodup.sublist _ allBuild_nodup
  unfold build selectedFixed selectedOrbits
  exact (List.filter_sublist.map fixed).append (flatMap_sublist block List.filter_sublist)

theorem orbit_mem (S : List V) (hi : Invariant rotEig S) (a : F) (p : P) (hp : (a,p) ∈ S) : ∀ q ∈ [p,rotP p,rotP (rotP p)], (a,q) ∈ S := by
  intro q hq
  simp only [List.mem_cons,List.mem_nil_iff,or_false] at hq
  rcases hq with h|h|h
  · simpa [h] using hp
  · subst q; exact hi (a,p) hp
  · subst q; exact hi _ (hi _ hp)

theorem selected_subset (S : List V) (hi : Invariant rotEig S) : build (selectedFixed S) (selectedOrbits S) ⊆ S := by
  intro x hx
  simp only [build,List.mem_append,List.mem_map,List.mem_flatMap,selectedFixed,selectedOrbits,List.mem_filter,decide_eq_true_eq,block] at hx
  rcases hx with ⟨a,⟨_,ha⟩,rfl⟩ | ⟨k,⟨_,hk⟩,p,hp,rfl⟩
  · exact ha
  · exact orbit_mem S hi k.1 (rep k.2) hk p hp

theorem subset_selected (S : List V) (hi : Invariant rotEig S) : S ⊆ build (selectedFixed S) (selectedOrbits S) := by
  intro x hx
  rcases x with ⟨a,b,c⟩
  rcases orbitExhaust b c with h|⟨i,hi'⟩
  · change (a,(b,c)) ∈ _
    rw [h]
    apply List.mem_append.mpr
    left
    exact List.mem_map.mpr ⟨a,List.mem_filter.mpr ⟨List.mem_finRange _,by exact decide_eq_true (by simpa [fixed,h] using hx)⟩,rfl⟩
  · apply List.mem_append.mpr
    right
    apply List.mem_flatMap.mpr
    refine ⟨(a,i),List.mem_filter.mpr ⟨allKeys_mem _,?_⟩,?_⟩
    · exact decide_eq_true (orbit_mem S hi a (b,c) hx (rep i) (rep_in_reverse (b,c) i hi'))
    · exact List.mem_map.mpr ⟨(b,c),hi',rfl⟩

theorem saturation_mono {S T : List V} (hs : Saturates S) (hsub : S ⊆ T) : Saturates T := by
  intro p
  obtain ⟨u,hu,v,hv,hn,t,ht⟩ := hs p
  exact ⟨u,hsub hu,v,hsub hv,hn,t,ht⟩

theorem build_sat_of_sub {fs fs' : List F} {os os' : List Key} (hf : fs ⊆ fs') (ho : os ⊆ os') (hs : Saturates (build fs os)) : Saturates (build fs' os') := by
  apply saturation_mono hs
  intro x hx
  simp only [build,List.mem_append,List.mem_map,List.mem_flatMap] at hx ⊢
  rcases hx with ⟨a,ha,hr⟩ | ⟨k,hk,hx⟩
  · exact Or.inl ⟨a,hf ha,hr⟩
  · exact Or.inr ⟨k,ho hk,hx⟩

end RotationSaturation
