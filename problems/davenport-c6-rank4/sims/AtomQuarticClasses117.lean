import AtomCubicClasses117
import QuarticDeletion117
open Lean.Grind
set_option maxHeartbeats 30000000
set_option maxRecDepth 10000
set_option linter.unusedSimpArgs false

namespace DavenportAtomQuartic117
open DavenportExact42 DavenportCoefficient117 DavenportCentered117 DavenportCharacter117 DavenportLiteralCoefficient117 DavenportAtomCubic117 DavenportLowWalsh117 DavenportQuartic117

def zeroed (ys : Fin 12 → V) (g : Fin 12) : Fin 12 → V := fun i => if i=g then zeroV else ys i

def replacement (ys : Fin 12 → V) (g : Fin 12) (a : V) : Fin 12 → V := fun i => if i=g then a else ys i

def toggleSelected (g : Fin 12) (u : C) (i : Fin 12) : Bool := selected u i ^^ (i==g)

def toggleList (ys : Fin 12 → V) (g : Fin 12) (a : V) (u : C) : List CRTVec :=
  ((idxs.filter (toggleSelected g u)).map fun i => (bin i,ys i)) ++ [(bin g,a)]

theorem idxs_nodup : idxs.Nodup := by decide

theorem idxs_contains : ∀ i : Fin 12, i ∈ idxs := by decide

theorem sumOver_single {A : Type} [DecidableEq A] (xs : List A) (hn : xs.Nodup) (g : A) (v : F) :
    sumOver xs (fun i => if i=g then v else 0)=if g ∈ xs then v else 0 := by
  induction xs with
  | nil => simp [sumOver,sumF]
  | cons i xs ih =>
    have hp := List.nodup_cons.mp hn
    simp only [sumOver,List.map_cons,sumF] at ih ⊢
    rw [ih hp.2]
    by_cases h : i=g
    · subst i; simp [hp.1,Fin.add_zero]
    · have h' : g≠i := Ne.symm h
      simp [h,h',Fin.zero_add]

theorem signed_decompose (ys : Fin 12 → V) (g : Fin 12) (u : C) :
    signedVec ys idxs u=addV (signedVec (zeroed ys g) idxs u) (mulV (3*chi (alpha g) u) (ys g)) := by
  funext k
  simp only [addV,mulV,signed_coord]
  have he : sumOver idxs (fun i => 3*chi (alpha i) u*ys i k)=
      sumOver idxs (fun i => 3*chi (alpha i) u*zeroed ys g i k + (if i=g then 3*chi (alpha g) u*ys g k else 0)) := by
    apply sumOver_congr; intro i hi; by_cases h : i=g
    · subst i; simp [zeroed,zeroV,Fin.mul_zero,Fin.zero_add]
    · simp [zeroed,h,Fin.add_zero]
  rw [he,sumOver_add,sumOver_single idxs idxs_nodup,ite_eq_left (idxs_contains g)]

theorem sumV_filter_coord (ys : Fin 12 → V) (b : Fin 12 → Bool) (is : List (Fin 12)) (k : Fin 4) :
    sumV ((is.filter b).map ys) k=sumOver is (fun i => if b i then ys i k else 0) := by
  induction is with
  | nil => rfl
  | cons i is ih =>
    cases h : b i <;> simp [h,sumV,addV,sumOver,sumF,ih,Fin.zero_add]

theorem toggle_sum (ys : Fin 12 → V) (g : Fin 12) (u : C) (k : Fin 4) :
    sumV ((idxs.filter (toggleSelected g u)).map ys) k =
      sumV ((idxs.filter (selected u)).map ys) k+chi (alpha g) u*ys g k := by
  rw [sumV_filter_coord,sumV_filter_coord]
  have he : sumOver idxs (fun i => if toggleSelected g u i then ys i k else 0)=
    sumOver idxs (fun i => (if selected u i then ys i k else 0)+(if i=g then chi (alpha g) u*ys g k else 0)) := by
    apply sumOver_congr; intro i hi; by_cases h : i=g
    · subst i; unfold toggleSelected; simp only [beq_self_eq_true,Bool.xor_true]
      have he : chi (alpha g) u=(if selected u g then (-1:F) else 1) := rfl
      rw [he]; cases hs : selected u g <;> simp [hs] <;> grind
    · have hh : (i==g)=false := by simp [h]
      simp [toggleSelected,hh,h,Fin.add_zero]
  rw [he,sumOver_add,sumOver_single idxs idxs_nodup,ite_eq_left (idxs_contains g)]

theorem toggle_sublist (ys : Fin 12 → V) (g : Fin 12) (a : V) (u : C) :
    (toggleList ys g a u).Sublist (singletonList ys++[(bin g,a)]) := by
  exact ((List.filter_sublist (p := toggleSelected g u) (l := idxs)).map _).append (List.Sublist.refl _)

theorem base_sublist (ys : Fin 12 → V) (g : Fin 12) (a : V) (u : C) :
    (selectedList ys u).Sublist (singletonList ys++[(bin g,a)]) :=
  (selected_sublist ys u).trans (List.sublist_append_left _ _)

theorem toggle_parity (xs : List (Fin 12)) (g : Fin 12) (u : C) (k : Fin 4) (hn : xs.Nodup) :
    (coordSum ((xs.filter (toggleSelected g u)).map bin) k+(if g ∈ xs then (bin g k).val else 0))%2 =
      coordSum ((xs.filter (selected u)).map bin) k%2 := by
  induction xs with
  | nil => rfl
  | cons i xs ih =>
    obtain ⟨hnot,hn'⟩ := List.nodup_cons.mp hn
    have ht := ih hn'
    by_cases h : i=g
    · subst i
      simp only [toggleSelected,beq_self_eq_true,Bool.xor_true,List.filter_cons,List.mem_cons_self,ite_true]
      simp only [hnot,ite_false,Nat.add_zero] at ht
      -- expose only the head toggle, not the tail's filter predicate
      change (coordSum ((if !(selected u g) then g::xs.filter (toggleSelected g u) else xs.filter (toggleSelected g u)).map bin) k+(bin g k).val)%2 = coordSum ((if selected u g then g::xs.filter (selected u) else xs.filter (selected u)).map bin) k%2
      cases hs : selected u g <;> simp [hs,coordSum] at ht ⊢ <;> omega
    · have hh : (i==g)=false := by simp [h]
      have h' : g≠i := Ne.symm h
      have he : toggleSelected g u i=selected u i := by simp [toggleSelected,hh]
      simp only [List.filter_cons,he,List.mem_cons,h',false_or]
      cases hs : selected u i <;> simp [hs,coordSum] at ht ⊢ <;> omega

theorem toggle_binary_kernel (g : Fin 12) (u : C) (k : Fin 4) :
    coordSum (((idxs.filter (toggleSelected g u)).map bin)++[bin g]) k % 2=0 := by
  have h := toggle_parity idxs g u k idxs_nodup
  rw [ite_eq_left (idxs_contains g),binary_kernel] at h
  simpa only [coordSum,List.map_append,List.map_cons,List.map_nil,List.sum_append,List.sum_cons,List.sum_nil,Nat.add_zero] using h

theorem toggle_binary_zero (ys : Fin 12 → V) (g : Fin 12) (a : V) (u : C) : zeroSum ((toggleList ys g a u).map Prod.fst) := by
  intro k; simpa only [toggleList,List.map_append,List.map_map,Function.comp_def,List.map_cons,List.map_nil] using toggle_binary_kernel g u k

theorem toggle_nonempty (ys : Fin 12 → V) (g : Fin 12) (a : V) (u : C) : toggleList ys g a u ≠ [] := by simp [toggleList]

theorem base_empty (ys : Fin 12 → V) (u : C) :
    negativeOddSum (selectedList ys u)=subV (signedVec ys idxs u) (halfV (sumV (idxs.map ys))) := by
  rw [signedVec_selected]
  funext k; simp only [negativeOddSum,selectedList,List.map_map,Function.comp_def,subV,zeroV]; grind

theorem toggle_negative (ys : Fin 12 → V) (g : Fin 12) (a : V) (u : C) :
    negativeOddSum (toggleList ys g a u)=subV (negativeOddSum (selectedList ys u)) (addV a (mulV (chi (alpha g) u) (ys g))) := by
  funext k
  simp only [negativeOddSum,toggleList,selectedList,List.map_append,List.map_map,Function.comp_def,List.map_cons,List.map_nil,sumV_append,subV,zeroV,addV,mulV,sumV]
  rw [toggle_sum]; grind

def centerOffset (ps : List CRTVec) (ys : Fin 12 → V) (a : V) : V :=
  subV (subV zeroV (halfV (sumV (idxs.map ys)))) (addV (halfV a) (halfV (sumV (ps.map Prod.snd))))

theorem offset_base (ps : List CRTVec) (ys : Fin 12 → V) (g : Fin 12) (a : V) (u : C) :
    addV (halfV (sumV (ps.map Prod.snd)))
      (addV (addV (centerOffset ps ys a) (halfV (addV a (mulV (chi (alpha g) u) (ys g))))) (signedVec (zeroed ys g) idxs u)) =
      negativeOddSum (selectedList ys u) := by
  rw [base_empty,signed_decompose ys g u]
  funext k; simp only [centerOffset,addV,subV,halfV,mulV,zeroV]; grind

theorem offset_toggle (ps : List CRTVec) (ys : Fin 12 → V) (g : Fin 12) (a : V) (u : C) :
    addV (halfV (sumV (ps.map Prod.snd)))
      (addV (subV (centerOffset ps ys a) (halfV (addV a (mulV (chi (alpha g) u) (ys g))))) (signedVec (zeroed ys g) idxs u)) =
      negativeOddSum (toggleList ys g a u) := by
  rw [toggle_negative,base_empty,signed_decompose ys g u]
  funext k; simp only [centerOffset,addV,subV,halfV,mulV,zeroV]; grind

theorem replacement_sum (ys : Fin 12 → V) (g : Fin 12) (a : V) (u : C) (k : Fin 4) :
    sumV ((idxs.filter (selected u)).map (replacement ys g a)) k =
      sumV ((idxs.filter (selected u)).map ys) k+(if selected u g then a k-ys g k else 0) := by
  rw [sumV_filter_coord,sumV_filter_coord]
  have he : sumOver idxs (fun i => if selected u i then replacement ys g a i k else 0)=
    sumOver idxs (fun i => (if selected u i then ys i k else 0)+(if i=g then (if selected u g then a k-ys g k else 0) else 0)) := by
    apply sumOver_congr; intro i hi; by_cases h : i=g
    · subst i; simp only [ite_true,replacement]; cases hs : selected u g <;> simp [hs] <;> grind
    · simp [replacement,h,Fin.add_zero]
  rw [he,sumOver_add,sumOver_single idxs idxs_nodup,ite_eq_left (idxs_contains g)]

theorem replacement_negative (ys : Fin 12 → V) (g : Fin 12) (a : V) (u : C) :
    negativeOddSum (selectedList (replacement ys g a) u) =
      if selected u g then negativeOddSum (toggleList ys g a u) else negativeOddSum (selectedList ys u) := by
  by_cases h : selected u g=true
  · simp only [h,ite_true,toggle_negative]
    funext k
    simp only [negativeOddSum,selectedList,List.map_map,Function.comp_def,subV,zeroV,addV,mulV]
    rw [replacement_sum]; simp only [h,ite_true]
    have hc : chi (alpha g) u= -1 := by unfold chi; change (if selected u g then -1 else 1)= -1; rw [h]; rfl
    rw [hc]; grind
  · have hf : selected u g=false := by cases h' : selected u g <;> simp_all
    simp only [hf,ite_false]
    funext k
    simp only [negativeOddSum,selectedList,List.map_map,Function.comp_def,subV,zeroV]
    rw [replacement_sum]; simp [hf,Fin.add_zero,subV,zeroV]

theorem quartic_avoiding_replacement (p : Poly) (ys : Fin 12 → V) (g : Fin 12) (a : V) (c : C) (ha : avoids g c) :
    sumOver (sortedTriples.filter (fun t => tc t==c)) (fun t => quartic p a (zeroed ys g t.1) (zeroed ys g t.2.1) (zeroed ys g t.2.2)) =
      sumOver (sortedTriples.filter (fun t => tc t==c)) (fun t => quartic p a (replacement ys g a t.1) (replacement ys g a t.2.1) (replacement ys g a t.2.2)) := by
  apply sumOver_congr; intro t ht
  have he : tc t=c := beq_iff_eq.mp (List.mem_filter.mp ht).2
  obtain ⟨h1,h2,h3⟩ := ha t.1 t.2.1 t.2.2 he
  simp [zeroed,replacement,h1,h2,h3]

-- The proper atom sublist consists of the 12 remaining pair sums,
-- the 12 singleton types with the retained endpoint in position g,
-- and the original singleton of type g as the extra position.
-- No odd-coordinate distinctness or tensor-rank assumption is used.
theorem proper_atom_forces_quartic_classes (full ps : List CRTVec) (ys : Fin 12 → V) (g : Fin 12) (a : V)
    (hatom : atomCRT full) (hsub : (ps++(singletonList ys++[(bin g,a)])).Sublist full)
    (hlt : (ps++(singletonList ys++[(bin g,a)])).length<full.length)
    (hp : ∀ x ∈ ps, x.1=fun _ => 0) (hlen : ps.length=12) :
    ∃ p : Poly, (∀ m ∈ p, m.2.length=0 ∨ m.2.length=2 ∨ m.2.length=4) ∧
      (∀ u, eval p (subV (negativeOddSum (selectedList (replacement ys g a) u)) (halfV (sumV (ps.map Prod.snd))))=(if u=0 then 1 else 0)) ∧
      (∀ t : Tr, distinct t=true → avoids g (tc t) →
        sumOver (sortedTriples.filter (fun s => tc s==tc t)) (fun s => quartic p a (replacement ys g a s.1) (replacement ys g a s.2.1) (replacement ys g a s.2.2))=2) := by
  obtain ⟨q,hq,he,hi⟩ := proper_quartic_interpolation full ps (singletonList ys++[(bin g,a)]) hatom hsub hlt hp hlen
  obtain ⟨p,hp',hcenter⟩ := centered_even_quartic (ps.map Prod.snd) (by simp [hlen])
  have hd : degreeLE 4 p := by intro m hm; rcases hp' m hm with h|h|h <;> omega
  have hbase (u : C) : eval q (negativeOddSum (selectedList ys u))=(if u=0 then 1 else 0) := by
    rw [hi _ (base_sublist ys g a u) (selected_binary_zero ys u)]
    simp only [selected_empty]
  have htoggle (u : C) : eval q (negativeOddSum (toggleList ys g a u))=0 := by
    rw [hi _ (toggle_sublist ys g a u) (toggle_binary_zero ys g a u),ite_eq_right (toggle_nonempty ys g a u)]
  have hdiff : ∀ u, eval (shiftedDiff p (centerOffset ps ys a) (addV a (mulV (chi (alpha g) u) (ys g)))) (signedVec (zeroed ys g) idxs u)=(if u=0 then 1 else 0) := by
    intro u
    rw [eval_shiftedDiff,hcenter,hcenter,offset_base,offset_toggle,← he,← he,hbase,htoggle]
    grind
  refine ⟨p,hp',?_,?_⟩
  · intro u
    rw [hcenter]
    have h' : addV (halfV (sumV (ps.map Prod.snd))) (subV (negativeOddSum (selectedList (replacement ys g a) u)) (halfV (sumV (ps.map Prod.snd)))) = negativeOddSum (selectedList (replacement ys g a) u) := by
      funext k; simp only [addV,subV]; grind
    rw [h',← he,replacement_negative]
    by_cases h : selected u g=true
    · simp only [h,ite_true,htoggle]
      have hn : u≠0 := by
        intro h0; subst u
        have h' : ∀ i : Fin 12, selected 0 i=false := by decide
        have hf : false=true := (h' g).symm.trans h
        contradiction
      rw [ite_eq_right hn]
    · have hf : selected u g=false := by cases h' : selected u g <;> simp_all
      rw [ite_eq_right (by simp [hf]),hbase]
  · intro t ht ha
    obtain ⟨hodd,hs⟩ := all_triple_chars t ht
    rw [← quartic_avoiding_replacement p ys g a (tc t) ha]
    exact quartic_class_equation p hd (zeroed ys g) (centerOffset ps ys a) a (ys g) g hdiff (tc t) hodd hs ha

#print axioms toggle_binary_kernel
#print axioms signed_decompose
#print axioms toggle_negative
#print axioms replacement_negative
#print axioms proper_atom_forces_quartic_classes
end DavenportAtomQuartic117
