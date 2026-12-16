import Std

namespace MedialNormalizedTrace10

universe u v w

def sumBy {A : Type u} : List A → (A → Nat) → Nat
  | [], _ => 0
  | a :: as, f => f a + sumBy as f

@[simp] theorem sum_nil {A : Type u} (f : A → Nat) : sumBy [] f = 0 := rfl
@[simp] theorem sum_cons {A : Type u} (a : A) (as : List A) (f : A → Nat) :
    sumBy (a :: as) f = f a + sumBy as f := rfl

theorem sum_congr {A : Type u} (as : List A) {f g : A → Nat}
    (h : ∀ a ∈ as, f a = g a) : sumBy as f = sumBy as g := by
  induction as with
  | nil => rfl
  | cons a as ih =>
    simp only [sum_cons]
    rw [h a (by simp), ih (fun b hb => h b (by simp [hb]))]

theorem sum_mono {A : Type u} (as : List A) {f g : A → Nat}
    (h : ∀ a ∈ as, f a ≤ g a) : sumBy as f ≤ sumBy as g := by
  induction as with
  | nil => simp
  | cons a as ih =>
    simp only [sum_cons]
    exact Nat.add_le_add (h a (by simp)) (ih (fun b hb => h b (by simp [hb])))

theorem sum_add {A : Type u} (as : List A) (f g : A → Nat) :
    sumBy as (fun a => f a + g a) = sumBy as f + sumBy as g := by
  induction as <;> simp only [sum_nil, sum_cons, *] <;> omega

theorem sum_mul {A : Type u} (as : List A) (k : Nat) (f : A → Nat) :
    sumBy as (fun a => k * f a) = k * sumBy as f := by
  induction as <;> simp [Nat.mul_add, *]

@[simp] theorem sum_const {A : Type u} (as : List A) (k : Nat) :
    sumBy as (fun _ => k) = as.length * k := by
  induction as <;> simp [Nat.add_mul, *] <;> omega

theorem sum_swap {A : Type u} {B : Type v} (as : List A) (bs : List B)
    (f : A → B → Nat) : sumBy as (fun a => sumBy bs (f a)) =
      sumBy bs (fun b => sumBy as (fun a => f a b)) := by
  induction as with
  | nil => simp
  | cons a as ih => simp only [sum_cons, ih, sum_add]

theorem sum_indicator {A : Type u} [DecidableEq A] (as : List A) (hn : as.Nodup)
    (a : A) (ha : a ∈ as) (k : Nat) :
    sumBy as (fun b => if b = a then k else 0) = k := by
  induction as with
  | nil => simp at ha
  | cons b bs ih =>
    have hp := List.nodup_cons.mp hn
    by_cases h : b = a
    · subst b
      have z : sumBy bs (fun b => if b = a then k else 0) = 0 := by
        calc
          _ = sumBy bs (fun _ => 0) := sum_congr bs (fun x hx => by have hne : x ≠ a := fun e => hp.1 (e ▸ hx); simp [hne])
          _ = 0 := by simp
      simp [z]
    · have hmem : a ∈ bs := by simpa [h, Ne.symm h] using ha
      simp [h, ih hp.2 hmem]

theorem offdiag_bound {A : Type u} [DecidableEq A] (xs : List A) (hn : xs.Nodup)
    (x : A) (hx : x ∈ xs) (f : A → Nat) (n R : Nat)
    (hd : f x ≤ n) (ho : ∀ y ∈ xs, y ≠ x → f y ≤ R) :
    sumBy xs f ≤ n + R * xs.length := by
  calc
    sumBy xs f ≤ sumBy xs (fun y => (if y = x then n else 0) + R) := by
      apply sum_mono
      intro y hy
      by_cases h : y = x
      · subst y; simp; omega
      · simp [h, ho y hy h]
    _ = n + R * xs.length := by
      rw [sum_add, sum_indicator xs hn x hx n, sum_const, Nat.mul_comm R]

/-- Ordered collision count in a single witness fibre. The diagonal is bounded
by the number of target rows; every off-diagonal input pair has at most R
coincidences among those rows. This is the numerator of the normalized trace. -/
def collisions {A : Type u} {B : Type v} {C : Type w} [DecidableEq C]
    (xs : List A) (us : List B) (f : B → A → C) : Nat :=
    sumBy us (fun t => sumBy xs (fun x => sumBy xs (fun y => if f t x = f t y then 1 else 0)))

theorem collision_bound {A : Type u} {B : Type v} {C : Type w} [DecidableEq A] [DecidableEq C]
    (xs : List A) (us : List B) (f : B → A → C) (hn : xs.Nodup) (R : Nat)
    (h : ∀ x ∈ xs, ∀ y ∈ xs, y ≠ x →
       sumBy us (fun t => if f t x = f t y then 1 else 0) ≤ R) :
    collisions xs us f ≤ xs.length * (us.length + R * xs.length) := by
  unfold collisions
  rw [sum_swap us xs]
  calc
    sumBy xs (fun x => sumBy us (fun t => sumBy xs (fun y => if f t x = f t y then 1 else 0)))
      ≤ sumBy xs (fun _ => us.length + R * xs.length) := by
        apply sum_mono
        intro x hx
        rw [sum_swap us xs]
        apply offdiag_bound xs hn x hx _ us.length R
        · simp
        · exact fun y hy hne => h x hx y hy hne
    _ = _ := sum_const _ _

/-- Multiply inverse-fibre weights by a common denominator Q. The crucial
normalization cancels the fibre size in the single-fibre collision bound. -/
theorem weighted_trace_bound {A : Type u} {B : Type v} {C : Type w}
    [DecidableEq A] [DecidableEq C]
    (fs : List (List A)) (us : List B) (f : B → A → C) (weight : List A → Nat)
    (Q R n : Nat) (hs : sumBy fs List.length = n)
    (hn : ∀ xs ∈ fs, xs.Nodup)
    (hw : ∀ xs ∈ fs, weight xs * xs.length = Q)
    (h : ∀ xs ∈ fs, ∀ x ∈ xs, ∀ y ∈ xs, y ≠ x →
      sumBy us (fun t => if f t x = f t y then 1 else 0) ≤ R) :
    sumBy fs (fun xs => weight xs * collisions xs us f) ≤
      Q * (fs.length * us.length + R * n) := by
  calc
    sumBy fs (fun xs => weight xs * collisions xs us f)
      ≤ sumBy fs (fun xs => Q * (us.length + R * xs.length)) := by
        apply sum_mono
        intro xs hxs
        calc
          weight xs * collisions xs us f ≤ weight xs * (xs.length * (us.length + R * xs.length)) :=
            Nat.mul_le_mul_left _ (collision_bound xs us f (hn xs hxs) R (h xs hxs))
          _ = Q * (us.length + R * xs.length) := by rw [← Nat.mul_assoc, hw xs hxs]
    _ = _ := by rw [sum_mul, sum_add, sum_const, sum_mul, hs]

/-- The palette of every collision witness is contained in the equalizer of
the two target outputs. No cancellation or idempotence is used. -/
theorem medial_transport {A : Type u} (op : A → A → A)
    (comm : ∀ a b, op a b = op b a)
    (medial : ∀ a b c d, op (op a b) (op c d) = op (op a c) (op b d))
    (a u x y : A) (h : op a x = op a y) (z : A) :
    op (op a z) (op u x) = op (op a z) (op u y) := by
  calc
    op (op a z) (op u x) = op (op a z) (op x u) := by rw [comm u x]
    _ = op (op a x) (op z u) := medial a z x u
    _ = op (op a y) (op z u) := by rw [h]
    _ = op (op a z) (op y u) := (medial a z y u).symm
    _ = op (op a z) (op u y) := by rw [comm y u]

/-- Hamming disagreement triangle, used in place of a spectral concentration
argument for nearly full agreement on a tight witness palette. -/
theorem disagreement_triangle {A : Type u} {B : Type v} [DecidableEq B]
    (xs : List A) (f g h : A → B) :
    sumBy xs (fun x => if f x ≠ h x then 1 else 0) ≤
      sumBy xs (fun x => if f x ≠ g x then 1 else 0) +
      sumBy xs (fun x => if g x ≠ h x then 1 else 0) := by
  rw [← sum_add]
  apply sum_mono
  intro x hx
  by_cases a : f x = g x <;> by_cases b : g x = h x <;> simp_all <;> split <;> omega

#print axioms collision_bound
#print axioms weighted_trace_bound
#print axioms medial_transport
#print axioms disagreement_triangle
end MedialNormalizedTrace10
