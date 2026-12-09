import Counting8
namespace RotationSaturating8

def base (r : R) : Pt := (r.1,rep r.2)
theorem liftOrb_eq (r : R) : liftOrb r = [base r,rotate (base r),rotate (rotate (base r))] := rfl

def axisRep : List R → List (Pt × Pt)
  | [] => []
  | r::rs => [(base r,rotate (base r))] ++ rs.flatMap (fun s => (liftOrb s).map (base r, ·)) ++ axisRep rs

theorem axisRep_map (rs : List R) : (axisRep rs).map dropPair = axisPairs (rs.map Prod.snd) := by
  induction rs with
  | nil => rfl
  | cons r rs ih =>
    simp [axisRep,axisPairs,base,rotate,dropPair,liftOrb,List.map_append,List.map_flatMap,List.flatMap_map,List.map_map,Function.comp_def,ih]

theorem rotate_lift_mem (r : R) (p : Pt) (hp : p ∈ liftOrb r) : rotate p ∈ liftOrb r := by
  simp only [liftOrb_eq,List.mem_cons,List.mem_nil_iff,or_false] at hp ⊢
  rcases hp with rfl | rfl | rfl
  · exact Or.inr (Or.inl rfl)
  · exact Or.inr (Or.inr rfl)
  · exact Or.inl (rotate_cube _)

theorem rotate_nonfixed_mem (rs : List R) (p : Pt) (hp : p ∈ nonfixed rs) : rotate p ∈ nonfixed rs := by
  obtain ⟨r,hr,hp⟩ := List.mem_flatMap.mp hp
  exact List.mem_flatMap.mpr ⟨r,hr,rotate_lift_mem r p hp⟩

theorem base_mem (r : R) : base r ∈ liftOrb r := by simp [liftOrb_eq]
theorem rotate_base_mem (r : R) : rotate (base r) ∈ liftOrb r := by simp [liftOrb_eq]

theorem axisRep_members (rs : List R) (pq : Pt × Pt) (h : pq ∈ axisRep rs) : pq.1 ∈ nonfixed rs ∧ pq.2 ∈ nonfixed rs := by
  induction rs with
  | nil => simp [axisRep] at h
  | cons r rs ih =>
    simp only [axisRep,List.mem_append,List.mem_cons,List.mem_nil_iff,or_false,List.mem_flatMap,List.mem_map] at h
    simp only [nonfixed,List.flatMap_cons,List.mem_append]
    rcases h with (h | ⟨s,hs,q,hq,h⟩) | h
    · subst pq; exact ⟨Or.inl (base_mem r),Or.inl (rotate_base_mem r)⟩
    · subst pq; exact ⟨Or.inl (base_mem r),Or.inr (List.mem_flatMap.mpr ⟨s,hs,hq⟩)⟩
    · have h := ih h; exact ⟨Or.inr h.1,Or.inr h.2⟩

theorem axis_line_rotate (p q x : Pt) (t : F) (hx : x.2 = zero) (h : lineP p q t = x) : lineP (rotate p) (rotate q) t = x := by
  rw [← line_rotate,h,rotate_fixed x hx]

theorem axis_line_reverse (p q x : Pt) (t : F) (h : lineP p q t = x) : lineP q p (1-t) = x := (line_reverse p q t).symm.trans h

theorem normalize_first (r : R) (rs : List R) (p q x : Pt) (t : F) (hp : p ∈ liftOrb r) (hq : q ∈ nonfixed rs)
    (hx : x.2 = zero) (h : lineP p q t = x) : ∃ q' ∈ nonfixed rs, lineP (base r) q' t = x := by
  simp only [liftOrb_eq,List.mem_cons,List.mem_nil_iff,or_false] at hp
  rcases hp with rfl | rfl | rfl
  · exact ⟨q,hq,h⟩
  · have h1 := axis_line_rotate _ _ _ _ hx h
    have h2 := axis_line_rotate _ _ _ _ hx h1
    rw [rotate_cube] at h2
    exact ⟨rotate (rotate q),rotate_nonfixed_mem rs _ (rotate_nonfixed_mem rs _ hq),h2⟩
  · have h1 := axis_line_rotate _ _ _ _ hx h
    rw [rotate_cube] at h1
    exact ⟨rotate q,rotate_nonfixed_mem rs _ hq,h1⟩

theorem internal_axis_rep (r : R) (p q x : Pt) (t : F) (hp : p ∈ liftOrb r) (hq : q ∈ liftOrb r)
    (hne : p ≠ q) (hx : x.2 = zero) (h : lineP p q t = x) : ∃ u, lineP (base r) (rotate (base r)) u = x := by
  simp only [liftOrb_eq,List.mem_cons,List.mem_nil_iff,or_false] at hp hq
  rcases hp with rfl | rfl | rfl <;> rcases hq with rfl | rfl | rfl
  · exact False.elim (hne rfl)
  · exact ⟨t,h⟩
  · have h1 := axis_line_reverse _ _ _ _ h
    have h2 := axis_line_rotate _ _ _ _ hx h1
    rw [rotate_cube] at h2
    exact ⟨1-t,h2⟩
  · exact ⟨1-t,axis_line_reverse _ _ _ _ h⟩
  · exact False.elim (hne rfl)
  · have h1 := axis_line_rotate _ _ _ _ hx h
    have h2 := axis_line_rotate _ _ _ _ hx h1
    simp only [rotate_cube] at h2
    exact ⟨t,h2⟩
  · have h1 := axis_line_rotate _ _ _ _ hx h
    rw [rotate_cube] at h1
    exact ⟨t,h1⟩
  · have h1 := axis_line_reverse _ _ _ _ h
    have h2 := axis_line_rotate _ _ _ _ hx h1
    have h3 := axis_line_rotate _ _ _ _ hx h2
    simp only [rotate_cube] at h3
    exact ⟨1-t,h3⟩
  · exact False.elim (hne rfl)

theorem axisRep_covers (rs : List R) (p q x : Pt) (t : F) (hp : p ∈ nonfixed rs) (hq : q ∈ nonfixed rs)
    (hne : p ≠ q) (hx : x.2 = zero) (h : lineP p q t = x) : ∃ pq ∈ axisRep rs, ∃ u, lineP pq.1 pq.2 u = x := by
  induction rs generalizing p q t with
  | nil => simp [nonfixed] at hp
  | cons r rs ih =>
    simp only [nonfixed,List.flatMap_cons,List.mem_append] at hp hq
    rcases hp with hp | hp <;> rcases hq with hq | hq
    · obtain ⟨u,hu⟩ := internal_axis_rep r p q x t hp hq hne hx h
      exact ⟨(base r,rotate (base r)),by simp [axisRep],u,hu⟩
    · obtain ⟨q',hq',h'⟩ := normalize_first r rs p q x t hp hq hx h
      obtain ⟨s,hs,hq'⟩ := List.mem_flatMap.mp hq'
      refine ⟨(base r,q'),?_,t,h'⟩
      simp only [axisRep,List.mem_append,List.mem_cons,List.mem_nil_iff,or_false,List.mem_flatMap,List.mem_map]
      exact Or.inl (Or.inr ⟨s,hs,q',hq',rfl⟩)
    · obtain ⟨p',hp',h'⟩ := normalize_first r rs q p x (1-t) hq hp hx (axis_line_reverse _ _ _ _ h)
      obtain ⟨s,hs,hp'⟩ := List.mem_flatMap.mp hp'
      refine ⟨(base r,p'),?_,1-t,h'⟩
      simp only [axisRep,List.mem_append,List.mem_cons,List.mem_nil_iff,or_false,List.mem_flatMap,List.mem_map]
      exact Or.inl (Or.inr ⟨s,hs,p',hp',rfl⟩)
    · obtain ⟨pq,hpq,u,hu⟩ := ih p q t hp hq hne h
      exact ⟨pq,List.mem_append.mpr (Or.inr hpq),u,hu⟩

theorem axis_mem_pts (pq : Pt × Pt) (x : Pt) (t : F) (h : lineP pq.1 pq.2 t = x) (hx : x.2 = zero) : x ∈ axisPts pq := by
  refine List.mem_map.mpr ⟨t,List.mem_filter.mpr ⟨allF_mem t,?_⟩,h⟩
  change ((lineP pq.1 pq.2 t).2 == zero) = true
  rw [h,hx]; rfl

theorem atMostOne {α : Type} (l : List α) (h : l.length ≤ 1) (p q : α) (hp : p ∈ l) (hq : q ∈ l) : p = q := by
  cases l with
  | nil => simp at hp
  | cons a l =>
    have he : l.length = 0 := by simp only [List.length_cons] at h; omega
    have hl := List.eq_nil_of_length_eq_zero he
    subst l
    simp at hp hq
    exact hp.trans hq.symm

theorem axis_necessary (fs : List F) (rs : List R) (hf : fs.length ≤ 1) (hs : Saturates (selected fs rs)) : 6 ≤ axisCap (rs.map Prod.snd) := by
  have sub : axisTargets ⊆ fs.map (·,zero) ++ (axisRep rs).flatMap axisPts := by
    intro x hx
    obtain ⟨a,_,he⟩ := List.mem_map.mp hx
    have hx0 : x.2 = zero := by rw [← he]
    obtain ⟨p,hp,q,hq,hne,t,ht⟩ := hs x
    rw [selected,List.mem_append] at hp hq
    rcases hp with hp | hp <;> rcases hq with hq | hq
    · exact False.elim (hne (atMostOne _ (by simpa using hf) _ _ hp hq))
    · have hp0 : p.2 = zero := by obtain ⟨a,_,h⟩ := List.mem_map.mp hp; rw [← h]
      have hq0 := nonfixed_ne_zero rs q hq
      have h0 := fixed_hit p q t hp0 hq0 (by rw [ht,hx0])
      exact List.mem_append.mpr (Or.inl (by rw [← ht,h0]; exact hp))
    · have hq0 : q.2 = zero := by obtain ⟨a,_,h⟩ := List.mem_map.mp hq; rw [← h]
      have hp0 := nonfixed_ne_zero rs p hp
      have h' := axis_line_reverse p q x t ht
      have h0 := fixed_hit q p (1-t) hq0 hp0 (by rw [h',hx0])
      exact List.mem_append.mpr (Or.inl (by rw [← h',h0]; exact hq))
    · obtain ⟨pq,hpq,u,hu⟩ := axisRep_covers rs p q x t hp hq hne hx0 ht
      exact List.mem_append.mpr (Or.inr (List.mem_flatMap.mpr ⟨pq,hpq,axis_mem_pts pq x u hu hx0⟩))
  have hnodup : axisTargets.Nodup := by decide +kernel
  have hlen := hnodup.length_le_of_subset sub
  have haxis : axisTargets.length = 7 := by decide +kernel
  rw [haxis,List.length_append,List.length_map] at hlen
  have hcap : ((axisRep rs).flatMap axisPts).length ≤ (axisRep rs).countP (fun pq => axisHit pq.1.2 pq.2.2) := by
    apply flatMap_cap
    intro pq hpq
    have hmem := axisRep_members rs pq hpq
    have h := axis_count_le pq.1.2 pq.2.2 (nonfixed_ne_zero rs _ hmem.1) (nonfixed_ne_zero rs _ hmem.2)
    simpa [axisPts,axisCount,axisBound,List.countP_eq_length_filter] using h
  have hc : (axisRep rs).countP (fun pq => axisHit pq.1.2 pq.2.2) = axisCap (rs.map Prod.snd) := by
    rw [axisCap,countPairs,← axisRep_map,List.countP_map]
    rfl
  omega

end RotationSaturating8
