import Std

namespace LocalEquilibrium21

-- Component-order potential (twice the unordered-pair potential plus mass).
def squares (xs : List Nat) : Nat := (xs.map (fun x => x*x)).sum

theorem squares_le (xs : List Nat) : squares xs <= xs.sum * xs.sum := by
  induction xs with
  | nil => simp [squares]
  | cons a xs ih =>
    simp only [squares, List.map_cons, List.sum_cons] at ih ⊢
    simp only [Nat.add_mul, Nat.mul_add]
    omega

-- The exact one-other-component split/merge inequality. A missing other
-- component is represented by d=0; zero pieces may be omitted.
theorem claw_step (c d : Nat) (pieces : List Nat)
    (hs : pieces.sum + 1 = c) (hv : d + 1 < c) :
    squares pieces + (d+1)*(d+1) + 2 <= c*c + d*d := by
  have h := squares_le pieces
  rw [← hs]
  simp only [Nat.add_mul, Nat.mul_add]
  omega

-- The same potential is bounded using only the number of white vertices.
theorem pair_budget (xs : List Nat) (hs : ∀ a ∈ xs, 0 < a) :
    xs.sum <= squares xs := by
  induction xs with
  | nil => simp [squares]
  | cons a xs ih =>
    have ha := hs a (by simp)
    have ht : ∀ b ∈ xs, 0 < b := fun b hb => hs b (by simp [hb])
    have h := ih ht
    have hmul := Nat.mul_le_mul_left a ha
    simp only [Nat.mul_one] at hmul
    simp only [squares, List.map_cons, List.sum_cons] at h ⊢
    omega

-- Abstract length-indexed paths, with a potential that drops at least two.
inductive Walk {α : Type} (R : α → α → Prop) : Nat → α → α → Prop
  | nil (x : α) : Walk R 0 x x
  | cons {l : Nat} {x y z : α} : R x y → Walk R l y z → Walk R (l+1) x z

theorem descent_length {α : Type} {R : α → α → Prop} (phi : α → Nat)
    (h : ∀ x y, R x y → phi y + 2 <= phi x)
    {l : Nat} {x y : α} (p : Walk R l x y) :
    phi y + 2*l <= phi x := by
  induction p with
  | nil => omega
  | cons hxy _ ih => have h1 := h _ _ hxy; omega

-- Distinct-part exchange calculation for the exact triangular path family.
def cost2 (xs : List Nat) : Nat := (xs.map (fun x => x*(x-1))).sum

theorem low_cost (t : Nat) (xs : List Nat) (h : ∀ a ∈ xs, a <= t) :
    cost2 xs <= (t-1)*xs.sum := by
  induction xs with
  | nil => simp [cost2]
  | cons a xs ih =>
    have ha := h a (by simp)
    have ht : ∀ b ∈ xs, b <= t := fun b hb => h b (by simp [hb])
    have hi := ih ht
    have h1 : a-1 <= t-1 := by omega
    have hm := Nat.mul_le_mul_left a h1
    rw [Nat.mul_comm a (t-1)] at hm
    simp only [cost2, List.map_cons, List.sum_cons] at hi ⊢
    rw [Nat.mul_add]
    omega

theorem high_cost (t : Nat) (xs : List Nat) (h : ∀ a ∈ xs, t < a) :
    t*xs.sum <= cost2 xs := by
  induction xs with
  | nil => simp [cost2]
  | cons a xs ih =>
    have ha := h a (by simp)
    have ht : ∀ b ∈ xs, t < b := fun b hb => h b (by simp [hb])
    have hi := ih ht
    have h1 : t <= a-1 := by omega
    have hm := Nat.mul_le_mul_left a h1
    rw [Nat.mul_comm a t] at hm
    simp only [cost2, List.map_cons, List.sum_cons] at hi ⊢
    rw [Nat.mul_add]
    omega

theorem cutoff_exchange (t : Nat) (missing extra : List Nat)
    (hm : ∀ a ∈ missing, a <= t) (he : ∀ b ∈ extra, t < b)
    (hs : missing.sum = extra.sum) : cost2 missing <= cost2 extra := by
  have h1 := low_cost t missing hm
  have h2 := high_cost t extra he
  have h3 := Nat.mul_le_mul_right missing.sum (show t-1 <= t by omega)
  rw [hs] at h1 h3
  omega

-- Literal gap-vector moment: the coefficient of a gap is its index.
def moment : List Nat → Nat
  | [] => 0
  | _ :: xs => xs.sum + moment xs

theorem moment_append (xs ys : List Nat) :
    moment (xs ++ ys) = moment xs + moment ys + xs.length * ys.sum := by
  induction xs with
  | nil => simp [moment]
  | cons a xs ih =>
    simp only [List.cons_append, moment, List.sum_append, List.length_cons, ih,
      Nat.add_mul, Nat.one_mul]
    omega

-- All legal path token slides, not only improving ones.
inductive GapSlide : List Nat → List Nat → Prop
  | right (pre post : List Nat) (a b : Nat) (ha : 0 < a) :
      GapSlide (pre ++ a :: b :: post) (pre ++ (a-1) :: (b+1) :: post)
  | left (pre post : List Nat) (a b : Nat) (hb : 0 < b) :
      GapSlide (pre ++ a :: b :: post) (pre ++ (a+1) :: (b-1) :: post)

theorem gap_mass {xs ys : List Nat} (h : GapSlide xs ys) : xs.sum = ys.sum := by
  cases h with
  | right pre post a b ha => simp only [List.sum_append, List.sum_cons]; omega
  | left pre post a b hb => simp only [List.sum_append, List.sum_cons]; omega

theorem gap_moment_step {xs ys : List Nat} (h : GapSlide xs ys) :
    moment ys <= moment xs + 1 := by
  cases h with
  | right pre post a b ha =>
    simp only [moment_append, moment, List.sum_cons]
    have h1 : a-1+(b+1+post.sum) = a+(b+post.sum) := by omega
    rw [h1]
    omega
  | left pre post a b hb =>
    simp only [moment_append, moment, List.sum_cons]
    have h1 : a+1+(b-1+post.sum) = a+(b+post.sum) := by omega
    rw [h1]
    omega

theorem gap_walk_lower {xs ys : List Nat} {l : Nat} (p : Walk GapSlide l xs ys) :
    moment ys <= moment xs + l := by
  induction p with
  | nil => omega
  | cons h _ ih => have hm := gap_moment_step h; omega

-- Useful finite exact family checks; the general graph correspondence and
-- distinct-part comparison are proved in the manuscript, not inferred here.
#check claw_step
#print axioms squares_le
#print axioms claw_step
#print axioms pair_budget
#print axioms descent_length
#print axioms cutoff_exchange
#print axioms moment_append
#print axioms gap_mass
#print axioms gap_moment_step
#print axioms gap_walk_lower
end LocalEquilibrium21
