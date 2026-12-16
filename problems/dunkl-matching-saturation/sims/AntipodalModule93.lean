import Std

namespace AntipodalModule93

abbrev Coloring (n r : Nat) := Fin n -> Option (Fin r)
abbrev Config (n r : Nat) := Fin r -> Fin n

def Replace (f : Config n r) (i : Fin r) (x : Fin n) : Config n r :=
  fun j => if j = i then x else f j

def Transversal (c : Coloring n r) (f : Config n r) : Prop :=
  ∀ i, c (f i) = some i

def Invariant (E : Fin n -> Fin n -> Prop) (P : Config n r -> Prop)
    (c : Coloring n r) : Prop :=
  (∀ i, ∃ y, c y = some i) ∧
  (∀ x y i j, c x = some i -> c y = some j -> i ≠ j -> ¬ E x y) ∧
  (∀ f, Transversal c f -> P f)

def PartialForbidden (E : Fin n -> Fin n -> Prop) (P : Config n r -> Prop) : Prop :=
  ∀ f, P f -> ∀ x, (∀ i, x ≠ f i) ->
    ∀ i j k, i ≠ j -> i ≠ k -> j ≠ k ->
      E x (f i) -> E x (f j) -> ¬ E x (f k) -> False

def SlideClosed (E : Fin n -> Fin n -> Prop) (P : Config n r -> Prop) : Prop :=
  ∀ f, P f -> ∀ x i, (∀ j, x ≠ f j) ->
    E x (f i) -> (∀ j, j ≠ i -> ¬ E x (f j)) -> P (Replace f i x)

def Extension (E : Fin n -> Fin n -> Prop) (c : Coloring n r)
    (x : Fin n) (i : Fin r) : Prop :=
  c x = none ∧ (∃ y, c y = some i ∧ E x y) ∧
    ∀ y j, c y = some j -> j ≠ i -> ¬ E x y

def AddColor (c : Coloring n r) (x : Fin n) (i : Fin r) : Coloring n r :=
  fun y => if y = x then some i else c y

def DisconnectedModule (E : Fin n -> Fin n -> Prop) (c : Coloring n r) : Prop :=
  (∀ i, ∃ y, c y = some i) ∧
  (∀ x y i j, c x = some i -> c y = some j -> i ≠ j -> ¬ E x y) ∧
  (∀ x, c x = none ->
     (∀ y i, c y = some i -> E x y) ∨ (∀ y i, c y = some i -> ¬ E x y))

-- If at least three colors exist, two indices leave a third available.
theorem third_index (hr : 3 ≤ r) (i j : Fin r) :
    ∃ k : Fin r, k ≠ i ∧ k ≠ j := by
  let a : Fin r := ⟨0, by omega⟩
  let b : Fin r := ⟨1, by omega⟩
  let c : Fin r := ⟨2, by omega⟩
  have ab : a ≠ b := by intro h; have hval := congrArg Fin.val h; simp [a,b] at hval
  have ac : a ≠ c := by intro h; have hval := congrArg Fin.val h; simp [a,c] at hval
  have bc : b ≠ c := by intro h; have hval := congrArg Fin.val h; simp [b,c] at hval
  by_cases hai : a = i <;> by_cases haj : a = j
  · by_cases hbi : b = i
    · exact False.elim (ab (hai.trans hbi.symm))
    · by_cases hbj : b = j
      · exact False.elim (ab (haj.trans hbj.symm))
      · exact ⟨b,hbi,hbj⟩
  · by_cases hbj : b = j
    · exact ⟨c,fun h => ac (hai.trans h.symm),fun h => bc (hbj.trans h.symm)⟩
    · exact ⟨b,fun h => ab (hai.trans h.symm),hbj⟩
  · by_cases hbi : b = i
    · exact ⟨c,fun h => bc (hbi.trans h.symm),fun h => ac (haj.trans h.symm)⟩
    · exact ⟨b,hbi,fun h => ab (haj.trans h.symm)⟩
  · exact ⟨a,hai,haj⟩

-- Arbitrary representatives can be prescribed in three distinct blocks.
theorem choose_three (c : Coloring n r) (hfull : ∀ i, ∃ y, c y = some i)
    (i j k : Fin r) (hij : i ≠ j) (hik : i ≠ k) (hjk : j ≠ k)
    (a b d : Fin n) (ha : c a = some i) (hb : c b = some j) (hd : c d = some k) :
    ∃ f, Transversal c f ∧ f i = a ∧ f j = b ∧ f k = d := by
  classical
  let base : Config n r := fun t => Classical.choose (hfull t)
  have hbase : Transversal c base := fun t => Classical.choose_spec (hfull t)
  let f := Replace (Replace (Replace base k d) j b) i a
  refine ⟨f, ?_, ?_, ?_, ?_⟩
  · intro t
    unfold f Replace
    split
    · rename_i h; simpa [h] using ha
    · split
      · rename_i h; simpa [h] using hb
      · split
        · rename_i h; simpa [h] using hd
        · exact hbase t
  · simp [f, Replace]
  · simp [f, Replace, Ne.symm hij]
  · simp [f, Replace, Ne.symm hik, Ne.symm hjk]

-- Two neighbor blocks force completeness to any third block.
theorem third_complete (E : Fin n -> Fin n -> Prop) (P : Config n r -> Prop)
    (c : Coloring n r) (hInv : Invariant E P c) (hbad : PartialForbidden E P)
    (x : Fin n) (hx : c x = none) (i j k : Fin r)
    (hij : i ≠ j) (hik : i ≠ k) (hjk : j ≠ k)
    (a b d : Fin n) (ha : c a = some i) (hb : c b = some j) (hd : c d = some k)
    (hea : E x a) (heb : E x b) : E x d := by
  classical
  by_cases hed : E x d
  · exact hed
  exfalso
  obtain ⟨f,hf,hi,hj,hk⟩ := choose_three c hInv.1 i j k hij hik hjk a b d ha hb hd
  have hout : ∀ l, x ≠ f l := by
    intro l h
    have hl := hf l
    rw [← h, hx] at hl
    contradiction
  exact hbad f (hInv.2.2 f hf) x hout i j k hij hik hjk
    (by simpa [hi] using hea) (by simpa [hj] using heb) (by simpa [hk] using hed)

-- If an outside vertex meets two color blocks, it is complete to the union.
theorem two_blocks_complete (E : Fin n -> Fin n -> Prop) (P : Config n r -> Prop)
    (c : Coloring n r) (hInv : Invariant E P c) (hbad : PartialForbidden E P)
    (hr : 3 ≤ r) (x : Fin n) (hx : c x = none)
    (i j : Fin r) (hij : i ≠ j) (a b : Fin n)
    (ha : c a = some i) (hb : c b = some j) (hea : E x a) (heb : E x b) :
    ∀ d k, c d = some k -> E x d := by
  intro d k hd
  by_cases hki : k = i
  · obtain ⟨l,hli,hlj⟩ := third_index hr i j
    obtain ⟨e,he⟩ := hInv.1 l
    have hee := third_complete E P c hInv hbad x hx i j l hij hli.symm hlj.symm a b e ha hb he hea heb
    exact third_complete E P c hInv hbad x hx j l k hlj.symm (hki ▸ hij.symm) (hki ▸ hli) b e d hb he hd heb hee
  · by_cases hkj : k = j
    · obtain ⟨l,hli,hlj⟩ := third_index hr i j
      obtain ⟨e,he⟩ := hInv.1 l
      have hee := third_complete E P c hInv hbad x hx i j l hij hli.symm hlj.symm a b e ha hb he hea heb
      exact third_complete E P c hInv hbad x hx i l k hli.symm (hkj ▸ hij) (hkj ▸ hlj) a e d ha he hd hea hee
    · exact third_complete E P c hInv hbad x hx i j k hij (fun h => hki h.symm) (fun h => hkj h.symm) a b d ha hb hd hea heb

-- Adding one vertex to its unique neighboring block preserves every
-- transversal, using exactly the one-neighbor slide hypothesis.
theorem extend_invariant (E : Fin n -> Fin n -> Prop) (P : Config n r -> Prop)
    (hsym : ∀ x y, E x y -> E y x) (hslide : SlideClosed E P)
    (c : Coloring n r) (hInv : Invariant E P c)
    (x : Fin n) (i : Fin r) (hext : Extension E c x i) :
    Invariant E P (AddColor c x i) := by
  obtain ⟨hx,⟨a,ha,hea⟩,hother⟩ := hext
  refine ⟨?_,?_,?_⟩
  · intro j
    obtain ⟨y,hy⟩ := hInv.1 j
    have hne : y ≠ x := by intro h; rw [h,hx] at hy; contradiction
    exact ⟨y,by simp [AddColor,hne,hy]⟩
  · intro y z j k hy hz hjk he
    by_cases h_y : y = x
    · by_cases h_z : z = x
      · have hj : i = j := by simpa [AddColor,h_y] using hy
        have hk : i = k := by simpa [AddColor,h_z] using hz
        exact hjk (hj.symm.trans hk)
      · have hj : i = j := by simpa [AddColor,h_y] using hy
        have hz' : c z = some k := by simpa [AddColor,h_z] using hz
        exact hother z k hz' (fun h => hjk (hj.symm.trans h.symm)) (h_y ▸ he)
    · have hy' : c y = some j := by simpa [AddColor,h_y] using hy
      by_cases h_z : z = x
      · have hk : i = k := by simpa [AddColor,h_z] using hz
        exact hother y j hy' (fun h => hjk (h.trans hk)) (h_z ▸ hsym y z he)
      · have hz' : c z = some k := by simpa [AddColor,h_z] using hz
        exact hInv.2.1 y z j k hy' hz' hjk he
  · intro f hf
    by_cases hfi : f i = x
    · let g := Replace f i a
      have hg : Transversal c g := by
        intro j
        by_cases hji : j = i
        · simpa [g,Replace,hji] using ha
        · have hj := hf j
          have hjx : f j ≠ x := by
            intro h
            have hij : i = j := by simpa [AddColor,h] using hj
            exact hji hij.symm
          have hj' : c (f j) = some j := by simpa [AddColor,hjx] using hj
          simpa [g,Replace,hji] using hj'
      have hout : ∀ j, x ≠ g j := by
        intro j h
        have hgj := hg j
        rw [← h,hx] at hgj
        contradiction
      have hgi : g i = a := by simp [g,Replace]
      have hh := hslide g (hInv.2.2 g hg) x i hout (by simpa [hgi] using hea)
        (fun j hji => hother (g j) j (hg j) hji)
      have heq : Replace g i x = f := by
        funext j
        by_cases hji : j = i
        · simp [Replace,hji,hfi]
        · simp [Replace,g,hji]
      exact heq ▸ hh
    · apply hInv.2.2 f
      intro j
      have hj := hf j
      have hjx : f j ≠ x := by
        intro h
        have hij : i = j := by simpa [AddColor,h] using hj
        exact hfi (hij ▸ h)
      simpa [AddColor,hjx] using hj

-- At a stable coloring, meeting any colored vertex means meeting two
-- distinct blocks (otherwise extension is possible), hence meeting all.
theorem stable_module (E : Fin n -> Fin n -> Prop) (P : Config n r -> Prop)
    (hr : 3 ≤ r) (hbad : PartialForbidden E P) (c : Coloring n r)
    (hInv : Invariant E P c) (hstable : ¬ ∃ x i, Extension E c x i) :
    DisconnectedModule E c := by
  classical
  refine ⟨hInv.1,hInv.2.1,?_⟩
  intro x hx
  by_cases hmeet : ∃ a i, c a = some i ∧ E x a
  · obtain ⟨a,i,ha,hea⟩ := hmeet
    have htwo : ∃ b j, c b = some j ∧ j ≠ i ∧ E x b := by
      by_cases h : ∃ b j, c b = some j ∧ j ≠ i ∧ E x b
      · exact h
      · exfalso
        apply hstable
        refine ⟨x,i,hx,⟨a,ha,hea⟩,?_⟩
        intro b j hb hji heb
        exact h ⟨b,j,hb,hji,heb⟩
    obtain ⟨b,j,hb,hji,heb⟩ := htwo
    exact Or.inl (two_blocks_complete E P c hInv hbad hr x hx i j hji.symm a b ha hb hea heb)
  · exact Or.inr (fun a i ha hea => hmeet ⟨a,i,ha,hea⟩)

-- Finite growth, with the exact list of uncolored vertices as the measure.
theorem grow_to_module (E : Fin n -> Fin n -> Prop) (P : Config n r -> Prop)
    (hr : 3 ≤ r) (hsym : ∀ x y, E x y -> E y x)
    (hbad : PartialForbidden E P) (hslide : SlideClosed E P)
    (c : Coloring n r) (hInv : Invariant E P c)
    (U : List (Fin n)) (hU : U.Nodup) (hmatch : ∀ x, x ∈ U ↔ c x = none) :
    ∃ d : Coloring n r, DisconnectedModule E d := by
  classical
  by_cases hext : ∃ x i, Extension E c x i
  · obtain ⟨x,i,h⟩ := hext
    have hx : x ∈ U := (hmatch x).mpr h.1
    have hnext : ∀ y, y ∈ U.erase x ↔ AddColor c x i y = none := by
      intro y
      rw [hU.mem_erase_iff]
      by_cases hy : y = x
      · simp [hy,AddColor]
      · simp [hy,AddColor,hmatch y]
    exact grow_to_module E P hr hsym hbad hslide (AddColor c x i)
      (extend_invariant E P hsym hslide c hInv x i h)
      (U.erase x) (hU.erase x) hnext
  · exact ⟨c,stable_module E P hr hbad c hInv hext⟩
termination_by U.length
decreasing_by
  rw [List.length_erase_of_mem hx]
  have hp : 0 < U.length := by
    cases U with
    | nil => simp at hx
    | cons => simp
  omega

-- Singleton initialization from an injective independent configuration.
noncomputable def initialColor (t : Config n r) : Coloring n r := fun x =>
  @dite (Option (Fin r)) (∃ i, t i = x) (Classical.propDecidable _)
    (fun h => some (Classical.choose h)) (fun _ => none)

theorem initialColor_spec (t : Config n r)
    (hinj : ∀ i j, t i = t j -> i = j) (x : Fin n) (i : Fin r) :
    initialColor t x = some i ↔ x = t i := by
  classical
  unfold initialColor
  by_cases h : ∃ j, t j = x
  · rw [dite_eq_left h]
    simp only [Option.some.injEq]
    have he := Classical.choose_spec h
    constructor
    · intro hi
      rw [hi] at he
      exact he.symm
    · intro hi
      exact hinj _ _ (he.trans hi)
  · rw [dite_eq_right h]
    constructor
    · intro h'; contradiction
    · intro h'; exact False.elim (h ⟨i,h'.symm⟩)

theorem initial_invariant (E : Fin n -> Fin n -> Prop) (P : Config n r -> Prop)
    (t : Config n r) (hinj : ∀ i j, t i = t j -> i = j)
    (hind : ∀ i j, i ≠ j -> ¬ E (t i) (t j)) (ht : P t) :
    Invariant E P (initialColor t) := by
  refine ⟨?_,?_,?_⟩
  · intro i
    exact ⟨t i,(initialColor_spec t hinj (t i) i).mpr rfl⟩
  · intro x y i j hx hy hij
    rw [(initialColor_spec t hinj x i).mp hx, (initialColor_spec t hinj y j).mp hy]
    exact hind i j hij
  · intro f hf
    have he : f = t := funext (fun i => (initialColor_spec t hinj (f i) i).mp (hf i))
    exact he.symm ▸ ht

-- This is the complete finite propagation lemma used in the characteristic-2
-- proof.  The nonempty blocks certify a disconnected module of the graph.
theorem independent_slide_module (E : Fin n -> Fin n -> Prop) (P : Config n r -> Prop)
    (hr : 3 ≤ r) (hsym : ∀ x y, E x y -> E y x)
    (hbad : PartialForbidden E P) (hslide : SlideClosed E P)
    (t : Config n r) (hinj : ∀ i j, t i = t j -> i = j)
    (hind : ∀ i j, i ≠ j -> ¬ E (t i) (t j)) (ht : P t) :
    ∃ d : Coloring n r, DisconnectedModule E d := by
  let c := initialColor t
  let U := (List.finRange n).filter (fun x => (c x).isNone)
  apply grow_to_module E P hr hsym hbad hslide c (initial_invariant E P t hinj hind ht) U
  · exact (List.nodup_finRange n).filter _
  · intro x
    simp [U,List.mem_filter,List.mem_finRange]

#print axioms choose_three
#print axioms two_blocks_complete
#print axioms extend_invariant
#print axioms stable_module
#print axioms grow_to_module
#print axioms independent_slide_module
end AntipodalModule93
