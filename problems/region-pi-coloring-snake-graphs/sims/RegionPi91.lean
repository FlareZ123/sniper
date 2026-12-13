import Std

namespace RegionPi91

-- All sets below are predicates. Images are literal color sets, not multisets.
def Img {V C : Type} (c : V → C) (A : V → Prop) (b : C) : Prop :=
  ∃ x, A x ∧ c x = b

def EqSet {V : Type} (A B : V → Prop) : Prop := ∀ x, A x ↔ B x

def Valid {V C : Type} (adj : V → V → Prop) (N : V → V → Prop)
    (c : V → C) : Prop :=
  (∀ x y, adj x y → c x ≠ c y) ∧
  (∀ x y, EqSet (Img c (N x)) (Img c (N y)) → EqSet (N x) (N y))

def Injective {V C : Type} (c : V → C) : Prop := ∀ ⦃x y⦄, c x = c y → x = y

def merge {V : Type} [DecidableEq V] (u v x : V) : V := if x = u then v else x

theorem merge_factors {V C : Type} [DecidableEq V] (c : V → C)
    {u v : V} (h : c u = c v) (x : V) : c (merge u v x) = c x := by
  by_cases hx : x = u
  · subst x; simpa [merge] using h.symm
  · simp [merge, hx]

theorem valid_merge_of_equal {V C : Type} [DecidableEq V]
    {adj N : V → V → Prop} {c : V → C} (hc : Valid adj N c)
    {u v : V} (h : c u = c v) : Valid adj N (merge u v) := by
  constructor
  · intro x y he hxy
    exact hc.1 x y he (by rw [← merge_factors c h x, ← merge_factors c h y, hxy])
  · intro x y hxy
    apply hc.2 x y
    intro b
    constructor
    · rintro ⟨z, hz, rfl⟩
      obtain ⟨w, hw, hEq⟩ := (hxy (merge u v z)).mp ⟨z, hz, rfl⟩
      exact ⟨w, hw, by rw [← merge_factors c h w, hEq, merge_factors c h z]⟩
    · rintro ⟨z, hz, rfl⟩
      obtain ⟨w, hw, hEq⟩ := (hxy (merge u v z)).mpr ⟨z, hz, rfl⟩
      exact ⟨w, hw, by rw [← merge_factors c h w, hEq, merge_factors c h z]⟩

theorem injective_iff_all_merges_invalid {V : Type} [DecidableEq V]
    (adj N : V → V → Prop) :
    (∀ c : V → V, Valid adj N c → Injective c) ↔
    (∀ u v : V, u ≠ v → ¬ Valid adj N (merge u v)) := by
  constructor
  · intro h u v huv hm
    apply huv (h (merge u v) hm _)
    simp [merge, Ne.symm huv]
  · intro h c hc x y hxy
    by_cases hne : x = y
    · exact hne
    · exact False.elim (h x y hne (valid_merge_of_equal hc hxy))

-- An exact image-collision test, directly in terms of the two sets.
theorem merge_image_iff {V : Type} [DecidableEq V] {u v : V} (huv : u ≠ v)
    (A B : V → Prop) :
    EqSet (Img (merge u v) A) (Img (merge u v) B) ↔
    ((∀ x, x ≠ u → x ≠ v → (A x ↔ B x)) ∧
      ((A u ∨ A v) ↔ (B u ∨ B v))) := by
  have off (P : V → Prop) (x : V) (hu : x ≠ u) (hv : x ≠ v) :
      Img (merge u v) P x ↔ P x := by
    constructor
    · rintro ⟨z, hz, he⟩
      by_cases h : z = u
      · subst z; simp [merge, Ne.symm hv] at he
      · simp [merge, h] at he; simpa [he] using hz
    · intro h; exact ⟨x, h, by simp [merge, hu]⟩
  have atV (P : V → Prop) : Img (merge u v) P v ↔ (P u ∨ P v) := by
    constructor
    · rintro ⟨z, hz, he⟩
      by_cases h : z = u
      · exact Or.inl (h ▸ hz)
      · simp [merge, h] at he; exact Or.inr (he ▸ hz)
    · rintro (h | h)
      · exact ⟨u, h, by simp [merge]⟩
      · exact ⟨v, h, by simp [merge, Ne.symm huv]⟩
  have atU (P : V → Prop) : ¬ Img (merge u v) P u := by
    rintro ⟨z, _, he⟩
    by_cases h : z = u
    · subst z; simp [merge, Ne.symm huv] at he
    · simp [merge, h] at he
  constructor
  · intro h
    exact ⟨fun x hu hv => (off A x hu hv).symm.trans ((h x).trans (off B x hu hv)),
      (atV A).symm.trans ((h v).trans (atV B))⟩
  · rintro ⟨ho, hp⟩ x
    by_cases hu : x = u
    · subst x; exact iff_of_false (atU A) (atU B)
    by_cases hv : x = v
    · subst x; exact (atV A).trans (hp.trans (atV B).symm)
    · exact (off A x hu hv).trans ((ho x hu hv).trans (off B x hu hv).symm)

#print axioms valid_merge_of_equal
#print axioms injective_iff_all_merges_invalid
#print axioms merge_image_iff

-- Star forest: E is the leaf/edge index, I the center index, parent maps
-- each leaf to its center. C indexes the non-hub colors and the private leaves.
inductive Vertex (C I E : Type) where
  | hub : Vertex C I E
  | privateLeaf : C → Vertex C I E
  | center : I → Vertex C I E
  | leaf : E → Vertex C I E
  deriving DecidableEq

open Vertex

def Adj {C I E : Type} (parent : E → I) : Vertex C I E → Vertex C I E → Prop
  | .hub, .privateLeaf _ => True
  | .privateLeaf _, .hub => True
  | .hub, .center _ => True
  | .center _, .hub => True
  | .center i, .leaf e => parent e = i
  | .leaf e, .center i => parent e = i
  | _, _ => False

def Nhood {C I E : Type} (parent : E → I) (x y : Vertex C I E) : Prop :=
  y = x ∨ Adj parent x y

def pair {C : Type} (a b : C) (x : C) : Prop := x = a ∨ x = b

def harmonious {C I E : Type} (parent : E → I) (p : I → C) (q : E → C) : Prop :=
  (∀ e, p (parent e) ≠ q e) ∧
  (∀ e f, EqSet (pair (p (parent e)) (q e)) (pair (p (parent f)) (q f)) → e = f)

def paint {C I E : Type} (p : I → C) (q : E → C) : Vertex C I E → Option C
  | .hub => none
  | .privateLeaf b => some b
  | .center i => some (p i)
  | .leaf e => some (q e)

def Sign {C I E : Type} (parent : E → I) (c : Vertex C I E → Option C)
    (v : Vertex C I E) (b : Option C) : Prop := Img c (Nhood parent v) b

theorem hub_sign {C I E : Type} (parent : E → I) (p : I → C) (q : E → C)
    (b : Option C) : Sign parent (paint p q) .hub b := by
  cases b with
  | none => exact ⟨.hub, Or.inl rfl, rfl⟩
  | some b => exact ⟨.privateLeaf b, Or.inr trivial, rfl⟩

theorem private_sign {C I E : Type} (parent : E → I) (p : I → C) (q : E → C)
    (a : C) (b : Option C) :
    Sign parent (paint p q) (.privateLeaf a) b ↔ b = none ∨ b = some a := by
  constructor
  · rintro ⟨w, hw, hc⟩
    rcases hw with rfl | ha
    · exact Or.inr hc.symm
    · cases w <;> simp_all [Adj, paint]
  · rintro (rfl | rfl)
    · exact ⟨.hub, Or.inr trivial, rfl⟩
    · exact ⟨.privateLeaf a, Or.inl rfl, rfl⟩

theorem leaf_sign {C I E : Type} (parent : E → I) (p : I → C) (q : E → C)
    (e : E) (b : Option C) :
    Sign parent (paint p q) (.leaf e) b ↔ b = some (p (parent e)) ∨ b = some (q e) := by
  constructor
  · rintro ⟨w, hw, hc⟩
    rcases hw with rfl | ha
    · exact Or.inr hc.symm
    · cases w <;> simp_all [Adj, paint]
  · rintro (rfl | rfl)
    · exact ⟨.center (parent e), Or.inr rfl, rfl⟩
    · exact ⟨.leaf e, Or.inl rfl, rfl⟩

theorem center_sign {C I E : Type} (parent : E → I) (p : I → C) (q : E → C)
    (i : I) (b : Option C) : Sign parent (paint p q) (.center i) b ↔
    b = none ∨ b = some (p i) ∨ ∃ e, parent e = i ∧ b = some (q e) := by
  constructor
  · rintro ⟨w, hw, hc⟩
    rcases hw with rfl | ha
    · exact Or.inr (Or.inl hc.symm)
    · cases w with
      | hub => exact Or.inl hc.symm
      | privateLeaf a => cases ha
      | center j => cases ha
      | leaf e => exact Or.inr (Or.inr ⟨e, ha, hc.symm⟩)
  · rintro (rfl | rfl | ⟨e, he, rfl⟩)
    · exact ⟨.hub, Or.inr trivial, rfl⟩
    · exact ⟨.center i, Or.inl rfl, rfl⟩
    · exact ⟨.leaf e, Or.inr he, rfl⟩

-- Exact full neighborhood distinction for the radius-two construction.
theorem harmonious_to_valid {C I E : Type} (parent : E → I) (p : I → C) (q : E → C)
    (two : ∀ a : C, ∃ b, b ≠ a)
    (nonempty : ∀ i, ∃ e, parent e = i)
    (missing : ∀ i, ∃ b, b ≠ p i ∧ ∀ e, parent e = i → q e ≠ b)
    (h : harmonious parent p q) : Valid (Adj parent) (Nhood parent) (paint p q) := by
  have cenDiff (i j : I)
      (he : EqSet (Sign parent (paint p q) (.center i))
                  (Sign parent (paint p q) (.center j))) : i = j := by
    have H (a : C) :
        (a = p i ∨ ∃ e, parent e = i ∧ a = q e) ↔
        (a = p j ∨ ∃ e, parent e = j ∧ a = q e) := by
      simpa only [center_sign, Option.some_ne_none, Option.some.injEq, false_or] using he (some a)
    by_cases hp : p i = p j
    · obtain ⟨e, he⟩ := nonempty i
      have neq : q e ≠ p j := by
        intro hh; exact h.1 e (by rw [he, hp, hh])
      rcases (H (q e)).mp (Or.inr ⟨e, he, rfl⟩) with hh | ⟨f, hf, hq⟩
      · exact False.elim (neq hh)
      · have ef : e = f := h.2 e f (by intro a; simp [pair, he, hf, hp, hq])
        rw [← he, ← hf, ef]
    · have hpi := (H (p i)).mp (Or.inl rfl)
      have hpj := (H (p j)).mpr (Or.inl rfl)
      rcases hpi with hh | ⟨f, hf, hqf⟩
      · exact False.elim (hp hh)
      rcases hpj with hh | ⟨e, he, hqe⟩
      · exact False.elim (hp hh.symm)
      have ef : e = f := h.2 e f (by
        intro a
        simp [pair, he, hf, ← hqe, ← hqf, or_comm])
      rw [← he, ← hf, ef]
  have cenPriv (i : I) (a : C) :
      ¬ EqSet (Sign parent (paint p q) (.center i))
              (Sign parent (paint p q) (.privateLeaf a)) := by
    intro he
    obtain ⟨e, he'⟩ := nonempty i
    have hi : p i = a := by
      have hh := (he (some (p i))).mp ((center_sign parent p q i _).mpr (Or.inr (Or.inl rfl)))
      simpa only [private_sign, Option.some_ne_none, Option.some.injEq, false_or] using hh
    have hq : q e = a := by
      have hh := (he (some (q e))).mp ((center_sign parent p q i _).mpr (Or.inr (Or.inr ⟨e, he', rfl⟩)))
      simpa only [private_sign, Option.some_ne_none, Option.some.injEq, false_or] using hh
    exact h.1 e (by rw [he', hi, hq])
  have hubCen (i : I) :
      ¬ EqSet (Sign parent (paint p q) .hub) (Sign parent (paint p q) (.center i)) := by
    intro he
    obtain ⟨b, hb, hm⟩ := missing i
    have hh := (he (some b)).mp (hub_sign parent p q _)
    rw [center_sign] at hh
    rcases hh with hh | hh | ⟨e, he, hh⟩
    · cases hh
    · exact hb (Option.some.inj hh)
    · exact hm e he (Option.some.inj hh).symm
  have hubPriv (a : C) :
      ¬ EqSet (Sign parent (paint p q) .hub) (Sign parent (paint p q) (.privateLeaf a)) := by
    intro he
    obtain ⟨b, hb⟩ := two a
    have hh := (he (some b)).mp (hub_sign parent p q _)
    rw [private_sign] at hh
    rcases hh with hh | hh
    · cases hh
    · exact hb (Option.some.inj hh)
  have leafNone (e : E) : ¬ Sign parent (paint p q) (.leaf e) none := by
    rw [leaf_sign]; simp
  have inj : ∀ x y, EqSet (Sign parent (paint p q) x) (Sign parent (paint p q) y) → x = y := by
    intro x y he
    cases x <;> cases y
    case hub.hub => rfl
    case hub.privateLeaf a => exact False.elim (hubPriv a he)
    case hub.center i => exact False.elim (hubCen i he)
    case hub.leaf e => exact False.elim (leafNone e ((he none).mp (hub_sign parent p q none)))
    case privateLeaf.hub a => exact False.elim (hubPriv a (fun b => (he b).symm))
    case privateLeaf.privateLeaf a b =>
      have hh := (he (some a)).mp ((private_sign parent p q a _).mpr (Or.inr rfl))
      have hab : a = b := by simpa only [private_sign, Option.some_ne_none, Option.some.injEq, false_or] using hh
      rw [hab]
    case privateLeaf.center a i => exact False.elim (cenPriv i a (fun b => (he b).symm))
    case privateLeaf.leaf a e => exact False.elim (leafNone e ((he none).mp ((private_sign parent p q a _).mpr (Or.inl rfl))))
    case center.hub i => exact False.elim (hubCen i (fun b => (he b).symm))
    case center.privateLeaf i a => exact False.elim (cenPriv i a he)
    case center.center i j => rw [cenDiff i j he]
    case center.leaf i e => exact False.elim (leafNone e ((he none).mp ((center_sign parent p q i _).mpr (Or.inl rfl))))
    case leaf.hub e => exact False.elim (leafNone e ((he none).mpr (hub_sign parent p q none)))
    case leaf.privateLeaf e a => exact False.elim (leafNone e ((he none).mpr ((private_sign parent p q a _).mpr (Or.inl rfl))))
    case leaf.center e i => exact False.elim (leafNone e ((he none).mpr ((center_sign parent p q i _).mpr (Or.inl rfl))))
    case leaf.leaf e f =>
      have hh : e = f := h.2 e f (by intro b; simpa only [leaf_sign, Option.some.injEq, pair] using he (some b))
      rw [hh]
  constructor
  · intro x y ha
    cases x <;> cases y <;> simp_all [Adj, paint]
    case center.leaf i e => exact fun hh => h.1 e (ha.symm ▸ hh)
    case leaf.center e i => exact fun hh => h.1 e (ha.symm ▸ hh.symm)
  · intro x y he
    rw [inj x y he]
    intro u; rfl

-- The reverse direction allows arbitrary colors on the private leaves;
-- finite pigeonhole implies coverage once their signatures are distinct.
theorem arbitrary_leaf_sign {C I E : Type} (parent : E → I)
    (c : Vertex C I E → Option C) (e : E) (b : Option C) :
    Sign parent c (.leaf e) b ↔
    b = c (.center (parent e)) ∨ b = c (.leaf e) := by
  constructor
  · rintro ⟨w, hw, hc⟩
    rcases hw with rfl | ha
    · exact Or.inr hc.symm
    · cases w <;> simp_all [Adj]
  · rintro (rfl | rfl)
    · exact ⟨.center (parent e), Or.inr rfl, rfl⟩
    · exact ⟨.leaf e, Or.inl rfl, rfl⟩

theorem arbitrary_private_sign {C I E : Type} (parent : E → I)
    (c : Vertex C I E → Option C) (a : C) (b : Option C) :
    Sign parent c (.privateLeaf a) b ↔ b = c .hub ∨ b = c (.privateLeaf a) := by
  constructor
  · rintro ⟨w, hw, hc⟩
    rcases hw with rfl | ha
    · exact Or.inr hc.symm
    · cases w <;> simp_all [Adj]
  · rintro (rfl | rfl)
    · exact ⟨.hub, Or.inr trivial, rfl⟩
    · exact ⟨.privateLeaf a, Or.inl rfl, rfl⟩

theorem private_inj {C I E : Type} (parent : E → I)
    (c : Vertex C I E → Option C) (h : Valid (Adj parent) (Nhood parent) c) :
    Injective (fun a : C => c (.privateLeaf a)) := by
  intro a b hab
  have hn := h.2 (.privateLeaf a) (.privateLeaf b) (by
    intro x
    change Sign parent c (.privateLeaf a) x ↔ Sign parent c (.privateLeaf b) x
    simp [arbitrary_private_sign, hab])
  have hh := (hn (.privateLeaf a)).mp (Or.inl rfl)
  simpa [Nhood, Adj] using hh

theorem valid_to_harmonious {C I E : Type} (parent : E → I)
    (c : Vertex C I E → Option C)
    (h0 : c .hub = none)
    (cover : ∀ a : C, ∃ b : C, c (.privateLeaf b) = some a)
    (h : Valid (Adj parent) (Nhood parent) c) :
    ∃ (p : I → C) (q : E → C), harmonious parent p q := by
  have centerSome (i : I) : ∃ a : C, c (.center i) = some a := by
    have hn := h.1 (.center i) .hub trivial
    cases hc : c (.center i) with
    | none => exact False.elim (hn (hc.trans h0.symm))
    | some a => exact ⟨a, rfl⟩
  have leafSome (e : E) : ∃ a : C, c (.leaf e) = some a := by
    cases hc : c (.leaf e) with
    | some a => exact ⟨a, rfl⟩
    | none =>
      obtain ⟨a, ha⟩ := centerSome (parent e)
      obtain ⟨b, hb⟩ := cover a
      have hn := h.2 (.leaf e) (.privateLeaf b) (by
        intro x
        change Sign parent c (.leaf e) x ↔ Sign parent c (.privateLeaf b) x
        simp [arbitrary_leaf_sign, arbitrary_private_sign, hc, h0, ha, hb, or_comm])
      have hh := (hn (.leaf e)).mp (Or.inl rfl)
      simp [Nhood, Adj] at hh
  let p : I → C := fun i => Classical.choose (centerSome i)
  let q : E → C := fun e => Classical.choose (leafSome e)
  have hp (i : I) : c (.center i) = some (p i) := Classical.choose_spec (centerSome i)
  have hq (e : E) : c (.leaf e) = some (q e) := Classical.choose_spec (leafSome e)
  refine ⟨p, q, ?_, ?_⟩
  · intro e he
    exact h.1 (.center (parent e)) (.leaf e) rfl (by rw [hp, hq, he])
  · intro e f hef
    have hn := h.2 (.leaf e) (.leaf f) (by
      intro b
      change Sign parent c (.leaf e) b ↔ Sign parent c (.leaf f) b
      cases b with
      | none => simp [arbitrary_leaf_sign, hp, hq]
      | some a => simpa [arbitrary_leaf_sign, hp, hq, pair] using hef a)
    have hh := (hn (.leaf e)).mp (Or.inl rfl)
    simpa [Nhood, Adj] using hh

-- The construction is stated as a literal graph-coloring problem.
theorem radius_two_equivalence {C I E : Type} (parent : E → I)
    (two : ∀ a : C, ∃ b, b ≠ a)
    (nonempty : ∀ i, ∃ e, parent e = i)
    (unused : ∀ (p : I → C) (q : E → C), harmonious parent p q →
       ∀ i, ∃ b, b ≠ p i ∧ ∀ e, parent e = i → q e ≠ b) :
    (∃ (p : I → C) (q : E → C), harmonious parent p q) ↔
    (∃ c : Vertex C I E → Option C, c .hub = none ∧
       (∀ a : C, ∃ b : C, c (.privateLeaf b) = some a) ∧
       Valid (Adj parent) (Nhood parent) c) := by
  constructor
  · rintro ⟨p,q,h⟩
    exact ⟨paint p q, rfl, fun a => ⟨a,rfl⟩,
      harmonious_to_valid parent p q two nonempty (unused p q h) h⟩
  · rintro ⟨c,h0,cover,h⟩
    exact valid_to_harmonious parent c h0 cover h

#print axioms harmonious_to_valid
#print axioms private_inj
#print axioms valid_to_harmonious
#print axioms radius_two_equivalence

-- Finite cardinality closes the two abstract palette hypotheses.
theorem map_nodup {A B : Type} (f : A → B) (hf : Injective f)
    (l : List A) (hn : l.Nodup) : (l.map f).Nodup := by
  induction l with
  | nil => simp
  | cons a t ih =>
    rw [List.nodup_cons] at hn
    rw [List.map_cons, List.nodup_cons]
    refine ⟨?_, ih hn.2⟩
    intro hm
    obtain ⟨b, hb, he⟩ := List.mem_map.mp hm
    exact hn.1 ((hf he) ▸ hb)

theorem fin_surj_of_inj {k : Nat} (f : Fin k → Fin k) (hf : Injective f) :
    ∀ a, ∃ b, f b = a := by
  intro a
  by_cases h : ∃ b, f b = a
  · exact h
  · have hm : a ∉ (List.finRange k).map f := by
      intro hm
      obtain ⟨b, _, he⟩ := List.mem_map.mp hm
      exact h ⟨b, he⟩
    have nd : (a :: (List.finRange k).map f).Nodup :=
      List.nodup_cons.mpr ⟨hm, map_nodup f hf _ (List.nodup_finRange k)⟩
    have sub : a :: (List.finRange k).map f ⊆ List.finRange k :=
      fun x _ => List.mem_finRange x
    have hl := nd.length_le_of_subset sub
    simp at hl
    omega

theorem finite_cover {k : Nat} {I E : Type} (parent : E → I)
    (c : Vertex (Fin k) I E → Option (Fin k)) (h0 : c .hub = none)
    (h : Valid (Adj parent) (Nhood parent) c) :
    ∀ a : Fin k, ∃ b : Fin k, c (.privateLeaf b) = some a := by
  have hs (b : Fin k) : ∃ a : Fin k, c (.privateLeaf b) = some a := by
    have hn := h.1 (.privateLeaf b) .hub trivial
    cases hc : c (.privateLeaf b) with
    | none => exact False.elim (hn (hc.trans h0.symm))
    | some a => exact ⟨a, rfl⟩
  let f : Fin k → Fin k := fun b => Classical.choose (hs b)
  have hf (b : Fin k) : c (.privateLeaf b) = some (f b) := Classical.choose_spec (hs b)
  have hinj : Injective f := by
    intro a b hab
    exact private_inj parent c h (by
      change c (.privateLeaf a) = c (.privateLeaf b)
      rw [hf, hf, hab])
  intro a
  obtain ⟨b, hb⟩ := fin_surj_of_inj f hinj a
  exact ⟨b, (hf b).trans (congrArg some hb)⟩

theorem finite_missing {k : Nat} {I : Type} (d : I → Nat)
    (bound : ∀ i, d i + 1 < k) (p : I → Fin k) (q : (Sigma fun i => Fin (d i)) → Fin k) :
    ∀ i, ∃ b, b ≠ p i ∧ ∀ e : Sigma fun i => Fin (d i), e.1 = i → q e ≠ b := by
  intro i
  let used := p i :: (List.finRange (d i)).map (fun j => q ⟨i,j⟩)
  have hex : ∃ b : Fin k, b ∉ used := by
    by_cases h : ∃ b : Fin k, b ∉ used
    · exact h
    · have hsub : List.finRange k ⊆ used := by
        intro b _
        by_cases hm : b ∈ used
        · exact hm
        · exact False.elim (h ⟨b, hm⟩)
      have hl := (List.nodup_finRange k).length_le_of_subset hsub
      simp [used] at hl
      have hb := bound i
      omega
  obtain ⟨b, hb⟩ := hex
  refine ⟨b, ?_, ?_⟩
  · intro he; exact hb (by simp [used, he])
  · intro e he hq
    rcases e with ⟨j,l⟩
    dsimp at he
    subst j
    apply hb
    simp only [used, List.mem_cons, List.mem_map]
    exact Or.inr ⟨l, List.mem_finRange l, hq⟩

theorem valid_recolor {V C D : Type} {adj N : V → V → Prop}
    {c : V → C} (h : Valid adj N c) (f : C → D) (hf : Injective f) :
    Valid adj N (fun x => f (c x)) := by
  constructor
  · intro x y he hc
    exact h.1 x y he (hf hc)
  · intro x y he
    apply h.2 x y
    intro a
    constructor
    · rintro ⟨z, hz, rfl⟩
      obtain ⟨w, hw, hEq⟩ := (he (f (c z))).mp ⟨z, hz, rfl⟩
      exact ⟨w, hw, hf hEq⟩
    · rintro ⟨z, hz, rfl⟩
      obtain ⟨w, hw, hEq⟩ := (he (f (c z))).mpr ⟨z, hz, rfl⟩
      exact ⟨w, hw, hf hEq⟩

def swapColor {C : Type} [DecidableEq C] (a b x : C) : C :=
  if x = a then b else if x = b then a else x

theorem swapColor_involutive {C : Type} [DecidableEq C] (a b x : C) :
    swapColor a b (swapColor a b x) = x := by
  by_cases ha : x = a
  · subst x
    by_cases hab : a = b
    · subst b; simp [swapColor]
    · simp [swapColor, Ne.symm hab]
  · by_cases hb : x = b
    · subst x; simp [swapColor, ha]
    · simp [swapColor, ha, hb]

theorem finite_radius_two {k : Nat} {I : Type} (d : I → Nat)
    (hk : 2 ≤ k) (positive : ∀ i, 0 < d i) (bound : ∀ i, d i + 1 < k) :
    (∃ (p : I → Fin k) (q : (Sigma fun i => Fin (d i)) → Fin k),
      harmonious (fun e => e.1) p q) ↔
    (∃ c : Vertex (Fin k) I (Sigma fun i => Fin (d i)) → Option (Fin k),
      Valid (Adj (fun e => e.1)) (Nhood (fun e => e.1)) c) := by
  constructor
  · rintro ⟨p,q,h⟩
    have two : ∀ a : Fin k, ∃ b, b ≠ a := by
      intro a
      let z : Fin k := ⟨0, by omega⟩
      let o : Fin k := ⟨1, by omega⟩
      by_cases ha : a = z
      · refine ⟨o, ?_⟩
        intro he
        have hv := congrArg Fin.val (he.trans ha)
        simp [o, z] at hv
      · exact ⟨z, Ne.symm ha⟩
    have nonempty : ∀ i, ∃ e : Sigma fun i => Fin (d i), e.1 = i :=
      fun i => ⟨⟨i, ⟨0, positive i⟩⟩, rfl⟩
    exact ⟨paint p q, harmonious_to_valid (fun e => e.1) p q two nonempty (finite_missing d bound p q) h⟩
  · rintro ⟨c,h⟩
    let f := swapColor (c .hub) none
    have hf : Injective f := by
      intro a b he
      have hh := congrArg f he
      simpa only [f, swapColor_involutive] using hh
    let c' := fun x => f (c x)
    have h' := valid_recolor h f hf
    have h0 : c' .hub = none := by simp [c', f, swapColor]
    exact valid_to_harmonious (fun e => e.1) c' h0 (finite_cover (fun e => e.1) c' h0 h') h'

#print axioms fin_surj_of_inj
#print axioms finite_cover
#print axioms finite_missing
#print axioms finite_radius_two
end RegionPi91
