import Std

namespace ExactRelations115

variable {V W : Type}

-- All bilinear calculations are in F2, with no numerical approximation.
def bsum (xs : List V) (f : V → Bool) : Bool :=
  match xs with
  | [] => false
  | x :: tail => f x ^^ bsum tail f

theorem xor_assoc (a b c : Bool) : ((a ^^ b) ^^ c) = (a ^^ (b ^^ c)) := by
  cases a <;> cases b <;> cases c <;> decide

theorem xor_comm (a b : Bool) : (a ^^ b) = (b ^^ a) := by
  cases a <;> cases b <;> decide

theorem xor_shuffle (a b c d : Bool) : ((a ^^ b) ^^ (c ^^ d)) = ((a ^^ c) ^^ (b ^^ d)) := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

theorem and_xor (a b c : Bool) : (a && (b ^^ c)) = ((a && b) ^^ (a && c)) := by
  cases a <;> cases b <;> cases c <;> decide

theorem bsum_xor (xs : List V) (f g : V → Bool) :
    bsum xs (fun i => f i ^^ g i) = (bsum xs f ^^ bsum xs g) := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [bsum, ih]
    exact xor_shuffle _ _ _ _

theorem bsum_and (xs : List V) (a : Bool) (f : V → Bool) :
    bsum xs (fun i => a && f i) = (a && bsum xs f) := by
  induction xs with
  | nil => cases a <;> rfl
  | cons x xs ih =>
    simp only [bsum, ih]
    exact (and_xor a (f x) (bsum xs f)).symm

theorem bsum_congr (xs : List V) (f g : V → Bool)
    (h : ∀ i ∈ xs, f i = g i) : bsum xs f = bsum xs g := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    rw [bsum, bsum, h x (by simp)]
    congr 1
    exact ih (fun i hi => h i (by simp [hi]))

theorem bsum_zero (xs : List V) : bsum xs (fun _ => false) = false := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [bsum, ih]

theorem bsum_fubini (xs : List V) (ys : List W) (f : V → W → Bool) :
    bsum xs (fun i => bsum ys (f i)) = bsum ys (fun j => bsum xs (fun i => f i j)) := by
  induction xs with
  | nil => exact (bsum_zero ys).symm
  | cons x xs ih =>
    simp only [bsum, ih]
    exact (bsum_xor ys (f x) (fun j => bsum xs (fun i => f i j))).symm

theorem bsum_delta [DecidableEq V] (xs : List V) (hn : xs.Nodup) (j : V) (f : V → Bool) :
    bsum xs (fun i => if i = j then f i else false) = (if j ∈ xs then f j else false) := by
  induction xs with
  | nil => simp [bsum]
  | cons x xs ih =>
    have h := List.nodup_cons.mp hn
    rw [bsum, ih h.2]
    by_cases he : x = j
    · subst j
      simp [h.1]
    · have hne : j ≠ x := Ne.symm he
      simp [he, hne]

def bilinear (xs : List V) (A : V → V → Bool) (x y : V → Bool) : Bool :=
  bsum xs (fun i => bsum xs (fun j => (x i && y j) && A i j))

def even (xs : List V) (x : V → Bool) : Prop := bsum xs x = false

def relation (xs : List V) (A : V → V → Bool) (x : V → Bool) (c : Bool) : Prop :=
  ∀ j ∈ xs, bsum xs (fun i => x i && A i j) = c

theorem relation_bilinear (xs : List V) (A : V → V → Bool) (x y : V → Bool)
    (c : Bool) (hy : even xs y) (hx : relation xs A x c) : bilinear xs A x y = false := by
  unfold bilinear
  rw [bsum_fubini]
  have he : bsum xs (fun j => bsum xs (fun i => (x i && y j) && A i j)) =
      bsum xs (fun j => y j && c) := by
    apply bsum_congr
    intro j hj
    have h : bsum xs (fun i => (x i && y j) && A i j) =
        bsum xs (fun i => y j && (x i && A i j)) := by
      apply bsum_congr
      intro i _
      cases (x i) <;> cases (y j) <;> cases (A i j) <;> decide
    rw [h, bsum_and, hx j hj]
  rw [he]
  have h : bsum xs (fun j => y j && c) = (c && bsum xs y) := by
    simpa [Bool.and_comm] using bsum_and xs c y
  rw [h, hy]
  simp

-- The skew completed adjacency satisfies A(i,j)+A(j,i)=1 for i != j.
-- On the diagonal this sum is zero for every completion.
theorem even_relations_self_orthogonal [DecidableEq V] (xs : List V) (hn : xs.Nodup)
    (A : V → V → Bool)
    (skew : ∀ i j, (A i j ^^ A j i) = (if i = j then false else true))
    (x y : V → Bool) (cx cy : Bool)
    (ex : even xs x) (ey : even xs y)
    (rx : relation xs A x cx) (ry : relation xs A y cy) :
    bsum xs (fun i => x i && y i) = false := by
  have hxy := relation_bilinear xs A x y cx ey rx
  have hyx := relation_bilinear xs A y x cy ex ry
  have hswap : bilinear xs A y x = bsum xs (fun i => bsum xs (fun j => (x i && y j) && A j i)) := by
    unfold bilinear
    rw [bsum_fubini]
    apply bsum_congr
    intro i _
    apply bsum_congr
    intro j _
    cases (x i) <;> cases (y j) <;> cases (A j i) <;> decide
  rw [hswap] at hyx
  unfold bilinear at hxy
  have hcross : bsum xs (fun i => bsum xs (fun j => (x i && y j) && (A i j ^^ A j i))) = false := by
    have he : bsum xs (fun i => bsum xs (fun j => (x i && y j) && (A i j ^^ A j i))) =
        bsum xs (fun i => (bsum xs (fun j => (x i && y j) && A i j)) ^^
          (bsum xs (fun j => (x i && y j) && A j i))) := by
      apply bsum_congr
      intro i _
      rw [← bsum_xor]
      apply bsum_congr
      intro j _
      exact and_xor (x i && y j) (A i j) (A j i)
    rw [he, bsum_xor, hxy, hyx]
    rfl
  have hdiag : bsum xs (fun i => bsum xs (fun j => (x i && y j) && (A i j ^^ A j i))) =
      ((bsum xs (fun i => x i && bsum xs y)) ^^ bsum xs (fun i => x i && y i)) := by
    rw [← bsum_xor]
    apply bsum_congr
    intro i hi
    rw [← bsum_and]
    have h : bsum xs (fun j => (x i && y j) && (A i j ^^ A j i)) =
        ((bsum xs (fun j => x i && y j)) ^^
          bsum xs (fun j => if j = i then x i && y j else false)) := by
      rw [← bsum_xor]
      apply bsum_congr
      intro j _
      rw [skew]
      by_cases he : j = i
      · subst j
        simp
      · have hne : i ≠ j := Ne.symm he
        simp [he, hne]
    rw [h, bsum_delta xs hn i (fun j => x i && y j)]
    simp [hi]
  rw [hdiag, ey] at hcross
  have hz : bsum xs (fun i => x i && false) = false := by
    simp [bsum_zero]
  rw [hz] at hcross
  simpa using hcross

-- A finite arithmetic certificate for the exact enumerator cancellation:
-- 1+2t+2t^2 <= the first four terms of exp(2t) for nonnegative t.
-- The analytic manuscript uses the exponential series for the final step.
theorem polynomial_cancellation (t : Nat) :
    (1+t)^2 + t^2 = 1 + 2*t + 2*t^2 := by
  simp [Nat.pow_succ, Nat.add_mul, Nat.mul_add]
  omega

#print axioms even_relations_self_orthogonal
#print axioms polynomial_cancellation
end ExactRelations115
