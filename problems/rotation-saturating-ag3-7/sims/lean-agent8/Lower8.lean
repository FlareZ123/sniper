import Axis8
namespace RotationSaturating8

def Invariant (s : List Pt) : Prop := ∀ p ∈ s, rotate p ∈ s
def allReps : List R := allF.flatMap (fun a => allOrbs.map (a, ·))
def chooseFixed (s : List Pt) := allF.filter (fun a => s.contains (a,zero))
def chooseReps (s : List Pt) := allReps.filter (fun r => s.contains (base r))

theorem allReps_mem (r : R) : r ∈ allReps := List.mem_flatMap.mpr ⟨r.1,allF_mem _,List.mem_map.mpr ⟨r.2,List.mem_finRange _,Prod.eta _⟩⟩

set_option maxHeartbeats 0 in
theorem projCoverCheck : allV.all (fun v => v == zero || allOrbs.any (fun i => (orb i).contains v)) = true := by decide +kernel

theorem projCover (v : V) (hv : v ≠ zero) : ∃ i : O, v ∈ orb i := by
  have h := List.all_eq_true.mp projCoverCheck v (allV_mem v)
  have h' : allOrbs.any (fun i => (orb i).contains v) = true := by simpa [hv] using h
  obtain ⟨i,_,hi⟩ := List.any_eq_true.mp h'
  exact ⟨i,List.contains_iff_mem.mp hi⟩

theorem orbit_mem_of_base (s : List Pt) (hs : Invariant s) (r : R) (hb : base r ∈ s) (p : Pt) (hp : p ∈ liftOrb r) : p ∈ s := by
  simp only [liftOrb_eq,List.mem_cons,List.mem_nil_iff,or_false] at hp
  rcases hp with rfl | rfl | rfl
  · exact hb
  · exact hs _ hb
  · exact hs _ (hs _ hb)

theorem base_mem_of_orbit (s : List Pt) (hs : Invariant s) (r : R) (p : Pt) (hp : p ∈ liftOrb r) (h : p ∈ s) : base r ∈ s := by
  simp only [liftOrb_eq,List.mem_cons,List.mem_nil_iff,or_false] at hp
  rcases hp with rfl | rfl | rfl
  · exact h
  · have h' := hs _ (hs _ h); rwa [rotate_cube] at h'
  · have h' := hs _ h; rwa [rotate_cube] at h'

theorem selected_mem_iff (s : List Pt) (hs : Invariant s) (p : Pt) : p ∈ selected (chooseFixed s) (chooseReps s) ↔ p ∈ s := by
  constructor
  · intro hp
    rw [selected,List.mem_append] at hp
    rcases hp with hp | hp
    · obtain ⟨a,ha,h⟩ := List.mem_map.mp hp
      subst p
      exact List.contains_iff_mem.mp (List.mem_filter.mp ha).2
    · obtain ⟨r,hr,hp⟩ := List.mem_flatMap.mp hp
      exact orbit_mem_of_base s hs r (List.contains_iff_mem.mp (List.mem_filter.mp hr).2) p hp
  · intro hp
    rw [selected,List.mem_append]
    by_cases h : p.2 = zero
    · exact Or.inl (List.mem_map.mpr ⟨p.1,List.mem_filter.mpr ⟨allF_mem _,List.contains_iff_mem.mpr (by simpa [← h] using hp)⟩,Prod.ext rfl h.symm⟩)
    · obtain ⟨i,hi⟩ := projCover p.2 h
      let r : R := (p.1,i)
      have hp' : p ∈ liftOrb r := List.mem_map.mpr ⟨p.2,hi,Prod.eta _⟩
      have hr : r ∈ chooseReps s := List.mem_filter.mpr ⟨allReps_mem r,List.contains_iff_mem.mpr (base_mem_of_orbit s hs r p hp' hp)⟩
      exact Or.inr (List.mem_flatMap.mpr ⟨r,hr,hp'⟩)

theorem flatMap_filter_sublist {α β : Type} (l : List α) (p : α → Bool) (f : α → List β) : ((l.filter p).flatMap f).Sublist (l.flatMap f) := by
  induction l with
  | nil => simp
  | cons a l ih =>
    cases h : p a
    · simp [h,List.flatMap_cons]
      exact ih.trans (List.sublist_append_right _ _)
    · simp [h,List.flatMap_cons]
      exact ih

set_option maxHeartbeats 0 in
theorem universe_nodup : (selected allF allReps).Nodup := by decide +kernel

theorem chosen_nodup (s : List Pt) : (selected (chooseFixed s) (chooseReps s)).Nodup := by
  apply List.Sublist.nodup _ universe_nodup
  apply List.Sublist.append
  · exact List.filter_sublist.map _
  · exact flatMap_filter_sublist _ _ _

def sortReps (rs : List R) : List R := rs.mergeSort (fun a b => decide (a.2.val ≤ b.2.val))
theorem sort_perm (rs : List R) : (sortReps rs).Perm rs := List.mergeSort_perm _ _
theorem sort_sorted (rs : List R) : ((sortReps rs).map Prod.snd).Pairwise (fun i j => i.val ≤ j.val) := by
  apply List.pairwise_map.mpr
  have h := List.pairwise_mergeSort (le := fun (a b : R) => decide (a.2.val ≤ b.2.val))
    (fun a b c hab hbc => decide_eq_true (Nat.le_trans (of_decide_eq_true hab) (of_decide_eq_true hbc)))
    (fun a b => by rcases Nat.le_total a.2.val b.2.val with h | h <;> simp [h]) rs
  exact h.imp (fun h => of_decide_eq_true h)

theorem selected_sort_perm (fs : List F) (rs : List R) : (selected fs (sortReps rs)).Perm (selected fs rs) :=
  ((sort_perm rs).flatMap_right liftOrb).append_left _

theorem selected_length (fs : List F) (rs : List R) : (selected fs rs).length = fs.length + 3*rs.length := by
  simp only [selected,List.length_append,List.length_map,nonfixed]
  have h : (rs.flatMap liftOrb).length = 3*rs.length := by
    induction rs with
    | nil => rfl
    | cons r rs ih =>
      simp only [List.flatMap_cons,List.length_append,ih,List.length_cons]
      have hl : (liftOrb r).length = 3 := rfl
      omega
  omega

set_option maxHeartbeats 0 in
theorem block0 : (profiles 0).all blocked = true := by decide +kernel
set_option maxHeartbeats 0 in
theorem block1 : (profiles 1).all blocked = true := by decide +kernel

theorem blockSmall (is : List O) (hs : is.Pairwise (fun i j => i.val ≤ j.val)) (hn : is.length ≤ 4) : blocked is = true := by
  have h := profile_complete is 0 hs (fun _ _ => Nat.zero_le _)
  have hn' : is.length = 0 ∨ is.length = 1 ∨ is.length = 2 ∨ is.length = 3 ∨ is.length = 4 := by omega
  rcases hn' with h0 | h1 | h2 | h3 | h4
  · rw [h0] at h; exact List.all_eq_true.mp block0 is h
  · rw [h1] at h; exact List.all_eq_true.mp block1 is h
  · exact blocked_of_sorted is hs (Or.inl h2)
  · exact blocked_of_sorted is hs (Or.inr (Or.inl h3))
  · exact blocked_of_sorted is hs (Or.inr (Or.inr h4))

theorem selected_lower (fs : List F) (rs : List R) (horder : (rs.map Prod.snd).Pairwise (fun i j => i.val ≤ j.val))
    (hs : Saturates (selected fs rs)) : 14 ≤ (selected fs rs).length := by
  apply Nat.le_of_not_gt
  intro hbad
  have hlen := selected_length fs rs
  have hr : (rs.map Prod.snd).length ≤ 4 := by simp; omega
  have hb := blockSmall (rs.map Prod.snd) horder hr
  simp only [blocked,Bool.or_eq_true,Bool.and_eq_true,beq_iff_eq,decide_eq_true_eq] at hb
  rcases hb with ⟨h4,haxis⟩ | hmiss
  · have h4' : rs.length = 4 := by simpa using h4
    have hf : fs.length ≤ 1 := by omega
    have ha := axis_necessary fs rs hf hs
    omega
  · obtain ⟨d,_,hd⟩ := List.any_eq_true.mp hmiss
    simp only [Bool.and_eq_true] at hd
    have hh := hd
    have hcap := radial_necessary fs rs d hh.1 hs
    have hlt : missCap (rs.map Prod.snd) d < 42 := of_decide_eq_true hh.2
    omega

/-- Lower bound in eigen-coordinates. Arbitrary finite sets, represented by
    duplicate-free lists, not just sets described by a chosen orbit profile. -/
theorem eigen_lower (s : List Pt) (hn : s.Nodup) (hi : Invariant s) (hs : Saturates s) : 14 ≤ s.length := by
  let fs := chooseFixed s
  let rs := sortReps (chooseReps s)
  have hp := selected_sort_perm fs (chooseReps s)
  have hmem (p : Pt) : p ∈ selected fs rs ↔ p ∈ s := hp.mem_iff.trans (selected_mem_iff s hi p)
  have hnodup := hp.nodup_iff.mpr (chosen_nodup s)
  have hlen1 := hn.length_le_of_subset (fun p h => (hmem p).2 h)
  have hlen2 := hnodup.length_le_of_subset (fun p h => (hmem p).1 h)
  change (selected fs rs).length ≤ s.length at hlen2
  have hsat : Saturates (selected fs rs) := by
    intro x
    obtain ⟨p,hp,q,hq,hne,t,ht⟩ := hs x
    exact ⟨p,(hmem p).2 hp,q,(hmem q).2 hq,hne,t,ht⟩
  have hmin := selected_lower fs rs (sort_sorted _) hsat
  omega

end RotationSaturating8
