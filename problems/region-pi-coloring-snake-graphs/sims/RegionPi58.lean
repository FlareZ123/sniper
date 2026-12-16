import Std

namespace RegionPi58

variable {V : Type} (E : V → V → Prop)

def N (x z : V) : Prop := z = x ∨ E x z

def EqSet (A B : V → Prop) : Prop := ∀ z, A z ↔ B z

def Img (c : V → C) (A : V → Prop) (i : C) : Prop := ∃ z, A z ∧ c z = i

def Valid (c : V → C) : Prop :=
  (∀ x y, E x y → c x ≠ c y) ∧
  (∀ x y, EqSet (Img c (N E x)) (Img c (N E y)) → EqSet (N E x) (N E y))

def Witness (u v x y : V) : Prop :=
  (∀ z, z ≠ u → z ≠ v → (N E x z ↔ N E y z)) ∧
  N E x u ∧ ¬ N E y u ∧ N E y v

def Block (u v : V) : Prop := ∃ x y, Witness E u v x y ∨ Witness E v u x y

def Twin (u v : V) : Prop := ∀ z, E u z ↔ E v z

def Leaf (x y : V) : Prop := ∀ z, E x z ↔ z = y

def Two (x y z : V) : Prop := y ≠ z ∧ ∀ w, E x w ↔ w = y ∨ w = z

def LeafPair (u v : V) : Prop := ∃ x, Leaf E u x ∧ Two E x u v

def PathPair (u v : V) : Prop := ∃ x y, Two E x u y ∧ Two E y x v

def Structure (u v : V) : Prop := Twin E u v ∨ LeafPair E u v ∨ LeafPair E v u ∨ PathPair E u v

variable {E}

theorem witness_forces {u v x y : V} {c : V → C} (h : Witness E u v x y)
    (hc : Valid E c) : c u ≠ c v := by
  intro heq
  obtain ⟨hoff, hxu, hyu, hyv⟩ := h
  have himg : EqSet (Img c (N E x)) (Img c (N E y)) := by
    intro i
    constructor
    · rintro ⟨z,hz,hzi⟩
      by_cases hu : z = u
      · exact ⟨v,hyv,by simpa [hu, heq] using hzi⟩
      by_cases hv : z = v
      · exact ⟨v,hyv,by simpa [hv] using hzi⟩
      exact ⟨z,(hoff z hu hv).mp hz,hzi⟩
    · rintro ⟨z,hz,hzi⟩
      by_cases hu : z = u
      · exact False.elim (hyu (hu ▸ hz))
      by_cases hv : z = v
      · exact ⟨u,hxu,by simpa [hv,heq] using hzi⟩
      exact ⟨z,(hoff z hu hv).mpr hz,hzi⟩
  exact hyu ((hc.2 x y himg u).mp hxu)

theorem witness_nonadjacent_centers {u v x y : V}
    (hs : ∀ a b, E a b → E b a) (hi : ∀ a, ¬ E a a)
    (_huv : u ≠ v) (hn : ¬ E u v) (hnxy : ¬ E x y)
    (h : Witness E u v x y) : Twin E u v := by
  obtain ⟨hoff,hxu,hyu,hyv⟩ := h
  have hxy : x ≠ y := by intro he; subst y; contradiction
  have hxx : N E x x := Or.inl rfl
  have hyy : N E y y := Or.inl rfl
  have hnyx : ¬ E y x := fun he => hnxy (hs _ _ he)
  have hynx : ¬ N E y x := by simp [N,hxy,hnyx]
  have hxny : ¬ N E x y := by simp [N,Ne.symm hxy,hnxy]
  have hxu' : x = u := by
    apply Classical.byContradiction; intro hne
    have hxv : x ≠ v := fun he => hynx (he ▸ hyv)
    exact hynx ((hoff x hne hxv).mp hxx)
  have hyv' : y = v := by
    apply Classical.byContradiction; intro hne
    have hyu' : y ≠ u := fun he => hyu (he ▸ hyy)
    exact hxny ((hoff y hyu' hne).mpr hyy)
  subst x
  subst y
  intro z
  by_cases hzu : z = u
  · subst z; simp [hi,show ¬ E v u from fun he => hn (hs _ _ he)]
  by_cases hzv : z = v
  · subst z; simp [hi,hn]
  simpa [N,hzu,hzv] using hoff z hzu hzv

theorem witness_adjacent_centers {u v x y : V}
    (hs : ∀ a b, E a b → E b a) (hi : ∀ a, ¬ E a a)
    (ht : ∀ a b c, E a b → E b c → ¬ E a c)
    (huv : u ≠ v) (hn : ¬ E u v) (hxy : E x y)
    (h : Witness E u v x y) : LeafPair E v u ∨ PathPair E u v := by
  obtain ⟨hoff,hxu,hyu,hyv⟩ := h
  have hne : x ≠ y := by intro he; subst y; exact hi _ hxy
  have hys : E y x := hs _ _ hxy
  have hux : u ≠ x := by intro he; subst u; exact hyu (Or.inr hys)
  have huy : u ≠ y := by intro he; subst u; exact hyu (Or.inl rfl)
  have hexu : E x u := hxu.resolve_left hux
  have hvx : v ≠ x := by
    intro he; subst v; exact hn (hs _ _ hexu)
  have hcommon : ∀ z, z ≠ x → z ≠ y → N E x z → N E y z → False := by
    intro z hzx hzy h1 h2
    exact ht x y z hxy (h2.resolve_left hzy) (h1.resolve_left hzx)
  have hxother : ∀ z, E x z → z ≠ y → z = u ∨ z = v := by
    intro z hz hzy
    by_cases hzu : z = u
    · exact Or.inl hzu
    by_cases hzv : z = v
    · exact Or.inr hzv
    have hzx : z ≠ x := by intro he; subst z; exact hi _ hz
    exact False.elim (hcommon z hzx hzy (Or.inr hz) ((hoff z hzu hzv).mp (Or.inr hz)))
  have hyother : ∀ z, E y z → z ≠ x → z = v := by
    intro z hz hzx
    by_cases hzv : z = v
    · exact hzv
    have hzu : z ≠ u := by intro he; subst z; exact hyu (Or.inr hz)
    have hzy : z ≠ y := by intro he; subst z; exact hi _ hz
    exact False.elim (hcommon z hzx hzy ((hoff z hzu hzv).mpr (Or.inr hz)) (Or.inr hz))
  by_cases hvy : v = y
  · subst v
    left
    refine ⟨x, ?_, ?_⟩
    · intro z; constructor
      · intro hz; apply Classical.byContradiction; intro hnz; have := hyother z hz hnz; subst z; exact hi _ hz
      · intro he; subst z; exact hys
    · refine ⟨Ne.symm huy, ?_⟩
      intro z; constructor
      · intro hz
        by_cases hzy : z = y
        · exact Or.inl hzy
        · exact Or.inr ((hxother z hz hzy).resolve_right hzy)
      · rintro (rfl | rfl) <;> assumption
  · right
    have heyv : E y v := hyv.resolve_left hvy
    have hnxv : ¬ E x v := ht x y v hxy heyv
    refine ⟨x,y,⟨huy,?_⟩,⟨Ne.symm hvx,?_⟩⟩
    · intro z; constructor
      · intro hz
        by_cases hzy : z = y
        · exact Or.inr hzy
        · exact Or.inl ((hxother z hz hzy).resolve_right (fun he => hnxv (he ▸ hz)))
      · rintro (rfl | rfl) <;> assumption
    · intro z; constructor
      · intro hz
        by_cases hzx : z = x
        · exact Or.inl hzx
        · exact Or.inr (hyother z hz hzx)
      · rintro (rfl | rfl) <;> assumption



theorem pathPair_symm {u v : V} (h : PathPair E u v) : PathPair E v u := by
  obtain ⟨x,y,hx,hy⟩ := h
  exact ⟨y,x,⟨Ne.symm hy.1,fun z => (hy.2 z).trans or_comm⟩,
    ⟨Ne.symm hx.1,fun z => (hx.2 z).trans or_comm⟩⟩

theorem witness_structure {u v x y : V}
    (hs : ∀ a b, E a b → E b a) (hi : ∀ a, ¬ E a a)
    (ht : ∀ a b c, E a b → E b c → ¬ E a c)
    (huv : u ≠ v) (hn : ¬ E u v) (h : Witness E u v x y) : Structure E u v := by
  by_cases hxy : E x y
  · rcases witness_adjacent_centers hs hi ht huv hn hxy h with hl | hp
    · exact Or.inr (Or.inr (Or.inl hl))
    · exact Or.inr (Or.inr (Or.inr hp))
  · exact Or.inl (witness_nonadjacent_centers hs hi huv hn hxy h)

theorem structure_symm {u v : V} (h : Structure E u v) : Structure E v u := by
  rcases h with h | h | h | h
  · exact Or.inl (fun z => (h z).symm)
  · exact Or.inr (Or.inr (Or.inl h))
  · exact Or.inr (Or.inl h)
  · exact Or.inr (Or.inr (Or.inr (pathPair_symm h)))

theorem block_structure {u v : V}
    (hs : ∀ a b, E a b → E b a) (hi : ∀ a, ¬ E a a)
    (ht : ∀ a b c, E a b → E b c → ¬ E a c)
    (huv : u ≠ v) (hn : ¬ E u v) (h : Block E u v) : Structure E u v := by
  obtain ⟨x,y,h⟩ := h
  rcases h with h | h
  · exact witness_structure hs hi ht huv hn h
  · exact structure_symm (witness_structure hs hi ht (Ne.symm huv) (fun he => hn (hs _ _ he)) h)

theorem twin_block {u v : V} (hs : ∀ a b, E a b → E b a)
    (huv : u ≠ v) (hn : ¬ E u v) (ht : Twin E u v) : Block E u v := by
  refine ⟨u,v,Or.inl ⟨?_,Or.inl rfl,?_,Or.inl rfl⟩⟩
  · intro z hzu hzv; simpa [N,hzu,hzv] using ht z
  · simp [N,huv,show ¬ E v u from fun he => hn (hs _ _ he)]

theorem leaf_witness {u v : V} (hi : ∀ a, ¬ E a a)
    (huv : u ≠ v) (hn : ¬ E u v) (h : LeafPair E u v) : ∃ x y, Witness E v u x y := by
  obtain ⟨x,hl,ht⟩ := h
  have hux : u ≠ x := by intro he; subst x; exact hi _ ((hl u).mpr rfl)
  have hvx : v ≠ x := by intro he; subst x; exact hn ((hl v).mpr rfl)
  refine ⟨x,u,?_⟩
  refine ⟨?_,Or.inr ((ht.2 v).mpr (Or.inr rfl)),?_,Or.inl rfl⟩
  · intro z hzu hzv; simp [N,hzu,hzv,hl z,ht.2 z]
  · simp [N,Ne.symm huv,hl v,hvx]

theorem path_witness {u v : V} (_hs : ∀ a b, E a b → E b a) (hi : ∀ a, ¬ E a a)
    (huv : u ≠ v) (_hn : ¬ E u v) (h : PathPair E u v) : ∃ x y, Witness E u v x y := by
  obtain ⟨x,y,hx,hy⟩ := h
  have hux : u ≠ x := by intro he; subst x; exact hi _ ((hx.2 u).mpr (Or.inl rfl))
  have hvy : v ≠ y := by intro he; subst y; exact hi _ ((hy.2 v).mpr (Or.inr rfl))
  have huy : u ≠ y := hx.1
  have hvx : v ≠ x := Ne.symm hy.1
  refine ⟨x,y,?_⟩
  refine ⟨?_,Or.inr ((hx.2 u).mpr (Or.inl rfl)),?_,Or.inr ((hy.2 v).mpr (Or.inr rfl))⟩
  · intro z hzu hzv; simp [N,hzu,hzv,hx.2 z,hy.2 z,or_comm]
  · simp [N,huy,hy.2 u,hux,huv]

theorem structure_block {u v : V}
    (hs : ∀ a b, E a b → E b a) (hi : ∀ a, ¬ E a a)
    (huv : u ≠ v) (hn : ¬ E u v) (h : Structure E u v) : Block E u v := by
  rcases h with h | h | h | h
  · exact twin_block hs huv hn h
  · obtain ⟨x,y,hw⟩ := leaf_witness hi huv hn h
    exact ⟨x,y,Or.inr hw⟩
  · obtain ⟨x,y,hw⟩ := leaf_witness hi (Ne.symm huv) (fun he => hn (hs _ _ he)) h
    exact ⟨x,y,Or.inl hw⟩
  · obtain ⟨x,y,hw⟩ := path_witness hs hi huv hn h
    exact ⟨x,y,Or.inl hw⟩

-- The exact obstruction lemma, on arbitrary (not merely finite) simple triangle-free graphs.
theorem block_iff_structure {u v : V}
    (hs : ∀ a b, E a b → E b a) (hi : ∀ a, ¬ E a a)
    (ht : ∀ a b c, E a b → E b c → ¬ E a c)
    (huv : u ≠ v) (hn : ¬ E u v) : Block E u v ↔ Structure E u v :=
  ⟨block_structure hs hi ht huv hn, structure_block hs hi huv hn⟩



def Merge [DecidableEq V] (u v z : V) : V := if z = u then v else z

theorem merge_eq_iff [DecidableEq V] {u v a b : V} (h : Merge u v a = Merge u v b) :
    a = b ∨ (a = u ∧ b = v) ∨ (a = v ∧ b = u) := by
  by_cases ha : a = u <;> by_cases hb : b = u <;> simp_all [Merge]

theorem merge_valid [DecidableEq V] {u v : V}
    (hs : ∀ a b, E a b → E b a) (hi : ∀ a, ¬ E a a)
    (hn : ¬ E u v) (hb : ¬ Block E u v) : Valid E (Merge u v) := by
  constructor
  · intro a b hab heq
    rcases merge_eq_iff heq with he | ⟨hea,heb⟩ | ⟨hea,heb⟩
    · subst b; exact hi _ hab
    · subst a; subst b; exact hn hab
    · subst a; subst b; exact hn (hs _ _ hab)
  · intro x y heq
    have hoff : ∀ z, z ≠ u → z ≠ v → (N E x z ↔ N E y z) := by
      intro z hzu hzv
      constructor
      · intro hz
        obtain ⟨w,hw,hwe⟩ := (heq (Merge u v z)).mp ⟨z,hz,rfl⟩
        rcases merge_eq_iff hwe with h | h | h
        · simpa [h] using hw
        · exact False.elim (hzv h.2)
        · exact False.elim (hzu h.2)
      · intro hz
        obtain ⟨w,hw,hwe⟩ := (heq (Merge u v z)).mpr ⟨z,hz,rfl⟩
        rcases merge_eq_iff hwe with h | h | h
        · simpa [h] using hw
        · exact False.elim (hzv h.2)
        · exact False.elim (hzu h.2)
    have help : ∀ a b : V, EqSet (Img (Merge u v) (N E a)) (Img (Merge u v) (N E b)) →
        (∀ z, z ≠ u → z ≠ v → (N E a z ↔ N E b z)) → ∀ z, N E a z → N E b z := by
      intro a b he ho z hz
      apply Classical.byContradiction
      intro hnz
      by_cases hzu : z = u
      · subst z
        obtain ⟨w,hw,hwe⟩ := (he (Merge u v u)).mp ⟨u,hz,rfl⟩
        rcases merge_eq_iff hwe with h | h | h
        · subst w; exact hnz hw
        · exact hnz (h.1 ▸ hw)
        · exact hb ⟨a,b,Or.inl ⟨ho,hz,hnz,h.1 ▸ hw⟩⟩
      · by_cases hzv : z = v
        · subst z
          obtain ⟨w,hw,hwe⟩ := (he (Merge u v v)).mp ⟨v,hz,rfl⟩
          rcases merge_eq_iff hwe with h | h | h
          · subst w; exact hnz hw
          · exact hb ⟨a,b,Or.inr ⟨fun z hzv hzu => ho z hzu hzv,hz,hnz,h.1 ▸ hw⟩⟩
          · exact hnz (h.1 ▸ hw)
        · exact hnz ((ho z hzu hzv).mp hz)
    intro z
    exact ⟨help x y heq hoff z, help y x (fun i => (heq i).symm)
      (fun z hzu hzv => (hoff z hzu hzv).symm) z⟩

theorem forced_iff_block {u v : V} (hs : ∀ a b, E a b → E b a)
    (hi : ∀ a, ¬ E a a) (huv : u ≠ v) (hn : ¬ E u v) :
    (∀ c : V → V, Valid E c → c u ≠ c v) ↔ Block E u v := by
  constructor
  · intro h
    apply Classical.byContradiction
    intro hb
    classical
    have hm := merge_valid hs hi hn hb
    exact h (Merge u v) hm (by simp [Merge,Ne.symm huv])
  · intro hb c hc
    obtain ⟨x,y,h⟩ := hb
    rcases h with h | h
    · exact witness_forces h hc
    · exact Ne.symm (witness_forces h hc)

theorem forced_iff_structure {u v : V} (hs : ∀ a b, E a b → E b a)
    (hi : ∀ a, ¬ E a a) (ht : ∀ a b c, E a b → E b c → ¬ E a c)
    (huv : u ≠ v) (hn : ¬ E u v) :
    (∀ c : V → V, Valid E c → c u ≠ c v) ↔ Structure E u v :=
  (forced_iff_block hs hi huv hn).trans (block_iff_structure hs hi ht huv hn)

-- A proper distinguishing coloring into the vertex palette is always injective
-- exactly when each distinct nonadjacent pair has a structural obstruction.
theorem maximal_iff_structure (hs : ∀ a b, E a b → E b a)
    (hi : ∀ a, ¬ E a a) (ht : ∀ a b c, E a b → E b c → ¬ E a c) :
    (∀ c : V → V, Valid E c → ∀ u v, c u = c v → u = v) ↔
    (∀ u v, u ≠ v → ¬ E u v → Structure E u v) := by
  constructor
  · intro h u v huv hn
    exact (forced_iff_structure hs hi ht huv hn).mp (fun c hc he => huv (h c hc u v he))
  · intro h c hc u v he
    apply Classical.byContradiction
    intro huv
    by_cases ha : E u v
    · exact hc.1 u v ha he
    · exact (forced_iff_structure hs hi ht huv ha).mpr (h u v huv ha) c hc he

#print axioms forced_iff_structure
#print axioms maximal_iff_structure

end RegionPi58
