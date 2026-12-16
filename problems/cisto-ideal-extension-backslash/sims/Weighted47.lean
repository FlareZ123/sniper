import Std

/-! Weighted monoids on arbitrary coordinate sets, represented by lists of
coordinate tokens modulo permutation. Only finite vectors are represented. -/
namespace Weighted47

universe u v
variable {α : Type u} {β : Type v}

def degree (w : α → Nat) (xs : List α) : Nat := (xs.map w).sum

def Pos (T : Nat → Prop) (w : α → Nat) (xs : List α) : Prop :=
  0 < degree w xs ∧ T (degree w xs)

def Mem (T : Nat → Prop) (w : α → Nat) (xs : List α) : Prop :=
  xs = [] ∨ Pos T w xs

def Atom (T : Nat → Prop) (w : α → Nat) (xs : List α) : Prop :=
  Pos T w xs ∧ ∀ ys zs, xs.Perm (ys ++ zs) → Pos T w ys → ¬ Pos T w zs

def Div (T : Nat → Prop) (w : α → Nat) (a xs : List α) : Prop :=
  ∃ r, xs.Perm (a ++ r) ∧ Mem T w r

def Bullet (T : Nat → Prop) (w : α → Nat) (a : List α) (xs : List (List α)) : Prop :=
  Atom T w a ∧ (∀ x ∈ xs, Atom T w x) ∧ Div T w a xs.flatten ∧
  ∀ (ys : List (List α)), ys.Sublist xs → ys.length < xs.length → ¬ Div T w a ys.flatten

@[simp] theorem degree_nil (w : α → Nat) : degree w [] = 0 := rfl
@[simp] theorem degree_cons (w : α → Nat) (x : α) (xs : List α) :
    degree w (x :: xs) = w x + degree w xs := rfl
@[simp] theorem degree_append (w : α → Nat) (xs ys : List α) :
    degree w (xs ++ ys) = degree w xs + degree w ys := by
  simp [degree]

theorem perm_degree (w : α → Nat) {xs ys : List α} (h : xs.Perm ys) :
    degree w xs = degree w ys := by
  induction h with
  | nil => rfl
  | cons _ _ ih => simp [ih]
  | swap x y l => simp; omega
  | trans _ _ h1 h2 => exact h1.trans h2

theorem perm_pos (T : Nat → Prop) (w : α → Nat) {xs ys : List α}
    (h : xs.Perm ys) : Pos T w xs ↔ Pos T w ys := by
  simp only [Pos, perm_degree w h]

theorem perm_mem (T : Nat → Prop) (w : α → Nat) {xs ys : List α}
    (h : xs.Perm ys) : Mem T w xs ↔ Mem T w ys := by
  unfold Mem
  rw [perm_pos T w h]
  constructor <;> intro hh
  · rcases hh with hh | hh
    · left; subst xs; exact h.symm.eq_nil
    · exact Or.inr hh
  · rcases hh with hh | hh
    · left; subst ys; exact h.eq_nil
    · exact Or.inr hh

theorem perm_atom (T : Nat → Prop) (w : α → Nat) {xs ys : List α}
    (h : xs.Perm ys) : Atom T w xs ↔ Atom T w ys := by
  constructor <;> intro ha
  · exact ⟨(perm_pos T w h).mp ha.1, fun p q hp => ha.2 p q (h.trans hp)⟩
  · exact ⟨(perm_pos T w h).mpr ha.1, fun p q hp => ha.2 p q (h.symm.trans hp)⟩

theorem pos_nonempty {T : Nat → Prop} {w : α → Nat} {xs : List α}
    (h : Pos T w xs) : xs ≠ [] := by
  intro he; subst xs; exact Nat.lt_irrefl 0 h.1

theorem length_le_degree (w : α → Nat) (hp : ∀ i, 0 < w i) (xs : List α) :
    xs.length ≤ degree w xs := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp; have := hp x; omega

-- A high weight can be clamped at the positive conductor without changing
-- membership; it is important to preserve membership, not the numerical degree.
theorem clamp_degree (C : Nat) (w : α → Nat) (xs : List α) :
    min C (degree (fun x => min C (w x)) xs) = min C (degree w xs) := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp only [degree_cons]; omega

theorem clamp_pos (T : Nat → Prop) (C : Nat) (hC : 0 < C)
    (hc : ∀ n, C ≤ n → T n) (w : α → Nat) (xs : List α) :
    Pos T (fun x => min C (w x)) xs ↔ Pos T w xs := by
  have he := clamp_degree C w xs
  let a := degree (fun x => min C (w x)) xs
  let b := degree w xs
  change min C a = min C b at he
  change (0 < a ∧ T a) ↔ (0 < b ∧ T b)
  by_cases hb : C ≤ b
  · have ha : C ≤ a := by omega
    have hpa : 0 < a := by omega
    have hpb : 0 < b := by omega
    simp [hc a ha, hc b hb, hpa, hpb]
  · have hab : a = b := by omega
    rw [hab]

theorem clamp_mem (T : Nat → Prop) (C : Nat) (hC : 0 < C)
    (hc : ∀ n, C ≤ n → T n) (w : α → Nat) (xs : List α) :
    Mem T (fun x => min C (w x)) xs ↔ Mem T w xs := by
  simp only [Mem, clamp_pos T C hC hc w xs]

theorem clamp_atom (T : Nat → Prop) (C : Nat) (hC : 0 < C)
    (hc : ∀ n, C ≤ n → T n) (w : α → Nat) (xs : List α) :
    Atom T (fun x => min C (w x)) xs ↔ Atom T w xs := by
  simp only [Atom, clamp_pos T C hC hc w]

theorem clamp_div (T : Nat → Prop) (C : Nat) (hC : 0 < C)
    (hc : ∀ n, C ≤ n → T n) (w : α → Nat) (a xs : List α) :
    Div T (fun x => min C (w x)) a xs ↔ Div T w a xs := by
  simp only [Div, clamp_mem T C hC hc w]

theorem clamp_bullet (T : Nat → Prop) (C : Nat) (hC : 0 < C)
    (hc : ∀ n, C ≤ n → T n) (w : α → Nat) (a : List α) (xs : List (List α)) :
    Bullet T (fun x => min C (w x)) a xs ↔ Bullet T w a xs := by
  simp only [Bullet, clamp_atom T C hC hc w, clamp_div T C hC hc w]

-- Atom cardinality bound for positive weights and cofinite T.
theorem pos_of_large (T : Nat → Prop) (w : α → Nat) (C : Nat) (hC : 0 < C)
    (hc : ∀ n, C ≤ n → T n) (hp : ∀ i, 0 < w i) (xs : List α)
    (hl : C ≤ xs.length) : Pos T w xs := by
  have h := length_le_degree w hp xs
  exact ⟨by omega, hc _ (by omega)⟩

theorem atom_norm_bound (T : Nat → Prop) (w : α → Nat) (C : Nat) (hC : 0 < C)
    (hc : ∀ n, C ≤ n → T n) (hp : ∀ i, 0 < w i) (xs : List α)
    (ha : Atom T w xs) : xs.length ≤ 2 * C - 1 := by
  by_cases hn : xs.length ≤ 2 * C - 1
  · exact hn
  · exfalso
    have h1 : C ≤ xs.length := by omega
    have ht : C ≤ (xs.take C).length := by simp [List.length_take, Nat.min_eq_left h1]
    have hd : C ≤ (xs.drop C).length := by simp [List.length_drop]; omega
    have hper : xs.Perm (xs.take C ++ xs.drop C) := by rw [List.take_append_drop]
    exact ha.2 _ _ hper (pos_of_large T w C hC hc hp _ ht) (pos_of_large T w C hC hc hp _ hd)

-- Exact weight-preserving coordinate merging.
variable (T : Nat → Prop) (w : α → Nat) (w' : β → Nat) (f : α → β)

theorem map_degree (hw : ∀ x, w' (f x) = w x) (xs : List α) :
    degree w' (xs.map f) = degree w xs := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [hw, ih]

theorem map_pos (hw : ∀ x, w' (f x) = w x) (xs : List α) :
    Pos T w' (xs.map f) ↔ Pos T w xs := by
  simp [Pos, map_degree w w' f hw xs]

theorem map_mem (hw : ∀ x, w' (f x) = w x) (xs : List α) :
    Mem T w' (xs.map f) ↔ Mem T w xs := by
  simp [Mem, map_pos T w w' f hw xs]

-- A permutation of the mapped token list can be lifted to a permutation of
-- the original list, with exact prescribed order after applying f.
theorem lift_map_perm {xs : List α} {ys : List β} (h : (xs.map f).Perm ys) :
    ∃ zs : List α, xs.Perm zs ∧ zs.map f = ys := by
  induction ys generalizing xs with
  | nil =>
    have hx : xs = [] := by simpa using h.eq_nil
    subst xs
    exact ⟨[], List.Perm.refl [], rfl⟩
  | cons y ys ih =>
    have hy : y ∈ xs.map f := h.mem_iff.mpr (by simp)
    obtain ⟨x, hx, hfx⟩ := List.mem_map.mp hy
    obtain ⟨p, q, hsplit⟩ := List.mem_iff_append.mp hx
    subst xs
    have hp : (p ++ x :: q).Perm (x :: (p ++ q)) := List.perm_middle
    have hh := (hp.map f).symm.trans h
    simp only [List.map_cons, hfx] at hh
    obtain ⟨zs, hzs, he⟩ := ih hh.cons_inv
    exact ⟨x :: zs, hp.trans (hzs.cons x), by simp [hfx, he]⟩

theorem lift_map_split {xs : List α} {ys zs : List β}
    (h : (xs.map f).Perm (ys ++ zs)) :
    ∃ p q : List α, xs.Perm (p ++ q) ∧ p.map f = ys ∧ q.map f = zs := by
  obtain ⟨l, hl, hmap⟩ := lift_map_perm f h
  refine ⟨l.take ys.length, l.drop ys.length, ?_, ?_, ?_⟩
  · simpa only [List.take_append_drop] using hl
  · rw [List.map_take, hmap]
    simp
  · rw [List.map_drop, hmap]
    simp

theorem map_atom (hw : ∀ x, w' (f x) = w x) (xs : List α) :
    Atom T w' (xs.map f) ↔ Atom T w xs := by
  constructor
  · intro h
    refine ⟨(map_pos T w w' f hw _).mp h.1, ?_⟩
    intro p q hp hpp hqp
    have hpm := hp.map f
    rw [List.map_append] at hpm
    exact h.2 _ _ hpm ((map_pos T w w' f hw _).mpr hpp)
      ((map_pos T w w' f hw _).mpr hqp)
  · intro h
    refine ⟨(map_pos T w w' f hw _).mpr h.1, ?_⟩
    intro p q hp hpp hqp
    obtain ⟨u,v,hu,hu',hv'⟩ := lift_map_split f hp
    have hup : Pos T w u := (map_pos T w w' f hw _).mp (by rwa [hu'])
    have hvp : Pos T w v := (map_pos T w w' f hw _).mp (by rwa [hv'])
    exact h.2 _ _ hu hup hvp

-- The target's own coordinates are not merged with any other coordinate.
def Separates (f : α → β) (a : List α) : Prop :=
  ∀ x ∈ a, ∀ y, f y = f x → y = x

theorem target_pullback {a b : List α} (hs : Separates f a)
    (hm : b.map f = a.map f) : b = a := by
  induction a generalizing b with
  | nil => simpa using hm
  | cons x a ih =>
    cases b with
    | nil => simp at hm
    | cons y b =>
      simp only [List.map_cons, List.cons.injEq] at hm
      have hy : y = x := hs x (by simp) y hm.1
      have hb : b = a := ih (fun z hz t ht => hs z (by simp [hz]) t ht) hm.2
      simp [hy, hb]

theorem map_div (hw : ∀ x, w' (f x) = w x) {a xs : List α}
    (hs : Separates f a) : Div T w' (a.map f) (xs.map f) ↔ Div T w a xs := by
  constructor
  · rintro ⟨r, hr, hm⟩
    obtain ⟨p,q,hpq,hp,hq⟩ := lift_map_split f hr
    have hpa := target_pullback f hs hp
    subst p
    refine ⟨q, hpq, (map_mem T w w' f hw _).mp ?_⟩
    rwa [hq]
  · rintro ⟨r, hr, hm⟩
    exact ⟨r.map f, by simpa using hr.map f, (map_mem T w w' f hw _).mpr hm⟩

theorem map_flatten (f : α → β) (xs : List (List α)) :
    (xs.map (List.map f)).flatten = xs.flatten.map f := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    change x.map f ++ (xs.map (List.map f)).flatten = (x ++ xs.flatten).map f
    rw [List.map_append, ih]

theorem map_bullet (hw : ∀ x, w' (f x) = w x) {a : List α} {xs : List (List α)}
    (hs : Separates f a) :
    Bullet T w' (a.map f) (xs.map (List.map f)) ↔ Bullet T w a xs := by
  constructor
  · intro h
    refine ⟨(map_atom T w w' f hw _).mp h.1, ?_, ?_, ?_⟩
    · intro x hx
      exact (map_atom T w w' f hw _).mp (h.2.1 _ (List.mem_map.mpr ⟨x,hx,rfl⟩))
    · have hdiv := h.2.2.1
      rw [map_flatten] at hdiv
      exact (map_div T w w' f hw hs).mp hdiv
    · intro ys hy hl hd
      have hbad := h.2.2.2 (ys.map (List.map f)) (hy.map _) (by simpa using hl)
      apply hbad
      rw [map_flatten]
      exact (map_div T w w' f hw hs).mpr hd
  · intro h
    refine ⟨(map_atom T w w' f hw _).mpr h.1, ?_, ?_, ?_⟩
    · intro x hx
      obtain ⟨y,hy,rfl⟩ := List.mem_map.mp hx
      exact (map_atom T w w' f hw _).mpr (h.2.1 _ hy)
    · rw [map_flatten]
      exact (map_div T w w' f hw hs).mpr h.2.2.1
    · intro ys hy hl hd
      obtain ⟨zs,hzs,rfl⟩ := List.sublist_map_iff.mp hy
      rw [map_flatten] at hd
      exact h.2.2.2 zs hzs (by simpa using hl) ((map_div T w w' f hw hs).mp hd)

-- Select at most one summand per required occurrence of the target.
theorem select_cover {target : List α} {xs : List (List α)}
    (h : target.Sublist xs.flatten) :
    ∃ ys : List (List α), ys.Sublist xs ∧ ys.length ≤ target.length ∧
      target.Sublist ys.flatten := by
  induction xs generalizing target with
  | nil =>
    exact ⟨[], List.Sublist.refl [], by simp, h⟩
  | cons x xs ih =>
    change target.Sublist (x ++ xs.flatten) at h
    obtain ⟨p,q,rfl,hp,hq⟩ := List.sublist_append_iff.mp h
    obtain ⟨ys,hys,hlen,hcover⟩ := ih hq
    cases p with
    | nil => exact ⟨ys,hys.cons x,by simpa using hlen,by simpa using hcover⟩
    | cons t ts =>
      refine ⟨x :: ys,hys.cons_cons x,?_,?_⟩
      · simp; omega
      · exact hp.append hcover

theorem flatten_length_ge (xs : List (List α)) (hn : ∀ x ∈ xs, x ≠ []) :
    xs.length ≤ xs.flatten.length := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx : 0 < x.length := List.length_pos_iff.mpr (hn x (by simp))
    have ht := ih (fun y hy => hn y (by simp [hy]))
    simp only [List.length_cons, List.flatten_cons, List.length_append]
    omega

theorem bullet_bound (T : Nat → Prop) (w : α → Nat) (C : Nat) (hC : 0 < C)
    (hc : ∀ n, C ≤ n → T n) (hp : ∀ i, 0 < w i)
    {a : List α} {xs : List (List α)} (hb : Bullet T w a xs) :
    xs.length ≤ a.length + C := by
  by_cases hn : xs.length ≤ a.length + C
  · exact hn
  · exfalso
    obtain ⟨r, hr, _⟩ := hb.2.2.1
    obtain ⟨a', ha', hac⟩ := List.exists_perm_sublist (List.sublist_append_left a r) hr.symm
    obtain ⟨ys,hy,hyl,hcover⟩ := select_cover hac
    have hal := ha'.length_eq
    obtain ⟨zs, hzs⟩ := hy.exists_perm_append
    let n := a.length + C
    let chosen := ys ++ zs.take (n - ys.length)
    have hlen : chosen.length = n := by
      have he := hzs.length_eq
      simp only [List.length_append] at he
      have hn' : n - ys.length ≤ zs.length := by dsimp [n]; omega
      have hy' : ys.length ≤ n := by dsimp [n]; omega
      simp [chosen, List.length_take, Nat.min_eq_left hn']
      omega
    have hsub : chosen.Sublist (ys ++ zs) := (List.take_sublist _ _).append_left ys
    obtain ⟨selected, hselected, hsel⟩ := List.exists_perm_sublist hsub hzs.symm
    have hslen : selected.length = n := hselected.length_eq.trans hlen
    have hlt : selected.length < xs.length := by dsimp [n] at hslen; omega
    have hnonempty : ∀ x ∈ selected, x ≠ [] := fun x hx =>
      pos_nonempty (hb.2.1 x (hsel.subset hx)).1
    have hfl := flatten_length_ge selected hnonempty
    have hcsub : a'.Sublist chosen.flatten := by
      simp only [chosen, List.flatten_append]
      exact List.sublist_append_of_sublist_left hcover
    obtain ⟨r', hr'⟩ := hcsub.exists_perm_append
    have hperm : selected.flatten.Perm (a ++ r') :=
      hselected.flatten.trans (hr'.trans (ha'.append_right r'))
    have hrl := hperm.length_eq
    simp only [List.length_append] at hrl
    have hlarge : C ≤ r'.length := by dsimp [n] at hslen; omega
    have hd : Div T w a selected.flatten :=
      ⟨r',hperm,Or.inr (pos_of_large T w C hC hc hp _ hlarge)⟩
    exact hb.2.2.2 selected hsel hlt hd

theorem uniform_bullet_bound (T : Nat → Prop) (w : α → Nat) (C : Nat) (hC : 0 < C)
    (hc : ∀ n, C ≤ n → T n) (hp : ∀ i, 0 < w i)
    {a : List α} {xs : List (List α)} (hb : Bullet T w a xs) :
    xs.length ≤ 3 * C - 1 := by
  have h1 := bullet_bound T w C hC hc hp hb
  have h2 := atom_norm_bound T w C hC hc hp a hb.1
  omega

-- Finite target-sensitive compression: one label for each target token
-- index, and one spare label per positive clamped weight class.
noncomputable def compMap (C : Nat) (hC : 0 < C) (w : α → Nat)
    (hp : ∀ i, 0 < w i) (a : List α) (x : α) : Sum (Fin a.length) (Fin C) := by
  classical
  exact if hx : x ∈ a then Sum.inl (Classical.choose (List.mem_iff_get.mp hx))
    else Sum.inr ⟨min C (w x) - 1, by have := hp x; omega⟩

def compWeight (C : Nat) (w : α → Nat) (a : List α) : Sum (Fin a.length) (Fin C) → Nat
  | .inl i => min C (w (a.get i))
  | .inr j => j.val + 1

theorem comp_weight (C : Nat) (hC : 0 < C) (w : α → Nat)
    (hp : ∀ i, 0 < w i) (a : List α) (x : α) :
    compWeight C w a (compMap C hC w hp a x) = min C (w x) := by
  classical
  unfold compMap
  split
  · rename_i hx
    change min C (w (a.get (Classical.choose (List.mem_iff_get.mp hx)))) = min C (w x)
    rw [Classical.choose_spec (List.mem_iff_get.mp hx)]
  · change min C (w x) - 1 + 1 = min C (w x)
    have := hp x
    omega

theorem comp_separates (C : Nat) (hC : 0 < C) (w : α → Nat)
    (hp : ∀ i, 0 < w i) (a : List α) : Separates (compMap C hC w hp a) a := by
  classical
  intro x hx y h
  unfold compMap at h
  simp only [dite_eq_left hx] at h
  by_cases hy : y ∈ a
  · simp only [dite_eq_left hy] at h
    have he := Sum.inl.inj h
    have ex := Classical.choose_spec (List.mem_iff_get.mp hx)
    have ey := Classical.choose_spec (List.mem_iff_get.mp hy)
    rw [he] at ey
    exact ey.symm.trans ex
  · simp [hy] at h

def Image (f : α → β) := {y : β // ∃ x, f x = y}

def imageMap (f : α → β) (x : α) : Image f := ⟨f x, x, rfl⟩

noncomputable def imageSection (f : α → β) (y : Image f) : α := Classical.choose y.property

theorem image_section (f : α → β) (y : Image f) : f (imageSection f y) = y.val :=
  Classical.choose_spec y.property

theorem image_section_inj (f : α → β) : Function.Injective (imageSection f) := by
  intro x y he
  apply Subtype.ext
  have hx := image_section f x
  have hy := image_section f y
  rw [he] at hx
  exact hx.symm.trans hy

theorem image_separates (f : α → β) (a : List α) (hs : Separates f a) :
    Separates (imageMap f) a := by
  intro x hx y he
  exact hs x hx y (congrArg Subtype.val he)

theorem finite_bullet_witness (T : Nat → Prop) (C : Nat) (hC : 0 < C)
    (hc : ∀ n, C ≤ n → T n) (w : α → Nat) (hp : ∀ i, 0 < w i)
    (a : List α) (xs : List (List α)) (hb : Bullet T w a xs) :
    let f := compMap C hC w hp a
    let v := compWeight C w a
    let g := imageMap f
    let wI := fun x : Image f => v x.val
    let w0 := fun x => min C (w x)
    a.length + C ≤ 3 * C - 1 ∧ xs.length ≤ 3 * C - 1 ∧
    Bullet T wI (a.map g) (xs.map (List.map g)) ∧
    (∀ y : Image f, w0 (imageSection f y) = wI y) ∧
    Function.Injective (imageSection f) := by
  dsimp only
  have ha := atom_norm_bound T w C hC hc hp a hb.1
  have hl := uniform_bullet_bound T w C hC hc hp hb
  refine ⟨by omega, hl, ?_, ?_, image_section_inj _⟩
  · have hb0 := (clamp_bullet T C hC hc w a xs).mpr hb
    apply (map_bullet T (fun x => min C (w x))
      (fun y : Image (compMap C hC w hp a) => compWeight C w a y.val)
      (imageMap (compMap C hC w hp a)) (fun x => comp_weight C hC w hp a x)
      (image_separates _ _ (comp_separates C hC w hp a))).mpr hb0
  · intro y
    rw [← comp_weight C hC w hp a (imageSection (compMap C hC w hp a) y)]
    have hsec := image_section (compMap C hC w hp a) y
    exact congrArg (compWeight C w a) hsec

-- An injection from a reduced coordinate profile gives the converse: every
-- bullet on that profile lifts, without any spurious divisibility.
theorem injective_bullet (T : Nat → Prop) (w : α → Nat) (v : β → Nat)
    (f : α → β) (hw : ∀ x, v (f x) = w x) (hi : Function.Injective f)
    (a : List α) (xs : List (List α)) :
    Bullet T v (a.map f) (xs.map (List.map f)) ↔ Bullet T w a xs :=
  map_bullet T w v f hw (fun _ _ _ he => hi he)

-- Lift a complete ordered projected partition, not just a two-part split.
theorem lift_map_partition (f : α → β) (xs : List α) (parts : List (List β))
    (h : (xs.map f).Perm parts.flatten) :
    ∃ ys : List (List α), xs.Perm ys.flatten ∧ ys.map (List.map f) = parts := by
  induction parts generalizing xs with
  | nil =>
    have he : xs = [] := by simpa using h.eq_nil
    subst xs
    exact ⟨[], List.Perm.refl [], rfl⟩
  | cons p ps ih =>
    change (xs.map f).Perm (p ++ ps.flatten) at h
    obtain ⟨u,v,hu,hup,hvp⟩ := lift_map_split f h
    obtain ⟨ys,hy,hmap⟩ := ih v (by rw [hvp])
    exact ⟨u :: ys, hu.trans (hy.append_left u), by simp [hup,hmap]⟩

def Fact (T : Nat → Prop) (w : α → Nat) (xs : List α) (parts : List (List α)) : Prop :=
  xs.Perm parts.flatten ∧ ∀ x ∈ parts, Atom T w x

theorem lift_map_factorization (T : Nat → Prop) (w : α → Nat) (v : β → Nat)
    (f : α → β) (hw : ∀ x, v (f x) = w x) (xs : List α) (parts : List (List β))
    (hf : Fact T v (xs.map f) parts) :
    ∃ ys : List (List α), Fact T w xs ys ∧ ys.map (List.map f) = parts := by
  obtain ⟨ys,hy,hm⟩ := lift_map_partition f xs parts hf.1
  refine ⟨ys,⟨hy,?_⟩,hm⟩
  intro x hx
  have himg : x.map f ∈ parts := by rw [← hm]; exact List.mem_map.mpr ⟨x,hx,rfl⟩
  exact (map_atom T w v f hw _).mp (hf.2 _ himg)

-- Least positive admitted multiple of a positive axis weight.
theorem exists_least_nat (P : Nat → Prop) (h : ∃ n, P n) :
    ∃ n, P n ∧ ∀ k, P k → n ≤ k := by
  obtain ⟨n,hn⟩ := h
  have aux : ∀ n, P n → ∃ m, P m ∧ ∀ k, P k → m ≤ k := by
    intro n
    induction n using Nat.strongRecOn with
    | ind n ih =>
      intro hn
      by_cases hmin : ∀ k, P k → n ≤ k
      · exact ⟨n,hn,hmin⟩
      · have hex : ∃ k, P k ∧ k < n := by
          by_cases he : ∃ k, P k ∧ k < n
          · exact he
          · exfalso
            apply hmin
            intro k hk
            by_cases hlt : k < n
            · exact False.elim (he ⟨k,hk,hlt⟩)
            · omega
        obtain ⟨k,hk,hkn⟩ := hex
        exact ih k hkn hk
  exact aux n hn

theorem least_axis_multiple (T : Nat → Prop) (C d : Nat) (hC : 0 < C) (hd : 0 < d)
    (hc : ∀ n, C ≤ n → T n) :
    ∃ n, 0 < n ∧ T (n*d) ∧ ∀ k, 0 < k → T (k*d) → n ≤ k := by
  have h : ∃ n, 0 < n ∧ T (n*d) := by
    refine ⟨C,hC,hc _ ?_⟩
    have hmul := Nat.mul_le_mul_left C (show 1 ≤ d by omega)
    simpa using hmul
  obtain ⟨n,hn,hmin⟩ := exists_least_nat (fun n => 0 < n ∧ T (n*d)) h
  exact ⟨n,hn.1,hn.2,fun k hk ht => hmin k ⟨hk,ht⟩⟩

theorem degree_replicate (w : α → Nat) (n : Nat) (x : α) :
    degree w (List.replicate n x) = n * w x := by
  induction n with
  | zero => simp
  | succ n ih => simp [List.replicate_succ, ih, Nat.succ_mul, Nat.add_comm]

theorem count_flatten_replicate [BEq α] (x : α) (v : List α) (N : Nat) :
    (List.replicate N v).flatten.count x = N * v.count x := by
  induction N with
  | zero => simp
  | succ N ih => simp [List.replicate_succ, List.count_append, ih, Nat.succ_mul, Nat.add_comm]

theorem degree_two_axes [DecidableEq α] (w : α → Nat) (j k : α) (hjk : j ≠ k)
    (hk : w k = 0) (xs : List α) (hx : ∀ x ∈ xs, x=j ∨ x=k) :
    degree w xs = xs.count j * w j := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have ht := ih (fun y hy => hx y (by simp [hy]))
    have hxx := hx x (by simp)
    rcases hxx with rfl | rfl
    · simp [ht, Nat.add_mul, Nat.add_comm]
    · simp [ht, hk, Ne.symm hjk]

theorem axis_atom [DecidableEq α] (T : Nat → Prop) (w : α → Nat) (j k : α)
    (hjk : j ≠ k) (hj : 0 < w j) (hk : w k = 0) (n N : Nat)
    (hn : 0 < n) (ht : T (n*w j))
    (hmin : ∀ p, 0 < p → T (p*w j) → n ≤ p) :
    Atom T w (List.replicate n j ++ List.replicate N k) := by
  have hdeg : degree w (List.replicate n j ++ List.replicate N k) = n*w j := by
    simp [degree_replicate,hk]
  refine ⟨⟨by rw [hdeg]; exact Nat.mul_pos hn hj,by rwa [hdeg]⟩,?_⟩
  intro u v hp hu hv
  have hsupport : ∀ x ∈ (List.replicate n j ++ List.replicate N k), x=j ∨ x=k := by
    intro x hx
    rcases List.mem_append.mp hx with hx | hx
    · exact Or.inl (List.mem_replicate.mp hx).2
    · exact Or.inr (List.mem_replicate.mp hx).2
  have hdu := degree_two_axes w j k hjk hk u
    (fun x hx => hsupport x (hp.mem_iff.mpr (List.mem_append_left _ hx)))
  have hdv := degree_two_axes w j k hjk hk v
    (fun x hx => hsupport x (hp.mem_iff.mpr (List.mem_append_right _ hx)))
  have hpu : 0 < u.count j := by
    by_cases hz : u.count j = 0
    · have h := hu.1
      rw [hdu,hz,Nat.zero_mul] at h
      omega
    · omega
  have hpv : 0 < v.count j := by
    by_cases hz : v.count j = 0
    · have h := hv.1
      rw [hdv,hz,Nat.zero_mul] at h
      omega
    · omega
  have hnu := hmin _ hpu (by rw [←hdu]; exact hu.2)
  have hnv := hmin _ hpv (by rw [←hdv]; exact hv.2)
  have hcount := hp.count_eq j
  simp [List.count_append,List.count_replicate,Ne.symm hjk] at hcount
  omega

theorem add_closed_mul (T : Nat → Prop) (h0 : T 0)
    (ha : ∀ a b, T a → T b → T (a+b)) {d : Nat} (hd : T d) (r : Nat) : T (r*d) := by
  induction r with
  | zero => simpa using h0
  | succ r ih => simpa only [Nat.succ_mul] using ha (r*d) d ih hd

theorem zero_axis_bullet [DecidableEq α] (T : Nat → Prop) (w : α → Nat) (j k : α)
    (hjk : j ≠ k) (hj : 0 < w j) (hk : w k = 0) (n N : Nat)
    (hn : 0 < n) (hN : 0 < N) (ht : T (n*w j))
    (hmin : ∀ p, 0 < p → T (p*w j) → n ≤ p)
    (h0 : T 0) (hadd : ∀ a b, T a → T b → T (a+b)) :
    Bullet T w (List.replicate n j ++ List.replicate N k)
      (List.replicate N (List.replicate n j ++ List.replicate 1 k)) := by
  let a := List.replicate n j ++ List.replicate N k
  let v := List.replicate n j ++ List.replicate 1 k
  change Bullet T w a (List.replicate N v)
  refine ⟨axis_atom T w j k hjk hj hk n N hn ht hmin, ?_, ?_, ?_⟩
  · intro x hx
    rw [(List.mem_replicate.mp hx).2]
    exact axis_atom T w j k hjk hj hk n 1 hn ht hmin
  · let r := List.replicate ((N-1)*n) j
    refine ⟨r,?_,?_⟩
    · apply List.perm_iff_count.mpr
      intro x
      simp only [count_flatten_replicate, a, v, r, List.count_append, List.count_replicate]
      by_cases hxj : j=x
      · subst x
        simp [Ne.symm hjk]
        have hne : N = (N-1)+1 := by omega
        have he := congrArg (fun z : Nat => z*n) hne
        change N*n = ((N-1)+1)*n at he
        rw [Nat.add_mul,Nat.one_mul] at he
        omega
      · by_cases hxk : k=x
        · subst x; simp [hjk]
        · simp [hxj,hxk]
    · by_cases h : N=1
      · left; simp [r,h]
      · right
        have he : 0 < N-1 := by omega
        have hd : degree w r = ((N-1)*n)*w j := degree_replicate _ _ _
        refine ⟨by rw [hd]; exact Nat.mul_pos (Nat.mul_pos he hn) hj,?_⟩
        rw [hd,Nat.mul_assoc]
        exact add_closed_mul T h0 hadd ht _
  · intro ys hy hlt hd
    obtain ⟨l,hl,rfl⟩ := List.sublist_replicate_iff.mp hy
    obtain ⟨r,hr,_⟩ := hd
    have hc := hr.count_eq k
    simp [count_flatten_replicate,a,v,List.count_append,List.count_replicate,hjk] at hc
    simp at hlt
    omega

theorem mixed_weights_unbounded_bullets [DecidableEq α] (T : Nat → Prop) (w : α → Nat)
    (C : Nat) (hC : 0 < C) (hc : ∀ n, C ≤ n → T n) (h0 : T 0)
    (hadd : ∀ a b, T a → T b → T (a+b)) (j k : α) (hj : 0 < w j) (hk : w k = 0)
    (N : Nat) (hN : 0 < N) : ∃ a xs, Bullet T w a xs ∧ xs.length = N := by
  have hjk : j ≠ k := by intro h; rw [h,hk] at hj; omega
  obtain ⟨n,hn,ht,hm⟩ := least_axis_multiple T C (w j) hC hj hc
  exact ⟨_,_,zero_axis_bullet T w j k hjk hj hk n N hn hN ht hm h0 hadd,by simp⟩

#print axioms lift_map_factorization
#print axioms mixed_weights_unbounded_bullets
#print axioms finite_bullet_witness
#print axioms injective_bullet
#print axioms select_cover
#print axioms bullet_bound
#print axioms uniform_bullet_bound
#print axioms clamp_bullet
#print axioms atom_norm_bound
#print axioms lift_map_split
#print axioms map_atom
#print axioms map_div
#print axioms map_bullet

end Weighted47
