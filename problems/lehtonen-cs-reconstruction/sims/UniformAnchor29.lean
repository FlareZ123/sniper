import Std

/-! Literal binary strong-reconstruction counterexample for uniform blocks.
A packing is an arbitrary list of nonempty blocks and singleton coordinates,
covering each element of [0,n) exactly once. A card permutation is exhibited as
an actual permutation of its independent variable representatives. -/
namespace UniformAnchor29

abbrev Word := Nat → Bool
structure Block where
  head : Nat
  tail : List Nat

def Block.coords (B : Block) : List Nat := B.head :: B.tail
structure Packing (n b t m : Nat) where
  blocks : List Block
  free : List Nat
  num_blocks : blocks.length = t
  len_blocks : ∀ B ∈ blocks, B.coords.length = b
  len_free : free.length = m
  cover : (blocks.flatMap Block.coords ++ free).Perm (List.range n)

def Packing.reps (P : Packing n b t m) : List Nat :=
  P.blocks.map Block.head ++ P.free

def Compatible (P : Packing n b t m) (w : Word) : Prop :=
  ∀ B ∈ P.blocks, ∀ x ∈ B.coords, w x = w B.head

def ones (l : List Nat) (w : Word) : Nat := l.countP w

def f (n b t : Nat) (w : Word) : Prop := ones (List.range n) w = b*t

def exactSupport (n : Nat) (C : List Nat) (w : Word) : Prop :=
  ∀ x ∈ List.range n, w x = decide (x ∈ C)

def g (n b t : Nat) (C : List Nat) (w : Word) : Prop :=
  (f n b t w ∧ ∃ x ∈ C, w x = true) ∨ exactSupport n C w

-- The truth table with precisely one positive independent assignment.
def singlePositive (t : Nat) (L : List Nat) (w : Word) : Prop :=
  (∀ x ∈ L.take t, w x = true) ∧ (∀ x ∈ L.drop t, w x = false)

theorem heads_sublist (bs : List Block) :
    (bs.map Block.head).Sublist (bs.flatMap Block.coords) := by
  induction bs with
  | nil => exact List.Sublist.refl []
  | cons B bs ih =>
    simp only [List.map_cons, List.flatMap_cons]
    exact ((List.singleton_sublist.mpr (by simp [Block.coords] : B.head ∈ B.coords)).append ih)

theorem block_sublist (bs : List Block) (B : Block) (hB : B ∈ bs) :
    B.coords.Sublist (bs.flatMap Block.coords) := by
  induction bs with
  | nil => simp at hB
  | cons D bs ih =>
    simp only [List.mem_cons] at hB
    rw [List.flatMap_cons]
    rcases hB with rfl | hB
    · exact List.sublist_append_left B.coords (bs.flatMap Block.coords)
    · simpa only [List.nil_append] using (List.nil_sublist D.coords).append (ih hB)

theorem Packing.reps_nodup (P : Packing n b t m) : P.reps.Nodup :=
  List.Nodup.sublist ((heads_sublist P.blocks).append (List.Sublist.refl P.free))
    (P.cover.nodup_iff.mpr List.nodup_range)

theorem Packing.rep_mem (P : Packing n b t m) {x : Nat} (hx : x ∈ P.reps) :
    x ∈ List.range n := P.cover.mem_iff.mp
      (((heads_sublist P.blocks).append (List.Sublist.refl P.free)).subset hx)

theorem Packing.locate (P : Packing n b t m) {x : Nat} (hx : x ∈ List.range n) :
    (∃ B ∈ P.blocks, x ∈ B.coords) ∨ x ∈ P.free := by
  have h := List.mem_append.mp (P.cover.mem_iff.mpr hx)
  rcases h with h | h
  · left
    simpa [List.mem_flatMap] using h
  · exact Or.inr h

theorem Packing.disjoint (P : Packing n b t m) {B : Block} (hB : B ∈ P.blocks)
    {x : Nat} (hx : x ∈ B.coords) : x ∉ P.free := by
  have h := List.nodup_append.mp (P.cover.nodup_iff.mpr List.nodup_range)
  intro hf
  exact h.2.2 x (List.mem_flatMap.mpr ⟨B,hB,hx⟩) x hf rfl

theorem count_constant (b : Nat) (bs : List Block) (w : Word)
    (hlen : ∀ B ∈ bs, B.coords.length = b)
    (hconst : ∀ B ∈ bs, ∀ x ∈ B.coords, w x = w B.head) :
    ones (bs.flatMap Block.coords) w = b * ones (bs.map Block.head) w := by
  induction bs with
  | nil => simp [ones]
  | cons B bs ih =>
    have he := ih (fun B hB => hlen B (by simp [hB])) (fun B hB => hconst B (by simp [hB]))
    have hB := hlen B (by simp)
    have hc := hconst B (by simp)
    have hBcount : ones B.coords w = if w B.head then b else 0 := by
      cases hval : w B.head with
      | false =>
        simp only [Bool.false_eq_true, ite_false]
        exact List.countP_eq_zero.mpr (fun x hx => by rw [hc x hx,hval]; decide)
      | true =>
        simp only [ite_true]
        rw [← hB]
        exact List.countP_eq_length.mpr (fun x hx => (hc x hx).trans hval)
    simp only [ones, List.flatMap_cons, List.countP_append, List.map_cons, List.countP_cons] at *
    rw [hBcount,he,Nat.mul_add]
    cases w B.head <;> simp <;> omega

theorem total_count (P : Packing n b t m) (w : Word) (hw : Compatible P w) :
    ones (List.range n) w = b * ones (P.blocks.map Block.head) w + ones P.free w := by
  have h := P.cover.countP_eq w
  simp only [List.countP_append] at h
  unfold ones
  rw [← h]
  exact congrArg (· + List.countP w P.free) (count_constant b P.blocks w P.len_blocks hw)

theorem unique_weight (b t a c m : Nat) (hb : m < b) (ha : a ≤ t) (hc : c ≤ m) :
    b*a+c = b*t ↔ a=t ∧ c=0 := by
  constructor
  · intro h
    have he : a=t := by
      by_cases hn : a=t
      · exact hn
      · have hlt : a+1 ≤ t := by omega
        have hmul := Nat.mul_le_mul_left b hlt
        rw [Nat.mul_add,Nat.mul_one] at hmul
        omega
    subst a
    omega
  · rintro ⟨rfl,rfl⟩
    omega

theorem f_card (P : Packing n b t m) (hb : m < b) (w : Word) (hw : Compatible P w) :
    f n b t w ↔ singlePositive t P.reps w := by
  have htake : P.reps.take t = P.blocks.map Block.head := by
    unfold Packing.reps
    have he : (P.blocks.map Block.head).length=t := by simp [P.num_blocks]
    simpa only [he] using (List.take_append_length (l₁:=P.blocks.map Block.head) (l₂:=P.free))
  have hdrop : P.reps.drop t = P.free := by
    unfold Packing.reps
    have he : (P.blocks.map Block.head).length=t := by simp [P.num_blocks]
    simpa only [he] using (List.drop_append_length (l₁:=P.blocks.map Block.head) (l₂:=P.free))
  unfold f singlePositive
  rw [total_count P w hw, htake, hdrop]
  have ha : ones (P.blocks.map Block.head) w ≤ t := by
    have hh := List.countP_le_length (p:=w) (l:=P.blocks.map Block.head)
    simpa [ones,P.num_blocks] using hh
  have hc : ones P.free w ≤ m := by
    have hh := List.countP_le_length (p:=w) (l:=P.free)
    simpa [ones,P.len_free] using hh
  rw [unique_weight b t _ _ m hb ha hc]
  have h1 : ones (P.blocks.map Block.head) w = t ↔ ∀ x ∈ P.blocks.map Block.head, w x = true := by
    simpa [ones,P.num_blocks] using (List.countP_eq_length (l:=P.blocks.map Block.head) (p:=w))
  have h2 : ones P.free w = 0 ↔ ∀ x ∈ P.free, w x = false := by
    simp [ones,Bool.not_eq_true,List.countP_eq_zero]
  rw [h1,h2]

-- If C is contained in the free set, put those t independent variables first.
def movedOrder (P : Packing n b t m) (C : List Nat) : List Nat :=
  C ++ P.reps.filter (fun x => !(decide (x ∈ C)))

theorem moved_perm (P : Packing n b t m) (C : List Nat) (hC : C.Nodup) (hfree : C ⊆ P.free) :
    (movedOrder P C).Perm P.reps := by
  have hsub : C ⊆ P.reps := fun x hx => List.mem_append.mpr (Or.inr (hfree hx))
  have hfilter : C.Perm (P.reps.filter (fun x => decide (x ∈ C))) := by
    apply List.perm_iff_count.mpr
    intro x
    rw [hC.count, (List.Nodup.sublist List.filter_sublist P.reps_nodup).count]
    simp only [List.mem_filter, decide_eq_true_eq]
    by_cases h : x ∈ C
    · simp [h,hsub h]
    · simp [h]
  exact (hfilter.append_right _).trans (List.filter_append_perm _ _)

theorem support_count (n : Nat) (C : List Nat) (hC : C.Nodup) (hsub : C ⊆ List.range n) :
    ones (List.range n) (fun x => decide (x ∈ C)) = C.length := by
  have hp : (List.range n).filter (fun x => decide (x ∈ C)) |>.Perm C := by
    apply List.perm_iff_count.mpr
    intro x
    rw [(List.Nodup.sublist List.filter_sublist List.nodup_range).count, hC.count]
    simp only [List.mem_filter,decide_eq_true_eq]
    by_cases h : x ∈ C
    · simp [h,hsub h]
    · simp [h]
  simpa [ones,List.countP_eq_length_filter] using hp.length_eq

theorem moved_support (P : Packing n b t m) (C : List Nat) (ht : C.length=t)
    (hfree : C ⊆ P.free) (w : Word) (hw : Compatible P w) :
    exactSupport n C w ↔ singlePositive t (movedOrder P C) w := by
  have htake : (movedOrder P C).take t=C := by
    unfold movedOrder
    simpa only [ht] using (List.take_append_length (l₁:=C) (l₂:=P.reps.filter (fun x => !(decide (x ∈ C)))))
  have hdrop : (movedOrder P C).drop t=P.reps.filter (fun x => !(decide (x ∈ C))) := by
    unfold movedOrder
    simpa only [ht] using (List.drop_append_length (l₁:=C) (l₂:=P.reps.filter (fun x => !(decide (x ∈ C)))))
  unfold exactSupport singlePositive
  rw [htake,hdrop]
  constructor
  · intro h
    constructor
    · intro x hx
      have hxr := P.rep_mem (List.mem_append.mpr (Or.inr (hfree hx)))
      simpa [hx] using h x hxr
    · intro x hx
      have hh := List.mem_filter.mp hx
      have hnc : x ∉ C := by simpa using hh.2
      simpa [hnc] using h x (P.rep_mem hh.1)
  · rintro ⟨hy,hn⟩ x hx
    rcases P.locate hx with ⟨B,hB,hxB⟩ | hxf
    · have hnx : x ∉ C := fun hxc => P.disjoint hB hxB (hfree hxc)
      have hhead : B.head ∈ B.coords := by simp [Block.coords]
      have hnhead : B.head ∉ C := fun h => P.disjoint hB hhead (hfree h)
      have hr : B.head ∈ P.reps := List.mem_append.mpr (Or.inl (List.mem_map.mpr ⟨B,hB,rfl⟩))
      have hr' : B.head ∈ P.reps.filter (fun x => !(decide (x ∈ C))) := by
        simp [hr,hnhead]
      rw [hw B hB x hxB,hn _ hr']
      simp [hnx]
    · by_cases hxc : x ∈ C
      · simp [hy x hxc,hxc]
      · have hr : x ∈ P.reps := List.mem_append.mpr (Or.inr hxf)
        have hr' : x ∈ P.reps.filter (fun x => !(decide (x ∈ C))) := by simp [hr,hxc]
        simp [hn x hr',hxc]

-- Exact literal deck equality: for every packing exhibit a permutation of
-- independent variable representatives that sends f's one-positive card to g's.
theorem equal_cards (P : Packing n b t m) (hb : m < b) (htb : t < b)
    (C : List Nat) (ht : C.length=t) (hC : C.Nodup) (hsub : C ⊆ List.range n) :
    ∃ L, L.Perm P.reps ∧ ∀ w, Compatible P w →
      (g n b t C w ↔ singlePositive t L w) := by
  classical
  by_cases hfree : C ⊆ P.free
  · refine ⟨movedOrder P C,moved_perm P C hC hfree,?_⟩
    intro w hw
    rw [← moved_support P C ht hfree w hw]
    unfold g
    constructor
    · intro h
      rcases h with ⟨hf,x,hx,hxv⟩ | hs
      · have hh := (f_card P hb w hw).mp hf
        have hd : P.reps.drop t = P.free := by
          unfold Packing.reps
          have he : (P.blocks.map Block.head).length=t := by simp [P.num_blocks]
          simpa only [he] using (List.drop_append_length (l₁:=P.blocks.map Block.head) (l₂:=P.free))
        have hv := hh.2 x (hd.symm ▸ hfree hx)
        rw [hxv] at hv
        contradiction
      · exact hs
    · exact Or.inr
  · refine ⟨P.reps,List.Perm.refl _,?_⟩
    intro w hw
    rw [← f_card P hb w hw]
    obtain ⟨x,hxC,hxnot⟩ : ∃ x, x ∈ C ∧ x ∉ P.free := by
      apply Classical.byContradiction
      intro h
      apply hfree
      intro x hx
      apply Classical.byContradiction
      intro hn
      exact h ⟨x,hx,hn⟩
    rcases P.locate (hsub hxC) with ⟨B,hB,hxB⟩ | hxF
    · unfold g
      constructor
      · intro h
        rcases h with h | hs
        · exact h.1
        · have hxv := hs x (hsub hxC)
          simp [hxC] at hxv
          have hall : B.coords ⊆ C := by
            intro y hy
            have hyr : y ∈ List.range n := P.cover.mem_iff.mp
              (List.mem_append.mpr (Or.inl (List.mem_flatMap.mpr ⟨B,hB,hy⟩)))
            have hyv := hs y hyr
            have hwy : w y = true := (hw B hB y hy).trans ((hw B hB x hxB).symm.trans hxv)
            simpa [hwy] using hyv.symm
          have hnd : B.coords.Nodup := by
            have h := (List.nodup_append.mp (P.cover.nodup_iff.mpr List.nodup_range)).1
            -- Each member of a flatMap is a sublist of the flatMap.
            have hsubl : B.coords.Sublist (P.blocks.flatMap Block.coords) :=
              block_sublist P.blocks B hB
            exact h.sublist hsubl
          have hle := hnd.length_le_of_subset hall
          rw [P.len_blocks B hB,ht] at hle
          omega
      · intro hf
        left
        refine ⟨hf,x,hxC,?_⟩
        have hh := (f_card P hb w hw).mp hf
        have htake : P.reps.take t=P.blocks.map Block.head := by
          unfold Packing.reps
          have he : (P.blocks.map Block.head).length=t := by simp [P.num_blocks]
          simpa only [he] using (List.take_append_length (l₁:=P.blocks.map Block.head) (l₂:=P.free))
        have hmem : B.head ∈ P.blocks.map Block.head := List.mem_map.mpr ⟨B,hB,rfl⟩
        exact (hw B hB x hxB).trans (hh.1 B.head (htake.symm ▸ hmem))
    · exact (hxnot hxF).elim

-- The same explicit witness separates the two full truth tables even after
-- arbitrary coordinate permutations of the symmetric f.
theorem witness (n b t : Nat) (C : List Nat) (hC : C.Nodup)
    (hsub : C ⊆ List.range n) (ht : C.length=t) (hb : 2 ≤ b) (htpos : 0 < t) :
    g n b t C (fun x => decide (x ∈ C)) ∧ ¬ f n b t (fun x => decide (x ∈ C)) := by
  constructor
  · right
    intro x hx
    rfl
  · unfold f
    rw [support_count n C hC hsub,ht]
    have h := Nat.mul_le_mul_right t hb
    simp [Nat.two_mul] at h
    omega

#print axioms count_constant
#print axioms f_card
#print axioms moved_perm
#print axioms moved_support
#print axioms equal_cards
#print axioms witness
end UniformAnchor29
