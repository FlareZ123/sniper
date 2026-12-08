import Std

namespace MedialFinite47

universe u v w

def sumBy {α : Type u} : List α → (α → Nat) → Nat
  | [], _ => 0
  | a :: as, f => f a + sumBy as f

@[simp] theorem sumBy_nil {α : Type u} (f : α → Nat) : sumBy [] f = 0 := rfl
@[simp] theorem sumBy_cons {α : Type u} (a : α) (as : List α) (f : α → Nat) :
    sumBy (a::as) f = f a + sumBy as f := rfl

theorem sumBy_congr {α : Type u} (as : List α) {f g : α → Nat}
    (h : ∀ a ∈ as, f a = g a) : sumBy as f = sumBy as g := by
  induction as with
  | nil => rfl
  | cons a as ih =>
    simp only [sumBy_cons]
    rw [h a (by simp), ih (fun b hb => h b (by simp [hb]))]

theorem sumBy_mono {α : Type u} (as : List α) {f g : α → Nat}
    (h : ∀ a ∈ as, f a ≤ g a) : sumBy as f ≤ sumBy as g := by
  induction as with
  | nil => simp
  | cons a as ih =>
    simp only [sumBy_cons]
    exact Nat.add_le_add (h a (by simp)) (ih (fun b hb => h b (by simp [hb])))

@[simp] theorem sumBy_zero {α : Type u} (as : List α) : sumBy as (fun _ => 0) = 0 := by
  induction as <;> simp [*]

theorem sumBy_add {α : Type u} (as : List α) (f g : α → Nat) :
    sumBy as (fun a => f a + g a) = sumBy as f + sumBy as g := by
  induction as <;> simp only [sumBy_nil, sumBy_cons, *] <;> omega

theorem sumBy_mul_left {α : Type u} (as : List α) (k : Nat) (f : α → Nat) :
    sumBy as (fun a => k*f a) = k*sumBy as f := by
  induction as <;> simp [Nat.mul_add, *]

theorem sumBy_mul_right {α : Type u} (as : List α) (k : Nat) (f : α → Nat) :
    sumBy as (fun a => f a*k) = sumBy as f*k := by
  induction as <;> simp [Nat.add_mul, *]

@[simp] theorem sumBy_const {α : Type u} (as : List α) (k : Nat) :
    sumBy as (fun _ => k) = as.length*k := by
  induction as with
  | nil => simp
  | cons a as ih => simp [ih, Nat.add_mul]; omega

theorem sumBy_swap {α : Type u} {β : Type v} (as : List α) (bs : List β)
    (f : α → β → Nat) :
    sumBy as (fun a => sumBy bs (f a)) = sumBy bs (fun b => sumBy as (fun a => f a b)) := by
  induction as with
  | nil => simp
  | cons a as ih =>
    simp only [sumBy_cons, ih, sumBy_add]

theorem sumBy_filter {α : Type u} (as : List α) (p : α → Bool) (f : α → Nat) :
    sumBy (as.filter p) f = sumBy as (fun a => if p a then f a else 0) := by
  induction as with
  | nil => rfl
  | cons a as ih => cases h : p a <;> simp [h, ih]

theorem sumBy_filter_partition {α : Type u} (as : List α) (p : α → Bool) (f : α → Nat) :
    sumBy (as.filter p) f + sumBy (as.filter (fun a => !p a)) f = sumBy as f := by
  rw [sumBy_filter,sumBy_filter,←sumBy_add]
  apply sumBy_congr
  intro a ha
  cases p a <;> simp

theorem sumBy_indicator {α : Type u} (as : List α) (p : α → Bool) :
    sumBy as (fun a => if p a then 1 else 0) = (as.filter p).length := by
  rw [←sumBy_filter, sumBy_const, Nat.mul_one]

theorem sumBy_pos_of_mem {α : Type u} (as : List α) (f : α → Nat)
    {a : α} (ha : a ∈ as) (hf : 0 < f a) : 0 < sumBy as f := by
  induction as with
  | nil => simp at ha
  | cons b bs ih =>
    simp only [List.mem_cons] at ha
    simp only [sumBy_cons]
    cases ha with
    | inl he => subst b; omega
    | inr hb => have := ih hb; omega

theorem sumBy_le_of_mem {α : Type u} (as : List α) (f : α → Nat)
    {a : α} (ha : a ∈ as) : f a ≤ sumBy as f := by
  induction as with
  | nil => simp at ha
  | cons b bs ih =>
    simp only [List.mem_cons] at ha
    simp only [sumBy_cons]
    cases ha with
    | inl he => subst b; omega
    | inr hb => have := ih hb; omega

theorem sumBy_eq_zero_iff {α : Type u} (as : List α) (f : α → Nat) :
    sumBy as f = 0 ↔ ∀ a ∈ as, f a = 0 := by
  constructor
  · intro h a ha
    have := sumBy_le_of_mem as f ha
    omega
  · intro h
    calc
      _ = sumBy as (fun _ => 0) := sumBy_congr as h
      _ = 0 := sumBy_zero as

theorem sumBy_eq_indicator {α : Type u} [DecidableEq α] (as : List α)
    (hn : as.Nodup) (a : α) (f : α → Nat) :
    sumBy as (fun b => if b=a then f b else 0) = if a ∈ as then f a else 0 := by
  induction as with
  | nil => simp
  | cons b bs ih =>
    have hp := List.nodup_cons.mp hn
    by_cases he : b=a
    · subst b
      simp [ih hp.2, hp.1]
    · have hne : a ≠ b := Ne.symm he
      simp [he, hne, ih hp.2]

theorem sumBy_eq_indicator_one {α : Type u} [DecidableEq α] (as : List α)
    (hn : as.Nodup) (a : α) :
    sumBy as (fun b => if b=a then 1 else 0) = if a ∈ as then 1 else 0 :=
  sumBy_eq_indicator as hn a (fun _ => 1)

theorem sumBy_offdiag {α : Type u} [DecidableEq α] (as : List α) (hn : as.Nodup)
    (f : α → α → Nat) :
    sumBy as (fun a => sumBy as (f a)) =
      sumBy as (fun a => f a a) + sumBy as (fun a => sumBy as (fun b => if b ≠ a then f a b else 0)) := by
  rw [←sumBy_add]
  apply sumBy_congr
  intro a ha
  have hdiag := sumBy_eq_indicator as hn a (f a)
  rw [if_pos ha] at hdiag
  rw [←hdiag,←sumBy_add]
  apply sumBy_congr
  intro b hb
  by_cases h : b=a <;> simp [h]

theorem sumBy_offdiag_const {α : Type u} [DecidableEq α] (as : List α) (hn : as.Nodup) (k : Nat) :
    sumBy as (fun a => sumBy as (fun b => if b ≠ a then k else 0)) =
      as.length*(as.length-1)*k := by
  have h := sumBy_offdiag as hn (fun _ _ => k)
  simp only [sumBy_const] at h
  have hlen : as.length * (as.length * k) = as.length*k + as.length*(as.length-1)*k := by
    by_cases hz : as.length=0
    · simp [hz]
    · have he : as.length = 1+(as.length-1) := by omega
      calc
        _ = as.length*((1+(as.length-1))*k) := congrArg (fun t => as.length*(t*k)) he
        _ = _ := by grind
  omega

theorem two_mul_le_sq (a b : Nat) : 2*a*b ≤ a*a+b*b := by
  by_cases h : a≤b
  · obtain ⟨d,hd⟩ := Nat.exists_eq_add_of_le h
    rw [hd]
    have he : a*a+(a+d)*(a+d) = 2*a*(a+d)+d*d := by grind
    rw [he]
    omega
  · have hb : b≤a := by omega
    obtain ⟨d,hd⟩ := Nat.exists_eq_add_of_le hb
    rw [hd]
    have he : (b+d)*(b+d)+b*b = 2*(b+d)*b+d*d := by grind
    rw [he]
    omega

theorem cauchy {α : Type u} (as : List α) (f : α → Nat) :
    sumBy as f * sumBy as f ≤ as.length * sumBy as (fun a => f a*f a) := by
  have h := sumBy_mono as (f := fun a => sumBy as (fun b => 2*f a*f b))
    (g := fun a => sumBy as (fun b => f a*f a+f b*f b))
    (fun a ha => sumBy_mono as (fun b hb => two_mul_le_sq (f a) (f b)))
  have hl : sumBy as (fun a => sumBy as (fun b => 2*f a*f b)) = 2*(sumBy as f*sumBy as f) := by
    simp only [sumBy_mul_left]
    rw [sumBy_mul_right,sumBy_mul_left]
    grind
  have hr : sumBy as (fun a => sumBy as (fun b => f a*f a+f b*f b)) =
      2*(as.length*sumBy as (fun a => f a*f a)) := by
    simp only [sumBy_add,sumBy_const,sumBy_mul_left]
    grind
  rw [hl,hr] at h
  omega


def countBy {α : Type u} {β : Type v} [DecidableEq β]
    (xs : List α) (f : α → β) (z : β) : Nat :=
  sumBy xs (fun x => if f x=z then 1 else 0)

theorem countBy_le_length {α : Type u} {β : Type v} [DecidableEq β]
    (xs : List α) (f : α → β) (z : β) : countBy xs f z ≤ xs.length := by
  unfold countBy
  rw [←Nat.mul_one xs.length, ←sumBy_const]
  exact sumBy_mono xs (fun x hx => by split <;> omega)

theorem countBy_pos_iff {α : Type u} {β : Type v} [DecidableEq β]
    (xs : List α) (f : α → β) (z : β) : 0 < countBy xs f z ↔ ∃ x ∈ xs, f x=z := by
  constructor
  · intro h
    classical
    by_cases hc : ∃ x ∈ xs, f x=z
    · exact hc
    · have hz : countBy xs f z=0 := by
        unfold countBy
        apply (sumBy_eq_zero_iff _ _).mpr
        intro x hx
        have hne : f x ≠ z := fun he => hc ⟨x,hx,he⟩
        simp [hne]
      omega
  · rintro ⟨x,hx,he⟩
    unfold countBy
    exact sumBy_pos_of_mem xs _ hx (by simp [he])

theorem sumBy_fiber {α : Type u} {β : Type v} [DecidableEq β]
    (xs : List α) (ys : List β) (hny : ys.Nodup) (f : α → β)
    (hf : ∀ x ∈ xs, f x ∈ ys) (g : β → Nat) :
    sumBy ys (fun y => countBy xs f y*g y) = sumBy xs (fun x => g (f x)) := by
  unfold countBy
  simp only [←sumBy_mul_right]
  rw [sumBy_swap]
  apply sumBy_congr
  intro x hx
  calc
    sumBy ys (fun y => (if f x=y then 1 else 0)*g y) =
        sumBy ys (fun y => if y=f x then g y else 0) := by
      apply sumBy_congr
      intro y hy
      by_cases h : y=f x
      · subst y; simp
      · simp [h, Ne.symm h]
    _ = _ := by rw [sumBy_eq_indicator ys hny (f x) g, if_pos (hf x hx)]

theorem sumBy_count_total {α : Type u} {β : Type v} [DecidableEq β]
    (xs : List α) (ys : List β) (hny : ys.Nodup) (f : α → β)
    (hf : ∀ x ∈ xs, f x ∈ ys) : sumBy ys (countBy xs f) = xs.length := by
  simpa using sumBy_fiber xs ys hny f hf (fun _ => 1)

theorem countBy_filter_le {α : Type u} {β : Type v} [DecidableEq β]
    (xs : List α) (p : α → Bool) (f : α → β) (z : β) :
    countBy (xs.filter p) f z ≤ countBy xs f z := by
  unfold countBy
  rw [sumBy_filter]
  exact sumBy_mono xs (fun x hx => by split <;> omega)

theorem countBy_le_one_of_injective {α : Type u} {β : Type v} [DecidableEq α] [DecidableEq β]
    (xs : List α) (hn : xs.Nodup) (f : α → β) (z : β)
    (hi : ∀ x ∈ xs, ∀ y ∈ xs, f x=f y → x=y) : countBy xs f z ≤ 1 := by
  by_cases h : 0 < countBy xs f z
  · obtain ⟨x,hx,he⟩ := (countBy_pos_iff xs f z).mp h
    calc
      countBy xs f z = sumBy xs (fun y => if y=x then 1 else 0) := by
        unfold countBy
        apply sumBy_congr
        intro y hy
        by_cases hxy : y=x
        · subst y; simp [he]
        · have hne : f y ≠ z := fun hzy => hxy (hi y hy x hx (hzy.trans he.symm))
          simp [hxy,hne]
      _ = 1 := by simp [sumBy_eq_indicator_one xs hn x,hx]
      _ ≤ 1 := Nat.le_refl _
  · omega

theorem all_eq_of_sum_eq_const {α : Type u} (xs : List α) (f : α → Nat) (k : Nat)
    (hle : ∀ x ∈ xs, f x ≤ k) (hs : xs.length*k ≤ sumBy xs f) :
    ∀ x ∈ xs, f x=k := by
  induction xs with
  | nil => simp
  | cons a as ih =>
    have ha := hle a (by simp)
    have htail : ∀ x ∈ as, f x ≤ k := fun x hx => hle x (by simp [hx])
    have hub := sumBy_mono as (g := fun _ => k) htail
    rw [sumBy_const] at hub
    simp only [List.length_cons, Nat.add_mul, Nat.one_mul, sumBy_cons] at hs
    have he : f a=k := by omega
    have hsub : as.length*k ≤ sumBy as f := by omega
    intro x hx
    simp only [List.mem_cons] at hx
    rcases hx with rfl | hx
    · exact he
    · exact ih htail hsub x hx

theorem sumBy_on_support {α : Type u} (xs : List α) (f g : α → Nat)
    (hzero : ∀ x ∈ xs, f x=0 → g x=0) :
    sumBy (xs.filter (fun x => decide (0 < f x))) g = sumBy xs g := by
  rw [sumBy_filter]
  apply sumBy_congr
  intro x hx
  by_cases h : 0 < f x
  · simp [h]
  · have hf : f x=0 := by omega
    simp [h,hzero x hx hf]

theorem cauchy_support {α : Type u} (xs : List α) (f : α → Nat) :
    sumBy xs f * sumBy xs f ≤ (xs.filter (fun x => decide (0 < f x))).length *
      sumBy xs (fun x => f x*f x) := by
  have h := cauchy (xs.filter (fun x => decide (0 < f x))) f
  rw [sumBy_on_support xs f f (by simp),sumBy_on_support xs f (fun x => f x*f x) (by simp_all)] at h
  exact h


theorem sumBy_pos_iff {α : Type u} (xs : List α) (f : α → Nat) :
    0 < sumBy xs f ↔ ∃ x ∈ xs, 0 < f x := by
  constructor
  · intro h
    classical
    by_cases hc : ∃ x ∈ xs, 0 < f x
    · exact hc
    · have hz := (sumBy_eq_zero_iff xs f).mpr (fun x hx => by
        have hn : ¬0 < f x := fun hp => hc ⟨x,hx,hp⟩
        omega)
      omega
  · rintro ⟨x,hx,hp⟩
    exact sumBy_pos_of_mem xs f hx hp

theorem length_filter_partition {α : Type u} (xs : List α) (p : α → Bool) :
    (xs.filter p).length + (xs.filter (fun x => !p x)).length = xs.length := by
  simpa using sumBy_filter_partition xs p (fun _ => 1)

theorem length_le_one_of_all_eq {α : Type u} (xs : List α) (hn : xs.Nodup)
    (he : ∀ a ∈ xs, ∀ b ∈ xs, a=b) : xs.length ≤ 1 := by
  cases xs with
  | nil => simp
  | cons a as =>
    cases as with
    | nil => simp
    | cons b bs =>
      have hab := he a (by simp) b (by simp)
      have hn' := (List.nodup_cons.mp hn).1
      subst b
      exact False.elim (hn' (by simp))

section Magma
variable {α : Type u} [DecidableEq α]

def rowCount (S : List α) (m : α → α → α) (a z : α) : Nat := countBy S (m a) z

def overlap (S : List α) (m : α → α → α) (a b : α) : Nat :=
  sumBy S (fun z => min (rowCount S m a z) (rowCount S m b z))

def capCount (S : List α) (m : α → α → α) (R : Nat) (a z : α) : Nat :=
  min (rowCount S m a z) R

def capMass (S : List α) (m : α → α → α) (R : Nat) (a : α) : Nat :=
  sumBy S (capCount S m R a)

def equalizer (S : List α) (m : α → α → α) (x y : α) : List α :=
  S.filter (fun a => decide (m a x=m a y))

def Medial (m : α → α → α) : Prop :=
  ∀ a b c d, m (m a b) (m c d) = m (m a c) (m b d)

def Commutative (m : α → α → α) : Prop := ∀ a b, m a b=m b a

def RowInjective (m : α → α → α) (a : α) : Prop := ∀ x y, m a x=m a y → x=y

variable (S : List α) (m : α → α → α)

theorem rowCount_total (hn : S.Nodup) (hs : ∀ x : α, x∈S) (a : α) :
    sumBy S (rowCount S m a)=S.length :=
  sumBy_count_total S S hn (m a) (fun x _ => hs (m a x))

theorem overlap_le_length (hn : S.Nodup) (hs : ∀ x : α, x∈S) (a b : α) :
    overlap S m a b ≤ S.length := by
  unfold overlap
  calc
    _ ≤ sumBy S (rowCount S m a) := sumBy_mono S (fun z hz => Nat.min_le_left ..)
    _ = _ := rowCount_total S m hn hs a

theorem overlap_of_injective (hn : S.Nodup) (hs : ∀ x : α, x∈S)
    (a b : α) (ha : RowInjective m a) (hb : RowInjective m b) : overlap S m a b=S.length := by
  have hcount (c : α) (hc : RowInjective m c) : ∀ z ∈ S, rowCount S m c z=1 := by
    apply all_eq_of_sum_eq_const S _ 1
    · intro z hz
      exact countBy_le_one_of_injective S hn (m c) z (fun x _ y _ => hc x y)
    · rw [rowCount_total S m hn hs c,Nat.mul_one]; exact Nat.le_refl _
  unfold overlap
  calc
    _ = sumBy S (fun _ => 1) := sumBy_congr S (fun z hz => by rw [hcount a ha z hz,hcount b hb z hz]; rfl)
    _ = _ := by simp

theorem capMass_of_injective (hn : S.Nodup) (hs : ∀ x : α, x∈S) (R : Nat) (hR : 0<R)
    (a : α) (ha : RowInjective m a) : capMass S m R a=S.length := by
  have hcount : ∀ z ∈ S, rowCount S m a z=1 := by
    apply all_eq_of_sum_eq_const S _ 1
    · intro z hz
      exact countBy_le_one_of_injective S hn (m a) z (fun x _ y _ => ha x y)
    · rw [rowCount_total S m hn hs a,Nat.mul_one]; exact Nat.le_refl _
  unfold capMass capCount
  calc
    _ = sumBy S (fun _ => 1) := sumBy_congr S (fun z hz => by rw [hcount z hz,Nat.min_eq_left (by omega)])
    _ = _ := by simp

theorem capMass_le_length (hn : S.Nodup) (hs : ∀ x : α, x∈S) (R : Nat) (a : α) :
    capMass S m R a ≤ S.length := by
  unfold capMass capCount
  calc
    _ ≤ sumBy S (rowCount S m a) := sumBy_mono S (fun z hz => Nat.min_le_left ..)
    _ = _ := rowCount_total S m hn hs a

theorem mem_equalizer (a x y : α) : a∈equalizer S m x y ↔ a∈S ∧ m a x=m a y := by
  simp [equalizer,List.mem_filter]

theorem equalizer_length_le_overlap (hn : S.Nodup) (hs : ∀ x : α, x∈S)
    (hc : Commutative m) (x y : α) : (equalizer S m x y).length ≤ overlap S m x y := by
  let E := equalizer S m x y
  have htotal : sumBy S (countBy E (m x))=E.length :=
    sumBy_count_total E S hn (m x) (fun a _ => hs (m x a))
  have heq : ∀ z, countBy E (m x) z=countBy E (m y) z := by
    intro z
    unfold countBy
    apply sumBy_congr
    intro a ha
    have he := ((mem_equalizer S m a x y).mp ha).2
    rw [hc x a, hc y a, he]
  change E.length ≤ overlap S m x y
  rw [←htotal]
  unfold overlap
  apply sumBy_mono S
  intro z hz
  apply Nat.le_min.mpr
  constructor
  · exact countBy_filter_le S _ (m x) z
  · rw [heq z]
    exact countBy_filter_le S _ (m y) z

theorem separating_column (hn : S.Nodup) (hs : ∀ x : α, x∈S) (R : Nat)
    (hrn : R<S.length) (hbound : ∀ a b, a≠b → overlap S m a b≤R)
    (x y : α) (hxy : x≠y) : ∃ z, m x z≠m y z := by
  classical
  by_cases h : ∃ z, m x z≠m y z
  · exact h
  · have he : m x=m y := by
      funext z
      have hz : ¬m x z≠m y z := fun hne => h ⟨z,hne⟩
      exact Classical.not_not.mp hz
    have hrow : rowCount S m x=rowCount S m y := by unfold rowCount; rw [he]
    have ho : overlap S m x y=S.length := by
      unfold overlap
      rw [hrow]
      simp only [Nat.min_self]
      exact rowCount_total S m hn hs y
    have hb := hbound x y hxy
    omega

theorem propagation (hm : Medial m) (a s x y z : α) (h : m a x=m a y) :
    m (m a s) (m x z)=m (m a s) (m y z) := by
  calc
    _ = m (m a x) (m s z) := hm a s x z
    _ = m (m a y) (m s z) := by rw [h]
    _ = _ := (hm a s y z).symm

theorem rowSupport_le (hn : S.Nodup) (hs : ∀ x : α, x∈S) (hc : Commutative m)
    (hm : Medial m) (R : Nat) (hrn : R<S.length)
    (hbound : ∀ a b, a≠b → overlap S m a b≤R) (a : α) (ha : ¬RowInjective m a) :
    (S.filter (fun z => decide (0<rowCount S m a z))).length ≤ R := by
  classical
  obtain ⟨x,y,hxy,he⟩ : ∃ x y, x≠y ∧ m a x=m a y := by
    by_cases he : ∃ x y, x≠y ∧ m a x=m a y
    · exact he
    · exact False.elim (ha (fun x y h => by
        by_cases hxy : x=y
        · exact hxy
        · exact False.elim (he ⟨x,y,hxy,h⟩)))
  obtain ⟨z,hz⟩ := separating_column S m hn hs R hrn hbound x y hxy
  let I := S.filter (fun t => decide (0<rowCount S m a t))
  have hsub : I ⊆ equalizer S m (m x z) (m y z) := by
    intro t ht
    have htpos : 0<rowCount S m a t := by simpa [I,List.mem_filter] using (List.mem_filter.mp ht).2
    obtain ⟨s,hsm,heq⟩ := (countBy_pos_iff S (m a) t).mp htpos
    apply (mem_equalizer S m t (m x z) (m y z)).mpr
    exact ⟨hs t,heq ▸ propagation m hm a s x y z he⟩
  have hni : I.Nodup := List.Nodup.sublist List.filter_sublist hn
  exact Nat.le_trans (List.Nodup.length_le_of_subset hni hsub)
    (Nat.le_trans (equalizer_length_le_overlap S m hn hs hc _ _) (hbound _ _ hz))


def heavyCell (S : List α) (m : α → α → α) (R : Nat) (a b : α) : Nat :=
  if b≠a ∧ R<rowCount S m a (m a b) then 1 else 0

theorem rowCount_offdiag (hn : S.Nodup) (hs : ∀ x : α, x∈S) (a z : α) :
    rowCount S m a z = countBy (S.filter (fun b => decide (b≠a))) (m a) z +
      (if m a a=z then 1 else 0) := by
  unfold rowCount countBy
  rw [sumBy_filter]
  have hd := sumBy_eq_indicator S hn a (fun b => if m a b=z then 1 else 0)
  rw [if_pos (hs a)] at hd
  rw [←hd,←sumBy_add]
  apply sumBy_congr
  intro b hb
  by_cases h : b=a <;> simp [h]

theorem rowCap_plus_heavy (hn : S.Nodup) (hs : ∀ x : α, x∈S) (R : Nat) (hR : 0<R)
    (a : α) : S.length ≤ capMass S m R a + sumBy S (heavyCell S m R a) := by
  let B := S.filter (fun b => decide (b≠a))
  let g : α → Nat := fun z => if R<rowCount S m a z then 1 else 0
  have hpt : ∀ z ∈ S, rowCount S m a z ≤ capCount S m R a z + countBy B (m a) z*g z := by
    intro z hz
    by_cases h : R<rowCount S m a z
    · have hsplit := rowCount_offdiag S m hn hs a z
      change rowCount S m a z = countBy B (m a) z + (if m a a=z then 1 else 0) at hsplit
      unfold capCount
      rw [Nat.min_eq_right (by omega)]
      simp only [g,if_pos h,Nat.mul_one]
      split at hsplit <;> omega
    · unfold capCount
      rw [Nat.min_eq_left (by omega)]
      omega
  have hsum := sumBy_mono S hpt
  rw [sumBy_add,rowCount_total S m hn hs a,sumBy_fiber B S hn (m a) (fun _ _ => hs _) g] at hsum
  have hheavy : sumBy B (fun b => g (m a b)) = sumBy S (heavyCell S m R a) := by
    unfold B
    rw [sumBy_filter]
    apply sumBy_congr
    intro b hb
    by_cases h : b=a <;> simp [heavyCell,g,h]
  rw [hheavy] at hsum
  exact hsum

theorem heavy_pair (hs : ∀ x : α, x∈S) (hc : Commutative m) (R : Nat)
    (hbound : ∀ a b, a≠b → overlap S m a b≤R) (a b : α) :
    heavyCell S m R a b+heavyCell S m R b a ≤ (if b≠a then 1 else 0) := by
  by_cases h : a=b
  · subst b; simp [heavyCell]
  · have hba : b≠a := Ne.symm h
    have hb := hbound a b h
    have hm := sumBy_le_of_mem S (fun z => min (rowCount S m a z) (rowCount S m b z))
      (hs (m a b))
    unfold overlap at hb
    by_cases ha : R<rowCount S m a (m a b)
    · by_cases hb' : R<rowCount S m b (m b a)
      · rw [hc b a] at hb'
        exact False.elim (by omega)
      · simp [heavyCell,h,hba,ha,hb']
    · simp [heavyCell,h,hba,ha]; split <;> omega

theorem totalCappedMass (hn : S.Nodup) (hs : ∀ x : α, x∈S) (hc : Commutative m)
    (R : Nat) (hR : 0<R) (hnpos : 0<S.length)
    (hbound : ∀ a b, a≠b → overlap S m a b≤R) :
    S.length*(S.length+1) ≤ 2*sumBy S (capMass S m R) := by
  let H := sumBy S (fun a => sumBy S (heavyCell S m R a))
  let T := sumBy S (capMass S m R)
  have h1 := sumBy_mono S (f := fun _ => S.length)
    (g := fun a => capMass S m R a+sumBy S (heavyCell S m R a))
    (fun a _ => rowCap_plus_heavy S m hn hs R hR a)
  rw [sumBy_const,sumBy_add] at h1
  change S.length*S.length ≤ T+H at h1
  have h2 := sumBy_mono S (f := fun a => sumBy S (fun b => heavyCell S m R a b+heavyCell S m R b a))
    (g := fun a => sumBy S (fun b => if b≠a then 1 else 0))
    (fun a _ => sumBy_mono S (fun b _ => heavy_pair S m hs hc R hbound a b))
  simp only [sumBy_add] at h2
  rw [sumBy_swap S S (fun a b => heavyCell S m R b a),sumBy_offdiag_const S hn 1,Nat.mul_one] at h2
  change H+H ≤ S.length*(S.length-1) at h2
  have h3 : S.length*S.length = S.length*(S.length-1)+S.length := by
    have h : S.length = (S.length-1)+1 := by omega
    calc
      _ = S.length*((S.length-1)+1) := congrArg (S.length*·) h
      _ = _ := by rw [Nat.mul_add,Nat.mul_one]
  rw [Nat.mul_add,Nat.mul_one]
  change S.length*S.length+S.length ≤ 2*T
  omega


def hasCollision (S : List α) (m : α → α → α) (a : α) : Bool :=
  S.any (fun x => S.any (fun y => decide (x≠y ∧ m a x=m a y)))

theorem hasCollision_iff (hs : ∀ x : α, x∈S) (a : α) :
    hasCollision S m a=true ↔ ¬RowInjective m a := by
  unfold hasCollision
  simp only [List.any_eq_true, decide_eq_true_eq]
  constructor
  · rintro ⟨x,hx,y,hy,hxy,he⟩ hi
    exact hxy (hi x y he)
  · intro hn
    classical
    by_cases h : ∃ x y, x≠y ∧ m a x=m a y
    · obtain ⟨x,y,hxy,he⟩ := h
      exact ⟨x,hs x,y,hs y,hxy,he⟩
    · exact False.elim (hn (fun x y he => by
        by_cases hxy : x=y
        · exact hxy
        · exact False.elim (h ⟨x,y,hxy,he⟩)))

def noninjRows (S : List α) (m : α → α → α) : List α := S.filter (hasCollision S m)

def injRows (S : List α) (m : α → α → α) : List α := S.filter (fun a => !hasCollision S m a)

theorem mem_noninjRows (hs : ∀ x : α, x∈S) (a : α) :
    a∈noninjRows S m ↔ ¬RowInjective m a := by
  simp [noninjRows,List.mem_filter,hs,hasCollision_iff S m hs a]

theorem mem_injRows (hs : ∀ x : α, x∈S) (a : α) :
    a∈injRows S m ↔ RowInjective m a := by
  classical
  simp only [injRows,List.mem_filter,hs a,true_and,Bool.not_eq_true]
  have he := hasCollision_iff S m hs a
  cases h : hasCollision S m a <;> simp_all

theorem injRows_length_le_one (hn : S.Nodup) (hs : ∀ x : α, x∈S) (R : Nat)
    (hrn : R<S.length) (hbound : ∀ a b, a≠b → overlap S m a b≤R) :
    (injRows S m).length ≤ 1 := by
  apply length_le_one_of_all_eq
  · exact List.Nodup.sublist List.filter_sublist hn
  · intro a ha b hb
    by_cases he : a=b
    · exact he
    · have h := overlap_of_injective S m hn hs a b ((mem_injRows S m hs a).mp ha) ((mem_injRows S m hs b).mp hb)
      have hbnd := hbound a b he
      omega

theorem noninjRows_length_ge (hn : S.Nodup) (hs : ∀ x : α, x∈S) (R : Nat)
    (hrn : R<S.length) (hbound : ∀ a b, a≠b → overlap S m a b≤R) :
    S.length-1 ≤ (noninjRows S m).length := by
  have hpart := length_filter_partition S (hasCollision S m)
  change (noninjRows S m).length+(injRows S m).length=S.length at hpart
  have hj := injRows_length_le_one S m hn hs R hrn hbound
  omega

theorem noninjCappedMass (hn : S.Nodup) (hs : ∀ x : α, x∈S) (hc : Commutative m)
    (R : Nat) (hR : 0<R) (hrn : R<S.length)
    (hbound : ∀ a b, a≠b → overlap S m a b≤R) :
    S.length*(noninjRows S m).length ≤ 2*sumBy (noninjRows S m) (capMass S m R) := by
  let n := S.length
  let Q := noninjRows S m
  let J := injRows S m
  let t := capMass S m R
  have hpart : Q.length+J.length=n := length_filter_partition S (hasCollision S m)
  have hmasspart : sumBy Q t+sumBy J t=sumBy S t := sumBy_filter_partition S (hasCollision S m) t
  have hj : J.length≤1 := injRows_length_le_one S m hn hs R hrn hbound
  have hmassj : sumBy J t=J.length*n := by
    calc
      _ = sumBy J (fun _ => n) := sumBy_congr J (fun a ha => capMass_of_injective S m hn hs R hR a ((mem_injRows S m hs a).mp ha))
      _ = _ := sumBy_const J n
  have htotal := totalCappedMass S m hn hs hc R hR (by omega) hbound
  change n*(n+1)≤2*sumBy S t at htotal
  rw [←hmasspart,hmassj,Nat.mul_add] at htotal
  have hjn : J.length*n≤n := by simpa using Nat.mul_le_mul_right n hj
  have hprod : n*n = n*Q.length+J.length*n := by
    calc
      n*n = n*(Q.length+J.length) := congrArg (n*·) hpart.symm
      _ = _ := by grind
  rw [Nat.mul_add,Nat.mul_one,hprod] at htotal
  change n*Q.length ≤ 2*sumBy Q t
  omega

def collisionCount (S : List α) (m : α → α → α) (a : α) : Nat :=
  sumBy S (fun x => sumBy S (fun y => if y≠x ∧ m a y=m a x then 1 else 0))

theorem collisionCount_eq_squares (hn : S.Nodup) (hs : ∀ x : α, x∈S) (a : α) :
    S.length+collisionCount S m a = sumBy S (fun z => rowCount S m a z*rowCount S m a z) := by
  let f : α → α → Nat := fun x y => if m a y=m a x then 1 else 0
  have hfull : sumBy S (fun x => sumBy S (f x)) = sumBy S (fun z => rowCount S m a z*rowCount S m a z) := by
    exact (sumBy_fiber S S hn (m a) (fun _ _ => hs _) (rowCount S m a)).symm
  have hd := sumBy_offdiag S hn f
  have hdiag : sumBy S (fun x => f x x)=S.length := by simp [f]
  have hoff : sumBy S (fun x => sumBy S (fun y => if y≠x then f x y else 0))=collisionCount S m a := by
    unfold collisionCount
    apply sumBy_congr
    intro x hx
    apply sumBy_congr
    intro y hy
    by_cases h : y=x <;> simp [h,f]
  rw [hdiag,hoff, hfull] at hd
  exact hd.symm

theorem noninjCollisionBound (hn : S.Nodup) (hs : ∀ x : α, x∈S) (hc : Commutative m)
    (hm : Medial m) (R : Nat) (hrn : R<S.length)
    (hbound : ∀ a b, a≠b → overlap S m a b≤R) (a : α) (ha : ¬RowInjective m a) :
    S.length*(S.length-R) ≤ R*collisionCount S m a := by
  have hcs := cauchy_support S (rowCount S m a)
  rw [rowCount_total S m hn hs a,←collisionCount_eq_squares S m hn hs a] at hcs
  have hsup := rowSupport_le S m hn hs hc hm R hrn hbound a ha
  have hub := Nat.le_trans hcs (Nat.mul_le_mul_right (S.length+collisionCount S m a) hsup)
  rw [Nat.mul_add] at hub
  have hspl : S.length*S.length = R*S.length + S.length*(S.length-R) := by
    have he : S.length=R+(S.length-R) := by omega
    calc
      _ = S.length*(R+(S.length-R)) := congrArg (S.length*·) he
      _ = _ := by grind
  omega

theorem weightedCollisionIdentity (u : α → Nat) :
    sumBy S (fun a => u a*collisionCount S m a) =
      sumBy S (fun x => sumBy S (fun y => if y≠x then sumBy (equalizer S m x y) u else 0)) := by
  unfold collisionCount
  simp only [←sumBy_mul_left]
  rw [sumBy_swap S S (fun a x => sumBy S (fun y => u a*(if y≠x ∧ m a y=m a x then 1 else 0)))]
  apply sumBy_congr
  intro x hx
  rw [sumBy_swap S S (fun a y => u a*(if y≠x ∧ m a y=m a x then 1 else 0))]
  apply sumBy_congr
  intro y hy
  by_cases he : y=x
  · subst y; simp
  · simp [he]
    unfold equalizer
    rw [sumBy_filter]
    apply sumBy_congr
    intro a ha
    by_cases h : m a x=m a y
    · simp [h]
    · simp [h,Ne.symm h]

theorem weightedCollisionLower (hn : S.Nodup) (hs : ∀ x : α, x∈S) (hc : Commutative m)
    (hm : Medial m) (R : Nat) (hrn : R<S.length)
    (hbound : ∀ a b, a≠b → overlap S m a b≤R) (u : α → Nat) :
    S.length*(S.length-R)*sumBy (noninjRows S m) u ≤
      R*sumBy S (fun x => sumBy S (fun y => if y≠x then sumBy (equalizer S m x y) u else 0)) := by
  rw [←weightedCollisionIdentity S m u]
  rw [←sumBy_mul_left,←sumBy_mul_left]
  unfold noninjRows
  rw [sumBy_filter]
  apply sumBy_mono
  intro a ha
  by_cases h : hasCollision S m a=true
  · have hninj := (hasCollision_iff S m hs a).mp h
    have hl := noninjCollisionBound S m hn hs hc hm R hrn hbound a hninj
    simp only [h,if_true]
    have he : R*(u a*collisionCount S m a) = (R*collisionCount S m a)*u a := by grind
    rw [he]
    exact Nat.mul_le_mul_right (u a) hl
  · simp [h]


theorem commonSupport_le (hn : S.Nodup) (hs : ∀ x : α, x∈S) (hc : Commutative m)
    (hm : Medial m) (R : Nat) (hrn : R<S.length)
    (hbound : ∀ a b, a≠b → overlap S m a b≤R)
    (x y : α) (hxy : x≠y) (A : List α) (hA : A ⊆ equalizer S m x y) (w : α → Nat) :
    (S.filter (fun z => decide (0<sumBy A (fun a => w a*capCount S m R a z)))).length ≤ R := by
  obtain ⟨z,hz⟩ := separating_column S m hn hs R hrn hbound x y hxy
  let I := S.filter (fun t => decide (0<sumBy A (fun a => w a*capCount S m R a t)))
  have hsub : I ⊆ equalizer S m (m x z) (m y z) := by
    intro t ht
    have htpos : 0<sumBy A (fun a => w a*capCount S m R a t) := by
      simpa using (List.mem_filter.mp ht).2
    obtain ⟨a,ha,hpos⟩ := (sumBy_pos_iff A _).mp htpos
    have hcap : 0<capCount S m R a t := by
      by_cases h : capCount S m R a t=0
      · simp [h] at hpos
      · omega
    have hcnt : 0<rowCount S m a t := by unfold capCount at hcap; omega
    obtain ⟨s,hsm,heq⟩ := (countBy_pos_iff S (m a) t).mp hcnt
    have he := ((mem_equalizer S m a x y).mp (hA ha)).2
    exact (mem_equalizer S m t (m x z) (m y z)).mpr ⟨hs t,heq ▸ propagation m hm a s x y z he⟩
  have hni : I.Nodup := List.Nodup.sublist List.filter_sublist hn
  exact Nat.le_trans (List.Nodup.length_le_of_subset hni hsub)
    (Nat.le_trans (equalizer_length_le_overlap S m hn hs hc _ _) (hbound _ _ hz))

theorem capInner_diag (R : Nat) (a : α) :
    sumBy S (fun z => capCount S m R a z*capCount S m R a z) ≤ R*capMass S m R a := by
  unfold capMass
  rw [←sumBy_mul_left]
  apply sumBy_mono S
  intro z hz
  exact Nat.mul_le_mul_right _ (Nat.min_le_right ..)

theorem capInner_offdiag (R : Nat)
    (hbound : ∀ a b, a≠b → overlap S m a b≤R) (a b : α) (hab : a≠b) :
    sumBy S (fun z => capCount S m R a z*capCount S m R b z) ≤ R*R := by
  have hpt : ∀ z ∈ S, capCount S m R a z*capCount S m R b z ≤
      R*min (rowCount S m a z) (rowCount S m b z) := by
    intro z hz
    unfold capCount
    by_cases h : rowCount S m a z≤rowCount S m b z
    · rw [Nat.min_eq_left h]
      have h := Nat.mul_le_mul (Nat.min_le_left (rowCount S m a z) R) (Nat.min_le_right (rowCount S m b z) R)
      simpa [Nat.mul_comm] using h
    · have h' : rowCount S m b z≤rowCount S m a z := by omega
      rw [Nat.min_eq_right h']
      exact Nat.mul_le_mul (Nat.min_le_right ..) (Nat.min_le_left ..)
  have h := sumBy_mono S hpt
  rw [sumBy_mul_left] at h
  exact Nat.le_trans h (Nat.mul_le_mul_left R (hbound a b hab))

/-- Integer-weight form of the common-support packing inequality. -/
theorem weightedPacking (hn : S.Nodup) (hs : ∀ x : α, x∈S) (hc : Commutative m)
    (hm : Medial m) (R : Nat) (hrn : R<S.length)
    (hbound : ∀ a b, a≠b → overlap S m a b≤R)
    (x y : α) (hxy : x≠y) (A : List α) (hnA : A.Nodup)
    (hA : A ⊆ equalizer S m x y) (w : α → Nat)
    (htR : ∀ a ∈ A, R≤capMass S m R a) :
    (sumBy A (fun a => w a*capMass S m R a))*(sumBy A (fun a => w a*capMass S m R a)) ≤
      R*R*R*(sumBy A w)*(sumBy A w) +
      R*R*sumBy A (fun a => w a*w a*(capMass S m R a-R)) := by
  let c := capCount S m R
  let t := capMass S m R
  let W := sumBy A w
  let T := sumBy A (fun a => w a*t a)
  let U := sumBy A (fun a => w a*w a*(t a-R))
  let D : α → Nat := fun z => sumBy A (fun a => w a*c a z)
  let K : α → α → Nat := fun a b => sumBy S (fun z => c a z*c b z)
  have hsum : sumBy S D=T := by
    unfold D T t capMass
    rw [sumBy_swap S A (fun z a => w a*c a z)]
    simp only [sumBy_mul_left]
    rfl
  have hcs := cauchy_support S D
  have hsupp := commonSupport_le S m hn hs hc hm R hrn hbound x y hxy A hA w
  change (S.filter (fun z => decide (0<D z))).length ≤ R at hsupp
  rw [hsum] at hcs
  have hcs' := Nat.le_trans hcs (Nat.mul_le_mul_right (sumBy S (fun z => D z*D z)) hsupp)
  have hsq : sumBy S (fun z => D z*D z) =
      sumBy A (fun a => sumBy A (fun b => w a*w b*K a b)) := by
    calc
      _ = sumBy S (fun z => sumBy A (fun a => sumBy A (fun b => (w a*c a z)*(w b*c b z)))) := by
        apply sumBy_congr S
        intro z hz
        simp only [sumBy_mul_left,sumBy_mul_right,D]
      _ = sumBy A (fun a => sumBy S (fun z => sumBy A (fun b => (w a*c a z)*(w b*c b z)))) :=
        sumBy_swap S A _
      _ = _ := by
        apply sumBy_congr A
        intro a ha
        rw [sumBy_swap S A (fun z b => (w a*c a z)*(w b*c b z))]
        apply sumBy_congr A
        intro b hb
        unfold K
        rw [←sumBy_mul_left]
        apply sumBy_congr S
        intro z hz
        grind
  have hK : ∀ a ∈ A, ∀ b ∈ A, K a b ≤ R*R+(if b=a then R*(t a-R) else 0) := by
    intro a ha b hb
    by_cases he : b=a
    · subst b
      have ht := htR a ha
      have hdiag := capInner_diag S m R a
      have he : R*R+R*(t a-R)=R*t a := by
        have hspl : R+(t a-R)=t a := by change R≤t a at ht; omega
        rw [←Nat.mul_add,hspl]
      simpa [he] using hdiag
    · have h := capInner_offdiag S m R hbound a b (Ne.symm he)
      simpa [K,he] using h
  have hboundSum := sumBy_mono A
    (f := fun a => sumBy A (fun b => w a*w b*K a b))
    (g := fun a => sumBy A (fun b => w a*w b*(R*R+(if b=a then R*(t a-R) else 0))))
    (fun a ha => sumBy_mono A (fun b hb => Nat.mul_le_mul_left _ (hK a ha b hb)))
  have hsumBound : sumBy A (fun a => sumBy A (fun b => w a*w b*(R*R+(if b=a then R*(t a-R) else 0)))) =
      R*R*W*W+R*U := by
    calc
      _ = sumBy A (fun a => R*R*(w a*W)+R*(w a*w a*(t a-R))) := by
        apply sumBy_congr A
        intro a ha
        calc
          _ = sumBy A (fun b => R*R*(w a*w b)+(if b=a then R*(w a*w b*(t a-R)) else 0)) := by
            apply sumBy_congr A
            intro b hb
            by_cases h : b=a <;> simp [h,Nat.mul_add] <;> grind
          _ = _ := by
            rw [sumBy_add,sumBy_mul_left,sumBy_mul_left,sumBy_eq_indicator A hnA a _]
            simp [ha,W]
      _ = _ := by
        rw [sumBy_add,sumBy_mul_left,sumBy_mul_right,sumBy_mul_left]
        change R*R*(W*W)+R*U=R*R*W*W+R*U
        grind
  rw [hsumBound] at hboundSum
  rw [hsq] at hcs'
  have hres := Nat.le_trans hcs' (Nat.mul_le_mul_left R hboundSum)
  change T*T ≤ R*R*R*W*W+R*R*U
  calc
    T*T ≤ R*(R*R*W*W+R*U) := hres
    _ = _ := by grind

end Magma

theorem commonMultiple {α : Type u} (A : List α) (g : α → Nat)
    (hpos : ∀ a ∈ A, 0<g a) : ∃ D, 0<D ∧ ∀ a ∈ A, g a ∣ D := by
  induction A with
  | nil => exact ⟨1,by omega,by simp⟩
  | cons a as ih =>
    obtain ⟨D,hD,hdiv⟩ := ih (fun b hb => hpos b (by simp [hb]))
    refine ⟨g a*D,Nat.mul_pos (hpos a (by simp)) hD,?_⟩
    intro b hb
    simp only [List.mem_cons] at hb
    rcases hb with rfl | hb
    · exact Nat.dvd_mul_right ..
    · exact Nat.dvd_trans (hdiv b hb) (Nat.dvd_mul_left ..)

theorem ratioCross (s L n t R : Nat) (hR : R≤t) (ht : t≤n) :
    (s*n+L)*(t-R) ≤ (s*t+L)*(n-R) := by
  have hnr : n-R=(t-R)+(n-t) := by omega
  have hn : n=t+(n-t) := by omega
  have htr : t=R+(t-R) := by omega
  have he : (s*t+L)*(n-R) = (s*n+L)*(t-R)+(s*R+L)*(n-t) := by
    grind
  rw [he]
  omega

theorem scaleThreshold_le (s L R : Nat) (hR : 0<R) (hscale : s*s*R*R*R≤L*L) : s*R≤L := by
  have hp : (s*R)*(s*R) = s*s*R*R := by grind
  have h1 : s*s*R*R≤s*s*R*R*R := by
    have h := Nat.mul_le_mul_left (s*s*R*R) (show 1≤R by omega)
    simpa using h
  exact Nat.mul_self_le_mul_self_iff.mp (by rw [hp]; exact Nat.le_trans h1 hscale)

/-- The weighted packing inequality yields a threshold-mass bound using only
    integer weights, cleared by a common multiple of the positive denominators. -/
theorem scaledPackingBound {α : Type u} (A : List α) (t : α → Nat)
    (n R s L : Nat) (hscale : s*s*R*R*R≤L*L)
    (ht : ∀ a ∈ A, R<t a ∧ L<s*t a ∧ t a≤n)
    (hpack : ∀ w : α → Nat,
      (sumBy A (fun a => w a*t a))*(sumBy A (fun a => w a*t a)) ≤
      R*R*R*(sumBy A w)*(sumBy A w)+R*R*sumBy A (fun a => w a*w a*(t a-R))) :
    (s*n+L)*sumBy A (fun a => s*t a-L) ≤ s*s*R*R*(n-R) := by
  let u := fun a => s*t a-L
  obtain ⟨D,hD,hdiv⟩ := commonMultiple A (fun a => t a-R) (fun a ha => by have h := (ht a ha).1; omega)
  let w := fun a => (D/(t a-R))*u a
  let W := sumBy A w
  let T := sumBy A (fun a => w a*t a)
  let U := sumBy A (fun a => w a*u a)
  let V := sumBy A (fun a => w a*w a*(t a-R))
  have hw (a : α) (ha : a∈A) : w a*(t a-R)=D*u a := by
    have h := Nat.div_mul_cancel (hdiv a ha)
    unfold w
    calc
      _ = (D/(t a-R)*(t a-R))*u a := by grind
      _ = _ := by rw [h]
  have hu (a : α) (ha : a∈A) : u a+L=s*t a := by
    have h := (ht a ha).2.1
    dsimp [u]; omega
  have hT : s*T=U+L*W := by
    unfold T U W
    rw [←sumBy_mul_left,←sumBy_mul_left,←sumBy_add]
    apply sumBy_congr A
    intro a ha
    calc
      s*(w a*t a) = w a*(s*t a) := by grind
      _ = _ := by rw [←hu a ha]; grind
  have hV : V=D*U := by
    unfold V U
    rw [←sumBy_mul_left]
    apply sumBy_congr A
    intro a ha
    calc
      w a*w a*(t a-R)=w a*(w a*(t a-R)) := by grind
      _ = _ := by rw [hw a ha]; grind
  have hp := hpack w
  change T*T ≤ R*R*R*W*W+R*R*V at hp
  rw [hV] at hp
  have hsc := Nat.mul_le_mul_left (s*s) hp
  have hscaled : (s*T)*(s*T) ≤ s*s*R*R*R*W*W+s*s*R*R*D*U := by
    have hl : (s*T)*(s*T)=s*s*(T*T) := by grind
    have hr : s*s*(R*R*R*W*W+R*R*(D*U))=s*s*R*R*R*W*W+s*s*R*R*D*U := by grind
    rw [hl,←hr]
    exact hsc
  have hmain : (s*T)*(s*T) ≤ L*L*W*W+s*s*R*R*D*U :=
    Nat.le_trans hscaled (Nat.add_le_add_right (Nat.mul_le_mul_right W (Nat.mul_le_mul_right W hscale)) _)
  rw [hT] at hmain
  have hexpand : (U+L*W)*(U+L*W)=L*L*W*W+U*(U+2*L*W) := by grind
  rw [hexpand] at hmain
  have hc : U*(U+2*L*W) ≤ s*s*R*R*D*U := by omega
  by_cases hU : 0<U
  · have hc' : U+2*L*W ≤ s*s*R*R*D := by
      rw [Nat.mul_comm U (U+2*L*W)] at hc
      exact Nat.le_of_mul_le_mul_right hc hU
    have hpt : ∀ a ∈ A, (s*n+L)*D*u a ≤ (n-R)*(w a*(s*t a+L)) := by
      intro a ha
      have hr := ratioCross s L n (t a) R (by have := (ht a ha).1; omega) (ht a ha).2.2
      have hrw := Nat.mul_le_mul_left (w a) hr
      have hleft : w a*((s*n+L)*(t a-R))=(s*n+L)*(w a*(t a-R)) := by grind
      have hright : w a*((s*t a+L)*(n-R))=(n-R)*(w a*(s*t a+L)) := by grind
      rw [hleft,hw a ha,hright] at hrw
      simpa [Nat.mul_assoc] using hrw
    have htot := sumBy_mono A hpt
    rw [sumBy_mul_left,sumBy_mul_left] at htot
    have hsum : sumBy A (fun a => w a*(s*t a+L))=U+2*L*W := by
      calc
        _ = sumBy A (fun a => w a*u a+(2*L)*w a) := by
          apply sumBy_congr A
          intro a ha
          rw [←hu a ha]
          grind
        _ = _ := by rw [sumBy_add,sumBy_mul_left]
    rw [hsum] at htot
    have hb := Nat.le_trans htot (Nat.mul_le_mul_left (n-R) hc')
    have hl : (s*n+L)*D*sumBy A u = D*((s*n+L)*sumBy A u) := by grind
    have hr : (n-R)*(s*s*R*R*D)=D*(s*s*R*R*(n-R)) := by grind
    rw [hl,hr] at hb
    exact Nat.le_of_mul_le_mul_left hb hD
  · have hU0 : U=0 := by omega
    have hzero : sumBy A u=0 := by
      apply (sumBy_eq_zero_iff A u).mpr
      intro a ha
      have hz := (sumBy_eq_zero_iff A (fun a => w a*u a)).mp hU0 a ha
      by_cases h : u a=0
      · exact h
      · have hw0 : w a=0 := by
          rcases Nat.mul_eq_zero.mp hz with he | he
          · exact he
          · exact False.elim (h he)
        have hprod := hw a ha
        rw [hw0,Nat.zero_mul] at hprod
        rcases Nat.mul_eq_zero.mp hprod.symm with hdz | huz
        · omega
        · exact huz
    change (s*n+L)*sumBy A u≤s*s*R*R*(n-R)
    simp [hzero]


section Final
variable {α : Type u} [DecidableEq α]
variable (S : List α) (m : α → α → α)

theorem thresholdEqualizerBound (hn : S.Nodup) (hs : ∀ x : α, x∈S) (hc : Commutative m)
    (hm : Medial m) (R : Nat) (hR : 0<R) (hrn : R<S.length)
    (hbound : ∀ a b, a≠b → overlap S m a b≤R)
    (s L : Nat) (hscale : s*s*R*R*R≤L*L) (x y : α) (hxy : x≠y) :
    (s*S.length+L)*sumBy (equalizer S m x y) (fun a => s*capMass S m R a-L) ≤
      s*s*R*R*(S.length-R) := by
  let E := equalizer S m x y
  let t := capMass S m R
  let u := fun a => s*t a-L
  let A := E.filter (fun a => decide (0<u a))
  have he : E.Nodup := List.Nodup.sublist List.filter_sublist hn
  have hnA : A.Nodup := List.Nodup.sublist List.filter_sublist he
  have hA : A ⊆ E := List.Sublist.subset List.filter_sublist
  have hsr := scaleThreshold_le s L R hR hscale
  have ht : ∀ a ∈ A, R<t a ∧ L<s*t a ∧ t a≤S.length := by
    intro a ha
    have hup : 0<u a := by simpa using (List.mem_filter.mp ha).2
    have hu : L<s*t a := by dsimp [u] at hup; omega
    have htR : R<t a := by
      by_cases h : R<t a
      · exact h
      · have hb := Nat.mul_le_mul_left s (show t a≤R by omega)
        omega
    exact ⟨htR,hu,capMass_le_length S m hn hs R a⟩
  have hp := scaledPackingBound A t S.length R s L hscale ht
    (fun w => weightedPacking S m hn hs hc hm R hrn hbound x y hxy A hnA hA w
      (fun a ha => Nat.le_of_lt (ht a ha).1))
  change (s*S.length+L)*sumBy A u≤s*s*R*R*(S.length-R) at hp
  have hsum : sumBy A u=sumBy E u := sumBy_on_support E u u (by simp)
  rw [hsum] at hp
  exact hp

/-- For every integer threshold L/scale at least R^(3/2), the indicated
    quadratic restriction follows directly from finite row overlaps. -/
theorem thresholdInequality (hn : S.Nodup) (hs : ∀ x : α, x∈S) (hc : Commutative m)
    (hm : Medial m) (R : Nat) (hR : 0<R) (hrn : R<S.length) (hn2 : 2≤S.length)
    (hbound : ∀ a b, a≠b → overlap S m a b≤R)
    (s L : Nat) (hscale : s*s*R*R*R≤L*L) :
    (s*S.length+L)*(s*S.length-2*L) ≤ 2*s*s*R*R*R := by
  let n := S.length
  let Q := noninjRows S m
  let t := capMass S m R
  let u := fun a => s*t a-L
  let M := s*n+L
  let B := s*s*R*R*(n-R)
  let U := sumBy Q u
  let P := sumBy S (fun x => sumBy S (fun y => if y≠x then sumBy (equalizer S m x y) u else 0))
  have hnR : 0<n-R := by omega
  have hn : 0<n := by omega
  have hcL := weightedCollisionLower S m (by assumption) hs hc hm R hrn hbound u
  change n*(n-R)*U≤R*P at hcL
  have hp : M*P ≤ n*(n-1)*B := by
    unfold P
    rw [←sumBy_mul_left]
    simp only [←sumBy_mul_left]
    have hb := sumBy_mono S (f := fun x => sumBy S (fun y => M*(if y≠x then sumBy (equalizer S m x y) u else 0)))
      (g := fun x => sumBy S (fun y => if y≠x then B else 0)) (fun x hx =>
        sumBy_mono S (fun y hy => by
          by_cases hxy : y=x
          · simp [hxy]
          · simp [hxy]
            exact thresholdEqualizerBound S m (by assumption) hs hc hm R hR hrn hbound s L hscale x y (Ne.symm hxy)))
    rw [sumBy_offdiag_const S (by assumption) B] at hb
    exact hb
  have hC := Nat.mul_le_mul_left M hcL
  have hP := Nat.mul_le_mul_left R hp
  have hLC : M*(n*(n-R)*U)=n*(n-R)*(M*U) := by grind
  have hMC : M*(R*P)=R*(M*P) := by grind
  have hRC : R*(n*(n-1)*B)=n*(n-R)*(s*s*R*R*R*(n-1)) := by dsimp [B]; grind
  rw [hLC,hMC] at hC
  rw [hRC] at hP
  have hMU : M*U≤s*s*R*R*R*(n-1) := Nat.le_of_mul_le_mul_left (Nat.le_trans hC hP) (Nat.mul_pos hn hnR)
  have hmass := noninjCappedMass S m (by assumption) hs hc R hR hrn hbound
  change n*Q.length≤2*sumBy Q t at hmass
  have hsm := Nat.mul_le_mul_left s hmass
  have hsum : s*sumBy Q t ≤ U+L*Q.length := by
    unfold U
    rw [←sumBy_mul_left]
    have hb := sumBy_mono Q (f := fun a => s*t a) (g := fun a => u a+L)
      (fun a ha => by dsimp [u]; omega)
    rw [sumBy_add,sumBy_const] at hb
    simpa [Nat.mul_comm] using hb
  have hscaled : s*n*Q.length ≤ 2*(U+L*Q.length) := by
    have hl : s*(n*Q.length)=s*n*Q.length := by grind
    have hr : s*(2*sumBy Q t)=2*(s*sumBy Q t) := by grind
    rw [hl,hr] at hsm
    exact Nat.le_trans hsm (Nat.mul_le_mul_left 2 hsum)
  have hsub : (s*n-2*L)*Q.length≤2*U := by
    rw [Nat.mul_sub_right_distrib]
    have hd : 2*(U+L*Q.length)=2*U+(2*L)*Q.length := by grind
    rw [hd] at hscaled
    omega
  have hlow := Nat.mul_le_mul_left M hsub
  have he1 : M*((s*n-2*L)*Q.length)=Q.length*(M*(s*n-2*L)) := by grind
  have he2 : M*(2*U)=2*(M*U) := by grind
  rw [he1,he2] at hlow
  have hq := noninjRows_length_ge S m (by assumption) hs R hrn hbound
  change n-1≤Q.length at hq
  have h1 := Nat.mul_le_mul_right (M*(s*n-2*L)) hq
  have h2 := Nat.mul_le_mul_left 2 hMU
  have he3 : 2*(s*s*R*R*R*(n-1))=(n-1)*(2*s*s*R*R*R) := by grind
  rw [he3] at h2
  exact Nat.le_of_mul_le_mul_left (Nat.le_trans (Nat.le_trans h1 hlow) h2) (by omega)

theorem overlapBound_pos (hn : S.Nodup) (hs : ∀ x : α, x∈S) (hc : Commutative m)
    (R : Nat) (hn2 : 2≤S.length) (hbound : ∀ a b, a≠b → overlap S m a b≤R) : 0<R := by
  obtain ⟨a,b,hab⟩ : ∃ a b : α, a≠b := by
    cases S with
    | nil => simp at hn2
    | cons a xs =>
      cases xs with
      | nil => simp at hn2
      | cons b bs =>
        exact ⟨a,b,fun he => (List.nodup_cons.mp hn).1 (by simp [he])⟩
  have ha : 0<rowCount S m a (m a b) := (countBy_pos_iff S (m a) (m a b)).mpr ⟨b,hs b,rfl⟩
  have hb : 0<rowCount S m b (m a b) := (countBy_pos_iff S (m b) (m a b)).mpr ⟨a,hs a,hc b a⟩
  have hmin := sumBy_le_of_mem S (fun z => min (rowCount S m a z) (rowCount S m b z)) (hs (m a b))
  have h := hbound a b hab
  unfold overlap at h
  omega

/-- Fully finite, source-faithful overlap theorem. No assumptions on image
    collapse, associativity, or row injectivity. This rational coefficient
    differs from the analytic optimum of our argument by less than 0.1%. -/
theorem generalMedialExponent (hn : S.Nodup) (hs : ∀ x : α, x∈S) (hn2 : 2≤S.length)
    (hc : Commutative m) (hm : Medial m) (R : Nat)
    (hbound : ∀ a b, a≠b → overlap S m a b≤R) :
    256*S.length*S.length < 1681*R*R*R := by
  let n := S.length
  have hR := overlapBound_pos S m hn hs hc R hn2 hbound
  by_cases hrn : R<S.length
  · by_cases hgoal : 256*n*n < 1681*R*R*R
    · exact hgoal
    · have hnot : 1681*R*R*R≤256*n*n := by omega
      have hscl : 41*41*R*R*R≤(16*n)*(16*n) := by
        have he : (16*n)*(16*n)=256*n*n := by grind
        rw [he]
        exact hnot
      have h := thresholdInequality S m hn hs hc hm R hR hrn hn2 hbound 41 (16*n) hscl
      change (41*n+16*n)*(41*n-2*(16*n))≤2*41*41*R*R*R at h
      have hsub : 41*n-2*(16*n)=9*n := by omega
      have hadd : 41*n+16*n=57*n := by omega
      rw [hsub,hadd] at h
      have hleft : (57*n)*(9*n)=513*(n*n) := by grind
      have hright : 2*41*41*R*R*R=2*(1681*R*R*R) := by grind
      have hnot' : 256*n*n=256*(n*n) := by grind
      rw [hleft,hright] at h
      rw [hnot'] at hnot
      have hpos : 0<n*n := Nat.mul_pos (by omega) (by omega)
      omega
  · have hnR : n≤R := by omega
    have hsq := Nat.mul_le_mul hnR hnR
    have hcube : R*R≤R*R*R := by
      simpa using Nat.mul_le_mul_left (R*R) (show 1≤R by omega)
    have h1 : n*n≤R*R*R := Nat.le_trans hsq hcube
    have h2 : 256*n*n=256*(n*n) := by grind
    have h3 : 1681*R*R*R=1681*(R*R*R) := by grind
    change 256*n*n<1681*R*R*R
    rw [h2,h3]
    have hpos : 0<R*R*R := Nat.mul_pos (Nat.mul_pos hR hR) hR
    omega

end Final
#print axioms generalMedialExponent
#print axioms totalCappedMass
#print axioms weightedPacking
#print axioms weightedCollisionLower
#print axioms scaledPackingBound
#print axioms thresholdInequality

/-- Integer elimination of the real square root.  If every rational threshold
    above sqrt(B) satisfies the packing restriction, then the exact algebraic
    constant is forced.  A finite scale 75*n^3 suffices; no limit axioms. -/
theorem exactConstantFromThresholds (n B : Nat) (hn : 0<n)
    (H : ∀ s L : Nat, s*s*B≤L*L → (s*n+L)*(s*n-2*L)≤2*s*s*B) :
    (n*n-4*B)*(n*n-4*B) ≤ n*n*B := by
  let N := n*n
  let D := N-4*B
  change D*D≤N*B
  by_cases htriv : N≤4*B
  · have hd : D=0 := by dsimp [D]; omega
    simp [hd]
  · by_cases hok : D*D≤N*B
    · exact hok
    · have hBN : B<N := by omega
      let s := 75*n*n*n
      let Z := s*n
      let K := Nat.sqrt (s*s*B)
      let L := K+1
      have hs : 0<s := by dsimp [s]; exact Nat.mul_pos (Nat.mul_pos (Nat.mul_pos (by decide) hn) hn) hn
      have hz : 0<Z := Nat.mul_pos hs hn
      have hK := Nat.sqrt_le (s*s*B)
      change K*K≤s*s*B at hK
      have hL : s*s*B≤L*L := by
        have h := Nat.lt_succ_sqrt (s*s*B)
        exact Nat.le_of_lt h
      have hZ2 : Z*Z=s*s*N := by dsimp [Z,N]; grind
      have hBlt : s*s*B<Z*Z := by
        rw [hZ2]
        exact Nat.mul_lt_mul_of_pos_left hBN (Nat.mul_pos hs hs)
      have hKlt : K<Z := by
        by_cases h : K<Z
        · exact h
        · have hb := Nat.mul_self_le_mul_self_iff.mpr (show Z≤K by omega)
          omega
      have hLZ : L≤Z := by dsimp [L]; omega
      have hL2 : L*L≤s*s*B+2*L := by
        have he : L*L=K*K+2*K+1 := by dsimp [L]; grind
        have hl : 2*L=2*K+2 := by dsimp [L]; omega
        rw [he,hl]
        omega
      have hthreshold := H s L hL
      change (Z+L)*(Z-2*L)≤2*s*s*B at hthreshold
      have hplus : Z≤(Z-2*L)+2*L := by omega
      have hmul := Nat.mul_le_mul_left (Z+L) hplus
      rw [Nat.mul_add] at hmul
      have hsum : (Z+L)*Z≤2*s*s*B+(Z+L)*(2*L) :=
        Nat.le_trans hmul (Nat.add_le_add_right hthreshold _)
      have hleft : (Z+L)*Z=Z*Z+Z*L := by grind
      have hright : (Z+L)*(2*L)=2*(Z*L)+2*(L*L) := by grind
      rw [hleft,hright] at hsum
      have hZineq : Z*Z≤2*s*s*B+Z*L+2*(L*L) := by omega
      have hBcoef : 2*s*s*B=2*(s*s*B) := by grind
      rw [hBcoef] at hZineq
      have hsd : s*s*D≤(Z+4)*L := by
        have hde : s*s*D=s*s*N-4*(s*s*B) := by
          unfold D
          rw [Nat.mul_sub_left_distrib]
          have he : s*s*(4*B)=4*(s*s*B) := by grind
          rw [he]
        have hR : (Z+4)*L=Z*L+4*L := by grind
        rw [hde,hR]
        rw [hZ2] at hZineq
        omega
      have hsq := Nat.mul_self_le_mul_self_iff.mpr hsd
      have hLbound : L*L≤s*s*B+2*Z := by omega
      have hSB : s*s*B≤Z*Z := Nat.le_of_lt hBlt
      have hZsq : Z*Z≤Z*Z*Z := by
        simpa using Nat.mul_le_mul_left (Z*Z) (show 1≤Z by omega)
      have hZsingle : Z≤Z*Z*Z := by
        have h := Nat.mul_le_mul_left Z (show 1≤Z by omega)
        exact Nat.le_trans (by simpa using h) hZsq
      have h1 : (Z+4)*(Z+4)=Z*Z+8*Z+16 := by grind
      have hupper : (s*s*B+2*Z)*((Z+4)*(Z+4)) ≤
          s*s*B*(Z*Z)+74*(Z*Z*Z) := by
        have hmon := Nat.mul_le_mul_right (8*Z+16) hSB
        have he : (s*s*B+2*Z)*((Z+4)*(Z+4)) =
            s*s*B*(Z*Z)+s*s*B*(8*Z+16)+2*Z*((Z+4)*(Z+4)) := by grind
        have hpoly : Z*Z*(8*Z+16)+2*Z*((Z+4)*(Z+4)) =
            10*(Z*Z*Z)+32*(Z*Z)+32*Z := by grind
        rw [he]
        have haux : s*s*B*(8*Z+16)+2*Z*((Z+4)*(Z+4)) ≤
            Z*Z*(8*Z+16)+2*Z*((Z+4)*(Z+4)) := Nat.add_le_add_right hmon _
        rw [hpoly] at haux
        omega
      have hcombine : (s*s*D)*(s*s*D) ≤ s*s*B*(Z*Z)+74*(Z*Z*Z) := by
        have he : ((Z+4)*L)*((Z+4)*L) = (L*L)*((Z+4)*(Z+4)) := by grind
        rw [he] at hsq
        exact Nat.le_trans hsq (Nat.le_trans (Nat.mul_le_mul_right _ hLbound) hupper)
      have hbad : N*B+1≤D*D := by omega
      let S4 := s*s*s*s
      have hlow := Nat.mul_le_mul_left S4 hbad
      have he1 : (s*s*D)*(s*s*D)=S4*(D*D) := by dsimp [S4]; grind
      have he2 : s*s*B*(Z*Z)=S4*(N*B) := by dsimp [S4,Z,N]; grind
      have he3 : S4*(N*B+1)=S4*(N*B)+S4 := by rw [Nat.mul_add,Nat.mul_one]
      have he4 : S4=75*(Z*Z*Z) := by dsimp [S4,Z,s]; grind
      rw [he1,he2] at hcombine
      rw [he3] at hlow
      have hcon := Nat.le_trans hlow hcombine
      have hS : S4≤74*(Z*Z*Z) := by omega
      rw [he4] at hS
      have hpos : 0<Z*Z*Z := Nat.mul_pos (Nat.mul_pos hz hz) hz
      omega

section Exact
variable {α : Type u} [DecidableEq α]
variable (S : List α) (m : α → α → α)

/-- The exact universal analytic coefficient, expressed without real numbers.
    Equivalent over the reals to R^3 >= (9-sqrt(17))/32 * n^2. -/
theorem generalMedialExactConstant (hn : S.Nodup) (hs : ∀ x : α, x∈S) (hn2 : 2≤S.length)
    (hc : Commutative m) (hm : Medial m) (R : Nat)
    (hbound : ∀ a b, a≠b → overlap S m a b≤R) :
    (S.length*S.length-4*(R*R*R))*(S.length*S.length-4*(R*R*R)) ≤
      S.length*S.length*(R*R*R) := by
  let n := S.length
  let B := R*R*R
  change (n*n-4*B)*(n*n-4*B)≤n*n*B
  have hR := overlapBound_pos S m hn hs hc R hn2 hbound
  by_cases hrn : R<S.length
  · apply exactConstantFromThresholds n B (by omega)
    intro s L hscale
    have he : s*s*R*R*R=s*s*B := by dsimp [B]; grind
    have h := thresholdInequality S m hn hs hc hm R hR hrn hn2 hbound s L (by rwa [he])
    have he2 : 2*s*s*R*R*R=2*s*s*B := by dsimp [B]; grind
    rwa [he2] at h
  · have hnR : n≤R := by omega
    have hsq := Nat.mul_le_mul hnR hnR
    have hcube : R*R≤B := by
      simpa [B] using Nat.mul_le_mul_left (R*R) (show 1≤R by omega)
    have h := Nat.le_trans hsq hcube
    have hz : n*n-4*B=0 := by omega
    simp [hz]

end Exact
#print axioms exactConstantFromThresholds
#print axioms generalMedialExactConstant

section Matching
variable {α : Type u} {β : Type v} [DecidableEq α] [DecidableEq β]

def fiberList (L : List α) (f : α → β) (z : β) : List α := L.filter (fun x => decide (f x=z))

theorem fiberList_length (L : List α) (f : α → β) (z : β) :
    (fiberList L f z).length=countBy L f z := by
  unfold fiberList countBy
  rw [←sumBy_indicator]
  simp

theorem mem_fiberList (L : List α) (f : α → β) (z : β) (a : α) :
    a∈fiberList L f z ↔ a∈L ∧ f a=z := by simp [fiberList,List.mem_filter]

theorem zip_fst_sublist (L R : List α) : (List.zip L R).map Prod.fst |>.Sublist L := by
  induction L generalizing R with
  | nil => simp
  | cons a as ih =>
    cases R with
    | nil => simp
    | cons b bs =>
      simp only [List.zip_cons_cons,List.map_cons]
      exact List.Sublist.cons₂ a (ih bs)

theorem zip_snd_sublist (L R : List α) : (List.zip L R).map Prod.snd |>.Sublist R := by
  induction L generalizing R with
  | nil => simp
  | cons a as ih =>
    cases R with
    | nil => simp
    | cons b bs =>
      simp only [List.zip_cons_cons,List.map_cons]
      exact List.Sublist.cons₂ b (ih bs)

/-- A list of pairs is a matching precisely when each projection is duplicate-free
    and each pair satisfies the allowed domains and output equality. -/
def IsMatching (L R : List α) (f g : α → β) (P : List (α×α)) : Prop :=
  (P.map Prod.fst).Nodup ∧ (P.map Prod.snd).Nodup ∧
  ∀ p ∈ P, p.1∈L ∧ p.2∈R ∧ f p.1=g p.2

theorem matchingBlock (L R : List α) (hnL : L.Nodup) (hnR : R.Nodup)
    (f g : α → β) (z : β) :
    ∃ P : List (α×α), IsMatching L R f g P ∧
      P.length=min (countBy L f z) (countBy R g z) ∧
      (∀ p∈P, f p.1=z ∧ g p.2=z) := by
  let A := fiberList L f z
  let B := fiberList R g z
  let P := A.zip B
  have hfst := zip_fst_sublist A B
  have hsnd := zip_snd_sublist A B
  have hnA : A.Nodup := List.Nodup.sublist List.filter_sublist hnL
  have hnB : B.Nodup := List.Nodup.sublist List.filter_sublist hnR
  have hf : ∀ p∈P, p.1∈L ∧ f p.1=z := fun p hp =>
    (mem_fiberList L f z p.1).mp (List.Sublist.subset hfst (List.mem_map.mpr ⟨p,hp,rfl⟩))
  have hg : ∀ p∈P, p.2∈R ∧ g p.2=z := fun p hp =>
    (mem_fiberList R g z p.2).mp (List.Sublist.subset hsnd (List.mem_map.mpr ⟨p,hp,rfl⟩))
  refine ⟨P,⟨List.Nodup.sublist hfst hnA,List.Nodup.sublist hsnd hnB,?_⟩,?_,?_⟩
  · intro p hp
    exact ⟨(hf p hp).1,(hg p hp).1,(hf p hp).2.trans (hg p hp).2.symm⟩
  · unfold P A B
    rw [List.length_zip,fiberList_length,fiberList_length]
  · intro p hp
    exact ⟨(hf p hp).2,(hg p hp).2⟩

theorem matchingExists (L R : List α) (hnL : L.Nodup) (hnR : R.Nodup)
    (f g : α → β) (Y : List β) (hnY : Y.Nodup) :
    ∃ P : List (α×α), IsMatching L R f g P ∧
      P.length=sumBy Y (fun z => min (countBy L f z) (countBy R g z)) ∧
      ∀ p∈P, f p.1∈Y := by
  induction Y with
  | nil => exact ⟨[],by simp [IsMatching],by simp,by simp⟩
  | cons z zs ih =>
    have hp := List.nodup_cons.mp hnY
    obtain ⟨A,hA,hAlen,hAcolor⟩ := matchingBlock L R hnL hnR f g z
    obtain ⟨B,hB,hBlen,hBcolor⟩ := ih hp.2
    refine ⟨A++B,?_,?_,?_⟩
    · refine ⟨?_,?_,?_⟩
      · rw [List.map_append,List.nodup_append]
        refine ⟨hA.1,hB.1,?_⟩
        intro a ha b hb he
        obtain ⟨p,hpA,hep⟩ := List.mem_map.mp ha
        obtain ⟨q,hqB,heq⟩ := List.mem_map.mp hb
        have hz := (hAcolor p hpA).1
        have hm := hBcolor q hqB
        have hcolor : f p.1=f q.1 := by rw [hep,heq,he]
        rw [←hcolor,hz] at hm
        exact hp.1 hm
      · rw [List.map_append,List.nodup_append]
        refine ⟨hA.2.1,hB.2.1,?_⟩
        intro a ha b hb he
        obtain ⟨p,hpA,hep⟩ := List.mem_map.mp ha
        obtain ⟨q,hqB,heq⟩ := List.mem_map.mp hb
        have hz := (hAcolor p hpA).2
        have hm := hBcolor q hqB
        have hq := (hB.2.2 q hqB).2.2
        have hcolor : g p.2=g q.2 := by rw [hep,heq,he]
        rw [hq,←hcolor,hz] at hm
        exact hp.1 hm
      · intro p hp
        rcases List.mem_append.mp hp with hp | hp
        · exact hA.2.2 p hp
        · exact hB.2.2 p hp
    · rw [List.length_append,hAlen,hBlen,sumBy_cons]
    · intro p hp
      rcases List.mem_append.mp hp with hp | hp
      · simp [(hAcolor p hp).1]
      · simp [hBcolor p hp]

theorem matchingUpper (L R : List α) (f g : α → β) (Y : List β) (hnY : Y.Nodup)
    (hY : ∀ a : β, a∈Y) (P : List (α×α)) (hP : IsMatching L R f g P) :
    P.length ≤ sumBy Y (fun z => min (countBy L f z) (countBy R g z)) := by
  have htotal := sumBy_count_total P Y hnY (fun p => f p.1) (fun _ _ => hY _)
  rw [←htotal]
  apply sumBy_mono Y
  intro z hz
  let A := fiberList P (fun p => f p.1) z
  have hlen : A.length=countBy P (fun p => f p.1) z := fiberList_length ..
  have hsub : A.Sublist P := List.filter_sublist
  have hfst : (A.map Prod.fst).Nodup := List.Nodup.sublist (hsub.map Prod.fst) hP.1
  have hsnd : (A.map Prod.snd).Nodup := List.Nodup.sublist (hsub.map Prod.snd) hP.2.1
  have hf : A.map Prod.fst ⊆ fiberList L f z := by
    intro a ha
    obtain ⟨p,hp,he⟩ := List.mem_map.mp ha
    have hp' := (mem_fiberList P (fun p => f p.1) z p).mp hp
    have hmatch := hP.2.2 p hp'.1
    exact (mem_fiberList L f z a).mpr ⟨he ▸ hmatch.1,he ▸ hp'.2⟩
  have hg : A.map Prod.snd ⊆ fiberList R g z := by
    intro a ha
    obtain ⟨p,hp,he⟩ := List.mem_map.mp ha
    have hp' := (mem_fiberList P (fun p => f p.1) z p).mp hp
    have hmatch := hP.2.2 p hp'.1
    exact (mem_fiberList R g z a).mpr ⟨he ▸ hmatch.2.1,he ▸ (hmatch.2.2.symm.trans hp'.2)⟩
  have hl := List.Nodup.length_le_of_subset hfst hf
  have hr := List.Nodup.length_le_of_subset hsnd hg
  rw [List.length_map,hlen,fiberList_length] at hl hr
  exact Nat.le_min.mpr ⟨hl,hr⟩

end Matching
end MedialFinite47

namespace MedialFinite47
section Excluded
variable {α : Type u} [DecidableEq α]

theorem countBy_remove_one (xs : List α) (hn : xs.Nodup) (x : α) (hx : x∈xs)
    (f : α → α) (z : α) :
    countBy xs f z = countBy (xs.filter (fun y => decide (y≠x))) f z +
      (if f x=z then 1 else 0) := by
  unfold countBy
  rw [sumBy_filter]
  have hd := sumBy_eq_indicator xs hn x (fun y => if f y=z then 1 else 0)
  rw [if_pos hx] at hd
  rw [←hd,←sumBy_add]
  apply sumBy_congr
  intro y hy
  by_cases h : y=x <;> simp [h]

theorem min_add_common (a b d : Nat) : min (a+d) (b+d)=min a b+d := by
  by_cases h : a≤b
  · rw [Nat.min_eq_left h,Nat.min_eq_left (by omega)]
  · rw [Nat.min_eq_right (by omega : b≤a),Nat.min_eq_right (by omega)]

variable (S : List α) (m : α → α → α)

def excludedOverlap (a b : α) : Nat :=
  sumBy S (fun z => min (countBy (S.filter (fun x => decide (x≠b))) (m a) z)
    (countBy (S.filter (fun y => decide (y≠a))) (m b) z))

theorem excludedOverlap_eq (hn : S.Nodup) (hs : ∀ x : α, x∈S) (hc : Commutative m)
    (a b : α) : excludedOverlap S m a b+1=overlap S m a b := by
  unfold excludedOverlap overlap
  have hsum : sumBy S (fun z => if m a b=z then 1 else 0)=1 := by
    calc
      _ = sumBy S (fun z => if z=m a b then 1 else 0) := by
        apply sumBy_congr
        intro z hz
        by_cases h : m a b=z
        · simp [h]
        · simp [h,Ne.symm h]
      _ = 1 := by rw [sumBy_eq_indicator_one S hn,if_pos (hs _)]
  rw [←hsum,←sumBy_add]
  apply sumBy_congr
  intro z hz
  unfold rowCount
  rw [countBy_remove_one S hn b (hs b) (m a) z,
      countBy_remove_one S hn a (hs a) (m b) z,hc b a,min_add_common]

def ExcludedMatching (a b : α) (P : List (α×α)) : Prop :=
  IsMatching (S.filter (fun x => decide (x≠b))) (S.filter (fun y => decide (y≠a))) (m a) (m b) P

theorem excludedMatching_iff (hs : ∀ x : α, x∈S) (a b : α) (P : List (α×α)) :
    ExcludedMatching S m a b P ↔ (P.map Prod.fst).Nodup ∧ (P.map Prod.snd).Nodup ∧
      ∀ p∈P, p.1≠b ∧ p.2≠a ∧ m a p.1=m b p.2 := by
  unfold ExcludedMatching IsMatching
  constructor
  · intro h
    refine ⟨h.1,h.2.1,?_⟩
    intro p hp
    have H := h.2.2 p hp
    exact ⟨of_decide_eq_true (List.mem_filter.mp H.1).2,
      of_decide_eq_true (List.mem_filter.mp H.2.1).2,H.2.2⟩
  · intro h
    refine ⟨h.1,h.2.1,?_⟩
    intro p hp
    have H := h.2.2 p hp
    exact ⟨List.mem_filter.mpr ⟨hs _,decide_eq_true H.1⟩,
      List.mem_filter.mpr ⟨hs _,decide_eq_true H.2.1⟩,H.2.2⟩

theorem excludedMatchingExact (hn : S.Nodup) (hs : ∀ x : α, x∈S) (hc : Commutative m)
    (a b : α) : ∃ P : List (α×α), ExcludedMatching S m a b P ∧
      P.length+1=overlap S m a b := by
  obtain ⟨P,hP,hLen,_⟩ := matchingExists (S.filter (fun x => decide (x≠b)))
    (S.filter (fun y => decide (y≠a))) (List.Nodup.sublist List.filter_sublist hn)
    (List.Nodup.sublist List.filter_sublist hn) (m a) (m b) S hn
  refine ⟨P,hP,?_⟩
  rw [hLen]
  exact excludedOverlap_eq S m hn hs hc a b

theorem excludedMatchingUpper (hn : S.Nodup) (hs : ∀ x : α, x∈S) (hc : Commutative m)
    (a b : α) (P : List (α×α)) (hP : ExcludedMatching S m a b P) :
    P.length+1≤overlap S m a b := by
  have h := matchingUpper _ _ (m a) (m b) S hn hs P hP
  rw [←excludedOverlap_eq S m hn hs hc a b]
  change P.length≤excludedOverlap S m a b at h
  omega

theorem overlapBoundFromMatchings (hn : S.Nodup) (hs : ∀ x : α, x∈S) (hc : Commutative m)
    (r : Nat) (hbound : ∀ a b, a≠b → ∀ P : List (α×α),
      (P.map Prod.fst).Nodup → (P.map Prod.snd).Nodup →
      (∀ p∈P, p.1≠b ∧ p.2≠a ∧ m a p.1=m b p.2) → P.length≤r) :
    ∀ a b, a≠b → overlap S m a b≤r+1 := by
  intro a b hab
  obtain ⟨P,hP,hLen⟩ := excludedMatchingExact S m hn hs hc a b
  have H := (excludedMatching_iff S m hs a b P).mp hP
  have hb := hbound a b hab P H.1 H.2.1 H.2.2
  omega

theorem generalMedialExactFromMatchings (hn : S.Nodup) (hs : ∀ x : α, x∈S) (hn2 : 2≤S.length)
    (hc : Commutative m) (hm : Medial m) (r : Nat)
    (hbound : ∀ a b, a≠b → ∀ P : List (α×α),
      (P.map Prod.fst).Nodup → (P.map Prod.snd).Nodup →
      (∀ p∈P, p.1≠b ∧ p.2≠a ∧ m a p.1=m b p.2) → P.length≤r) :
    (S.length*S.length-4*((r+1)*(r+1)*(r+1)))*(S.length*S.length-4*((r+1)*(r+1)*(r+1))) ≤
      S.length*S.length*((r+1)*(r+1)*(r+1)) :=
  generalMedialExactConstant S m hn hs hn2 hc hm (r+1) (overlapBoundFromMatchings S m hn hs hc r hbound)

theorem generalMedialExponentFromMatchings (hn : S.Nodup) (hs : ∀ x : α, x∈S) (hn2 : 2≤S.length)
    (hc : Commutative m) (hm : Medial m) (r : Nat)
    (hbound : ∀ a b, a≠b → ∀ P : List (α×α),
      (P.map Prod.fst).Nodup → (P.map Prod.snd).Nodup →
      (∀ p∈P, p.1≠b ∧ p.2≠a ∧ m a p.1=m b p.2) → P.length≤r) :
    256*S.length*S.length<1681*(r+1)*(r+1)*(r+1) :=
  generalMedialExponent S m hn hs hn2 hc hm (r+1) (overlapBoundFromMatchings S m hn hs hc r hbound)

#print axioms excludedMatching_iff
#print axioms excludedMatchingExact
#print axioms excludedMatchingUpper
#print axioms generalMedialExactFromMatchings
#print axioms generalMedialExponentFromMatchings
end Excluded
end MedialFinite47
