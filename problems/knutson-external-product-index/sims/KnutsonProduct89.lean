import Std

/-! Duro Q2.10: universal integral lattice arithmetic for multiplicativity.
The manuscript proves that the two regular vectors, multiplied by their
minimal indices, are primitive in the respective image lattices. Choosing
integer coordinate functionals on those free lattices then gives the
hypotheses of tensor_denominator. No bounded dimension is assumed. -/
set_option linter.unusedSimpArgs false
namespace KnutsonProduct89

def sum {A : Type} (xs : List A) (f : A → Int) : Int := (xs.map f).sum

theorem sum_congr {A : Type} (xs : List A) (f g : A → Int)
    (h : ∀ x, f x = g x) : sum xs f = sum xs g := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    change f x + sum xs f = g x + sum xs g
    rw [h x, ih]

theorem sum_scale {A : Type} (xs : List A) (d : Int) (f : A → Int) :
    sum xs (fun x => d * f x) = d * sum xs f := by
  induction xs with
  | nil => simp [sum]
  | cons x xs ih =>
    change d*f x + sum xs (fun x => d*f x) = d*(f x+sum xs f)
    rw [ih, Int.mul_add]

def weighted {A B : Type} (xs : List A) (ys : List B)
    (f : A → Int) (g : B → Int) (c : A → B → Int) : Int :=
  sum xs (fun i => f i * sum ys (fun j => g j * c i j))

theorem weighted_scale {A B : Type} (xs : List A) (ys : List B)
    (f : A → Int) (g : B → Int) (c : A → B → Int) (d : Int) :
    weighted xs ys f g (fun i j => d * c i j) = d * weighted xs ys f g c := by
  unfold weighted
  rw [← sum_scale]
  apply sum_congr
  intro i
  have h : sum ys (fun j => g j * (d*c i j)) = d*sum ys (fun j => g j*c i j) := by
    rw [← sum_scale]
    apply sum_congr
    intro j
    simp [Int.mul_comm, Int.mul_left_comm, Int.mul_assoc]
  rw [h]
  simp [Int.mul_comm, Int.mul_left_comm, Int.mul_assoc]

theorem weighted_pure {A B : Type} (xs : List A) (ys : List B)
    (f a : A → Int) (g b : B → Int) :
    weighted xs ys f g (fun i j => a i * b j) =
      sum xs (fun i => f i*a i) * sum ys (fun j => g j*b j) := by
  unfold weighted
  rw [Int.mul_comm (sum xs _), ← sum_scale]
  apply sum_congr
  intro i
  have h : sum ys (fun j => g j * (a i*b j)) = a i*sum ys (fun j => g j*b j) := by
    rw [← sum_scale]
    apply sum_congr
    intro j
    simp [Int.mul_comm, Int.mul_left_comm, Int.mul_assoc]
  rw [h]
  simp [Int.mul_comm, Int.mul_left_comm, Int.mul_assoc]

theorem tensor_denominator {A B : Type} (xs : List A) (ys : List B)
    (k l n : Int) (f a : A → Int) (g b : B → Int) (c : A → B → Int)
    (ha : sum xs (fun i => f i*a i) = 1)
    (hb : sum ys (fun j => g j*b j) = 1)
    (h : ∀ i j, (k*l)*c i j = n*(a i*b j)) : k*l ∣ n := by
  have he : weighted xs ys f g (fun i j => (k*l)*c i j) = weighted xs ys f g (fun i j => n*(a i*b j)) := by
    have hf : (fun i j => (k*l)*c i j) = (fun i j => n*(a i*b j)) := by
      funext i j
      exact h i j
    rw [hf]
  rw [weighted_scale, weighted_scale, weighted_pure, ha, hb, Int.one_mul, Int.mul_one] at he
  exact ⟨weighted xs ys f g c, he.symm⟩

-- Primitive-in-image argument, after applying the ambient trivial-character
-- coordinate (which sends the regular element to 1).
theorem minimal_multiplier_not_divisible (k d q : Nat)
    (hk : k > 0) (hd : d > 0) (he : d*q=k)
    (hmin : q > 0 → k ≤ q) : d = 1 := by
  have hq : q > 0 := by
    cases q with
    | zero => simp at he; omega
    | succ q => omega
  have hm := hmin hq
  have h0 : 1 ≤ d := by omega
  have hle : q ≤ d*q := by
    calc
      q = 1*q := by simp
      _ ≤ d*q := Nat.mul_le_mul_right q h0
  have hEq : d*q = 1*q := by omega
  exact Nat.eq_of_mul_eq_mul_right hq hEq

-- If the lower-divisibility certificate and the product upper bound hold,
-- the two minimal positive indices have precisely their product as index.
theorem exact_product_index (k l m : Nat) (hm : 0<m) (_hkl : 0<k*l)
    (hdiv : k*l ∣ m) (hmin : m ≤ k*l) : m=k*l := by
  exact Nat.le_antisymm hmin (Nat.le_of_dvd hm hdiv)

#print axioms sum_scale
#print axioms weighted_scale
#print axioms weighted_pure
#print axioms tensor_denominator
#print axioms minimal_multiplier_not_divisible
#print axioms exact_product_index
end KnutsonProduct89
