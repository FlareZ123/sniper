import AntipodalModule93

namespace DominatingFlex93
open AntipodalModule93

-- The stronger invariant-bearing version is useful when additional
-- restrictions must hold for every representative of the final module.
theorem grow_with_invariant (E : Fin n -> Fin n -> Prop) (P : Config n r -> Prop)
    (hr : 3 ≤ r) (hsym : ∀ x y, E x y -> E y x)
    (hbad : PartialForbidden E P) (hslide : SlideClosed E P)
    (c : Coloring n r) (hInv : Invariant E P c)
    (U : List (Fin n)) (hU : U.Nodup) (hmatch : ∀ x, x ∈ U ↔ c x = none) :
    ∃ d : Coloring n r, DisconnectedModule E d ∧ Invariant E P d := by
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
    exact grow_with_invariant E P hr hsym hbad hslide (AddColor c x i)
      (extend_invariant E P hsym hslide c hInv x i h)
      (U.erase x) (hU.erase x) hnext
  · exact ⟨c,stable_module E P hr hbad c hInv hext,hInv⟩
termination_by U.length
decreasing_by
  rw [List.length_erase_of_mem hx]
  have hp : 0 < U.length := by
    cases U with
    | nil => simp at hx
    | cons => simp
  omega

theorem slide_module_invariant (E : Fin n -> Fin n -> Prop) (P : Config n r -> Prop)
    (hr : 3 ≤ r) (hsym : ∀ x y, E x y -> E y x)
    (hbad : PartialForbidden E P) (hslide : SlideClosed E P)
    (t : Config n r) (hinj : ∀ i j, t i = t j -> i = j)
    (hind : ∀ i j, i ≠ j -> ¬ E (t i) (t j)) (ht : P t) :
    ∃ d : Coloring n r, DisconnectedModule E d ∧ Invariant E P d := by
  let c := initialColor t
  let U := (List.finRange n).filter (fun x => (c x).isNone)
  apply grow_with_invariant E P hr hsym hbad hslide c (initial_invariant E P t hinj hind ht) U
  · exact (List.nodup_finRange n).filter _
  · intro x
    simp [U,List.mem_filter,List.mem_finRange]

theorem choose_one (c : Coloring n r) (hfull : ∀ i, ∃ y, c y = some i)
    (i : Fin r) (a : Fin n) (ha : c a = some i) :
    ∃ f, Transversal c f ∧ f i = a := by
  classical
  let base : Config n r := fun j => Classical.choose (hfull j)
  have hb : Transversal c base := fun j => Classical.choose_spec (hfull j)
  refine ⟨Replace base i a, ?_, by simp [Replace]⟩
  intro j
  by_cases hj : j = i
  · simpa [Replace,hj] using ha
  · simpa [Replace,hj] using hb j

-- Here mark means a flexible edge to the root, and F means a flexible
-- interpair adjacency. E is the union of crossed base signs and F.
-- The output is a disconnected module with no mandatory link leaving it.
theorem flexible_module (E F : Fin n -> Fin n -> Prop) (mark : Fin n -> Prop)
    (P : Config n r -> Prop) (hr : 3 ≤ r) (hsym : ∀ x y, E x y -> E y x)
    (hF : ∀ x y, F x y -> E x y)
    (hbad : PartialForbidden E P) (hslide : SlideClosed E P)
    (hmark : ∀ f, P f -> ∀ i, ¬ mark (f i))
    (hflex : ∀ f, P f -> ∀ x, (∀ i, x ≠ f i) ->
       (∀ i, E x (f i)) -> (∃ i, F x (f i)) -> False)
    (t : Config n r) (hinj : ∀ i j, t i = t j -> i = j)
    (hind : ∀ i j, i ≠ j -> ¬ E (t i) (t j)) (ht : P t) :
    ∃ c : Coloring n r, DisconnectedModule E c ∧
      (∀ y i, c y = some i -> ¬ mark y) ∧
      (∀ x y i, c x = none -> c y = some i -> ¬ F x y) := by
  obtain ⟨c,hm,hi⟩ := slide_module_invariant E P hr hsym hbad hslide t hinj hind ht
  refine ⟨c,hm,?_,?_⟩
  · intro y i hy hyMark
    obtain ⟨f,hf,hfi⟩ := choose_one c hi.1 i y hy
    exact hmark f (hi.2.2 f hf) i (by simpa [hfi] using hyMark)
  · intro x y i hx hy hxy
    obtain ⟨f,hf,hfi⟩ := choose_one c hi.1 i y hy
    have hout : ∀ j, x ≠ f j := by
      intro j he
      have hh := hf j
      rw [← he,hx] at hh
      contradiction
    cases hm.2.2 x hx with
    | inl hAll =>
      exact hflex f (hi.2.2 f hf) x hout (fun j => hAll (f j) j (hf j))
        ⟨i,by simpa [hfi] using hxy⟩
    | inr hNone => exact hNone y i hy (hF x y hxy)

-- Translate a marked-module certificate to the actual sign switch. The
-- root is omitted from the Fin n vertices and its base signs are all zero.
def UnionEdge (sigma : Fin n -> Fin n -> Bool) (F : Fin n -> Fin n -> Prop)
    (x y : Fin n) : Prop := sigma x y = true ∨ F x y

def Crossing (sigma : Fin n -> Fin n -> Bool) (F : Fin n -> Fin n -> Prop)
    (s : Fin n -> Bool) (x y : Fin n) : Prop :=
    Bool.xor (Bool.xor (sigma x y) (s x)) (s y) = true ∨ F x y

theorem module_switch (sigma : Fin n -> Fin n -> Bool) (F : Fin n -> Fin n -> Prop)
    (mark : Fin n -> Prop) (c : Coloring n r) (hr : 1 ≤ r)
    (hm : DisconnectedModule (UnionEdge sigma F) c)
    (hmark : ∀ y i, c y = some i -> ¬ mark y)
    (hF : ∀ x y i, c x = none -> c y = some i -> ¬ F x y) :
    ∃ s : Fin n -> Bool,
      (∀ y i, c y = some i -> s y = false ∧ ¬ mark y) ∧
      (∀ x y i, c x = none -> c y = some i -> ¬ Crossing sigma F s x y) ∧
      (∀ x y i j, c x = some i -> c y = some j -> i ≠ j -> ¬ Crossing sigma F s x y) := by
  classical
  let i0 : Fin r := ⟨0,by omega⟩
  obtain ⟨w,hw⟩ := hm.1 i0
  let s : Fin n -> Bool := fun x => if (c x).isNone then sigma x w else false
  have hunflip : ∀ y i, c y = some i -> s y = false := by
    intro y i hy
    simp [s,hy]
  refine ⟨s,fun y i hy => ⟨hunflip y i hy,hmark y i hy⟩,?_,?_⟩
  · intro x y i hx hy hcross
    have hfxw := hF x w i0 hx hw
    have hfxy := hF x y i hx hy
    have hsx : s x = sigma x w := by simp [s,hx]
    have hsy := hunflip y i hy
    have heq : sigma x y = sigma x w := by
      cases hm.2.2 x hx with
      | inl hAll =>
        have h1 := hAll y i hy
        have h2 := hAll w i0 hw
        have ht1 : sigma x y = true := h1.resolve_right hfxy
        have ht2 : sigma x w = true := h2.resolve_right hfxw
        exact ht1.trans ht2.symm
      | inr hNone =>
        have h1 := hNone y i hy
        have h2 := hNone w i0 hw
        have hf1 : sigma x y = false := by cases h : sigma x y <;> simp_all [UnionEdge]
        have hf2 : sigma x w = false := by cases h : sigma x w <;> simp_all [UnionEdge]
        exact hf1.trans hf2.symm
    unfold Crossing at hcross
    rw [hsx,hsy,heq] at hcross
    simp [hfxy] at hcross
  · intro x y i j hx hy hij hcross
    have hne := hm.2.1 x y i j hx hy hij
    unfold Crossing at hcross
    rw [hunflip x i hx,hunflip y j hy] at hcross
    simp at hcross
    exact hne hcross

#print axioms grow_with_invariant
#print axioms slide_module_invariant
#print axioms flexible_module
#print axioms module_switch
end DominatingFlex93
