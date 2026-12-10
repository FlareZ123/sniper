import GridRect1
namespace EternalGridPrune1
open EternalGridCycleCert1 EternalGridRect1
open EternalGrid88 (Wins)
set_option maxRecDepth 100000
set_option maxHeartbeats 0

-- Propagate the chosen pattern to all remaining groups immediately.
-- An empty group is already contradictory. Fuel is number of groups.
def prune {U : Type} [DecidableEq U] : Nat → List (List (Pattern U)) → Bool
  | 0, gs => gs.any List.isEmpty
  | f+1, [] => false
  | f+1, g::gs => (gs.any List.isEmpty) || g.all (fun p =>
      !(compatible [] p) || prune f (gs.map (fun q => q.filter (compatible p))))

theorem prune_sound {U : Type} [DecidableEq U] (a : U → U → Bool)
    (hanti : ∀ u v, a u v = true → a v u = false) (f : Nat) (gs : List (List (Pattern U)))
    (h : prune f gs = true) (hg : ∀ g ∈ gs, ∃ p ∈ g, Holds a p) : False := by
  induction f generalizing gs with
  | zero =>
    obtain ⟨g,hm,he⟩ := List.any_eq_true.mp h
    obtain ⟨p,hp,_⟩ := hg g hm
    have hnil := List.isEmpty_iff.mp he
    simp_all
  | succ f ih =>
    cases gs with
    | nil => simp [prune] at h
    | cons g gs =>
      simp only [prune,Bool.or_eq_true] at h
      rcases h with h | h
      · obtain ⟨q,hq,he⟩ := List.any_eq_true.mp h
        obtain ⟨p,hp,_⟩ := hg q (List.mem_cons_of_mem _ hq)
        have hnil := List.isEmpty_iff.mp he
        simp_all
      · obtain ⟨p,hp,hpa⟩ := hg g (by simp)
        have hc := compatible_true a hanti [] p (by simp [Holds]) hpa
        have hr : prune f (gs.map fun q => q.filter (compatible p)) = true := by
          simpa [hc] using List.all_eq_true.mp h p hp
        refine ih _ hr ?_
        intro q hq
        obtain ⟨q0,hq0,rfl⟩ := List.mem_map.mp hq
        obtain ⟨r,hr0,hra⟩ := hg q0 (List.mem_cons_of_mem _ hq0)
        exact ⟨r,List.mem_filter.mpr ⟨hr0,compatible_true a hanti p r hpa hra⟩,hra⟩

theorem prune_acyclic {n : Nat} (a : Fin n → Fin n → Bool) (near : Fin n → List (Fin n))
    (hnear : ∀ u v, a u v = true → u ∈ near v)
    (hanti : ∀ u v, a u v = true → a v u = false)
    (groups : List (Group (Fin n))) (m : Nat)
    (hcard : ∀ g ∈ groups, g.1.Nodup ∧ g.1.length = m)
    (hcover : ∀ g ∈ groups, groupCheck near g.1 g.2 = true)
    (hunsat : prune groups.length (groups.map Prod.snd) = true) :
    ∃ S : List (Fin n), S.Nodup ∧ S.length = m ∧ ¬ Cycle a S := by
  classical
  by_cases h : ∃ g ∈ groups, ¬ Cycle a g.1
  · obtain ⟨g,hg,hc⟩ := h
    exact ⟨g.1,(hcard g hg).1,(hcard g hg).2,hc⟩
  · exfalso
    apply prune_sound a hanti _ _ hunsat
    intro pats hp
    obtain ⟨g,hg,rfl⟩ := List.mem_map.mp hp
    have hc : Cycle a g.1 := by
      by_cases hc : Cycle a g.1
      · exact hc
      · exact False.elim (h ⟨g,hg,hc⟩)
    exact group_sound a near hnear hanti g.1 g.2 (hcover g hg) hc

theorem prune_bound {N cols m : Nat} (groups : List (Group (Fin N)))
    (hcard : ∀ g ∈ groups, g.1.Nodup ∧ g.1.length = m)
    (hcover : ∀ g ∈ groups, groupCheck (near cols) g.1 g.2 = true)
    (hunsat : prune groups.length (groups.map Prod.snd) = true)
    (a : Fin N → Fin N → Bool) (ha : Orientation cols a) (k : Nat) (hw : Wins a k) : k + m ≤ N := by
  obtain ⟨S,hs,hl,hc⟩ := prune_acyclic a (near cols) (near_complete a ha)
    (fun _ _ h => arc_reverse ha h) groups m hcard hcover hunsat
  by_cases h : k + m ≤ N
  · exact h
  · exact False.elim (hc (wins_cycle a S hs k hw (by omega)))

#print axioms prune_sound
#print axioms prune_bound
end EternalGridPrune1
