import UnionSetBound6

namespace UnionWiesner6
open Lean.Grind Std UnionIntersections13 UnionExact6 UnionPairPack6 UnionHypergraph6 UnionSetBound6
set_option linter.unusedSectionVars false
set_option maxHeartbeats 6000000

-- A list of each unordered pair, oriented by its first occurrence.
def upairs {V : Type} : List V → List (V × V)
  | [] => []
  | a::l => l.map (fun x => (a,x)) ++ upairs l

theorem upairs_length {V : Type} (l : List V) : 2*(upairs l).length+l.length=l.length*l.length := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    simp only [upairs,List.length_append,List.length_map,List.length_cons]
    grind

theorem upairs_nodup {V : Type} (l : List V) (hn : l.Nodup) : (upairs l).Nodup := by
  induction l with
  | nil => simp [upairs]
  | cons a l ih =>
    obtain ⟨ha,hl⟩ := List.nodup_cons.mp hn
    rw [upairs,List.nodup_append]
    refine ⟨?_,ih hl,?_⟩
    · rw [List.nodup_iff_pairwise_ne,List.pairwise_map]
      apply List.Pairwise.imp _ (List.nodup_iff_pairwise_ne.mp hl)
      intro x y h e
      exact h (congrArg Prod.snd e)
    · intro p hp q hq e
      subst q
      obtain ⟨x,hx,rfl⟩ := List.mem_map.mp hp
      have aux : ∀ (L : List V) (p : V × V), p ∈ upairs L → p.1 ∈ L := by
        intro L
        induction L with
        | nil => simp [upairs]
        | cons b L ih =>
          intro p hp
          rcases List.mem_append.mp hp with h | h
          · obtain ⟨y,hy,rfl⟩ := List.mem_map.mp h
            exact List.mem_cons_self
          · exact List.mem_cons_of_mem _ (ih _ h)
      exact ha (aux l (a,x) hq)

theorem upairs_rel {V : Type} (l : List V) (r : V → V → Prop) (h : l.Pairwise r) :
    ∀ p, p ∈ upairs l → r p.1 p.2 := by
  induction l with
  | nil => simp [upairs]
  | cons a l ih =>
    intro p hp
    obtain ⟨ha,hl⟩ := List.pairwise_cons.mp h
    rcases List.mem_append.mp hp with h | h
    · obtain ⟨x,hx,rfl⟩ := List.mem_map.mp h
      exact ha _ hx
    · exact ih hl p h

theorem upairs_complete {V : Type} (l : List V) (x y : V) (hx : x∈l) (hy : y∈l) (hne : x≠y) :
    (x,y)∈upairs l ∨ (y,x)∈upairs l := by
  induction l with
  | nil => simp at hx
  | cons a l ih =>
    rcases List.mem_cons.mp hx with rfl | hx <;> rcases List.mem_cons.mp hy with he | hy
    · exact False.elim (hne he.symm)
    · exact Or.inl (List.mem_append_left _ (List.mem_map.mpr ⟨y,hy,rfl⟩))
    · subst y
      exact Or.inr (List.mem_append_left _ (List.mem_map.mpr ⟨x,hx,rfl⟩))
    · rcases ih hx hy with h | h
      · exact Or.inl (List.mem_append_right _ h)
      · exact Or.inr (List.mem_append_right _ h)

theorem finRange_sorted (n : Nat) : (List.finRange n).Pairwise (fun a b => a.val<b.val) := by
  induction n with
  | zero => simp [List.finRange]
  | succ n ih =>
    rw [List.finRange_succ,List.pairwise_cons,List.pairwise_map]
    refine ⟨?_,?_⟩
    · intro b hb
      obtain ⟨a,ha,rfl⟩ := List.mem_map.mp hb
      simp
    · apply List.Pairwise.imp _ ih
      intro a b h
      simpa only [Fin.val_succ] using Nat.succ_lt_succ h

-- The literal original hypotheses. Sets are predicates on a common universe;
-- no finiteness of the ambient universe or of the families is assumed.
def PairFamilies {A : Type} (h : Nat) (fam : Fin h → S (S A)) : Prop :=
  ∀ i j, i ≠ j → ∃ f : Fin h → S A, (∀ a b, f a=f b → a=b) ∧
    ∀ k, fam i (f k) ∧ fam j (f k)

def NoTriple {A : Type} (h : Nat) (fam : Fin h → S (S A)) : Prop :=
  ∀ (s : S A) i j k, fam i s → fam j s → fam k s → i≠j → i≠k → j≠k → False

def EmptyTransversal {A : Type} (h : Nat) (fam : Fin h → S (S A)) : Prop :=
  ∀ f : Fin h → S A, (∀ i, fam i (f i)) → ∀ x, ¬ ∀ i, f i x

def U {A : Type} (s t : S A) : S A := fun x => s x ∨ t x
def co {A : Type} (s : S A) : S A := fun x => ¬ s x

theorem co_inj {A : Type} (s t : S A) (he : co s=co t) : s=t := by
  funext x
  have h := congrFun he x
  unfold co at h
  grind

theorem co_union {A : Type} (s t : S A) : co (U s t)=Inter (co s) (co t) := by
  funext x
  apply propext
  simp [co,U,UnionIntersections13.Inter]

noncomputable def pick {A : Type} {h : Nat} {fam : Fin h → S (S A)}
    (hp : PairFamilies h fam) (p : Fin h × Fin h) : List (S A) := by
  classical
  exact if hn : p.1≠p.2 then (List.finRange h).map (Classical.choose (hp p.1 p.2 hn)) else []

theorem pick_length {A : Type} {h : Nat} {fam : Fin h → S (S A)}
    (hp : PairFamilies h fam) (p : Fin h × Fin h) (hne : p.1≠p.2) : (pick hp p).length=h := by
  classical
  simp [pick,hne]

theorem pick_nodup {A : Type} {h : Nat} {fam : Fin h → S (S A)}
    (hp : PairFamilies h fam) (p : Fin h × Fin h) : (pick hp p).Nodup := by
  classical
  by_cases hn : p.1≠p.2
  · simp only [pick,dite_eq_left hn,List.nodup_iff_pairwise_ne,List.pairwise_map]
    apply List.Pairwise.imp _ (List.nodup_iff_pairwise_ne.mp (List.nodup_finRange h))
    intro a b hne he
    exact hne ((Classical.choose_spec (hp p.1 p.2 hn)).1 a b he)
  · simp [pick,hn]

theorem pick_mem {A : Type} {h : Nat} {fam : Fin h → S (S A)}
    (hp : PairFamilies h fam) (p : Fin h × Fin h) (s : S A) (hs : s∈pick hp p) :
    fam p.1 s ∧ fam p.2 s := by
  classical
  by_cases hn : p.1≠p.2
  · simp only [pick,dite_eq_left hn] at hs
    obtain ⟨i,hi,rfl⟩ := List.mem_map.mp hs
    exact (Classical.choose_spec (hp p.1 p.2 hn)).2 i
  · simp [pick,hn] at hs

noncomputable def selected {A : Type} {h : Nat} {fam : Fin h → S (S A)}
    (hp : PairFamilies h fam) : List (S A) := (upairs (List.finRange h)).flatMap (pick hp)

theorem selected_length {A : Type} {h : Nat} {fam : Fin h → S (S A)}
    (hp : PairFamilies h fam) : (selected hp).length=h*(upairs (List.finRange h)).length := by
  classical
  unfold selected
  have H : ∀ (L : List (Fin h × Fin h)), (∀ p, p∈L → p.1≠p.2) →
      (L.flatMap (pick hp)).length=h*L.length := by
    intro L
    induction L with
    | nil => simp
    | cons p L ih =>
      intro hs
      simp only [List.flatMap_cons,List.length_append,List.length_cons]
      rw [pick_length hp p (hs p List.mem_cons_self),ih (fun q hq => hs q (List.mem_cons_of_mem _ hq))]
      rw [Nat.mul_add,Nat.mul_one]
      omega
  apply H
  intro p hp
  have hlt := upairs_rel _ _ (finRange_sorted h) p hp
  intro e
  rw [e] at hlt
  omega

theorem selected_count {A : Type} {h : Nat} {fam : Fin h → S (S A)}
    (hp : PairFamilies h fam) : 2*(selected hp).length+h*h=h*h*h := by
  have h1 := upairs_length (List.finRange h)
  simp only [List.length_finRange] at h1
  have h2 := selected_length hp
  grind

theorem selected_nodup {A : Type} {h : Nat} {fam : Fin h → S (S A)}
    (hp : PairFamilies h fam) (ht : NoTriple h fam) : (selected hp).Nodup := by
  classical
  unfold selected
  rw [List.nodup_iff_pairwise_ne,List.pairwise_flatMap]
  refine ⟨fun p _ => List.nodup_iff_pairwise_ne.mp (pick_nodup hp p),?_⟩
  apply List.Pairwise.imp_of_mem _ (List.nodup_iff_pairwise_ne.mp (upairs_nodup _ (List.nodup_finRange h)))
  intro p q hp' hq' hn a ha b hb he
  subst b
  have hpv := upairs_rel _ _ (finRange_sorted h) p hp'
  have hqv := upairs_rel _ _ (finRange_sorted h) q hq'
  have hp1 := pick_mem hp p a ha
  have hq1 := pick_mem hp q a hb
  have hpd : p.1≠p.2 := by intro e; rw [e] at hpv; omega
  by_cases e1 : q.1=p.1
  · by_cases e2 : q.2=p.2
    · exact hn (Prod.ext e1.symm e2.symm)
    · have hq2 : q.2≠p.1 := by intro e; rw [e,e1] at hqv; omega
      exact ht a p.1 p.2 q.2 hp1.1 hp1.2 hq1.2 hpd (Ne.symm hq2) (Ne.symm e2)
  · by_cases e2 : q.1=p.2
    · have hq2 : q.2≠p.1 := by intro e; rw [e,e2] at hqv; omega
      have hq3 : q.2≠p.2 := by intro e; rw [e,e2] at hqv; omega
      exact ht a p.1 p.2 q.2 hp1.1 hp1.2 hq1.2 hpd (Ne.symm hq2) (Ne.symm hq3)
    · exact ht a p.1 p.2 q.1 hp1.1 hp1.2 hq1.1 hpd (Ne.symm e1) (Ne.symm e2)

theorem selected_mem {A : Type} {h : Nat} {fam : Fin h → S (S A)}
    (hp : PairFamilies h fam) (s : S A) (hs : s∈selected hp) : ∃ i, fam i s := by
  obtain ⟨p,hp',hs'⟩ := List.mem_flatMap.mp hs
  exact ⟨p.1,(pick_mem hp p s hs').1⟩

theorem point_omitted {A : Type} {h : Nat} {fam : Fin h → S (S A)}
    (he : EmptyTransversal h fam) (x : A) : ∃ i, ∀ s, fam i s → ¬ s x := by
  classical
  apply Classical.byContradiction
  intro hn
  have hw : ∀ i, ∃ s, fam i s ∧ s x := by
    intro i
    apply Classical.byContradiction
    intro hni
    exact hn ⟨i,fun s hs hx => hni ⟨s,hs,hx⟩⟩
  let f : Fin h → S A := fun i => Classical.choose (hw i)
  exact he f (fun i => (Classical.choose_spec (hw i)).1) x (fun i => (Classical.choose_spec (hw i)).2)

theorem two_selected {A : Type} {h : Nat} {fam : Fin h → S (S A)}
    (hp : PairFamilies h fam) (hh : 2≤h) (i j : Fin h) (hne : i≠j) :
    ∃ s t, s∈selected hp ∧ t∈selected hp ∧ s≠t ∧ fam i s ∧ fam i t ∧ fam j s ∧ fam j t := by
  classical
  obtain hmem | hmem := upairs_complete (List.finRange h) i j (List.mem_finRange i) (List.mem_finRange j) hne
  · let f := Classical.choose (hp i j hne)
    let a : Fin h := ⟨0,by omega⟩
    let b : Fin h := ⟨1,by omega⟩
    have ha : f a∈pick hp (i,j) := by
      simp only [pick,dite_eq_left hne]
      exact List.mem_map.mpr ⟨a,List.mem_finRange a,rfl⟩
    have hb : f b∈pick hp (i,j) := by
      simp only [pick,dite_eq_left hne]
      exact List.mem_map.mpr ⟨b,List.mem_finRange b,rfl⟩
    have hne' : f a≠f b := by
      intro e
      have e' := (Classical.choose_spec (hp i j hne)).1 a b e
      have e'' := congrArg Fin.val e'
      simp [a,b] at e''
    have h1 := pick_mem hp (i,j) (f a) ha
    have h2 := pick_mem hp (i,j) (f b) hb
    exact ⟨f a,f b,List.mem_flatMap.mpr ⟨(i,j),hmem,ha⟩,List.mem_flatMap.mpr ⟨(i,j),hmem,hb⟩,hne',h1.1,h2.1,h1.2,h2.2⟩
  · let f := Classical.choose (hp j i (Ne.symm hne))
    let a : Fin h := ⟨0,by omega⟩
    let b : Fin h := ⟨1,by omega⟩
    have ha : f a∈pick hp (j,i) := by
      simp only [pick,dite_eq_left (Ne.symm hne)]
      exact List.mem_map.mpr ⟨a,List.mem_finRange a,rfl⟩
    have hb : f b∈pick hp (j,i) := by
      simp only [pick,dite_eq_left (Ne.symm hne)]
      exact List.mem_map.mpr ⟨b,List.mem_finRange b,rfl⟩
    have hne' : f a≠f b := by
      intro e
      have e' := (Classical.choose_spec (hp j i (Ne.symm hne))).1 a b e
      have e'' := congrArg Fin.val e'
      simp [a,b] at e''
    have h1 := pick_mem hp (j,i) (f a) ha
    have h2 := pick_mem hp (j,i) (f b) hb
    exact ⟨f a,f b,List.mem_flatMap.mpr ⟨(j,i),hmem,ha⟩,List.mem_flatMap.mpr ⟨(j,i),hmem,hb⟩,hne',h1.2,h2.2,h1.1,h2.1⟩

theorem two_label_omission {A : Type} {h : Nat} {fam : Fin h → S (S A)}
    (he : EmptyTransversal h fam) (hh : 2≤h) (x y : A) :
    ∃ i j, i≠j ∧ ∀ s, fam i s → fam j s → ¬s x ∧ ¬s y := by
  classical
  obtain ⟨i,hi⟩ := point_omitted he x
  obtain ⟨j,hj⟩ := point_omitted he y
  by_cases e : i=j
  · subst j
    let a : Fin h := ⟨0,by omega⟩
    let b : Fin h := ⟨1,by omega⟩
    have hex : ∃ j : Fin h, i≠j := by
      by_cases h : i=a
      · refine ⟨b,?_⟩
        intro e
        have he := congrArg Fin.val (h.symm.trans e)
        simp [a,b] at he
      · exact ⟨a,h⟩
    obtain ⟨k,hk⟩ := hex
    exact ⟨i,k,hk,fun s hs _ => ⟨hi s hs,hj s hs⟩⟩
  · exact ⟨i,j,e,fun s hs ht => ⟨hi s hs,hj s ht⟩⟩

-- The selected complements really are pair-covered, including repeated points.
theorem selected_covered {A : Type} {h : Nat} {fam : Fin h → S (S A)}
    (hp : PairFamilies h fam) (he : EmptyTransversal h fam) (hh : 2≤h) :
    ∀ i : Fin (selected hp).length, PairCovered (fun j => co ((selected hp).get j)) i := by
  classical
  intro i x y hx hy
  obtain ⟨a,b,hab,hom⟩ := two_label_omission he hh x y
  obtain ⟨s,t,hs,ht,hst,hsa,hta,hsb,htb⟩ := two_selected hp hh a b hab
  obtain ⟨j,hj⟩ := List.mem_iff_get.mp hs
  obtain ⟨k,hk⟩ := List.mem_iff_get.mp ht
  have hjk : j≠k := by intro e; subst k; exact hst (hj.symm.trans hk)
  by_cases e : j=i
  · refine ⟨k,fun h => hjk (e.trans h.symm),?_⟩
    change (¬ ((selected hp).get k) x) ∧ (¬ ((selected hp).get k) y)
    rw [hk]
    exact hom t hta htb
  · refine ⟨j,e,?_⟩
    change (¬ ((selected hp).get j) x) ∧ (¬ ((selected hp).get j) y)
    rw [hj]
    exact hom s hsa hsb

variable {R : Type} [Field R] [LE R] [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R]
attribute [local instance] Semiring.natCast

-- Full finite-union lower theorem from Wiesner's literal three hypotheses.
-- Ulist is any duplicate-free list containing unions of distinct original sets.
-- The ground type A can be arbitrary. The root function exists over the reals.
theorem wiesner_lower {A : Type} (h : Nat) (fam : Fin h → S (S A)) (hh : 2≤h)
    (hp : PairFamilies h fam) (ht : NoTriple h fam) (he : EmptyTransversal h fam)
    (Ulist : List (S A)) (hU : Ulist.Nodup)
    (hu : ∀ s t, (∃ i, fam i s) → (∃ j, fam j t) → s≠t → U s t ∈ Ulist)
    (root : Nat → R) (hr : ∀ n, 1≤root n) (hb : ∀ n, b2 (root n)=(n:R)) :
    (h:R)^3-(h:R)^2 ≤ 2*(b2 (root Ulist.length)+b3 (root Ulist.length)) := by
  classical
  let L := selected hp
  let F : Fin L.length → S A := fun i => co (L.get i)
  have hL : L.Nodup := selected_nodup hp ht
  have hinj : ∀ i j, F i=F j → i=j := by
    intro i j e
    have h := co_inj _ _ e
    have hv := (hL.getElem_inj).mp h
    exact Fin.ext hv
  have hI : (Ulist.map co).Nodup := by
    rw [List.nodup_iff_pairwise_ne,List.pairwise_map]
    exact List.Pairwise.imp (fun h e => h (co_inj _ _ e)) (List.nodup_iff_pairwise_ne.mp hU)
  have hclosed : ∀ i j, i≠j → Inter (F i) (F j) ∈ Ulist.map co := by
    intro i j hn
    have hne : L.get i≠L.get j := by intro e; exact hn (hinj i j (congrArg co e))
    have h1 := selected_mem hp (L.get i) (List.get_mem L i)
    have h2 := selected_mem hp (L.get j) (List.get_mem L j)
    exact List.mem_map.mpr ⟨U (L.get i) (L.get j),hu _ _ h1 h2 hne,co_union _ _⟩
  have hm : 2≤L.length := by
    let a : Fin h := ⟨0,by omega⟩
    let b : Fin h := ⟨1,by omega⟩
    have hn : a≠b := by intro e; have hv := congrArg Fin.val e; simp [a,b] at hv
    obtain ⟨s,t,hs,ht,hst,_⟩ := two_selected hp hh a b hn
    exact (by simp [List.nodup_cons,hst] : ([s,t] : List (S A)).Nodup).length_le_of_subset (by
      intro v hv
      simp only [List.mem_cons,List.not_mem_nil,or_false] at hv
      rcases hv with rfl | rfl
      · exact hs
      · exact ht)
  have H := finite_pair_covered_bound L.length F (Ulist.map co) hI hm hclosed hinj
    (selected_covered hp he hh) root hr hb
  rw [List.length_map] at H
  have hc := selected_count hp
  have hcast : 2*(L.length:R)+(h:R)*(h:R)=(h:R)*(h:R)*(h:R) := by
    have hc' := congrArg (fun n : Nat => (n:R)) hc
    simp only [Semiring.natCast_add,Semiring.natCast_mul] at hc'
    have htwo : ((2:Nat):R)=2 := by grind
    rw [htwo] at hc'
    exact hc'
  grind

#print axioms upairs_length
#print axioms selected_count
#print axioms selected_nodup
#print axioms point_omitted
#print axioms selected_covered
#print axioms wiesner_lower
end UnionWiesner6
