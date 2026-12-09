import Std

namespace OrbitCrossover8

def fact : Nat -> Nat
  | 0 => 1
  | d+1 => (d+1) * fact d

def coeff : List Nat -> Nat -> Nat
  | [], 0 => 1
  | [], _+1 => 0
  | _::_, 0 => 1
  | x::xs, d+1 => coeff xs (d+1) + x * coeff xs d

-- The first two terms of the binomial theorem suffice.
theorem pow_linear (a b k : Nat) :
    a^(k+1) + (k+1)*a^k*b <= (a+b)^(k+1) := by
  induction k with
  | zero => simp
  | succ k ih =>
    calc
      a^(k+1+1) + (k+1+1)*a^(k+1)*b
          = (a^(k+1) + (k+1)*a^k*b)*a + a^(k+1)*b := by
            simp only [Nat.pow_succ, Nat.add_mul]
            ac_rfl
      _ <= (a^(k+1) + (k+1)*a^k*b)*(a+b) := by
            simp only [Nat.mul_add, Nat.add_mul]
            omega
      _ <= (a+b)^(k+1)*(a+b) := Nat.mul_le_mul_right _ ih
      _ = (a+b)^(k+1+1) := by exact (Nat.pow_succ _ (k+1)).symm

theorem coeff_bound (xs : List Nat) (d : Nat) :
    fact d * coeff xs d <= xs.sum^d := by
  induction xs generalizing d with
  | nil => cases d <;> simp [fact, coeff]
  | cons x xs ih =>
    cases d with
    | zero => simp [fact, coeff]
    | succ d =>
      have h1 := ih (d+1)
      have h2 := ih d
      calc
        fact (d+1) * coeff (x::xs) (d+1)
            = fact (d+1)*coeff xs (d+1) + (d+1)*x*(fact d*coeff xs d) := by
              simp only [coeff, fact, Nat.mul_add]; ac_rfl
        _ <= xs.sum^(d+1) + (d+1)*x*xs.sum^d :=
              Nat.add_le_add h1 (Nat.mul_le_mul_left _ h2)
        _ = xs.sum^(d+1) + (d+1)*xs.sum^d*x := by ac_rfl
        _ <= (xs.sum+x)^(d+1) := pow_linear _ _ _
        _ = (x::xs).sum^(d+1) := by simp [Nat.add_comm]

-- A permutation insertion code has digit i in {0,...,k-1} at stage k.
-- The digit zero starts a singleton cycle; a positive digit inserts
-- the new maximum after the indicated existing element.
def codes : Nat -> List (List Nat)
  | 0 => [[]]
  | k+1 => (codes k).map (fun c => 0::c) ++
      (List.range' 1 k).flatMap (fun x => (codes k).map (fun c => x::c))

def deficit (c : List Nat) := (c.filter (fun x => x != 0)).length

def count (k d : Nat) := ((codes k).filter (fun c => deficit c == d)).length

@[simp] theorem deficit_zero (c : List Nat) : deficit (0::c) = deficit c := by
  simp [deficit]

theorem deficit_pos (c : List Nat) (x : Nat) (hx : x > 0) :
    deficit (x::c) = deficit c + 1 := by
  simp [deficit, Nat.ne_of_gt hx]

theorem sum_const_map (xs : List Nat) (z : Nat) :
    (xs.map (fun _ => z)).sum = xs.length*z := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih, Nat.add_mul, Nat.add_comm]

theorem count_succ (k d : Nat) : count (k+1) (d+1) = count k (d+1) + k*count k d := by
  simp only [count, codes, List.filter_append, List.filter_flatMap, List.length_append,
    List.filter_map, List.length_map, List.length_flatMap]
  congr 1
  rw [show (List.range' 1 k).map (fun a =>
      ((codes k).filter ((fun c => deficit c == d+1) ∘ fun c => a::c)).length)
      = (List.range' 1 k).map (fun _ => ((codes k).filter (fun c => deficit c == d)).length) by
        apply List.map_congr_left
        intro a ha
        have ha' := List.mem_range'.mp ha
        have hp : a > 0 := by omega
        simp [Function.comp_def, deficit_pos _ _ hp]]
  simp [sum_const_map]

theorem count_zero (k : Nat) : count k 0 = 1 := by
  induction k with
  | zero => rfl
  | succ k ih =>
    simp only [count, codes, List.filter_append, List.filter_flatMap, List.length_append,
      List.filter_map, List.length_map, List.length_flatMap]
    change count k 0 + _ = 1
    rw [ih]
    rw [show (List.range' 1 k).map (fun a =>
      ((codes k).filter ((fun c => deficit c == 0) ∘ fun c => a::c)).length)
      = (List.range' 1 k).map (fun _ => 0) by
        apply List.map_congr_left
        intro a ha
        have ha' := List.mem_range'.mp ha
        have hp : a > 0 := by omega
        simp [deficit_pos _ _ hp]]
    simp [sum_const_map]

def weights : Nat -> List Nat
  | 0 => []
  | k+1 => k :: weights k

theorem count_coeff (k d : Nat) : count k d = coeff (weights k) d := by
  induction k generalizing d with
  | zero => cases d <;> simp [count, codes, deficit, weights, coeff]
  | succ k ih =>
    cases d with
    | zero => simp [count_zero, weights, coeff]
    | succ d => simp [count_succ, weights, coeff, ih]

theorem count_bound (k d : Nat) :
    fact d * count k d <= (weights k).sum^d := by
  rw [count_coeff]
  exact coeff_bound _ _

theorem weights_sum (k : Nat) : 2 * (weights k).sum = k*(k-1) := by
  induction k with
  | zero => rfl
  | succ k ih =>
    cases k with
    | zero => rfl
    | succ k =>
      simp only [weights, List.sum_cons, Nat.add_sub_cancel, Nat.mul_add, Nat.add_mul, Nat.one_mul, Nat.mul_one] at *
      omega

theorem count_bound_exact (k d : Nat) :
    2^d * fact d * count k d <= (k*(k-1))^d := by
  have h := Nat.mul_le_mul_left (2^d) (count_bound k d)
  rw [← Nat.mul_assoc] at h
  rw [← Nat.mul_pow, weights_sum] at h
  exact h

#print axioms weights_sum
#print axioms count_bound_exact
#print axioms pow_linear
#print axioms coeff_bound
#print axioms deficit_pos
#print axioms count_succ
#print axioms count_zero
#print axioms count_coeff
#print axioms count_bound

end OrbitCrossover8
