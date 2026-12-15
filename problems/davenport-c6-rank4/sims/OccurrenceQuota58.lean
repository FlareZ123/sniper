import Std
/-! Occurrence-preserving completion of an injective list of prescribed
values to a quota. All results are independent of any Davenport lemma. -/
namespace OccurrenceQuota58
theorem extract_mem {α : Type} (a : α) (xs : List α) (ha : a ∈ xs) :
    ∃ ys : List α, xs.Perm (a :: ys) := by
  induction xs with
  | nil => simp at ha
  | cons x xs ih =>
    rcases List.mem_cons.mp ha with h | h
    · subst x; exact ⟨xs,List.Perm.refl _⟩
    · obtain ⟨ys,hp⟩ := ih h
      exact ⟨x::ys,(hp.cons x).trans (List.Perm.swap _ _ _)⟩

theorem extract_nodup {α : Type} (req xs : List α) (hn : req.Nodup)
    (hm : ∀ a ∈ req, a ∈ xs) : ∃ rest : List α, xs.Perm (req ++ rest) := by
  induction req generalizing xs with
  | nil => exact ⟨xs,by simp⟩
  | cons a req ih =>
    obtain ⟨hna,hnr⟩ := List.nodup_cons.mp hn
    obtain ⟨rest,hp⟩ := extract_mem a xs (hm a List.mem_cons_self)
    have hmem : ∀ b ∈ req,b ∈ rest := by
      intro b hb
      have he := hp.mem_iff.mp (hm b (List.mem_cons_of_mem _ hb))
      exact (List.mem_cons.mp he).resolve_left (fun h => hna (h ▸ hb))
    obtain ⟨tail,ht⟩ := ih rest hnr hmem
    exact ⟨tail,hp.trans (ht.cons a)⟩

theorem required_length {α : Type} (req xs : List α) (hn : req.Nodup)
    (hm : ∀ a ∈ req,a ∈ xs) : req.length ≤ xs.length := by
  obtain ⟨rest,hp⟩ := extract_nodup req xs hn hm
  have h := hp.length_eq
  simp only [List.length_append] at h
  omega

theorem quota_partition {α : Type} (req xs : List α) (q : Nat) (hn : req.Nodup)
    (hm : ∀ a ∈ req,a ∈ xs) (hq : req.length ≤ q) (hxs : q ≤ xs.length) :
    ∃ sel rem : List α, xs.Perm (sel ++ rem) ∧ rem.length=q ∧
      sel.length=xs.length-q ∧ (∀ a ∈ req,a ∈ rem) := by
  obtain ⟨rest,hp⟩ := extract_nodup req xs hn hm
  let k := q-req.length
  have hh := hp.length_eq
  simp only [List.length_append] at hh
  have hk : k ≤ rest.length := by dsimp [k]; omega
  refine ⟨rest.drop k, req ++ rest.take k, ?_, ?_, ?_, ?_⟩
  · have he : req ++ rest = (req ++ rest.take k) ++ rest.drop k := by
      rw [List.append_assoc,List.take_append_drop]
    rw [he] at hp
    exact hp.trans List.perm_append_comm
  · simp [List.length_take,Nat.min_eq_left hk,k]; omega
  · simp [List.length_drop,k]; omega
  · intro a ha; exact List.mem_append_left _ ha

theorem map_nodup_of_inj {α β : Type} (f : α → β) (xs : List α)
    (hn : xs.Nodup) (hi : ∀ x y, f x=f y → x=y) : (xs.map f).Nodup := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    obtain ⟨hx,ht⟩ := List.nodup_cons.mp hn
    simp only [List.map_cons,List.nodup_cons]
    refine ⟨?_,ih ht⟩
    intro h
    obtain ⟨y,hy,he⟩ := List.mem_map.mp h
    exact hx (hi y x he ▸ hy)

theorem required_tagged {α β γ : Type} [DecidableEq γ] (ids : List α)
    (f : α → β) (tag : α → γ) (g : γ) (L : List β)
    (hn : ids.Nodup) (hi : ∀ x y,f x=f y → x=y)
    (hm : ∀ i ∈ ids, tag i=g → f i∈L) :
    let req := (ids.filter (fun i => decide (tag i=g))).map f
    req.Nodup ∧ (∀ a ∈ req,a∈L) ∧ req.length = ids.countP (fun i => decide (tag i=g)) := by
  dsimp
  refine ⟨map_nodup_of_inj f _ (hn.sublist List.filter_sublist) hi,?_,?_⟩
  · intro a ha
    obtain ⟨i,hi',rfl⟩ := List.mem_map.mp ha
    obtain ⟨hmem,ht⟩ := List.mem_filter.mp hi'
    exact hm i hmem (of_decide_eq_true ht)
  · rw [List.length_map,List.countP_eq_length_filter]

#print axioms extract_nodup
#print axioms required_length
#print axioms quota_partition
#print axioms required_tagged
end OccurrenceQuota58
