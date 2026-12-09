import Std

namespace PhaseRectangleAgent4

abbrev Word := List Bool

def pref (u v : Word) : Prop := Exists fun w => v = u ++ w

def comp (u v : Word) : Prop := pref u v \/ pref v u

def sep {I : Type} (L R : I -> Word) : Prop :=
  forall i j, i ≠ j -> Not (comp (L i) (L j) /\ comp (R i) (R j))


theorem pref_nil (v : Word) : pref [] v := by
  exact ⟨v, by simp⟩

theorem comp_cons (b : Bool) (u v : Word) : comp (b::u) (b::v) ↔ comp u v := by
  have p (u v : Word) : pref (b::u) (b::v) ↔ pref u v := by
    constructor
    · rintro ⟨w, hw⟩
      exact ⟨w, by simpa using hw⟩
    · rintro ⟨w, hw⟩
      exact ⟨w, by simp [hw]⟩
  unfold comp
  rw [p, p]

theorem comp_cons_head {b c : Bool} {u v : Word} (h : comp (b::u) (c::v)) : b = c := by
  rcases h with ⟨w, hw⟩ | ⟨w, hw⟩
  · have hh : c = b := by simpa using congrArg List.head? hw
    exact hh.symm
  · simpa using congrArg List.head? hw

def packing {I : Type} (L R : I -> Word) : Prop :=
  ∃ P : I -> Word,
    (∀ i, (P i).length = (L i).length + (R i).length ∧
          (P i).count true = (L i).count true + (R i).count true) ∧
    (∀ i j, i ≠ j -> ¬ comp (P i) (P j))

theorem packing_swap {I : Type} {L R : I -> Word} : packing R L -> packing L R := by
  rintro ⟨P, hm, hp⟩
  refine ⟨P, ?_, hp⟩
  intro i
  simpa [Nat.add_comm] using hm i

theorem sep_swap {I : Type} {L R : I -> Word} : sep L R -> sep R L := by
  intro h i j hij hc
  exact h i j hij ⟨hc.2, hc.1⟩

theorem split_left {n : Nat}
    (ih : ∀ (I : Type) (L R : I -> Word),
      (∀ i, (L i).length + (R i).length ≤ n) -> sep L R -> packing L R)
    {I : Type} (L R : I -> Word)
    (hb : ∀ i, (L i).length + (R i).length ≤ n+1)
    (hs : sep L R) (hn : ∀ i, L i ≠ []) : packing L R := by
  classical
  have hex : ∀ i, ∃ b, (L i).head? = some b := by
    intro i
    cases h : L i with
    | nil => exact False.elim (hn i h)
    | cons b tail => exact ⟨b, rfl⟩
  let J (b : Bool) := {i : I // (L i).head? = some b}
  have hcons (b : Bool) (i : J b) : L i.val = b :: (L i.val).tail := by
    have hi := i.property
    cases hh : L i.val with
    | nil => simp [hh] at hi
    | cons c tail => simp [hh] at hi; simp [hi]
  have hpack (b : Bool) : packing (fun i : J b => (L i.val).tail) (fun i : J b => R i.val) := by
    apply ih
    · intro i
      have hh := hb i.val
      have hc := congrArg List.length (hcons b i)
      simp only [List.length_cons] at hc
      omega
    · intro i j hij hc
      have hne : i.val ≠ j.val := fun h => hij (Subtype.ext h)
      apply hs i.val j.val hne
      refine ⟨?_, hc.2⟩
      rw [hcons b i, hcons b j]
      exact (comp_cons b _ _).mpr hc.1
  let P (b : Bool) : J b -> Word := Classical.choose (hpack b)
  have hm (b : Bool) := (Classical.choose_spec (hpack b)).1
  have hp (b : Bool) := (Classical.choose_spec (hpack b)).2
  let bOf (i : I) := Classical.choose (hex i)
  let ji (i : I) : J (bOf i) := ⟨i, Classical.choose_spec (hex i)⟩
  let out (i : I) := bOf i :: P (bOf i) (ji i)
  refine ⟨out, ?_, ?_⟩
  · intro i
    have hh := hm (bOf i) (ji i)
    change (P (bOf i) (ji i)).length = (L i).tail.length + (R i).length ∧
      (P (bOf i) (ji i)).count true = (L i).tail.count true + (R i).count true at hh
    have hc := hcons (bOf i) (ji i)
    change L i = bOf i :: (L i).tail at hc
    constructor
    · simp [out, hh.1]
      have hlen := congrArg List.length hc
      simp at hlen
      omega
    · change (bOf i :: P (bOf i) (ji i)).count true = (L i).count true + (R i).count true
      have hcount := congrArg (fun w : Word => w.count true) hc
      simp only [List.count_cons] at hcount ⊢
      rw [hh.2]
      omega
  · have aux (b c : Bool) (x : J b) (y : J c) (hne : x.val ≠ y.val) :
        ¬ comp (b :: P b x) (c :: P c y) := by
      intro hc
      have hhead : b = c := comp_cons_head hc
      subst c
      exact hp b x y (fun h => hne (congrArg Subtype.val h))
        ((comp_cons b _ _).mp hc)
    intro i j hij
    exact aux (bOf i) (bOf j) (ji i) (ji j) hij

theorem rectangle_packing (n : Nat) : ∀ (I : Type) (L R : I -> Word),
    (∀ i, (L i).length + (R i).length ≤ n) -> sep L R -> packing L R := by
  induction n with
  | zero =>
    intro I L R hb hs
    have hnil (i : I) : L i = [] ∧ R i = [] := by
      have h := hb i
      have hL : (L i).length = 0 := by omega
      have hR : (R i).length = 0 := by omega
      exact ⟨List.length_eq_zero_iff.mp hL, List.length_eq_zero_iff.mp hR⟩
    refine ⟨fun _ => [], ?_, ?_⟩
    · intro i; simp [(hnil i).1, (hnil i).2]
    · intro i j hij
      exfalso
      exact hs i j hij ⟨Or.inl (by rw [(hnil i).1]; exact pref_nil _),
        Or.inl (by rw [(hnil i).2]; exact pref_nil _)⟩
  | succ n ih =>
    intro I L R hb hs
    classical
    by_cases hfull : ∃ i, L i = [] ∧ R i = []
    · obtain ⟨i, hiL, hiR⟩ := hfull
      have heq : ∀ j, j = i := by
        intro j
        by_cases hn : j = i
        · exact hn
        · exact False.elim (hs j i hn ⟨Or.inr (by rw [hiL]; exact pref_nil _),
            Or.inr (by rw [hiR]; exact pref_nil _)⟩)
      refine ⟨fun _ => [], ?_, ?_⟩
      · intro j; rw [heq j]; simp [hiL, hiR]
      · intro i j hij; exact False.elim (hij ((heq i).trans (heq j).symm))
    · by_cases hL : ∀ i, L i ≠ []
      · exact split_left ih L R hb hs hL
      · have hR : ∀ i, R i ≠ [] := by
          intro i hi
          obtain ⟨j, hj⟩ := Classical.not_forall.mp hL
          have hj : L j = [] := Classical.not_not.mp hj
          have hij : i ≠ j := by
            intro heq; subst i; exact hfull ⟨j, hj, hi⟩
          exact hs i j hij ⟨Or.inr (by rw [hj]; exact pref_nil _),
            Or.inl (by rw [hi]; exact pref_nil _)⟩
        apply packing_swap
        apply split_left ih R L
        · intro i; simpa [Nat.add_comm] using hb i
        · exact sep_swap hs
        · exact hR

-- A pair of different outgoing phases and a pair of different incoming phases
-- can be joined in either order across a sufficiently long a-run.
def align {r : Nat} (a b c d : Fin r) : Prop :=
  ∃ k : Fin r,
    (((a.val+c.val)%r = k.val ∧ (b.val+d.val)%r = k.val) ∨
     ((a.val+d.val)%r = k.val ∧ (b.val+c.val)%r = k.val))

theorem align_two : ∀ a b c d : Fin 2, a ≠ b → c ≠ d → align a b c d := by
  unfold align; decide

theorem align_three : ∀ a b c d : Fin 3, a ≠ b → c ≠ d → align a b c d := by
  unfold align; decide

def rowFunctional {I : Type} {r : Nat} (R : I → Fin r → Fin r → Prop) : Prop :=
  ∀ u i a b, R u i a → R u i b → a = b

def colFunctional {I : Type} {r : Nat} (R : I → Fin r → Fin r → Prop) : Prop :=
  ∀ u i a b, R u a i → R u b i → a = b

theorem global_orientation {I : Type} {r : Nat} (R : I → Fin r → Fin r → Prop)
    (ha : ∀ a b c d : Fin r, a ≠ b → c ≠ d → align a b c d)
    (hcollision : ∀ u v i j a b c d, a ≠ b → c ≠ d →
        R u i a → R u i b → R v c j → R v d j → align a b c d → False) :
    rowFunctional R ∨ colFunctional R := by
  classical
  by_cases hr : rowFunctional R
  · exact Or.inl hr
  · right
    intro v j c d hc hd
    by_cases hcd : c = d
    · exact hcd
    · exfalso
      apply hr
      intro u i a b h1 h2
      by_cases hab : a = b
      · exact hab
      · exact False.elim (hcollision u v i j a b c d hab hcd h1 h2 hc hd (ha a b c d hab hcd))

theorem pow_stock (k : Nat) : 2^(k+4) > 2*(k+4)+4 := by
  induction k with
  | zero => decide
  | succ k ih =>
    have h : 2^(k+1+4) = 2^(k+4)*2 := by
      rw [show k+1+4 = (k+4)+1 by omega, Nat.pow_succ]
    rw [show k+1+4 = k.succ+4 by rfl] at h
    rw [h]
    omega

theorem first_negative_window (s e : Nat) (he : e ≥ 5)
    (hs : e < s) (hstock : 2^(s-e-1) ≤ s+2) : s < 2*e := by
  by_cases h : s < 2*e
  · exact h
  · have hd : s-e-1 ≥ 4 := by omega
    obtain ⟨k, hk⟩ : ∃ k : Nat, s-e-1 = k+4 := ⟨s-e-1-4, by omega⟩
    have hp := pow_stock k
    rw [← hk] at hp
    omega

#print axioms rectangle_packing
#print axioms align_two
#print axioms align_three
#print axioms global_orientation
#print axioms first_negative_window

end PhaseRectangleAgent4
