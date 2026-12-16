import Std
namespace RelativeAligned70

abbrev Word (A : Type) := List A

def UD {A : Type} (C : Word A → Prop) : Prop :=
  ∀ xs ys : List (Word A), (∀ w ∈ xs, C w) → (∀ w ∈ ys, C w) →
    xs.flatten = ys.flatten → xs = ys

def IsFree {A : Type} (f : A → Bool) (w : Word A) : Prop := ∀ a ∈ w, f a = true

def norm {A : Type} (f : A → Bool) (w : Word A) : Word A :=
  w.dropWhile f ++ w.takeWhile f

def High {A : Type} (f : A → Bool) (C : Word A → Prop) (w : Word A) : Prop :=
  C w ∧ ∃ a ∈ w, f a = false

private theorem singleton_flatten {A : Type} (w : Word A) :
    (w.map (fun x => [x])).flatten = w := by
  induction w with
  | nil => rfl
  | cons a w ih => simp [ih]

private theorem first_not_free {A : Type} {f : A → Bool} {C : Word A → Prop}
    {w : Word A} (h : High f C w) : ¬ IsFree f w := by
  obtain ⟨_, a, ha, hf⟩ := h
  intro g
  have := g a ha
  simp [hf] at this

private theorem commute_exclusion {A : Type} {f : A → Bool} {C : Word A → Prop}
    (dec : UD C) (single : ∀ a, f a = true → C [a])
    {p q z : Word A} (hp : High f C p) (hq : High f C q)
    (hz : IsFree f z) (eq : p ++ z = z ++ q) : p = q := by
  cases z with
  | nil => simpa using eq
  | cons a z =>
    have fa : f a = true := hz a (by simp)
    let fac := (a :: z).map (fun x => [x])
    have hfac : ∀ w ∈ fac, C w := by
      intro w hw
      obtain ⟨b, hb, rfl⟩ := List.mem_map.mp hw
      exact single b (hz b hb)
    have h1 : ∀ w ∈ p :: fac, C w := by
      intro w hw
      rcases List.mem_cons.mp hw with rfl | hm
      · exact hp.1
      · exact hfac w hm
    have h2 : ∀ w ∈ fac ++ [q], C w := by
      intro w hw
      rcases List.mem_append.mp hw with hm | hm
      · exact hfac w hm
      · have : w = q := by simpa using hm
        subst w
        exact hq.1
    have eqFlat : (p :: fac).flatten = (fac ++ [q]).flatten := by
      simp [fac, singleton_flatten, eq]
    have e := dec (p :: fac) (fac ++ [q]) h1 h2 eqFlat
    have ep : p = [a] := by
      have := congrArg List.head? e
      simpa [fac] using this
    exfalso
    apply first_not_free hp
    intro b hb
    subst p
    have : b = a := by simpa using hb
    simpa [this] using fa

private theorem takeWhile_free {A : Type} (f : A → Bool) (w : Word A) :
    IsFree f (w.takeWhile f) := by
  intro a ha
  have h := List.all_takeWhile (p := f) (l := w)
  exact (List.all_eq_true.mp h) a ha

theorem norm_perm {A : Type} (f : A → Bool) (w : Word A) :
    (norm f w).Perm w := by
  unfold norm
  have h : (w.dropWhile f ++ w.takeWhile f).Perm (w.takeWhile f ++ w.dropWhile f) := List.perm_append_comm
  simpa only [List.takeWhile_append_dropWhile] using h

theorem norm_injective_high {A : Type} {f : A → Bool} {C : Word A → Prop}
    (dec : UD C) (single : ∀ a, f a = true → C [a])
    {p q : Word A} (hp : High f C p) (hq : High f C q)
    (eq : norm f p = norm f q) : p = q := by
  let u := p.takeWhile f
  let v := p.dropWhile f
  let x := q.takeWhile f
  let y := q.dropWhile f
  have hp0 : u ++ v = p := List.takeWhile_append_dropWhile
  have hq0 : x ++ y = q := List.takeWhile_append_dropWhile
  have hu : IsFree f u := takeWhile_free f p
  have hx : IsFree f x := takeWhile_free f q
  have h : v ++ u = y ++ x := eq
  rcases List.append_eq_append_iff.mp h with ⟨z, hy, huz⟩ | ⟨z, hv, hxz⟩
  · have hz : IsFree f z := by
      intro a ha
      apply hu a
      rw [huz]
      exact List.mem_append_left _ ha
    apply commute_exclusion dec single hp hq hz
    rw [← hp0, ← hq0, hy, huz]
    simp [List.append_assoc]
  · have hz : IsFree f z := by
      intro a ha
      apply hx a
      rw [hxz]
      exact List.mem_append_left _ ha
    symm
    apply commute_exclusion dec single hq hp hz
    rw [← hp0, ← hq0, hv, hxz]
    simp [List.append_assoc]

-- A positive additive grading is insensitive to permutations and strictly grows
-- on proper prefix extensions. Use its abstract properties to avoid committing
-- to a particular physical encoding of the token alphabet.
theorem norm_prefix_free_graded {A : Type} {f : A → Bool} {C : Word A → Prop}
    (dec : UD C) (single : ∀ a, f a = true → C [a])
    (grade : Word A → Nat) (permGrade : ∀ a b, a.Perm b → grade a = grade b)
    (strictGrade : ∀ a b, a <+: b → a ≠ b → grade a < grade b)
    {p q : Word A} (hp : High f C p) (hq : High f C q)
    (same : grade p = grade q) (pref : norm f p <+: norm f q) : p = q := by
  by_cases e : norm f p = norm f q
  · exact norm_injective_high dec single hp hq e
  · have lt := strictGrade _ _ pref e
    rw [permGrade _ _ (norm_perm f p), permGrade _ _ (norm_perm f q), same] at lt
    exact False.elim (Nat.lt_irrefl _ lt)

-- No selected singleton is a prefix of a normalized high word.
theorem norm_head_rare {A : Type} {f : A → Bool} {C : Word A → Prop}
    {p : Word A} (hp : High f C p) : ∃ a t, norm f p = a :: t ∧ f a = false := by
  have nd : p.dropWhile f ≠ [] := by
    intro d
    have e := List.takeWhile_append_dropWhile (p := f) (l := p)
    rw [d, List.append_nil] at e
    apply first_not_free hp
    rw [← e]
    exact takeWhile_free f p
  cases h : p.dropWhile f with
  | nil => exact False.elim (nd h)
  | cons a t =>
    refine ⟨a, t ++ p.takeWhile f, ?_, ?_⟩
    · simp [norm, h]
    · have hnot := List.head?_dropWhile_not f p
      rw [h] at hnot
      simpa using hnot

-- Count-vector antichains, including varying word lengths.
theorem norm_prefix_free_antichain {A : Type} [BEq A] [LawfulBEq A]
    {f : A → Bool} {C : Word A → Prop} (dec : UD C)
    (single : ∀ a, f a = true → C [a])
    {p q : Word A} (hp : High f C p) (hq : High f C q)
    (anti : (∀ a, p.count a ≤ q.count a) → ∀ a, q.count a ≤ p.count a)
    (pref : norm f p <+: norm f q) : p = q := by
  obtain ⟨z, hz⟩ := pref
  have counts (a : A) : p.count a + z.count a = q.count a := by
    have h := congrArg (List.count a) hz
    rw [List.count_append, (norm_perm f p).count_eq a, (norm_perm f q).count_eq a] at h
    exact h
  have back := anti (fun a => by have h := counts a; omega)
  cases z with
  | nil =>
    apply norm_injective_high dec single hp hq
    simpa using hz
  | cons a t =>
    have pos : 0 < (a :: t).count a := List.count_pos_iff.mpr (by simp)
    have h := counts a
    have b := back a
    omega

def enc {A B : Type} (e : A → Word B) (w : Word A) : Word B := (w.map e).flatten

@[simp] theorem enc_nil {A B : Type} (e : A → Word B) : enc e [] = [] := rfl
@[simp] theorem enc_cons {A B : Type} (e : A → Word B) (a : A) (w : Word A) :
    enc e (a :: w) = e a ++ enc e w := rfl

theorem enc_prefix_reflect {A B : Type} (e : A → Word B)
    (nonempty : ∀ a, e a ≠ []) (pf : ∀ a b, e a <+: e b → a = b)
    (p q : Word A) (pref : enc e p <+: enc e q) : p <+: q := by
  induction p generalizing q with
  | nil => exact ⟨q, rfl⟩
  | cons a p ih =>
    cases q with
    | nil =>
      obtain ⟨z,hz⟩ := pref
      simp only [enc_cons, enc_nil, List.append_assoc, List.append_eq_nil_iff] at hz
      exact False.elim (nonempty a hz.1)
    | cons b q =>
      obtain ⟨z,hz⟩ := pref
      simp only [enc_cons, List.append_assoc] at hz
      have ab : a = b := by
        rcases List.append_eq_append_iff.mp hz with ⟨t, h, _⟩ | ⟨t, h, _⟩
        · exact pf a b ⟨t, h.symm⟩
        · exact (pf b a ⟨t, h.symm⟩).symm
      subst b
      have h := List.append_cancel_left hz
      obtain ⟨t, ht⟩ := ih q ⟨z,h⟩
      exact ⟨t, by simp [ht]⟩

theorem enc_perm {A B : Type} (e : A → Word B) {p q : Word A}
    (h : p.Perm q) : (enc e p).Perm (enc e q) := by
  induction h with
  | nil => exact List.Perm.nil
  | cons a h ih =>
    simp only [enc_cons]
    exact List.Perm.append_left _ ih
  | swap a b l =>
    simp only [enc_cons]
    rw [← List.append_assoc, ← List.append_assoc]
    exact List.Perm.append_right _ List.perm_append_comm
  | trans h1 h2 ih1 ih2 => exact ih1.trans ih2

theorem physical_rotation_prefix_free {A B : Type} {f : A → Bool}
    {C : Word A → Prop} (dec : UD C) (single : ∀ a, f a = true → C [a])
    (e : A → Word B) (nonempty : ∀ a, e a ≠ [])
    (pf : ∀ a b, e a <+: e b → a = b)
    (grade : Word A → Nat) (permGrade : ∀ a b, a.Perm b → grade a = grade b)
    (strictGrade : ∀ a b, a <+: b → a ≠ b → grade a < grade b)
    {p q : Word A} (hp : High f C p) (hq : High f C q)
    (same : grade p = grade q) (pref : enc e (norm f p) <+: enc e (norm f q)) : p = q :=
  norm_prefix_free_graded dec single grade permGrade strictGrade hp hq same
    (enc_prefix_reflect e nonempty pf _ _ pref)

#print axioms norm_injective_high
#print axioms norm_prefix_free_graded
#print axioms norm_perm
#print axioms norm_head_rare
#print axioms norm_prefix_free_antichain
#print axioms enc_prefix_reflect
#print axioms enc_perm
#print axioms physical_rotation_prefix_free
end RelativeAligned70
