import StrictDijoin

namespace StrictDijoin
open V

/-- A pair of left cut labels with nonsingular two-dimensional Gram matrix
    can compress the right factor by two coordinates, unless the characteristic
    vector belongs to their span. This file removes the padding from the
    hyperbolic compression and also handles both orthogonal-odd cases. -/

theorem eq_of_dot_all {n : Nat} (x y : V n)
    (h : ∀ z, dot x z = dot y z) : x = y := by
  induction x with
  | nil => cases y; rfl
  | @cons n a x ih =>
    cases y with
    | cons b y =>
      have hab := h (cons true (zero n))
      simp [dot] at hab
      have ht : ∀ z, dot x z = dot y z := by
        intro z
        simpa [dot] using h (cons false z)
      rw [hab, ih y ht]

theorem add_cancel_left {n : Nat} (x y : V n) : add x (add x y) = y := by
  apply eq_of_dot_all
  intro z
  rw [dot_add,dot_add]
  cases dot x z <;> cases dot y z <;> rfl

theorem add_cancel_right {n : Nat} (x y : V n) : add y (add x y) = x := by
  apply eq_of_dot_all
  intro z
  rw [dot_add,dot_add]
  cases dot x z <;> cases dot y z <;> rfl

theorem add_comm_v {n : Nat} (x y : V n) : add x y = add y x := by
  apply eq_of_dot_all
  intro z
  rw [dot_add,dot_add,Bool.xor_comm]

/-- The unpadded form of A144's even compression. -/
theorem hyperbolicCompression (n : Nat) (p q : V (n+2))
    (hp : dot p p = false) (hq : dot q q = false) (hpq : dot p q = true) :
    ∃ f : V (n+2) → V n, ∀ x y,
      dot (f x) (f y) =
        (dot x y ^^ ((dot p x && dot q y) ^^ (dot q x && dot p y))) := by
  have hpos : 0 < weight p := by
    by_cases hn : 0 < weight p
    · exact hn
    · have h0 := weight_zero p (by omega)
      rw [h0,zero_dot] at hpq
      contradiction
  have hlt : weight p < n+2 := by
    have hw := weight_le p
    by_cases hn : weight p < n+2
    · exact hn
    · have hc := weight_full p (by omega)
      rw [hc,dot_ones,hq] at hpq
      contradiction
  obtain ⟨T,hT,eT⟩ := evenTwo n p hp hpos hlt
  refine ⟨fun x => tail (tail (T (proj p q x))), ?_⟩
  intro x y
  have hx : dot (cons true (cons true (zero n))) (T (proj p q x)) = false := by
    rw [← eT, hT p (proj p q x), proj_orth p q x hpq]
  have hy : dot (cons true (cons true (zero n))) (T (proj p q y)) = false := by
    rw [← eT, hT p (proj p q y), proj_orth p q y hpq]
  rw [tail2_dot n _ _ hx hy, hT (proj p q x) (proj p q y), proj_dot p q x y hq]

/-- Two orthogonal odd directions compress by two iff their sum is not
    the characteristic vector (the exception is not asserted conversely). -/
theorem orthogonalOddCompression (n : Nat) (p q : V (n+2))
    (hp : dot p p = true) (hq : dot q q = true) (hpq : dot p q = false)
    (hc : add p q ≠ ones (n+2)) :
    ∃ f : V (n+2) → V n, ∀ x y,
      dot (f x) (f y) =
      (dot x y ^^ ((dot p x && dot p y) ^^ (dot q x && dot q y))) := by
  have hpc : p ≠ ones (n+2) := by
    intro he
    rw [he,dot_ones,hq] at hpq
    contradiction
  obtain ⟨f,hf⟩ := oddCompression (n+1) p hp hpc
  have hqf : dot (f q) (f q) = true := by rw [hf,hq,hpq]; rfl
  have hqc : f q ≠ ones (n+1) := by
    intro he
    apply hc
    apply eq_of_dot_all
    intro x
    have e : dot (f q) (f x) = dot (f x) (f x) := by rw [he,dot_ones]
    rw [hf,hf,hpq] at e
    simp only [Bool.false_and,Bool.xor_false,Bool.and_self] at e
    rw [dot_add,dot_ones]
    cases hpx : dot p x <;> cases hqx : dot q x <;> cases hxx : dot x x <;>
      simp_all
  obtain ⟨g,hg⟩ := oddCompression n (f q) hqf hqc
  refine ⟨g ∘ f, ?_⟩
  intro x y
  simp only [Function.comp_def,hg,hf,hpq,Bool.false_and,Bool.xor_false]
  generalize dot x y = a
  generalize dot p x = b
  generalize dot p y = c
  generalize dot q x = d
  generalize dot q y = e
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> rfl

def det2 {n : Nat} (p q : V n) : Bool :=
  (dot p p && dot q q) ^^ dot p q

def corr {n : Nat} (p q x y : V n) : Bool :=
  ((dot q q && (dot p x && dot p y)) ^^
   ((dot p p && (dot q x && dot q y)) ^^
    (dot p q && ((dot p x && dot q y) ^^ (dot q x && dot p y)))))

/-- The inverse of a nonsingular symmetric binary two-by-two Gram matrix
    has diagonal entries interchanged and unchanged off-diagonal entry.
    The correction is a signed block reordering of the two right intervals. -/
theorem pairCompression (n : Nat) (p q : V (n+2))
    (hd : det2 p q = true)
    (hp : p ≠ ones (n+2)) (hq : q ≠ ones (n+2))
    (hs : add p q ≠ ones (n+2)) :
    ∃ f : V (n+2) → V n, ∀ x y,
      dot (f x) (f y) = (dot x y ^^ corr p q x y) := by
  cases hpp : dot p p <;> cases hqq : dot q q <;> cases hpq : dot p q <;>
    simp [det2,hpp,hqq,hpq] at hd
  · obtain ⟨f,hf⟩ := hyperbolicCompression n p q hpp hqq hpq
    exact ⟨f, fun x y => by simp [hf,corr,hpp,hqq,hpq]⟩
  · have hsq : dot (add p q) (add p q) = true := by simp [self_add,hpp,hqq]
    have horth : dot q (add p q) = false := by simp [add_dot,dot_comm q p,hpq,hqq]
    have hchar : add q (add p q) ≠ ones (n+2) := by simpa [add_cancel_right] using hp
    obtain ⟨f,hf⟩ := orthogonalOddCompression n q (add p q) hqq hsq horth hchar
    refine ⟨f, ?_⟩
    intro x y
    simp only [hf,corr,hpp,hqq,hpq,Bool.true_and,Bool.false_and,Bool.false_xor,dot_add]
    generalize dot x y = a
    generalize dot p x = b
    generalize dot p y = c
    generalize dot q x = d
    generalize dot q y = e
    cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> rfl
  · have hsp : dot (add p q) (add p q) = true := by simp [self_add,hpp,hqq]
    have horth : dot p (add p q) = false := by simp [add_dot,hpp,hpq]
    have hchar : add p (add p q) ≠ ones (n+2) := by simpa [add_cancel_left] using hq
    obtain ⟨f,hf⟩ := orthogonalOddCompression n p (add p q) hpp hsp horth hchar
    refine ⟨f, ?_⟩
    intro x y
    simp only [hf,corr,hpp,hqq,hpq,Bool.true_and,Bool.false_and,Bool.false_xor,dot_add]
    generalize dot x y = a
    generalize dot p x = b
    generalize dot p y = c
    generalize dot q x = d
    generalize dot q y = e
    cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> rfl
  · obtain ⟨f,hf⟩ := orthogonalOddCompression n p q hpp hqq hpq hs
    exact ⟨f, fun x y => by simp [hf,corr,hpp,hqq,hpq]⟩

theorem det2_change {n : Nat} (p q : V n) : det2 p (add p q) = det2 p q := by
  rw [det2, self_add, add_dot,det2]
  cases dot p p <;> cases dot q q <;> cases dot p q <;> rfl

theorem det2_comm {n : Nat} (p q : V n) : det2 p q = det2 q p := by
  rw [det2,det2,dot_comm p q,Bool.and_comm]

/-- Reorder two adjacent initial intervals, optionally reversing each
    original interval and/or exchanging the two. The suffix stays fixed. -/
def reorder2 (a b : Nat) (ra rb sw : Bool) (t : Nat) : Nat :=
  if t < a then
    (if sw then b-a else 0) + (if ra then a-1-t else t)
  else if t < b then
    (if sw then 0 else a) + (if rb then b-1-t else t-a)
  else t

set_option maxHeartbeats 0 in
theorem reorder2_inj (a b : Nat) (hab : a ≤ b) (ra rb sw : Bool) :
    Function.Injective (reorder2 a b ra rb sw) := by
  intro x y h
  cases ra <;> cases rb <;> cases sw <;>
    by_cases hx1 : x < a <;> by_cases hx2 : x < b <;>
    by_cases hy1 : y < a <;> by_cases hy2 : y < b <;>
    simp [reorder2,hx1,hx2,hy1,hy2] at h <;> omega

set_option maxHeartbeats 0 in
theorem reorder2_cmp (a b x y : Nat) (hab : a ≤ b) (hne : x ≠ y)
    (ra rb sw : Bool) :
    decide (reorder2 a b ra rb sw y < reorder2 a b ra rb sw x) =
    (decide (y < x) ^^
      ((ra && (decide (x < a) && decide (y < a))) ^^
       ((rb && (decide (a ≤ x ∧ x < b) && decide (a ≤ y ∧ y < b))) ^^
        (sw && ((decide (x < a) && decide (a ≤ y ∧ y < b)) ^^
                (decide (a ≤ x ∧ x < b) && decide (y < a))))))) := by
  have hax : (a ≤ x) ↔ ¬ x < a := by omega
  have hay : (a ≤ y) ↔ ¬ y < a := by omega
  cases ra <;> cases rb <;> cases sw <;>
    by_cases hx1 : x < a <;> by_cases hx2 : x < b <;>
    by_cases hy1 : y < a <;> by_cases hy2 : y < b <;>
    by_cases hyx : y < x <;>
    simp [reorder2,hx1,hx2,hy1,hy2,hyx,hax,hay] <;> omega


/-- If the right side cannot be decycled in n coordinates, then for any
    two left labels in a joint (n+2)-decycling family, nonsingularity of
    their two-dimensional Gram matrix forces the characteristic vector
    to lie in their span. -/
theorem pairNonsingForcesCharacteristic {α β : Type}
    (L : α → α → Bool) (R : β → β → Bool) (n : Nat)
    (lab : Sum α β → V (n+2)) (o : Sum α β → Nat)
    (inj : Function.Injective o)
    (bit : ∀ x y, Dijoin L R x y = true →
      x ≠ y ∧ dot (lab x) (lab y) = decide (o y < o x))
    (minimal : ¬ InvLE R n) :
    ∀ x y : α, det2 (lab (.inl x)) (lab (.inl y)) = true →
      lab (.inl x) = ones (n+2) ∨ lab (.inl y) = ones (n+2) ∨
      add (lab (.inl x)) (lab (.inl y)) = ones (n+2) := by
  let u : α → V (n+2) := fun x => lab (.inl x)
  let v : β → V (n+2) := fun y => lab (.inr y)
  let a : α → Nat := fun x => o (.inl x)
  let b : β → Nat := fun y => o (.inr y)
  have ai : Function.Injective a := fun _ _ h => Sum.inl.inj (inj h)
  have bi : Function.Injective b := fun _ _ h => Sum.inr.inj (inj h)
  have pref (x : α) (y : β) : dot (u x) (v y) = decide (b y < a x) :=
    (bit (.inl x) (.inr y) rfl).2
  have rb (y z : β) (h : R y z = true) :
      y ≠ z ∧ dot (v y) (v z) = decide (b z < b y) := by
    obtain ⟨hne,hbit⟩ := bit (.inr y) (.inr z) h
    exact ⟨fun e => hne (congrArg Sum.inr e),hbit⟩
  have ordered (x y : α) (ho : a x < a y) (hd : det2 (u x) (u y) = true) :
      u x = ones (n+2) ∨ u y = ones (n+2) ∨ add (u x) (u y) = ones (n+2) := by
    by_cases h1 : u x = ones (n+2)
    · exact Or.inl h1
    by_cases h2 : u y = ones (n+2)
    · exact Or.inr (Or.inl h2)
    by_cases h3 : add (u x) (u y) = ones (n+2)
    · exact Or.inr (Or.inr h3)
    let p := u x
    let q := add (u x) (u y)
    have hd' : det2 p q = true := by simpa [p,q,det2_change] using hd
    have hs : add p q ≠ ones (n+2) := by simpa [p,q,add_cancel_left] using h2
    obtain ⟨f,hf⟩ := pairCompression n p q hd' h1 h3 hs
    have pp (z : β) : dot p (v z) = decide (b z < a x) := pref x z
    have qp (z : β) : dot q (v z) = decide (a x ≤ b z ∧ b z < a y) := by
      simp only [q,dot_add,pref]
      exact diff_pref (a x) (a y) (b z) (Nat.le_of_lt ho)
    apply False.elim
    apply minimal
    apply (invLE_iff_bit R n).mpr
    refine ⟨fun z => f (v z),fun z => reorder2 (a x) (a y) (dot q q) (dot p p) (dot p q) (b z),?_,?_⟩
    · exact fun _ _ h => bi (reorder2_inj (a x) (a y) (Nat.le_of_lt ho) _ _ _ h)
    · intro z w h
      obtain ⟨hne,hbit⟩ := rb z w h
      have hne' : b z ≠ b w := fun e => hne (bi e)
      refine ⟨hne,?_⟩
      rw [hf,hbit,reorder2_cmp (a x) (a y) (b z) (b w) (Nat.le_of_lt ho) hne']
      simp only [corr,pp,qp]
  intro x y hd
  change det2 (u x) (u y) = true at hd
  change u x = ones (n+2) ∨ u y = ones (n+2) ∨ add (u x) (u y) = ones (n+2)
  by_cases ho : a x < a y
  · exact ordered x y ho hd
  by_cases ho' : a y < a x
  · rw [det2_comm] at hd
    rcases ordered y x ho' hd with h | h | h
    · exact Or.inr (Or.inl h)
    · exact Or.inl h
    · exact Or.inr (Or.inr (by simpa [add_comm_v (u x) (u y)] using h))
  · have he : x = y := ai (by omega)
    subst y
    simp [det2] at hd

/-- Characteristic-vector obstruction for an arbitrary collection of
    labels. No graph hypothesis enters the following classification. -/
def CharPairs {α : Type} {k : Nat} (u : α → V k) : Prop :=
  ∀ x y, det2 (u x) (u y) = true →
    u x = ones k ∨ u y = ones k ∨ add (u x) (u y) = ones k

theorem even_nonchar_orth {α : Type} {k : Nat} (u : α → V k)
    (H : CharPairs u) (x y : α)
    (hx : dot (u x) (u x) = false) (hc : u x ≠ ones k) :
    dot (u x) (u y) = false := by
  cases hxy : dot (u x) (u y) with
  | false => rfl
  | true =>
    have hd : det2 (u x) (u y) = true := by simp [det2,hx,hxy]
    rcases H x y hd with h | h | h
    · exact False.elim (hc h)
    · have h' : dot (u y) (u x) = false := by rw [h,dot_ones,hx]
      rw [dot_comm] at h'
      simp_all
    · have h' : dot (add (u x) (u y)) (u x) = false := by rw [h,dot_ones,hx]
      rw [dot_add,dot_comm (u y) (u x),hx,hxy] at h'
      contradiction

theorem even_even_orth {α : Type} {k : Nat} (u : α → V k)
    (H : CharPairs u) (x y : α)
    (hx : dot (u x) (u x) = false) (hy : dot (u y) (u y) = false) :
    dot (u x) (u y) = false := by
  by_cases hc : u x = ones k
  · rw [hc,dot_ones,hy]
  · exact even_nonchar_orth u H x y hx hc

theorem odd_orth_sum_char {α : Type} {k : Nat} (u : α → V k)
    (H : CharPairs u) (x y : α)
    (hx : dot (u x) (u x) = true) (hy : dot (u y) (u y) = true)
    (hxy : dot (u x) (u y) = false) :
    add (u x) (u y) = ones k := by
  have hd : det2 (u x) (u y) = true := by simp [det2,hx,hy,hxy]
  rcases H x y hd with h | h | h
  · rw [h,dot_ones,hy] at hxy
    contradiction
  · rw [dot_comm,h,dot_ones,hx] at hxy
    contradiction
  · exact h

theorem odd_pair_class {α : Type} {k : Nat} (u : α → V k)
    (H : CharPairs u) (p x y : α)
    (hp : dot (u p) (u p) = true) (hx : dot (u x) (u x) = true)
    (hy : dot (u y) (u y) = true) :
    dot (u x) (u y) = !(dot (u p) (u x) ^^ dot (u p) (u y)) := by
  cases hpx : dot (u p) (u x) <;> cases hpy : dot (u p) (u y)
  · have h1 := odd_orth_sum_char u H p x hp hx hpx
    have h2 := odd_orth_sum_char u H p y hp hy hpy
    have he : u x = u y := by
      calc
        u x = add (u p) (add (u p) (u x)) := (add_cancel_left _ _).symm
        _ = add (u p) (add (u p) (u y)) := by rw [h1,h2]
        _ = u y := add_cancel_left _ _
    rw [he,hy]
    rfl
  · have h := odd_orth_sum_char u H p x hp hx hpx
    have e : dot (add (u p) (u x)) (u y) = true := by rw [h,dot_ones,hy]
    rw [dot_add,hpy] at e
    simpa using e
  · have h := odd_orth_sum_char u H p y hp hy hpy
    have e : dot (add (u p) (u y)) (u x) = true := by rw [h,dot_ones,hx]
    rw [dot_add,hpx,dot_comm (u y) (u x)] at e
    simpa using e
  · cases hxy : dot (u x) (u y)
    · have h := odd_orth_sum_char u H x y hx hy hxy
      have e : dot (u p) (add (u x) (u y)) = true := by rw [dot_comm,h,dot_ones,hp]
      rw [add_dot,hpx,hpy] at e
      contradiction
    · rfl

/-- Every label collection satisfying the pair obstruction has a two-bit
    Gram representation, including all diagonal entries. -/
theorem charPairsTwo {α : Type} {k : Nat} (u : α → V k) (H : CharPairs u) :
    ∃ f : α → V 2, ∀ x y, dot (f x) (f y) = dot (u x) (u y) := by
  classical
  by_cases hp : ∃ p, dot (u p) (u p) = true
  · obtain ⟨p,hp⟩ := hp
    let f : α → V 2 := fun x =>
      if dot (u x) (u x) then
        cons (dot (u p) (u x)) (cons (!(dot (u p) (u x))) nil)
      else
        cons (decide (u x = ones k)) (cons (decide (u x = ones k)) nil)
    refine ⟨f, ?_⟩
    intro x y
    cases hx : dot (u x) (u x) <;> cases hy : dot (u y) (u y)
    · rw [even_even_orth u H x y hx hy]
      simp only [f,hx,hy,Bool.false_eq_true,ite_false,dot]
      cases decide (u x = ones k) <;> cases decide (u y = ones k) <;> rfl
    · by_cases hc : u x = ones k
      · have hxy : dot (u x) (u y) = true := by rw [hc,dot_ones,hy]
        have fx : f x = cons true (cons true nil) := by
          unfold f
          rw [hx]
          simp [hc]
        rw [fx,hxy]
        simp only [f,hy,ite_true,dot]
        cases dot (u p) (u y) <;> rfl
      · have hxy := even_nonchar_orth u H x y hx hc
        simp [f,hx,hy,hxy,hc,dot]
    · by_cases hc : u y = ones k
      · have hxy : dot (u x) (u y) = true := by rw [dot_comm,hc,dot_ones,hx]
        have fy : f y = cons true (cons true nil) := by
          unfold f
          rw [hy]
          simp [hc]
        rw [fy,hxy]
        simp only [f,hx,ite_true,dot]
        cases dot (u p) (u x) <;> rfl
      · have hxy : dot (u x) (u y) = false := by rw [dot_comm]; exact even_nonchar_orth u H y x hy hc
        simp [f,hx,hy,hxy,hc,dot]
    · rw [odd_pair_class u H p x y hp hx hy]
      simp only [f,hx,hy,ite_true,dot]
      cases dot (u p) (u x) <;> cases dot (u p) (u y) <;> rfl
  · have h0 (x : α) : dot (u x) (u x) = false := by
      cases h : dot (u x) (u x)
      · rfl
      · exact False.elim (hp ⟨x,h⟩)
    exact ⟨fun _ => zero 2, fun x y => by simp [even_even_orth u H x y (h0 x) (h0 y)]⟩

/-- If the ambient characteristic vector is odd, every nonsingular
    pair is forbidden, and one bit represents the entire Gram matrix. -/
theorem charPairsOneOdd {α : Type} {k : Nat} (u : α → V k)
    (H : CharPairs u) (hc : dot (ones k) (ones k) = true) :
    ∀ x y, dot (u x) (u y) =
      (dot (u x) (u x) && dot (u y) (u y)) := by
  intro x y
  cases hx : dot (u x) (u x) <;> cases hy : dot (u y) (u y)
  · exact even_even_orth u H x y hx hy
  · have hnc : u x ≠ ones k := by
      intro he
      rw [he,hc] at hx
      contradiction
    exact even_nonchar_orth u H x y hx hnc
  · have hnc : u y ≠ ones k := by
      intro he
      rw [he,hc] at hy
      contradiction
    rw [dot_comm (u x) (u y)]
    exact even_nonchar_orth u H y x hy hnc
  · cases hxy : dot (u x) (u y)
    · have he := odd_orth_sum_char u H x y hx hy hxy
      have h := self_add (u x) (u y)
      rw [he,hc,hx,hy] at h
      contradiction
    · rfl

/-- Definition-level strengthening: a joint (n+2)-decycling family,
    with R not n-invertible, forces L to be 2-invertible. -/
theorem oneExcessForcesTwo {α β : Type} (L : α → α → Bool)
    (R : β → β → Bool) (n : Nat) (h : InvLE (Dijoin L R) (n+2))
    (hmin : ¬ InvLE R n) : InvLE L 2 := by
  obtain ⟨lab,o,inj,bit⟩ := (invLE_iff_bit (Dijoin L R) (n+2)).mp h
  have H := pairNonsingForcesCharacteristic L R n lab o inj bit hmin
  obtain ⟨f,hf⟩ := charPairsTwo (fun x => lab (.inl x)) H
  apply (invLE_iff_bit L 2).mpr
  refine ⟨f,fun x => o (.inl x),fun _ _ h => Sum.inl.inj (inj h),?_⟩
  intro x y ha
  obtain ⟨hne,hb⟩ := bit (.inl x) (.inl y) ha
  exact ⟨fun e => hne (congrArg Sum.inl e), (hf x y).trans hb⟩

theorem oneExcessOddForcesOne {α β : Type} (L : α → α → Bool)
    (R : β → β → Bool) (n : Nat) (h : InvLE (Dijoin L R) (n+2))
    (hmin : ¬ InvLE R n) (hodd : (n+2) % 2 = 1) : InvLE L 1 := by
  obtain ⟨lab,o,inj,bit⟩ := (invLE_iff_bit (Dijoin L R) (n+2)).mp h
  have H := pairNonsingForcesCharacteristic L R n lab o inj bit hmin
  have hc : dot (ones (n+2)) (ones (n+2)) = true := by
    rw [self_parity,weight_ones,hodd]
    rfl
  have rigid := charPairsOneOdd (fun x => lab (.inl x)) H hc
  apply (invLE_iff_bit L 1).mpr
  refine ⟨fun x => cons (dot (lab (.inl x)) (lab (.inl x))) nil,
      fun x => o (.inl x),fun _ _ h => Sum.inl.inj (inj h),?_⟩
  intro x y ha
  obtain ⟨hne,hb⟩ := bit (.inl x) (.inl y) ha
  refine ⟨fun e => hne (congrArg Sum.inl e),?_⟩
  simp only [dot,Bool.xor_false]
  rw [← rigid x y,hb]

/-- In particular, if inv(L)≥3 then the dijoin must exceed inv(R) by 2. -/
theorem strictTwoIncrease {α β : Type} (L : α → α → Bool) (R : β → β → Bool)
    (ell r d : Nat) (hL : ExactInv L ell) (hR : ExactInv R r)
    (hD : ExactInv (Dijoin L R) d) (h3 : 3 ≤ ell) : r+2 ≤ d := by
  have hr := wangYangLu112 L R ell r d hL hR hD (by omega)
  by_cases hgood : r+2 ≤ d
  · exact hgood
  · exfalso
    have he : d = r+1 := by omega
    subst d
    cases r with
    | zero =>
      exact hL.2 1 (by omega) (restrict_left L R 1 hD.1)
    | succ n =>
      exact hL.2 2 (by omega) (oneExcessForcesTwo L R n hD.1 (hR.2 n (by omega)))

/-- If inv(R) is even and inv(L)≥2, the same two-step bound holds. -/
theorem strictTwoIncreaseEvenRight {α β : Type} (L : α → α → Bool) (R : β → β → Bool)
    (ell r d : Nat) (hL : ExactInv L ell) (hR : ExactInv R r)
    (hD : ExactInv (Dijoin L R) d) (h2 : 2 ≤ ell) (heven : r % 2 = 0) : r+2 ≤ d := by
  have hr := wangYangLu112 L R ell r d hL hR hD h2
  by_cases hgood : r+2 ≤ d
  · exact hgood
  · exfalso
    have he : d = r+1 := by omega
    subst d
    cases r with
    | zero =>
      exact hL.2 1 (by omega) (restrict_left L R 1 hD.1)
    | succ n =>
      exact hL.2 1 (by omega) (oneExcessOddForcesOne L R n hD.1 (hR.2 n (by omega)) (by omega))

#print axioms pairCompression
#print axioms reorder2_cmp
#print axioms pairNonsingForcesCharacteristic
#print axioms charPairsTwo
#print axioms charPairsOneOdd
#print axioms oneExcessForcesTwo
#print axioms oneExcessOddForcesOne
#print axioms strictTwoIncrease
#print axioms strictTwoIncreaseEvenRight

end StrictDijoin
