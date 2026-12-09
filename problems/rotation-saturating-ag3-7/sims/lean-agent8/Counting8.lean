import Geometry8
namespace RotationSaturating8

abbrev R := F × O
def liftOrb (r : R) : List Pt := (orb r.2).map (r.1, ·)
def nonfixed (rs : List R) := rs.flatMap liftOrb
def selected (fs : List F) (rs : List R) : List Pt := fs.map (·,zero) ++ nonfixed rs
def Saturates (s : List Pt) : Prop := ∀ x : Pt, ∃ p ∈ s, ∃ q ∈ s, p ≠ q ∧ ∃ t, lineP p q t = x

def radTargets (d : D) : List Pt := allPt.filter (fun x => onRad d x.2)
def axisTargets : List Pt := allF.map (·,zero)
def radPts (d : D) (pq : Pt × Pt) : List Pt := (allF.filter (fun t => onRad d (lineV pq.1.2 pq.2.2 t))).map (lineP pq.1 pq.2)
def axisPts (pq : Pt × Pt) : List Pt := (allF.filter (fun t => lineV pq.1.2 pq.2.2 t == zero)).map (lineP pq.1 pq.2)
def dropPair (pq : Pt × Pt) : V × V := (pq.1.2,pq.2.2)

theorem pair_present {α : Type} (l : List α) (p q : α) (hp : p ∈ l) (hq : q ∈ l) (hne : p ≠ q) : (p,q) ∈ pairs l ∨ (q,p) ∈ pairs l := by
  induction l with
  | nil => simp at hp
  | cons a l ih =>
    rw [List.mem_cons] at hp hq
    simp only [pairs,List.mem_append,List.mem_map]
    rcases hp with rfl | hp
    · rcases hq with hq | hq
      · exact False.elim (hne hq.symm)
      · exact Or.inl (Or.inl ⟨q,hq,rfl⟩)
    · rcases hq with rfl | hq
      · exact Or.inr (Or.inl ⟨p,hp,rfl⟩)
      · rcases ih hp hq with h | h
        · exact Or.inl (Or.inr h)
        · exact Or.inr (Or.inr h)

theorem pair_map {α β : Type} (f : α → β) (l : List α) : (pairs l).map (fun pq => (f pq.1,f pq.2)) = pairs (l.map f) := by
  induction l with
  | nil => rfl
  | cons a l ih => simp [pairs,List.map_append,List.map_map,Function.comp_def,ih]

theorem pair_members {α : Type} (l : List α) (pq : α × α) (h : pq ∈ pairs l) : pq.1 ∈ l ∧ pq.2 ∈ l := by
  induction l with
  | nil => simp [pairs] at h
  | cons a l ih =>
    simp only [pairs,List.mem_append,List.mem_map] at h
    rcases h with ⟨b,hb,h⟩ | h
    · subst pq; simp [hb]
    · have h := ih h; exact ⟨List.mem_cons_of_mem _ h.1,List.mem_cons_of_mem _ h.2⟩

theorem flatMap_cap {α β : Type} (l : List α) (f : α → List β) (g : α → Bool)
    (h : ∀ a ∈ l, (f a).length ≤ (if g a then 1 else 0)) : (l.flatMap f).length ≤ l.countP g := by
  induction l with
  | nil => simp
  | cons a l ih =>
    have h1 := h a (by simp)
    have h2 := ih (fun b hb => h b (List.mem_cons_of_mem _ hb))
    simp only [List.flatMap_cons,List.length_append,List.countP_cons]
    omega

theorem proj_nonfixed (rs : List R) : (nonfixed rs).map Prod.snd = proj (rs.map Prod.snd) := by
  simp [nonfixed,proj,liftOrb,List.map_flatMap,List.flatMap_map,List.map_map,Function.comp_def]

theorem pair_nonfixed_map (rs : List R) : (pairs (nonfixed rs)).map dropPair = profilePairs (rs.map Prod.snd) := by
  rw [profilePairs,← proj_nonfixed]
  exact pair_map Prod.snd _

set_option maxHeartbeats 0 in
theorem orbitCheck : allOrbs.all (fun i => (orb i).all (fun p => p != zero)) = true := by decide +kernel

theorem nonfixed_ne_zero (rs : List R) (p : Pt) (hp : p ∈ nonfixed rs) : p.2 ≠ zero := by
  rw [nonfixed,List.mem_flatMap] at hp
  obtain ⟨r,_,hp⟩ := hp
  rw [liftOrb,List.mem_map] at hp
  obtain ⟨v,hv,h⟩ := hp
  subst p
  exact bne_iff_ne.mp (List.all_eq_true.mp (List.all_eq_true.mp orbitCheck r.2 (List.mem_finRange r.2)) v hv)

theorem selected_nonfixed (fs : List F) (rs : List R) (p : Pt) (hp : p ∈ selected fs rs) (hn : p.2 ≠ zero) : p ∈ nonfixed rs := by
  rw [selected,List.mem_append] at hp
  rcases hp with hp | hp
  · obtain ⟨a,_,h⟩ := List.mem_map.mp hp; subst p; exact False.elim (hn rfl)
  · exact hp

theorem missing_off (fs : List F) (rs : List R) (d : D) (hm : missing (rs.map Prod.snd) d = true) (p : Pt) (hp : p ∈ selected fs rs) : offRad d p.2 = true := by
  rw [selected,List.mem_append] at hp
  rcases hp with hp | hp
  · obtain ⟨a,_,h⟩ := List.mem_map.mp hp; subst p; simp [offRad]
  · have hv : p.2 ∈ proj (rs.map Prod.snd) := by rw [← proj_nonfixed]; exact List.mem_map.mpr ⟨p,hp,rfl⟩
    rw [proj,List.mem_flatMap] at hv
    obtain ⟨i,hi,hv⟩ := hv
    have heq : (rs.map Prod.snd).any (fun i => occupied i d) = false := by
      simpa [missing] using hm
    have h := List.any_eq_false.mp heq i hi
    have h2 : (orb i).any (fun v => det0 v (dir d)) = false := by simpa [occupied] using h
    have h3 := List.any_eq_false.mp h2 p.2 hv
    simp [offRad,h3]

set_option maxHeartbeats 0 in
theorem allPt_nodup : allPt.Nodup := by decide +kernel
set_option maxHeartbeats 0 in
theorem radLengthCheck : allDirs.all (fun d => (radTargets d).length == 42) = true := by decide +kernel

theorem rad_length (d : D) : (radTargets d).length = 42 := beq_iff_eq.mp (List.all_eq_true.mp radLengthCheck d (List.mem_finRange d))

theorem rad_mem_pts (d : D) (p q x : Pt) (t : F) (h : lineP p q t = x) (hx : onRad d x.2 = true) : x ∈ radPts d (p,q) := by
  refine List.mem_map.mpr ⟨t,List.mem_filter.mpr ⟨allF_mem t,?_⟩,h⟩
  change onRad d (lineP p q t).2 = true
  rw [h]; exact hx

theorem rad_endpoints (d : D) (p q x : Pt) (t : F) (hp : offRad d p.2 = true) (hq : offRad d q.2 = true)
    (h : lineP p q t = x) (hx : onRad d x.2 = true) : p.2 ≠ zero ∧ q.2 ≠ zero := by
  have hpos : 0 < radCount d p.2 q.2 := by
    apply List.countP_pos_iff.mpr
    refine ⟨t,allF_mem t,?_⟩
    change onRad d (lineP p q t).2 = true
    rw [h]; exact hx
  have hcap := rad_count_le d p.2 q.2 hp hq
  constructor
  · intro hbad
    have hb : radBound d p.2 q.2 = 0 := by simp [radBound,hbad]
    omega
  · intro hbad
    have hb : radBound d p.2 q.2 = 0 := by simp [radBound,hbad]
    omega

theorem radial_necessary (fs : List F) (rs : List R) (d : D) (hm : missing (rs.map Prod.snd) d = true)
    (hs : Saturates (selected fs rs)) : 42 ≤ missCap (rs.map Prod.snd) d := by
  let l := pairs (nonfixed rs)
  have sub : radTargets d ⊆ l.flatMap (radPts d) := by
    intro x hx
    have hrad := (List.mem_filter.mp hx).2
    obtain ⟨p,hp,q,hq,hne,t,ht⟩ := hs x
    have hn := rad_endpoints d p q x t (missing_off fs rs d hm p hp) (missing_off fs rs d hm q hq) ht hrad
    rcases pair_present (nonfixed rs) p q (selected_nonfixed fs rs p hp hn.1) (selected_nonfixed fs rs q hq hn.2) hne with h | h
    · exact List.mem_flatMap.mpr ⟨(p,q),h,rad_mem_pts d p q x t ht hrad⟩
    · exact List.mem_flatMap.mpr ⟨(q,p),h,rad_mem_pts d q p x (1-t) ((line_reverse p q t).symm.trans ht) hrad⟩
  have hlen := (List.filter_sublist.nodup allPt_nodup : (radTargets d).Nodup).length_le_of_subset sub
  change (radTargets d).length ≤ (l.flatMap (radPts d)).length at hlen
  rw [rad_length] at hlen
  have hcap : (l.flatMap (radPts d)).length ≤ l.countP (fun pq => crossHit (dir d) pq.1.2 pq.2.2) := by
    apply flatMap_cap
    intro pq hpq
    have hmem := pair_members _ _ hpq
    have hp := nonfixed_ne_zero rs pq.1 hmem.1
    have hq := nonfixed_ne_zero rs pq.2 hmem.2
    have h := rad_count_le d pq.1.2 pq.2.2
      (missing_off fs rs d hm pq.1 (List.mem_append.mpr (Or.inr hmem.1)))
      (missing_off fs rs d hm pq.2 (List.mem_append.mpr (Or.inr hmem.2)))
    simpa [radPts,radCount,radBound,hp,hq,List.countP_eq_length_filter] using h
  have hc : l.countP (fun pq => crossHit (dir d) pq.1.2 pq.2.2) = missCap (rs.map Prod.snd) d := by
    rw [missCap,countPairs,← pair_nonfixed_map,List.countP_map]
    rfl
  omega

end RotationSaturating8
