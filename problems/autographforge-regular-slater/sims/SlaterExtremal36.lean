import SlaterPacking36

namespace SlaterExtremal36
open SlaterPacking36

/-- Use one largest-radius ball and give all remaining centers disjoint smaller radii. -/
theorem assign_special {V : Type} (A : V → V → Prop) (base z : V)
    (Q : List V) (R S k : Nat) (hq : Q.length+R+1 ≤ k) (hs : S+1 ≤ k)
    (cover : ∀ v, Within A S z v ∨ ∃ p ∈ Q, Within A R p v) : Burns A k := by
  let f : Fin k → V := fun i => if i.val=k-1 then z else Q.getD (i.val-R) base
  refine ⟨f,?_⟩
  intro v
  rcases cover v with h | ⟨p,hp,hpv⟩
  · let i : Fin k := ⟨k-1,by omega⟩
    refine ⟨i,?_⟩
    have he : f i=z := by simp [f,i]
    rw [he]
    exact mono h (by dsimp [i]; omega)
  · obtain ⟨j,hj,hjp⟩ := List.mem_iff_getElem.mp hp
    let i : Fin k := ⟨R+j,by omega⟩
    have he : f i=p := by
      change (if R+j=k-1 then z else Q.getD (R+j-R) base)=p
      rw [ite_eq_right (by omega : R+j≠k-1)]
      have h : R+j-R=j := by omega
      rw [h,← List.getElem_eq_getD (h:=hj) base]
      exact hjp
    exact ⟨i,he.symm ▸ mono hpv (by dsimp [i]; omega)⟩

/-- Adding a center outside the radius-two balls preserves disjointness. -/
theorem add_star {V : Type} [DecidableEq V] (A : V → V → Prop)
    [DecidableRel A] (sym : ∀ v w, A v w → A w v)
    (U : List V) (full : ∀ v, v ∈ U) (unique : U.Nodup)
    (P : List V) (hnd : (P.flatMap (closed A U)).Nodup)
    (v : V) (miss : ∀ p ∈ P, ¬ Within A 2 p v) :
    ((v::P).flatMap (closed A U)).Nodup := by
  rw [List.flatMap_cons,List.nodup_append]
  refine ⟨List.Pairwise.filter _ unique,hnd,?_⟩
  intro a ha b hb eq
  subst b
  obtain ⟨p,hp,hpa⟩ := List.mem_flatMap.mp hb
  exact miss p hp (concat ((mem_closed full).mp hpa) (one_rev sym ((mem_closed full).mp ha)))

/-- If two centers share a midpoint at distance at most two, merge their balls
    of radius R into a single ball of radius R+2. -/
theorem merge_cover {V : Type} (A : V → V → Prop) (base a b z : V)
    (Q : List V) (R k : Nat) (hq : Q.length+R+1 ≤ k) (hr : R+3 ≤ k)
    (za : Within A 2 z a) (zb : Within A 2 z b)
    (cover : ∀ v, ∃ p ∈ Q++[a,b], Within A R p v) : Burns A k := by
  apply assign_special A base z Q R (R+2) k hq (by omega)
  intro v
  obtain ⟨p,hp,hpv⟩ := cover v
  rcases List.mem_append.mp hp with h | h
  · exact Or.inr ⟨p,h,hpv⟩
  · simp only [List.mem_cons,List.mem_nil_iff,or_false] at h
    rcases h with e|e
    · subst p; exact Or.inl (by simpa [Nat.add_comm] using concat za hpv)
    · subst p; exact Or.inl (by simpa [Nat.add_comm] using concat zb hpv)

/-- A graph with two vertices at distance exactly three admits s-round burning
    whenever s>=5 and n<=s times the minimum closed-neighborhood size. -/
theorem distance_three_improves {V : Type} [DecidableEq V] (A : V → V → Prop)
    [DecidableRel A] (sym : ∀ v w, A v w → A w v)
    (U : List V) (full : ∀ v, v ∈ U) (unique : U.Nodup) (base : V)
    (q s : Nat) (s5 : 5 ≤ s) (deg : ∀ v, q ≤ (closed A U v).length)
    (n_le : U.length ≤ q*s) (a b : V)
    (far : ¬ Within A 2 a b) (near : Within A 3 a b) : Burns A s := by
  classical
  obtain ⟨z,haz,hzb⟩ := near
  have hza : Within A 2 z a := mono (one_rev sym (one_iff.mpr haz)) (by omega)
  apply Classical.byContradiction
  intro fail
  have extend : ∀ m ≤ s-2, ∃ Q : List V, Q.length=m ∧
      ((Q++[b,a]).flatMap (closed A U)).Nodup := by
    intro m
    induction m with
    | zero =>
      intro _
      refine ⟨[],rfl,?_⟩
      change ([b,a].flatMap (closed A U)).Nodup
      have nd : ([a].flatMap (closed A U)).Nodup := by
        simp only [List.flatMap_cons,List.flatMap_nil,List.append_nil]
        exact List.Pairwise.filter _ unique
      apply add_star A sym U full unique [a] nd b
      intro p hp
      have e : p=a := by simpa using hp
      subst p
      exact far
    | succ m ih =>
      intro hm
      obtain ⟨Q,hQ,hnd⟩ := ih (by omega)
      have miss : ∃ v, ∀ p ∈ Q++[b,a], ¬ Within A 2 p v := by
        apply Classical.byContradiction
        intro hn
        apply fail
        apply merge_cover A base b a z Q 2 s (by omega) s5 hzb hza
        intro v
        apply Classical.byContradiction
        intro hv
        apply hn
        exact ⟨v,fun p hp h => hv ⟨p,hp,h⟩⟩
      obtain ⟨v,hv⟩ := miss
      refine ⟨v::Q,by simp [hQ],?_⟩
      exact add_star A sym U full unique (Q++[b,a]) hnd v hv
  obtain ⟨Q,hQ,hnd⟩ := extend (s-2) (by omega)
  let P := Q++[b,a]
  have hp : P.length=s := by simp [P,hQ]; omega
  have hn := sum_lower (closed A U) q deg P
  rw [hp] at hn
  have covers : ∀ v, v ∈ P.flatMap (closed A U) := by
    intro v
    apply Classical.byContradiction
    intro h
    have hsub : v::P.flatMap (closed A U) ⊆ U := fun _ _ => full _
    have hnodup := List.nodup_cons.mpr ⟨h,hnd⟩
    have hlen := hnodup.length_le_of_subset hsub
    simp only [List.length_cons] at hlen
    omega
  apply fail
  apply merge_cover A base b a z Q 1 s (by omega) (by omega) hzb hza
  intro v
  obtain ⟨p,hp,hv⟩ := List.mem_flatMap.mp (covers v)
  exact ⟨p,hp,(mem_closed full).mp hv⟩

/-- If every length-three padded walk can be shortened to length two, all
    finite walks can be so shortened. -/
theorem all_within_two {V : Type} {A : V → V → Prop}
    (short : ∀ a b, Within A 3 a b → Within A 2 a b)
    (r : Nat) (a b : V) (h : Within A r a b) : Within A 2 a b := by
  induction r generalizing a with
  | zero => exact mono h (by omega)
  | succ r ih =>
    obtain ⟨z,haz,hzb⟩ := h
    exact short a b ⟨z,haz,ih z hzb⟩

/-- Component labels are constant along any walk. -/
theorem label_walk {V : Type} {A : V → V → Prop} {c : Nat} (lab : V → Fin c)
    (edges : ∀ a b, A a b → lab a=lab b) (r : Nat) (a b : V)
    (h : Within A r a b) : lab a=lab b := by
  induction r generalizing a with
  | zero => change a=b at h; rw [h]
  | succ r ih =>
    obtain ⟨z,haz,hzb⟩ := h
    have e : lab a=lab z := by
      rcases haz with he|ha
      · rw [he]
      · exact edges a z ha
    exact e.trans (ih z hzb)

theorem label_pack {V : Type} [DecidableEq V] (A : V → V → Prop)
    [DecidableRel A] (U : List V) (full : ∀ v, v ∈ U) (unique : U.Nodup)
    {c : Nat} (lab : V → Fin c) (rep : Fin c → V) (represent : ∀ i, lab (rep i)=i)
    (edges : ∀ a b, A a b → lab a=lab b) (L : List (Fin c)) (nd : L.Nodup) :
    (L.flatMap (fun i => closed A U (rep i))).Nodup := by
  induction L with
  | nil => simp
  | cons i L ih =>
    obtain ⟨hn,hnd⟩ := List.nodup_cons.mp nd
    rw [List.flatMap_cons,List.nodup_append]
    refine ⟨List.Pairwise.filter _ unique,ih hnd,?_⟩
    intro x hx y hy hxy
    subst y
    obtain ⟨j,hj,hjx⟩ := List.mem_flatMap.mp hy
    have e1 := label_walk lab edges 1 (rep i) x ((mem_closed full).mp hx)
    have e2 := label_walk lab edges 1 (rep j) x ((mem_closed full).mp hjx)
    rw [represent] at e1 e2
    exact hn ((e1.trans e2.symm).symm ▸ hj)

theorem component_count {V : Type} [DecidableEq V] (A : V → V → Prop)
    [DecidableRel A] (U : List V) (full : ∀ v, v ∈ U) (unique : U.Nodup)
    {c : Nat} (lab : V → Fin c) (rep : Fin c → V) (represent : ∀ i, lab (rep i)=i)
    (edges : ∀ a b, A a b → lab a=lab b) (q : Nat)
    (deg : ∀ v, q ≤ (closed A U v).length) : q*c ≤ U.length := by
  let P := (List.finRange c).map rep
  have hP : P.length=c := by simp [P]
  have nd : (P.flatMap (closed A U)).Nodup := by
    change (((List.finRange c).map rep).flatMap (closed A U)).Nodup
    rw [List.flatMap_map]
    exact label_pack A U full unique lab rep represent edges _ (List.nodup_finRange c)
  have hs : P.flatMap (closed A U) ⊆ U := fun _ _ => full _
  have hl := nd.length_le_of_subset hs
  have h := sum_lower (closed A U) q deg P
  rw [hP] at h
  exact Nat.le_trans h hl

/-- A list shorter than the number of labels cannot contain every label. -/
theorem missing_label {c : Nat} (L : List (Fin c)) (short : L.length<c) :
    ∃ i : Fin c, i ∉ L := by
  classical
  apply Classical.byContradiction
  intro h
  have sub : List.finRange c ⊆ L := by
    intro i _
    apply Classical.byContradiction
    intro hm
    exact h ⟨i,hm⟩
  have le := (List.nodup_finRange c).length_le_of_subset sub
  simp at le
  omega

/-- All but at most one vertex of a component are in one closed neighborhood. -/
def NearOne {V : Type} (A : V → V → Prop) {c : Nat} (lab : V → Fin c) : Prop :=
  ∃ u w, lab u=lab w ∧ ∀ v, lab v=lab u → Within A 1 u v ∨ v=w

/-- With one near-dominated component, all others of diameter at most two,
    use two last radii in that component and one larger radius per other. -/
theorem near_one_cover {V : Type} (A : V → V → Prop) (base : V)
    {c : Nat} (lab : V → Fin c) (rep : Fin c → V) (represent : ∀ i, lab (rep i)=i)
    (diam : ∀ a b, lab a=lab b → Within A 2 a b)
    (near : NearOne A lab) : Burns A (c+1) := by
  obtain ⟨u,w,_,hn⟩ := near
  have hc : 0<c := by have := (lab u).isLt; omega
  let Q := ((List.finRange c).erase (lab u)).map rep
  have hQ : Q.length=c-1 := by
    simp only [Q,List.length_map,List.length_erase_of_mem (List.mem_finRange (lab u)),List.length_finRange]
  let f : Fin (c+1) → V := fun i => if i.val=0 then w else if i.val=1 then u else Q.getD (i.val-2) base
  refine ⟨f,?_⟩
  intro v
  by_cases h : lab v=lab u
  · rcases hn v h with hv | hv
    · let i : Fin (c+1) := ⟨1,by omega⟩
      refine ⟨i,?_⟩
      have hf : f i=u := by simp [f,i]
      rw [hf]
      exact hv
    · let i : Fin (c+1) := ⟨0,by omega⟩
      refine ⟨i,?_⟩
      have hf : f i=w := by simp [f,i]
      rw [hf]
      exact hv.symm
  · have hp : rep (lab v) ∈ Q := List.mem_map.mpr ⟨lab v,(List.mem_erase_of_ne h).mpr (List.mem_finRange _),rfl⟩
    obtain ⟨j,hj,hp⟩ := List.mem_iff_getElem.mp hp
    let i : Fin (c+1) := ⟨j+2,by omega⟩
    have hf : f i=rep (lab v) := by
      change (if j+2=0 then w else if j+2=1 then u else Q.getD (j+2-2) base)=rep (lab v)
      rw [ite_eq_right (by omega : j+2≠0),ite_eq_right (by omega : j+2≠1),Nat.add_sub_cancel]
      rw [← List.getElem_eq_getD (h:=hj) base]
      exact hp
    refine ⟨i,?_⟩
    rw [hf]
    exact mono (diam _ _ (represent _)) (by dsimp [i]; omega)

/-- If there are as many components as rounds and every component has at least
    two vertices, burning is impossible in that many rounds. -/
theorem component_lower {V : Type} [DecidableEq V] (A : V → V → Prop)
    [DecidableRel A] (U : List V) (full : ∀ v, v ∈ U) (unique : U.Nodup)
    {c : Nat} (lab : V → Fin c) (rep : Fin c → V) (represent : ∀ i, lab (rep i)=i)
    (edges : ∀ a b, A a b → lab a=lab b)
    (base : V) (deg : ∀ v, 2 ≤ (closed A U v).length) : ¬ Burns A c := by
  intro ⟨f,cover⟩
  let L : List (Fin c) := List.ofFn (fun (i : Fin (c-1)) => lab (f ⟨i.val+1,by omega⟩))
  have hc : 0<c := by have := (lab base).isLt; omega
  have hL : L.length<c := by simp [L]; omega
  obtain ⟨j,hj⟩ := missing_label L hL
  let zero : Fin c := ⟨0,hc⟩
  have only : ∀ v, lab v=j → v=f zero := by
    intro v hv
    obtain ⟨i,hi⟩ := cover v
    have hl := (label_walk lab edges i.val (f i) v hi).trans hv
    have hz : i.val=0 := by
      apply Classical.byContradiction
      intro hpos
      let a : Fin (c-1) := ⟨i.val-1,by omega⟩
      apply hj
      apply List.mem_ofFn.mpr
      refine ⟨a,?_⟩
      have he : (⟨a.val+1,by omega⟩ : Fin c)=i := Fin.ext (by dsimp [a]; omega)
      simpa [he] using hl
    have he : i=zero := Fin.ext hz
    subst i
    exact hi.symm
  have hsub : closed A U (rep j) ⊆ [f zero] := by
    intro v hv
    have h := label_walk lab edges 1 (rep j) v ((mem_closed full).mp hv)
    rw [represent] at h
    simp [only v h.symm]
  have nd : (closed A U (rep j)).Nodup := List.Pairwise.filter _ unique
  have hlen := nd.length_le_of_subset hsub
  have hd := deg (rep j)
  simp at hlen
  omega

/-- In a cover with c+1 radii, some component has no ball of radius >=2.
    The remaining zero and one balls force a near-dominated component. -/
theorem near_one_necessary {V : Type} (A : V → V → Prop) {c : Nat}
    (lab : V → Fin c) (rep : Fin c → V) (represent : ∀ i, lab (rep i)=i)
    (edges : ∀ a b, A a b → lab a=lab b) (base : V)
    (burn : Burns A (c+1)) : NearOne A lab := by
  obtain ⟨f,cover⟩ := burn
  have hc : 0<c := by have := (lab base).isLt; omega
  let L : List (Fin c) := List.ofFn (fun (i : Fin (c-1)) => lab (f ⟨i.val+2,by omega⟩))
  have hL : L.length<c := by simp [L]; omega
  obtain ⟨j,hj⟩ := missing_label L hL
  let zero : Fin (c+1) := ⟨0,by omega⟩
  let one : Fin (c+1) := ⟨1,by omega⟩
  let u := if lab (f one)=j then f one else rep j
  let w := if lab (f zero)=j then f zero else u
  have hu : lab u=j := by
    dsimp [u]; split <;> simp_all
  have hw : lab w=j := by
    dsimp [w]; split <;> simp_all
  refine ⟨u,w,hu.trans hw.symm,?_⟩
  intro v hv
  have hvj : lab v=j := hv.trans hu
  obtain ⟨i,hi⟩ := cover v
  have hl := (label_walk lab edges i.val (f i) v hi).trans hvj
  have hsmall : i.val≤1 := by
    apply Classical.byContradiction
    intro hlarge
    let a : Fin (c-1) := ⟨i.val-2,by omega⟩
    apply hj
    apply List.mem_ofFn.mpr
    refine ⟨a,?_⟩
    have he : (⟨a.val+2,by omega⟩ : Fin (c+1))=i := Fin.ext (by dsimp [a]; omega)
    simpa [he] using hl
  by_cases h0 : i.val=0
  · have he : i=zero := Fin.ext h0
    subst i
    have hv0 : v=f zero := hi.symm
    exact Or.inr (by simp [w,hl,hv0])
  · have he : i=one := Fin.ext (by dsimp [one]; omega)
    subst i
    exact Or.inl (by simpa [u,hl] using hi)

/-- Exact extremal classification at minimum closed degree q>=2 and s>=5.
    The finite labels enumerate the actual connected components: no edge
    crosses labels, each label is inhabited, and equal labels are joined
    by a finite walk. -/
theorem extremal_classification {V : Type} [DecidableEq V] (A : V → V → Prop)
    [DecidableRel A] (sym : ∀ v w, A v w → A w v)
    (U : List V) (full : ∀ v, v ∈ U) (unique : U.Nodup) (base : V)
    (q s : Nat) (q2 : 2≤q) (s5 : 5≤s) (deg : ∀ v, q≤(closed A U v).length)
    (n_le : U.length≤q*s)
    {c : Nat} (lab : V → Fin c) (rep : Fin c → V) (represent : ∀ i, lab (rep i)=i)
    (edges : ∀ a b, A a b → lab a=lab b)
    (connected : ∀ a b, lab a=lab b → ∃ r, Within A r a b) :
    ¬ Burns A s ↔ c=s ∨ (c+1=s ∧ ¬ NearOne A lab) := by
  have bound : c≤s := Nat.le_of_mul_le_mul_left
    (Nat.le_trans (component_count A U full unique lab rep represent edges q deg) n_le) (by omega)
  constructor
  · intro fail
    have short : ∀ a b, Within A 3 a b → Within A 2 a b := by
      intro a b near
      apply Classical.byContradiction
      intro far
      exact fail (distance_three_improves A sym U full unique base q s s5 deg n_le a b far near)
    have diam : ∀ a b, lab a=lab b → Within A 2 a b := by
      intro a b h
      obtain ⟨r,hr⟩ := connected a b h
      exact all_within_two short r a b hr
    by_cases h : c=s
    · exact Or.inl h
    · have hnext : c+1=s := by
        apply Classical.byContradiction
        intro hbad
        apply fail
        let P := (List.finRange c).map rep
        have hp : P.length=c := by simp [P]
        apply assign A base P 2 s (by omega)
        intro v
        refine ⟨rep (lab v),List.mem_map.mpr ⟨lab v,List.mem_finRange _,rfl⟩,diam _ _ (represent _)⟩
      refine Or.inr ⟨hnext,?_⟩
      intro near
      have hb := near_one_cover A base lab rep represent diam near
      rw [hnext] at hb
      exact fail hb
  · intro h burn
    rcases h with hc|⟨hc,hn⟩
    · have hb : Burns A c := hc.symm ▸ burn
      exact component_lower A U full unique lab rep represent edges base (fun v => Nat.le_trans q2 (deg v)) hb
    · have hb : Burns A (c+1) := hc.symm ▸ burn
      exact hn (near_one_necessary A lab rep represent edges base hb)

#print axioms distance_three_improves
#print axioms component_count
#print axioms near_one_cover
#print axioms component_lower
#print axioms near_one_necessary
#print axioms extremal_classification
end SlaterExtremal36
