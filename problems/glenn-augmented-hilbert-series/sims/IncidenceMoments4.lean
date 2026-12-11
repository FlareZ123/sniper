import Std

namespace IncidenceMoments4

-- All lists represent labelled positions. In the source specialization the
-- vertex lists are duplicate-free lists of generators and factorizations.
def alt {A : Type} : List A -> (List A -> Int) -> Int
  | [], w => w []
  | a :: xs, w => alt xs w - alt xs (fun s => w (a :: s))

theorem alt_add {A : Type} (xs : List A) (f g : List A -> Int) :
    alt xs (fun s => f s + g s) = alt xs f + alt xs g := by
  induction xs generalizing f g with
  | nil => rfl
  | cons a xs ih => simp only [alt, ih]; omega

theorem alt_sub {A : Type} (xs : List A) (f g : List A -> Int) :
    alt xs (fun s => f s - g s) = alt xs f - alt xs g := by
  induction xs generalizing f g with
  | nil => rfl
  | cons a xs ih => simp only [alt, ih]; omega

theorem alt_const {A : Type} (xs : List A) (c : Int) :
    alt xs (fun _ => c) = if xs.isEmpty then c else 0 := by
  cases xs <;> simp [alt]

theorem alt_zero {A : Type} (xs : List A) : alt xs (fun _ => 0) = 0 := by
  rw [alt_const]; split <;> rfl

theorem alt_at_empty {A : Type} (xs : List A) (c : Int) :
    alt xs (fun s => if s.isEmpty then c else 0) = c := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    simp only [alt, List.isEmpty_cons, Bool.false_eq_true, ite_false]
    rw [alt_zero, ih, Int.sub_zero]

theorem alt_nonempty {A : Type} (xs : List A) (c : Int) :
    alt xs (fun s => if s.isEmpty then 0 else c) = if xs.isEmpty then 0 else -c := by
  have h : (fun s : List A => if s.isEmpty then 0 else c) =
      (fun s : List A => c - (if s.isEmpty then c else 0)) := by
    funext s; cases s <;> simp
  rw [h, alt_sub, alt_const, alt_at_empty]
  cases xs <;> simp

theorem alt_filter {A : Type} (xs : List A) (p : A -> Bool) (f : List A -> Int) :
    alt xs (fun s => if s.all p then f s else 0) = alt (xs.filter p) f := by
  induction xs generalizing f with
  | nil => rfl
  | cons a xs ih =>
    cases ha : p a with
    | false =>
      simp only [alt, List.filter_cons, ha, Bool.false_eq_true, ite_false, List.all_cons, Bool.false_and]
      rw [ih, alt_zero, Int.sub_zero]
    | true =>
      simp only [alt, List.filter_cons, ha, ite_true, List.all_cons, Bool.true_and]
      rw [ih, ih]

theorem alt_swap {A B : Type} (xs : List A) (ys : List B)
    (f : List A -> List B -> Int) :
    alt xs (fun s => alt ys (f s)) = alt ys (fun t => alt xs (fun s => f s t)) := by
  induction xs generalizing f with
  | nil => rfl
  | cons a xs ih =>
    simp only [alt, ih]
    rw [alt_sub]

-- Pascal recursion defines the usual binomial coefficients in Int.
def binom : Nat -> Nat -> Int
  | _, 0 => 1
  | 0, _ + 1 => 0
  | n + 1, r + 1 => binom n r + binom n (r + 1)

def sign : Nat -> Int
  | 0 => 1
  | n + 1 => - sign n

theorem sign_succ (n : Nat) : sign (n+1) = -sign n := rfl

theorem sign_square (n : Nat) : sign n * sign n = 1 := by
  induction n with
  | zero => rfl
  | succ n ih => rw [sign_succ, Int.neg_mul_neg, ih]

theorem binom_one (n : Nat) : binom n 1 = (n : Int) := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [binom, ih, Int.natCast_succ]; omega

-- All-order signed binomial moment of a simplex: exactly one surviving rank.
theorem simplex_moment {A : Type} (xs : List A) (r : Nat) :
    alt xs (fun s => binom s.length r) = if xs.length = r then sign r else 0 := by
  induction xs generalizing r with
  | nil =>
    cases r <;> simp [alt, binom, sign]
  | cons a xs ih =>
    cases r with
    | zero => simp [alt, binom, List.length_cons]
    | succ r =>
      simp only [alt, List.length_cons, binom]
      rw [alt_add, ih, ih]
      simp only [sign_succ, Nat.add_right_cancel_iff]
      split <;> omega

-- Common-neighbour lists in each direction of a finite bipartite incidence.
def common {A B : Type} (ys : List B) (inc : A -> B -> Bool) (s : List A) : List B :=
  ys.filter (fun y => s.all (fun a => inc a y))

theorem transpose {A B : Type} (inc : A -> B -> Bool) (s : List A) (t : List B) :
    t.all (fun y => s.all (fun a => inc a y)) = s.all (fun a => t.all (fun y => inc a y)) := by
  apply Bool.eq_iff_iff.mpr
  simp only [List.all_eq_true]
  constructor <;> intro h a ha b hb
  · exact h b hb a ha
  · exact h b hb a ha

-- A positive-rank moment ignores the empty face, so inclusion-exclusion
-- on the generator simplices needs no separate empty-face contribution.
def rect {A B : Type} (inc : A -> B -> Bool) (r : Nat) (s : List A) (t : List B) : Int :=
  if s.isEmpty then 0 else
    if t.all (fun y => s.all (fun a => inc a y)) then binom t.length r else 0

theorem rect_sum_right {A B : Type} (ys : List B) (inc : A -> B -> Bool)
    (r : Nat) (s : List A) :
    alt ys (rect inc r s) =
      if s.isEmpty then 0 else if (common ys inc s).length = r then sign r else 0 := by
  cases s with
  | nil => exact alt_zero ys
  | cons a s =>
    unfold rect
    simp only [List.isEmpty_cons, Bool.false_eq_true, ite_false]
    rw [alt_filter, simplex_moment]
    rfl

theorem rect_sum_left {A B : Type} (xs : List A) (inc : A -> B -> Bool)
    (r : Nat) (t : List B) :
    alt xs (fun s => rect inc r s t) =
      if (common xs (fun y a => inc a y) t).isEmpty then 0 else -binom t.length r := by
  have h : (fun s => rect inc r s t) =
      (fun s : List A => if s.all (fun a => t.all (fun y => inc a y)) then
        (if s.isEmpty then 0 else binom t.length r) else 0) := by
    funext s
    simp only [rect, transpose inc s t]
    cases s.isEmpty <;> simp
  rw [h, alt_filter, alt_nonempty]
  rfl

-- Include all formal subsets and mask by nonempty common support. For r>0
-- the empty subset has moment zero even if the generator list is nonempty.
def faceMoment {A B : Type} (xs : List A) (ys : List B)
    (inc : A -> B -> Bool) (r : Nat) : Int :=
  alt ys (fun t => if (common xs (fun y a => inc a y) t).isEmpty then 0 else binom t.length r)

def rankSupport {A B : Type} (xs : List A) (ys : List B)
    (inc : A -> B -> Bool) (r : Nat) : Int :=
  alt xs (fun s => if s.isEmpty then 0 else if (common ys inc s).length = r then sign r else 0)

-- Signed moments of the object complex are minus the signed count of
-- generator subsets with exactly r common objects, multiplied by sign r.
theorem incidence_moment {A B : Type} (xs : List A) (ys : List B)
    (inc : A -> B -> Bool) (r : Nat) :
    faceMoment xs ys inc r = -rankSupport xs ys inc r := by
  have hneg : (fun t : List B => if (common xs (fun y a => inc a y) t).isEmpty then
        0 else binom t.length r) = (fun t => 0 - alt xs (fun s => rect inc r s t)) := by
    funext t
    rw [rect_sum_left]
    split <;> omega
  unfold faceMoment rankSupport
  rw [hneg, alt_sub, alt_zero, <- alt_swap]
  have he : (fun s => alt ys (rect inc r s)) =
      (fun s => if s.isEmpty then 0 else if (common ys inc s).length = r then sign r else 0) := by
    funext s
    exact rect_sum_right ys inc r s
  rw [he]
  omega

-- The rank-one specialization expresses raw augmentation through the number
-- of generator subsets whose residual factorization count is exactly one.
theorem rank_one {A B : Type} (xs : List A) (ys : List B) (inc : A -> B -> Bool) :
    faceMoment xs ys inc 1 = -alt xs (fun s => if s.isEmpty then 0 else
      if (common ys inc s).length = 1 then -1 else 0) := by
  exact incidence_moment xs ys inc 1

theorem rank_one_literal {A B : Type} (xs : List A) (ys : List B) (inc : A -> B -> Bool) :
    alt ys (fun t => if (common xs (fun y a => inc a y) t).isEmpty then 0 else (t.length : Int)) =
      -alt xs (fun s => if s.isEmpty then 0 else if (common ys inc s).length = 1 then -1 else 0) := by
  simpa only [faceMoment, binom_one] using rank_one xs ys inc

#print axioms simplex_moment
#print axioms incidence_moment
#print axioms rank_one
#print axioms rank_one_literal
#print axioms rect_sum_left
#print axioms rect_sum_right
end IncidenceMoments4
