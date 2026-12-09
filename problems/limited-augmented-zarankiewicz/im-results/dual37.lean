import Std
namespace ZL37

def sumOn (l : List α) (f : α → Int) : Int := (l.map f).sum

private theorem sum_cons (a : α) (l : List α) (f : α → Int) :
    sumOn (a::l) f = f a + sumOn l f := rfl

private theorem sum_le (l : List α) (f g : α → Int)
    (h : ∀ a ∈ l, f a ≤ g a) : sumOn l f ≤ sumOn l g := by
  induction l with
  | nil => simp [sumOn]
  | cons a l ih =>
    rw [sum_cons, sum_cons]
    exact Int.add_le_add (h a (by simp)) (ih (fun b hb => h b (by simp [hb])))

private theorem sum_congr (l : List α) (f g : α → Int)
    (h : ∀ a ∈ l, f a = g a) : sumOn l f = sumOn l g := by
  apply Int.le_antisymm
  · exact sum_le l f g (fun a ha => Int.le_of_eq (h a ha))
  · exact sum_le l g f (fun a ha => Int.le_of_eq (h a ha).symm)

private theorem sum_add (l : List α) (f g : α → Int) :
    sumOn l (fun a => f a + g a) = sumOn l f + sumOn l g := by
  induction l with
  | nil => simp [sumOn]
  | cons a l ih =>
    simp only [sum_cons, ih]
    omega

private theorem sum_mul (l : List α) (f : α → Int) (z : Int) :
    sumOn l (fun a => z * f a) = z * sumOn l f := by
  induction l with
  | nil => simp [sumOn]
  | cons a l ih => simp only [sum_cons, ih, Int.mul_add]

private theorem sum_zero (l : List α) : sumOn l (fun _ => 0) = 0 := by
  induction l with
  | nil => rfl
  | cons a l ih => simp [sum_cons, ih]

private theorem sum_swap (l : List α) (k : List β) (f : α → β → Int) :
    sumOn l (fun a => sumOn k (f a)) = sumOn k (fun b => sumOn l (fun a => f a b)) := by
  induction l with
  | nil =>
    change 0 = sumOn k (fun _ => 0)
    exact (sum_zero k).symm
  | cons a l ih =>
    rw [sum_cons, ih]
    have he : (fun b => sumOn (a::l) (fun a => f a b)) =
        (fun b => f a b + sumOn l (fun a => f a b)) := by rfl
    rw [he, sum_add]

private theorem weighted_column (l : List α) (k : List β)
    (A : α → β → Int) (w : α → Int) (x : β → Int) :
    sumOn k (fun j => sumOn l (fun i => w i * A i j) * x j) =
    sumOn l (fun i => w i * sumOn k (fun j => A i j * x j)) := by
  calc
    _ = sumOn k (fun j => sumOn l (fun i => w i * A i j * x j)) := by
      apply sum_congr
      intro j hj
      rw [Int.mul_comm]
      rw [← sum_mul]
      apply sum_congr
      intro i hi
      rw [Int.mul_comm (x j)]
    _ = sumOn l (fun i => sumOn k (fun j => w i * A i j * x j)) := by
      exact sum_swap k l (fun j i => w i * A i j * x j)
    _ = _ := by
      apply sum_congr
      intro i hi
      rw [← sum_mul]
      apply sum_congr
      intro j hj
      exact Int.mul_assoc _ _ _

/-- Integer-scaled rational LP dual certificate, including signed equality multipliers.
    No dimension, finite type, or matrix representation is assumed beyond enumerated lists.
    To model an LP, enumerate all rows and columns exactly once. -/
theorem dual_sound (eqs : List α) (ineqs : List β) (vars : List γ)
    (E : α → γ → Int) (U : β → γ → Int) (b : α → Int) (d : β → Int)
    (we : α → Int) (wu : β → Int) (x c : γ → Int) (D : Int)
    (hx : ∀ j ∈ vars, 0 ≤ x j)
    (he : ∀ i ∈ eqs, sumOn vars (fun j => E i j * x j) = b i)
    (hu : ∀ i ∈ ineqs, sumOn vars (fun j => U i j * x j) ≤ d i)
    (hw : ∀ i ∈ ineqs, 0 ≤ wu i)
    (hc : ∀ j ∈ vars, D * c j ≤
       sumOn eqs (fun i => we i * E i j) + sumOn ineqs (fun i => wu i * U i j)) :
    D * sumOn vars (fun j => c j * x j) ≤
      sumOn eqs (fun i => we i * b i) + sumOn ineqs (fun i => wu i * d i) := by
  rw [← sum_mul]
  calc
    _ ≤ sumOn vars (fun j =>
        (sumOn eqs (fun i => we i * E i j) + sumOn ineqs (fun i => wu i * U i j)) * x j) := by
      apply sum_le
      intro j hj
      rw [← Int.mul_assoc]
      exact Int.mul_le_mul_of_nonneg_right (hc j hj) (hx j hj)
    _ = sumOn vars (fun j => sumOn eqs (fun i => we i * E i j) * x j) +
        sumOn vars (fun j => sumOn ineqs (fun i => wu i * U i j) * x j) := by
      rw [← sum_add]
      apply sum_congr
      intro j hj
      exact Int.add_mul _ _ _
    _ = sumOn eqs (fun i => we i * sumOn vars (fun j => E i j * x j)) +
        sumOn ineqs (fun i => wu i * sumOn vars (fun j => U i j * x j)) := by
      rw [weighted_column, weighted_column]
    _ ≤ _ := by
      apply Int.add_le_add
      · apply sum_le
        intro i hi
        rw [he i hi]
        exact Int.le_refl _
      · apply sum_le
        intro i hi
        exact Int.mul_le_mul_of_nonneg_left (hu i hi) (hw i hi)

/-- A strictly negative scaled dual bound for objective zero is a contradiction. -/
theorem impossible_bound (D bound : Int) (h : D * 0 ≤ bound) (hb : bound < 0) : False := by omega

/-- An integer branch split is exhaustive, including negative variable values. -/
theorem integer_split (v k : Int) : v ≤ k ∨ k+1 ≤ v := by omega

#print axioms dual_sound
#print axioms impossible_bound
#print axioms integer_split
end ZL37
