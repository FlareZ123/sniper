import AtomQuarticClasses117
open Lean.Grind
set_option maxHeartbeats 10000000
set_option maxRecDepth 10000

/-! Lift the quartic character bridge from proper compressed sublists back to
literal original sequences, splitting one actual pair and keeping all occurrence
identities via list permutations. -/
namespace DavenportOriginalQuartic117
open DavenportExact42 DavenportCoefficient117 DavenportCentered117 DavenportCharacter117 DavenportLiteralCoefficient117 DavenportAtomCubic117 DavenportLowWalsh117 DavenportQuartic117 DavenportAtomQuartic117

-- The chosen index occurs once; moving its old value to the appended position
-- is a permutation even when different positions have identical values.
theorem swap_selected_index {A B : Type} [DecidableEq A] (is : List A) (hn : is.Nodup)
    (g : A) (hg : g ∈ is) (f : A → B) (a : B) :
    (is.map f ++ [a]).Perm (is.map (fun i => if i=g then a else f i) ++ [f g]) := by
  induction is with
  | nil => simp at hg
  | cons i is ih =>
    obtain ⟨hnot,hn'⟩ := List.nodup_cons.mp hn
    by_cases h : i=g
    · subst i
      have he : is.map (fun i => if i=g then a else f i)=is.map f := by
        apply List.map_congr_left
        intro i hi
        simp [show i≠g from fun h => hnot (h ▸ hi)]
      simp only [List.map_cons,he,List.cons_append]
      have h1 : (f g :: (is.map f ++ [a])).Perm (f g :: a :: is.map f) :=
        List.Perm.cons _ (List.perm_append_comm (l₁:=is.map f) (l₂:=[a]))
      have h2 : (f g :: a :: is.map f).Perm (a :: f g :: is.map f) := List.Perm.swap _ _ _
      have h3 : (a :: f g :: is.map f).Perm (a :: (is.map f ++ [f g])) :=
        List.Perm.cons _ (List.perm_append_comm (l₁:=[f g]) (l₂:=is.map f))
      exact h1.trans (h2.trans h3)
    · have hgin : g ∈ is := by simpa [List.mem_cons,Ne.symm h] using hg
      simpa only [List.map_cons,ite_eq_right h,List.cons_append] using (ih hn' hgin).cons (f i)

theorem singleton_swap (ys : Fin 12 → V) (g : Fin 12) (a : V) :
    (singletonList ys++[(bin g,a)]).Perm (singletonList (replacement ys g a)++[(bin g,ys g)]) := by
  have h := swap_selected_index idxs idxs_nodup g (idxs_contains g) (fun i => (bin i,ys i)) (bin g,a)
  unfold singletonList
  have he : idxs.map (fun i => if i=g then (bin g,a) else (bin i,ys i)) = idxs.map (fun i => (bin i,replacement ys g a i)) := by
    apply List.map_congr_left; intro i hi
    by_cases h' : i=g
    · subst i; simp [replacement]
    · simp [replacement,h']
  rw [he] at h
  exact h

theorem split_pair_compressed (xs : List CRTVec) (bs : List (List CRTVec)) (ys : Fin 12 → V)
    (g : Fin 12) (a b : V) (ha : atomCRT xs)
    (hp : xs.Perm (bs.flatten++singletonList ys++[(bin g,a),(bin g,b)]))
    (hbs : ∀ q ∈ bs, q.length=2) :
    atomCRT (bs.map blockSumCRT++singletonList ys++[(bin g,a),(bin g,b)]) := by
  let rest := singletonList ys++[(bin g,a),(bin g,b)]
  let blocks := bs++rest.map (fun x => [x])
  have hb : xs.Perm blocks.flatten := by
    simpa only [blocks,List.flatten_append,flatten_singletons,rest,List.append_assoc] using hp
  have hn : ∀ q ∈ blocks, q≠[] := by
    intro q hq
    simp only [blocks,List.mem_append,List.mem_map] at hq
    rcases hq with hq|⟨x,_,rfl⟩
    · have h := hbs q hq
      intro hq'; simp [hq'] at h
    · simp
  have hc := compression_of_perm xs blocks hb ha hn
  simpa only [blocks,List.map_append,map_singletons,rest,List.append_assoc] using hc

theorem replacement_twice (ys : Fin 12 → V) (g : Fin 12) (a : V) :
    replacement (replacement ys g a) g (ys g)=ys := by
  funext i; by_cases h : i=g <;> simp [replacement,h]

-- Both the original twelve singleton-mask interpolation conditions and the
-- endpoint-independent quartic rows follow from one atom. The deleted endpoint
-- b stays outside the proper compressed sublist; a is the retained endpoint.
theorem actual_pair_deletion (xs : List CRTVec) (bs : List (List CRTVec)) (ys : Fin 12 → V)
    (g : Fin 12) (a b : V) (ha : atomCRT xs)
    (hp : xs.Perm (bs.flatten++singletonList ys++[(bin g,a),(bin g,b)]))
    (hbs : ∀ q ∈ bs, q.length=2 ∧ (blockSumCRT q).1=fun _ => 0) (hlen : bs.length=12) :
    ∃ p : Poly, (∀ m ∈ p, m.2.length=0 ∨ m.2.length=2 ∨ m.2.length=4) ∧
      (∀ u, eval p (subV (negativeOddSum (selectedList ys u)) (halfV (sumV ((bs.map blockSumCRT).map Prod.snd))))=(if u=0 then 1 else 0)) ∧
      (∀ t : Tr, distinct t=true → avoids g (tc t) →
        sumOver (sortedTriples.filter (fun s => tc s==tc t)) (fun s => quartic p (ys g) (ys s.1) (ys s.2.1) (ys s.2.2))=2) := by
  let ps := bs.map blockSumCRT
  let ys' := replacement ys g a
  let tail := singletonList ys'++[(bin g,ys g)]
  let full := (ps++tail)++[(bin g,b)]
  have hc := split_pair_compressed xs bs ys g a b ha hp (fun q hq => (hbs q hq).1)
  have hs : (ps++singletonList ys++[(bin g,a),(bin g,b)]).Perm full := by
    have h := ((singleton_swap ys g a).append_left ps).append_right [(bin g,b)]
    simpa only [full,tail,ys',List.append_assoc,List.singleton_append] using h
  have hf := atom_permCRT hs hc
  have hsub : (ps++(singletonList ys'++[(bin g,ys g)])).Sublist full := List.sublist_append_left _ _
  have hlt : (ps++(singletonList ys'++[(bin g,ys g)])).length<full.length := by simp [full,tail]
  have hzero : ∀ x ∈ ps, x.1=fun _ => 0 := by
    intro x hx
    obtain ⟨q,hq,rfl⟩ := List.mem_map.mp hx
    exact (hbs q hq).2
  obtain ⟨p,hp',he,hr⟩ := proper_atom_forces_quartic_classes full ps ys' g (ys g) hf hsub hlt hzero (by simp [ps,hlen])
  have heq : replacement ys' g (ys g)=ys := replacement_twice ys g a
  rw [heq] at he hr
  exact ⟨p,hp',he,hr⟩

#print axioms swap_selected_index
#print axioms singleton_swap
#print axioms split_pair_compressed
#print axioms actual_pair_deletion
end DavenportOriginalQuartic117
