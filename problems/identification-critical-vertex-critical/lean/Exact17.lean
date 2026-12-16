import Upper17

namespace Critical17

def ProperOn {k : Nat} (xs : List V) (f : V → Fin k) : Prop :=
  ∀ x ∈ xs, ∀ y ∈ xs, x ≠ y → f x = f y → adj x y = false

theorem independent_list_cap (xs : List V) (hn : xs.Nodup)
    (hi : ∀ x ∈ xs, ∀ y ∈ xs, x ≠ y → adj x y = false) : xs.length ≤ 2 := by
  cases xs with
  | nil => simp
  | cons x xs =>
    cases xs with
    | nil => simp
    | cons y ys =>
      cases ys with
      | nil => simp
      | cons z zs =>
        obtain ⟨hx,ht⟩ := List.nodup_cons.mp hn
        obtain ⟨hy,_⟩ := List.nodup_cons.mp ht
        have hxy : x ≠ y := by intro h; apply hx; simp [h]
        have hxz : x ≠ z := by intro h; apply hx; simp [h]
        have hyz : y ≠ z := by intro h; apply hy; simp [h]
        have hab := hi x (by simp) y (by simp) hxy
        have hbc := hi y (by simp) z (by simp) hyz
        have hac := hi x (by simp) z (by simp) hxz
        have hc := independent_triple x y z hxy hyz hxz hab hbc
        rw [hac] at hc
        contradiction

theorem proper_color_count {k : Nat} (colors : List (Fin k)) (xs : List V)
    (f : V → Fin k) (hn : xs.Nodup) (hmem : ∀ x ∈ xs, f x ∈ colors)
    (hp : ProperOn xs f) : xs.length ≤ 2 * colors.length := by
  induction colors generalizing xs with
  | nil =>
    cases xs with
    | nil => simp
    | cons x xs => have h := hmem x (by simp); simp at h
  | cons c cs ih =>
    let p : V → Bool := fun x => f x == c
    let yes := xs.filter p
    let no := xs.filter (fun x => ! p x)
    have hp1 : ∀ x ∈ yes, f x = c := by
      intro x hx
      exact of_decide_eq_true (by simpa [p] using (List.mem_filter.mp hx).2)
    have hyes : yes.length ≤ 2 := by
      apply independent_list_cap yes (List.Nodup.sublist List.filter_sublist hn)
      intro x hx y hy hne
      exact hp x (List.mem_filter.mp hx).1 y (List.mem_filter.mp hy).1 hne ((hp1 x hx).trans (hp1 y hy).symm)
    have hno : no.length ≤ 2 * cs.length := by
      apply ih no (List.Nodup.sublist List.filter_sublist hn)
      · intro x hx
        have hne : f x ≠ c := by
          intro he
          have h := (List.mem_filter.mp hx).2
          simp [p,he] at h
        rcases List.mem_cons.mp (hmem x (List.mem_filter.mp hx).1) with he | hm
        · exact False.elim (hne he)
        · exact hm
      · intro x hx y hy hne he
        exact hp x (List.mem_filter.mp hx).1 y (List.mem_filter.mp hy).1 hne he
    have hpart : yes.length + no.length = xs.length := filter_partition p xs
    simp only [List.length_cons]
    omega

theorem proper_on_lower {k : Nat} (xs : List V) (f : V → Fin k) (hn : xs.Nodup)
    (hp : ProperOn xs f) : xs.length ≤ 2*k := by
  have h := proper_color_count (List.finRange k) xs f hn (fun x _ => List.mem_finRange (f x)) hp
  simpa using h

def deleted (u : V) : List V := (List.finRange 17).filter (fun x => x != u)

def colorFull (x : V) : Fin 9 :=
  if x = 0 then 8 else ⟨(colorDelete 0 x).val, by have := (colorDelete 0 x).isLt; omega⟩

set_option maxHeartbeats 0 in
theorem color_full_proper : ∀ x y : V, x ≠ y → colorFull x = colorFull y → adj x y = false := by decide

theorem deleted_card : ∀ u : V, (deleted u).length = 16 := by decide

def ExactChromatic (xs : List V) (k : Nat) : Prop :=
  (∃ f : V → Fin k, ProperOn xs f) ∧
  ∀ n : Nat, ∀ f : V → Fin n, ProperOn xs f → k ≤ n

theorem chromatic_nine : ExactChromatic (List.finRange 17) 9 := by
  refine ⟨⟨colorFull, ?_⟩, ?_⟩
  · intro x _ y _ hne he
    exact color_full_proper x y hne he
  · intro k f hp
    have h := proper_on_lower (List.finRange 17) f (List.nodup_finRange 17) hp
    rw [List.length_finRange] at h
    omega

theorem chromatic_deleted_eight (u : V) : ExactChromatic (deleted u) 8 := by
  refine ⟨⟨colorDelete u, ?_⟩, ?_⟩
  · intro x hx y hy hne he
    have hx' : x ≠ u := by
      have h := (List.mem_filter.mp hx).2
      simpa using h
    have hy' : y ≠ u := by
      have h := (List.mem_filter.mp hy).2
      simpa using h
    exact color_delete_proper u x y hx' hy' hne he
  · intro k f hp
    have h := proper_on_lower (deleted u) f
      (List.Nodup.sublist List.filter_sublist (List.nodup_finRange 17)) hp
    rw [deleted_card u] at h
    omega

-- Removing the branch containing a merged vertex loses at most one branch.
def noMerge (u : V) (L : List (List V)) : List (List V) :=
  L.filter (fun b => ! b.contains u)

theorem filter_flatten_sublist (L : List (List V)) (p : List V → Bool) :
    (L.filter p).flatten.Sublist L.flatten := by
  induction L with
  | nil => exact List.Sublist.refl _
  | cons b L ih =>
    cases h : p b
    · simp only [List.filter_cons,h,Bool.false_eq_true,ite_false,List.flatten_cons]
      exact ih.trans (List.sublist_append_right b L.flatten)
    · simp only [List.filter_cons,h,ite_true,List.flatten_cons]
      exact ih.append_left b

theorem remove_le_one (u : V) (L : List (List V)) (hn : L.flatten.Nodup) :
    L.length ≤ (noMerge u L).length + 1 := by
  induction L with
  | nil => simp [noMerge]
  | cons b L ih =>
    obtain ⟨_,ht,hd⟩ := List.nodup_append.mp hn
    have hi := ih ht
    by_cases hu : u ∈ b
    · have hnot : ∀ c ∈ L, u ∉ c := by
        intro c hc hm
        exact hd u hu u (List.mem_flatten.mpr ⟨c,hc,hm⟩) rfl
      have hf : noMerge u L = L := by
        unfold noMerge
        apply List.filter_eq_self.mpr
        intro c hc
        simp [List.contains_eq_mem,hnot c hc]
      have hb : b.contains u = true := List.contains_iff_mem.mpr hu
      unfold noMerge
      simp only [List.filter_cons,hb,Bool.not_true,Bool.false_eq_true,ite_false,List.length_cons]
      change L.length + 1 ≤ (noMerge u L).length + 1
      rw [hf]
      exact Nat.le_refl _
    · have hb : b.contains u = false := by simp [List.contains_eq_mem,hu]
      simp only [noMerge,List.filter_cons,hb,Bool.not_false,ite_true,List.length_cons]
      change L.length + 1 ≤ (noMerge u L).length + 1 + 1
      omega

theorem qAdj_eq_of_not_merged (u v x y : V) (hx : x ≠ u) (hy : y ≠ u) :
    qAdj u v x y = adj x y := by
  by_cases he : x = y
  · simp [qAdj,adj,he]
  · have hb : (x != y) = true := bne_iff_ne.mpr he
    have hb1 : (x == u) = false := beq_eq_false_iff_ne.mpr hx
    have hb2 : (y == u) = false := beq_eq_false_iff_ne.mpr hy
    simp only [qAdj,adj,hb,hb1,hb2,Bool.true_and,Bool.false_and,Bool.or_false]

theorem noMerge_weak (u v : V) (L : List (List V)) (h : WeakModel (qAdj u v) L) :
    WeakModel adj (noMerge u L) := by
  have hsub : (noMerge u L).Sublist L := List.filter_sublist
  have hm (b : List V) (hb : b ∈ noMerge u L) : u ∉ b := by
    have h' := (List.mem_filter.mp hb).2
    simpa [List.contains_eq_mem] using h'
  refine ⟨List.Nodup.sublist (filter_flatten_sublist L _) h.1, ?_, ?_, ?_⟩
  · intro b hb
    exact h.2.1 b (hsub.subset hb)
  · intro x y hxy
    have hu := hm [x,y] hxy
    have hx : x ≠ u := by intro he; apply hu; simp [he]
    have hy : y ≠ u := by intro he; apply hu; simp [he]
    rw [← qAdj_eq_of_not_merged u v x y hx hy]
    exact h.2.2.1 x y (hsub.subset hxy)
  · apply List.Pairwise.imp_of_mem _ (h.2.2.2.sublist hsub)
    intro b c hb hc htouch
    obtain ⟨x,hx,ht⟩ := List.any_eq_true.mp htouch
    obtain ⟨y,hy,he⟩ := List.any_eq_true.mp ht
    have hx' : x ≠ u := by intro eq; apply hm b hb; simpa [eq] using hx
    have hy' : y ≠ u := by intro eq; apply hm c hc; simpa [eq] using hy
    exact List.any_eq_true.mpr ⟨x,hx,List.any_eq_true.mpr ⟨y,hy,by
      rw [← qAdj_eq_of_not_merged u v x y hx' hy']; exact he⟩⟩

theorem quotient_upper (u v : V) (L : List (List V)) (h : Model (qAdj u v) L) :
    L.length ≤ 10 := by
  have hn := no_ten_minor (noMerge u L) (noMerge_weak u v L (model_weak _ _ h))
  have hd := remove_le_one u L h.1
  omega

-- Exact maximum order of a clique branch model on a specified vertex subset.
def ExactHadwiger (a : V → V → Bool) (allowed : List V) (k : Nat) : Prop :=
  (∃ L : List (List V), Model a L ∧ L.flatten ⊆ allowed ∧ L.length = k) ∧
  ∀ L : List (List V), Model a L → L.flatten ⊆ allowed → L.length ≤ k

theorem hadwiger_nine : ExactHadwiger adj (List.finRange 17) 9 := by
  refine ⟨⟨baseModel,base_model.1,fun {x} _ => List.mem_finRange x,base_model.2⟩,?_⟩
  intro L h _
  exact no_ten_model L h

theorem hadwiger_identified_ten (u v : V) (hne : u ≠ v) (ha : adj u v = false) :
    ExactHadwiger (qAdj u v) (deleted v) 10 := by
  obtain ⟨hm,hlen,hnot⟩ := quotient_models u v hne ha
  refine ⟨⟨qModel u v,hm,?_,hlen⟩,?_⟩
  · intro x hx
    have hne' : x ≠ v := by intro he; apply hnot; simpa [he] using hx
    exact List.mem_filter.mpr ⟨List.mem_finRange x,by simpa using hne'⟩
  · intro L h _
    exact quotient_upper u v L h

-- The exact source properties, with every nonadjacent identification, not
-- merely addition of a missing edge. The identified vertex is represented by u;
-- v is removed from the allowed vertices, and qAdj gives the union of neighbors.
theorem solution :
    (∀ x : V, adj x x = false) ∧
    (∀ x y : V, adj x y = adj y x) ∧
    (∃ x y : V, x ≠ y ∧ adj x y = false) ∧
    ExactChromatic (List.finRange 17) 9 ∧
    ExactHadwiger adj (List.finRange 17) 9 ∧
    (∀ u : V, ExactChromatic (deleted u) 8) ∧
    (∀ u v : V, u ≠ v → adj u v = false → ExactHadwiger (qAdj u v) (deleted v) 10) := by
  exact ⟨by decide,adj_symm,⟨0,6,by decide,by decide⟩,chromatic_nine,hadwiger_nine,
    chromatic_deleted_eight,hadwiger_identified_ten⟩

#print axioms Critical17.solution
#print axioms Critical17.no_ten_minor
#print axioms Critical17.quotient_models

end Critical17
