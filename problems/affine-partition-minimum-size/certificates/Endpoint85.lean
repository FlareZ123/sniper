import Std

/-! Independent analytic GF(8) endpoint obstruction. No search over line
arrangements; decide is used only for scalar field identities and fixed sums. -/
namespace Endpoint85
abbrev F := Fin 8

def add (a b : F) : F := Fin.ofNat 8 (a.val ^^^ b.val)
def xt (a : Nat) : Nat := if a < 4 then 2*a else (2*a) ^^^ 11
def mul (a b : F) : F := Fin.ofNat 8 (
  (if b.val % 2 = 1 then a.val else 0) ^^^
  (if (b.val / 2) % 2 = 1 then xt a.val else 0) ^^^
  (if b.val / 4 = 1 then xt (xt a.val) else 0))
def sq (a : F) := mul a a
def root (a : F) := sq (sq a)
def cube (a : F) := mul a (sq a)
@[simp] theorem add_zero : ∀ a : F, add a 0 = a := by decide
@[simp] theorem zero_add : ∀ a : F, add 0 a = a := by decide
@[simp] theorem add_self : ∀ a : F, add a a = 0 := by decide
theorem add_comm : ∀ a b : F, add a b = add b a := by decide
theorem add_assoc : ∀ a b c : F, add (add a b) c = add a (add b c) := by decide
theorem add_left_comm : ∀ a b c : F, add a (add b c) = add b (add a c) := by decide
@[simp] theorem mul_zero : ∀ a : F, mul a 0 = 0 := by decide
@[simp] theorem zero_mul : ∀ a : F, mul 0 a = 0 := by decide
@[simp] theorem mul_one : ∀ a : F, mul a 1 = a := by decide
@[simp] theorem one_mul : ∀ a : F, mul 1 a = a := by decide
theorem mul_comm : ∀ a b : F, mul a b = mul b a := by decide
theorem mul_assoc : ∀ a b c : F, mul (mul a b) c = mul a (mul b c) := by decide
theorem mul_left_comm : ∀ a b c : F, mul a (mul b c) = mul b (mul a c) := by decide
theorem mul_add : ∀ a b c : F, mul a (add b c) = add (mul a b) (mul a c) := by decide
theorem add_mul : ∀ a b c : F, mul (add a b) c = add (mul a c) (mul b c) := by decide
@[simp] theorem sq_zero : sq 0 = 0 := by decide
@[simp] theorem sq_one : sq 1 = 1 := by decide
theorem sq_add : ∀ a b : F, sq (add a b) = add (sq a) (sq b) := by decide
@[simp] theorem add_cancel : ∀ a b : F, add a (add a b) = b := by decide
theorem zero_sum_eq : ∀ a b : F, add a b = 0 → a = b := by decide

def sumF : List F → F
  | [] => 0
  | a::l => add a (sumF l)
def e2 : List F → F
  | [] => 0
  | a::l => add (mul a (sumF l)) (e2 l)

def dup (l : List F) : List F := l.flatMap (fun x => [x,x])

theorem sum_dup (l : List F) : sumF (dup l) = 0 := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    change add a (add a (sumF (dup l))) = 0
    rw [ih]
    simp

theorem e2_dup (l : List F) : e2 (dup l) = sq (sumF l) := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    change e2 (a :: a :: dup l) = sq (sumF (a::l))
    simp only [e2, sumF, sum_dup, add_zero, mul_zero, zero_add, ih, sq_add]
    rfl

def eval (x : F) (l : List (F × F)) : List F :=
  l.map (fun p => add p.1 (mul x p.2))
def bs (l : List (F × F)) := l.map Prod.fst
def ms (l : List (F × F)) := l.map Prod.snd

def cross : List (F × F) → F
  | [] => 0
  | (b,m)::l => add (add (mul b (sumF (ms l))) (mul m (sumF (bs l)))) (cross l)

theorem sum_eval (x : F) (l : List (F × F)) :
    sumF (eval x l) = add (sumF (bs l)) (mul x (sumF (ms l))) := by
  induction l with
  | nil => simp [eval, bs, ms, sumF]
  | cons a l ih =>
    rcases a with ⟨b,m⟩
    change add (add b (mul x m)) (sumF (eval x l)) =
      add (add b (sumF (bs l))) (mul x (add m (sumF (ms l))))
    rw [ih, mul_add]
    simp only [add_assoc, add_comm, add_left_comm]

theorem e2_eval (x : F) (l : List (F × F)) :
    e2 (eval x l) = add (e2 (bs l)) (add (mul x (cross l)) (mul (sq x) (e2 (ms l)))) := by
  induction l with
  | nil => simp [eval, bs, ms, cross, e2]
  | cons a l ih =>
    rcases a with ⟨b,m⟩
    change add (mul (add b (mul x m)) (sumF (eval x l))) (e2 (eval x l)) =
      add (add (mul b (sumF (bs l))) (e2 (bs l)))
        (add (mul x (add (add (mul b (sumF (ms l))) (mul m (sumF (bs l)))) (cross l)))
          (mul (sq x) (add (mul m (sumF (ms l))) (e2 (ms l)))))
    rw [sum_eval, ih]
    simp only [sq, mul_add, add_mul, add_assoc, add_comm, add_left_comm,
      mul_assoc, mul_comm, mul_left_comm]

theorem sum_perm {l k : List F} (h : l.Perm k) : sumF l = sumF k := by
  induction h with
  | nil => rfl
  | cons a h ih => simp [sumF, ih]
  | swap a b l => simp [sumF, add_assoc, add_comm, add_left_comm]
  | trans h₁ h₂ ih₁ ih₂ => exact ih₁.trans ih₂

theorem e2_perm {l k : List F} (h : l.Perm k) : e2 l = e2 k := by
  induction h with
  | nil => rfl
  | cons a h ih => simp [e2, sum_perm h, ih]
  | swap a b l =>
    simp only [e2, sumF, mul_add, add_mul, add_assoc, add_comm, add_left_comm, mul_comm]
  | trans h₁ h₂ ih₁ ih₂ => exact ih₁.trans ih₂

def allF := List.finRange 8
@[simp] theorem e2_all : e2 allF = 0 := by decide
@[simp] theorem sum_all : sumF allF = 0 := by decide

theorem quadratic (l : List (F × F))
    (h0 : e2 (eval 0 l) = 0) (h1 : e2 (eval 1 l) = 0) (x : F) :
    e2 (eval x l) = mul (e2 (ms l)) (mul x (add x 1)) := by
  rw [e2_eval] at h0 h1 ⊢
  simp at h0
  simp [h0] at h1
  have he : cross l = e2 (ms l) := zero_sum_eq _ _ h1
  rw [h0, he]
  -- this is a scalar field identity, not an arrangement search
  have hh : ∀ a x : F, add 0 (add (mul x a) (mul (sq x) a)) = mul a (mul x (add x 1)) := by decide
  exact hh _ _

def moment (r : F → F) : F := sumF (allF.map (fun x => mul (cube x) (r x)))

theorem square_root_shape : ∀ a x y : F,
    sq y = mul a (mul x (add x 1)) → y = mul (root a) (add x (root x)) := by decide

theorem shape_moment : ∀ a : F,
    moment (fun x => mul (root a) (add x (root x))) = root a := by decide

theorem root_eq_zero : ∀ a : F, root a = 0 → a = 0 := by decide

theorem row_sum_from_moment (l : List (F × F)) (r : F → F)
    (h0 : e2 (eval 0 l) = 0) (h1 : e2 (eval 1 l) = 0)
    (hr : ∀ x, sq (r x) = e2 (eval x l)) (hm : moment r = 0) :
    ∀ x, r x = 0 := by
  have H : r = (fun x => mul (root (e2 (ms l))) (add x (root x))) := by
    funext x
    apply square_root_shape
    rw [hr x, quadratic l h0 h1 x]
  rw [H, shape_moment] at hm
  have ha := root_eq_zero _ hm
  rw [H, ha]
  intro x
  decide +revert

-- A row of four points including 0 and 1 is translation-invariant if
-- its sum vanishes. No classification of four-point sets is assumed.
theorem four_shift : ∀ a b y : F, sumF [0,1,a,b] = 0 →
    ([0,1,a,b].contains (add y 1)) = ([0,1,a,b].contains y) := by decide

def FullLine (H : F → F → Bool) (m b : F) : Prop :=
  ∀ x : F, H x (add b (mul m x)) = true

theorem y_translate (H : F → F → Bool) (m b : F)
    (hy : ∀ x y, H x (add y 1) = H x y) (hf : FullLine H m b) :
    FullLine H m (add b 1) := by
  intro x
  have eq : ∀ a b : F, add (add a 1) b = add (add a b) 1 := by decide
  rw [eq, hy]
  exact hf x

theorem x_translate (H : F → F → Bool) (m b : F)
    (hx : ∀ x y, H (add x 1) y = H x y) (hf : FullLine H m b) :
    FullLine H m (add b m) := by
  intro x
  have eq : ∀ b m x : F, add b (mul m (add x 1)) = add (add b m) (mul m x) := by decide
  have h := hf (add x 1)
  rw [eq, hx] at h
  exact h

theorem distinct_intercepts : ∀ b m : F, m ≠ 0 → m ≠ 1 →
    b ≠ add b 1 ∧ b ≠ add b m ∧ add b 1 ≠ add b m := by decide

theorem no_nonaxis_slope (H : F → F → Bool) (m b : F)
    (hx : ∀ x y, H (add x 1) y = H x y)
    (hy : ∀ x y, H x (add y 1) = H x y)
    (hcap : ∀ a b c : F, a ≠ b → a ≠ c → b ≠ c →
      FullLine H m a → FullLine H m b → FullLine H m c → False)
    (hm0 : m ≠ 0) (hm1 : m ≠ 1) (hf : FullLine H m b) : False := by
  obtain ⟨h1,h2,h3⟩ := distinct_intercepts b m hm0 hm1
  exact hcap b (add b 1) (add b m) h1 h2 h3 hf (y_translate H m b hy hf) (x_translate H m b hx hf)

def rows (H : F → F → Bool) (x : F) : List F := allF.filter (H x)
def rowSum (H : F → F → Bool) (x : F) : F := sumF (rows H x)

theorem row_mem (H : F → F → Bool) (x y : F) :
    H x y = (rows H x).contains y := by
  apply Bool.eq_iff_iff.mpr
  rw [List.contains_iff_mem, rows, List.mem_filter]
  exact ⟨fun h => ⟨List.mem_finRange y, h⟩, fun h => h.2⟩

theorem sum_append (a b : List F) : sumF (a ++ b) = add (sumF a) (sumF b) := by
  induction a with
  | nil => simp [sumF]
  | cons x a ih => simp [sumF, ih, add_assoc]

theorem complement_row_sum (H : F → F → Bool) (x : F) :
    rowSum (fun x y => !H x y) x = rowSum H x := by
  have h := sum_perm (List.filter_append_perm (H x) allF)
  rw [sum_append, sum_all] at h
  exact (zero_sum_eq _ _ h).symm

theorem complement_moment (H : F → F → Bool) :
    moment (rowSum (fun x y => !H x y)) = moment (rowSum H) := by
  have h : rowSum (fun x y => !H x y) = rowSum H := funext (complement_row_sum H)
  rw [h]

structure NormalizedRows (H : F → F → Bool) (l : List (F × F)) : Prop where
  row0 : (rows H 0).Perm allF
  row1 : (rows H 1).Perm allF
  eval0 : (eval 0 l).Perm allF
  eval1 : (eval 1 l).Perm allF
  other : ∀ x, x ≠ 0 → x ≠ 1 → ∃ a b : F,
    (rows H x).Perm [0,1,a,b] ∧ (eval x l).Perm (dup (rows H x))

theorem normalized_row_shift (H : F → F → Bool) (l : List (F × F))
    (h : NormalizedRows H l) (hm : moment (rowSum (fun x y => !H x y)) = 0) :
    ∀ x y, H x (add y 1) = H x y := by
  have h0 := (e2_perm h.eval0).trans e2_all
  have h1 := (e2_perm h.eval1).trans e2_all
  rw [complement_moment] at hm
  have hr : ∀ x, sq (rowSum H x) = e2 (eval x l) := by
    intro x
    by_cases hzero : x = 0
    · subst x
      unfold rowSum
      rw [sum_perm h.row0, sum_all, sq_zero, h0]
    by_cases hone : x = 1
    · subst x
      unfold rowSum
      rw [sum_perm h.row1, sum_all, sq_zero, h1]
    obtain ⟨a,b, hp, he⟩ := h.other x hzero hone
    rw [e2_perm he, e2_dup]
    rfl
  have hz := row_sum_from_moment l (rowSum H) h0 h1 hr hm
  intro x y
  by_cases hzero : x = 0
  · subst x
    rw [row_mem H 0 (add y 1), row_mem H 0 y, h.row0.contains_eq, h.row0.contains_eq]
    have ha : ∀ a : F, allF.contains a = true := by decide
    rw [ha, ha]
  by_cases hone : x = 1
  · subst x
    rw [row_mem H 1 (add y 1), row_mem H 1 y, h.row1.contains_eq, h.row1.contains_eq]
    have ha : ∀ a : F, allF.contains a = true := by decide
    rw [ha, ha]
  obtain ⟨a,b,hp,he⟩ := h.other x hzero hone
  have hs : sumF [0,1,a,b] = 0 := (sum_perm hp).symm.trans (hz x)
  rw [row_mem H x (add y 1), row_mem H x y, hp.contains_eq, hp.contains_eq]
  exact four_shift a b y hs

/-- The two mixed complement moments cannot both vanish for a normalized
    double-covered line support with a third non-axis slope of capacity two. -/
theorem normalized_endpoint (H : F → F → Bool) (l k : List (F × F))
    (hr : NormalizedRows H l) (hc : NormalizedRows (fun x y => H y x) k)
    (hmr : moment (rowSum (fun x y => !H x y)) = 0)
    (hmc : moment (rowSum (fun x y => !H y x)) = 0)
    (m b : F) (hm0 : m ≠ 0) (hm1 : m ≠ 1)
    (hf : FullLine H m b)
    (hcap : ∀ a b c : F, a ≠ b → a ≠ c → b ≠ c →
      FullLine H m a → FullLine H m b → FullLine H m c → False) : False := by
  have hy := normalized_row_shift H l hr hmr
  have hx := normalized_row_shift (fun x y => H y x) k hc hmc
  exact no_nonaxis_slope H m b (fun x y => hx y x) hy hcap hm0 hm1 hf

#print axioms normalized_endpoint
#print axioms e2_dup
#print axioms e2_eval
#print axioms e2_perm
#print axioms quadratic
#print axioms row_sum_from_moment
#print axioms four_shift
#print axioms no_nonaxis_slope
end Endpoint85
