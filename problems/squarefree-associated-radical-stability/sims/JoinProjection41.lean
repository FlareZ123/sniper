import ExactRadical41

namespace JoinProjection41
open AssociatedRadicals6 ThreeCycleRadical41 ExactRadical41
open CoverProjection41 (Mask PowMem RadTest counts counts_cons counts_append radical_colorable)

abbrev U := W × V

def JoinEdge (a b : U) : Prop := a.1≠b.1 ∨ (a.1=b.1 ∧ (b.2=next a.2 ∨ a.2=next b.2))

def localMask (c : Mask U) (j : W) : Color := fun v => c (j,v)

theorem local_indep {c : Mask U} (h : CoverProjection41.Indep JoinEdge c) (j : W) :
    Indep (localMask c j) := by
  intro v hv
  exact h (j,v) (j,next v) (Or.inr ⟨rfl,Or.inl rfl⟩) hv

theorem other_false {c : Mask U} (h : CoverProjection41.Indep JoinEdge c) {i : W} {v : V}
    (hv : c (i,v)=true) {j : W} (hij : j≠i) (w : V) : c (j,w)=false := by
  cases hw : c (j,w)
  · rfl
  · exact False.elim (h (j,w) (i,v) (Or.inl hij) ⟨hw,hv⟩)

theorem decompose (cs : List (Mask U)) (hi : ∀ c ∈ cs, CoverProjection41.Indep JoinEdge c) :
    ∃ ds : W → List Color, sum3 (fun j => (ds j).length)≤cs.length ∧
      (∀ j, ∀ c ∈ ds j, Indep c) ∧ ∀ j v, countAt (ds j) v=counts cs (j,v) := by
  classical
  induction cs with
  | nil => exact ⟨fun _ => [],by simp [sum3],by simp,by simp [countAt,counts]⟩
  | cons c cs ih =>
    have hc := hi c List.mem_cons_self
    obtain ⟨ds,hlen,hind,hcounts⟩ := ih (fun d hd => hi d (List.mem_cons_of_mem _ hd))
    by_cases h : ∃ u, c u=true
    · obtain ⟨⟨j,v⟩,hv⟩ := h
      let ds' : W → List Color := fun i => if i=j then localMask c j::ds j else ds i
      refine ⟨ds',?_,?_,?_⟩
      · have he : (fun i => (ds' i).length)=replaceVal (fun i => (ds i).length) j ((ds j).length+1) := by
          funext i
          by_cases h : i=j <;> simp [ds',replaceVal,h]
        rw [he]
        have ht := sum3_replace (fun i => (ds i).length) j ((ds j).length+1)
        simp only [List.length_cons]
        omega
      · intro i d hd
        by_cases h : i=j
        · subst i
          simp [ds'] at hd
          rcases hd with rfl | hd
          · exact local_indep hc j
          · exact hind j d hd
        · exact hind i d (by simpa [ds',h] using hd)
      · intro i w
        by_cases h : i=j
        · subst i
          simp only [ds',ite_eq_left rfl,countAt_cons,counts_cons,localMask,hcounts]; rfl
        · have hz := other_false hc hv h w
          simp [ds',h,counts_cons,hz,hcounts]
    · refine ⟨ds,by simp only [List.length_cons]; omega,hind,?_⟩
      intro j v
      have hz : c (j,v)=false := by
        cases hh : c (j,v)
        · rfl
        · exact False.elim (h ⟨(j,v),hh⟩)
      simp [counts_cons,hz,hcounts]

def embed (j : W) (c : Color) : Mask U := fun p => if p.1=j then c p.2 else false

theorem embed_indep {c : Color} (h : Indep c) (j : W) : CoverProjection41.Indep JoinEdge (embed j c) := by
  intro a b hab hc
  have ha : a.1=j := by
    by_cases h : a.1=j
    · exact h
    · simp [embed,h] at hc
  have hb : b.1=j := by
    by_cases h : b.1=j
    · exact h
    · simp [embed,h] at hc
  simp [embed,ha,hb] at hc
  rcases hab with hab | ⟨_,hab⟩
  · exact hab (ha.trans hb.symm)
  · rcases hab with hab | hab
    · exact h a.2 ⟨hc.1,by simpa [←hab] using hc.2⟩
    · exact h b.2 ⟨hc.2,by simpa [←hab] using hc.1⟩

theorem embed_counts (ds : List Color) (i j : W) (v : V) :
    counts (ds.map (embed i)) (j,v)=if j=i then countAt ds v else 0 := by
  induction ds with
  | nil => simp [counts,countAt]
  | cons c ds ih =>
    rw [List.map_cons,counts_cons,countAt_cons,ih]
    by_cases h : j=i <;> simp [embed,h]

def AllColorable (b : Demand15) (s : Nat) : Prop :=
    ∃ cs : List (Mask U), cs.length≤s ∧ (∀ c ∈ cs, CoverProjection41.Indep JoinEdge c) ∧
      ∀ j v, b j v≤counts cs (j,v)

theorem all_join_iff (b : Demand15) (s : Nat) : AllColorable b s ↔ Join3 b s := by
  constructor
  · rintro ⟨cs,hlen,hind,hc⟩
    obtain ⟨ds,hd,hi,hcnt⟩ := decompose cs hind
    refine ⟨ds,Nat.le_trans hd hlen,?_⟩
    intro i
    exact ⟨hi i,fun v => by rw [hcnt]; exact hc i v⟩
  · rintro ⟨ds,hlen,hs⟩
    let cs := (ds 0).map (embed 0)++(ds 1).map (embed 1)++(ds 2).map (embed 2)
    refine ⟨cs,by simpa [cs,sum3,Nat.add_assoc] using hlen,?_,?_⟩
    · intro c hm
      simp only [cs,List.mem_append,List.mem_map] at hm
      rcases hm with (⟨d,hd,rfl⟩ | ⟨d,hd,rfl⟩) | ⟨d,hd,rfl⟩
      · exact embed_indep ((hs 0).1 d hd) 0
      · exact embed_indep ((hs 1).1 d hd) 1
      · exact embed_indep ((hs 2).1 d hd) 2
    · intro j v
      simp only [cs,counts_append,embed_counts]
      rcases fin3_cases j with h | h | h <;> subst j <;> simp <;> exact (hs _).2 v

def restrictDemand (b : U → Nat) (T : Mask U) : Demand15 := fun j v => if T (j,v) then b (j,v) else 0

def trim (T c : Mask U) : Mask U := fun u => T u && c u

theorem trim_counts (T : Mask U) (cs : List (Mask U)) (u : U) (hu : T u=true) :
    counts (cs.map (trim T)) u=counts cs u := by
  induction cs with
  | nil => simp [counts]
  | cons c cs ih => rw [List.map_cons,counts_cons,counts_cons,ih]; simp [trim,hu]

theorem induced_all_iff (b : U → Nat) (T : Mask U) (s : Nat) :
    CoverProjection41.Colorable JoinEdge b T s ↔ AllColorable (restrictDemand b T) s := by
  constructor
  · rintro ⟨cs,hlen,hind,hc⟩
    refine ⟨cs,hlen,fun c hm => (hind c hm).1,?_⟩
    intro j v
    cases h : T (j,v)
    · simp [restrictDemand,h]
    · simpa [restrictDemand,h] using hc (j,v) h
  · rintro ⟨cs,hlen,hind,hc⟩
    refine ⟨cs.map (trim T),by simpa using hlen,?_,?_⟩
    · intro c hm
      obtain ⟨d,hd,rfl⟩ := List.mem_map.mp hm
      constructor
      · intro u v huv h
        simp [trim] at h
        exact hind d hd u v huv ⟨h.1.2,h.2.2⟩
      · intro u hu
        simp [trim] at hu
        exact hu.1
    · intro u hu
      rw [trim_counts T cs u hu]
      have h := hc u.1 u.2
      simpa [restrictDemand,hu] using h

theorem radical_join_iff (s : Nat) (a : U → Nat) (T : Mask U) :
    RadTest JoinEdge s a T ↔ Join3 (restrictDemand (fun v => s-a v) T) s := by
  rw [radical_colorable,induced_all_iff,all_join_iff]

#print axioms radical_join_iff
end JoinProjection41
