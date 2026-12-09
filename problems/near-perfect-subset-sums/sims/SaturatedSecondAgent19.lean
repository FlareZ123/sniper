import Std

namespace SaturatedSecondAgent19

/-- The indexed elementary symmetric sum, including repeated values at different indices. -/
def elem : List Int → Nat → Int
  | _, 0 => 1
  | [], _+1 => 0
  | x::xs, k+1 => elem xs (k+1) + x * elem xs k

/-- All indexed one-element deletions, retaining the removed value. -/
def deletions : List Int → List (Int × List Int)
  | [] => []
  | x::xs => (x,xs) :: (deletions xs).map (fun (y,ys) => (y,x::ys))

def weighted (xs : List Int) (k : Nat) : Int :=
  ((deletions xs).map (fun (x,ys) => x * elem ys k)).sum

@[simp] theorem elem_zero (xs : List Int) : elem xs 0 = 1 := by cases xs <;> rfl

-- A list-sum linearity lemma for the tail of the deletion list.
theorem sum_split (L : List (Int × List Int)) (x : Int) (k : Nat) :
    (L.map (fun (y,ys) => y * (elem ys (k+1) + x * elem ys k))).sum =
      (L.map (fun (y,ys) => y * elem ys (k+1))).sum +
        x * (L.map (fun (y,ys) => y * elem ys k)).sum := by
  induction L with
  | nil => simp
  | cons a L ih =>
    rcases a with ⟨y,ys⟩
    simp only [List.map_cons, List.sum_cons]
    rw [ih]
    grind

-- Both sides count every (k+1)-subset exactly k+1 times.
theorem weighted_eq (xs : List Int) (k : Nat) :
    weighted xs k = (Int.ofNat (k+1)) * elem xs (k+1) := by
  induction xs generalizing k with
  | nil => simp [weighted, deletions, elem]
  | cons x xs ih =>
    cases k with
    | zero =>
      simp only [weighted, deletions, List.map_cons, List.sum_cons, List.map_map,
        Function.comp_def, elem_zero, Int.mul_one, elem]
      have h := ih 0
      simp only [weighted, elem_zero, Int.mul_one, Nat.zero_add] at h
      grind
    | succ k =>
      simp only [weighted, deletions, List.map_cons, List.sum_cons, List.map_map,
        Function.comp_def, elem]
      rw [sum_split]
      have h1 := ih (k+1)
      have h0 := ih k
      unfold weighted at h1 h0
      rw [h1,h0]
      grind

/-- Horner evaluation of the monic degree-k polynomial built from elementary sums. -/
def evalTrunc (xs : List Int) (x : Int) : Nat → Int
  | 0 => 1
  | k+1 => x * evalTrunc xs x k + (-1 : Int)^(k+1) * elem xs (k+1)

theorem delete_eval (x : Int) (xs : List Int) (k : Nat) :
    evalTrunc (x::xs) x k = (-1 : Int)^k * elem xs k := by
  induction k with
  | zero => simp [evalTrunc]
  | succ k ih =>
    simp only [evalTrunc, elem, ih, Int.pow_succ]
    grind

-- The exact denominator-cleared coefficient in the centered (j+1)-moment.
theorem center_coefficient (q r j S x : Int) (h : j=(q+1)*r+q) :
    (q+1)*(S-x)-2*(S-(2*q+1)*x) - (q+1)*(j+1-2*r)*x =
      (q-1)*(S-j*x) := by
  grind

-- The sum over all deleted indices forces the next elementary coefficient to zero:
-- after clearing 2(q+1), the multiplier is exactly 2j(q+1).
theorem summed_coefficient (q r j : Int) (h : j=(q+1)*r+q) :
    j*(1-q)*(j+1) + j*(j+1-2*r)*(q+1) = 2*j*(q+1) := by
  grind

-- The only possible tiny prime gaps in the resonant j=4 two-active-root case.
theorem gap_two_divides_37 (p q : Int)
    (hm : p ∣ q*(p-1)+p-6) (hq : p ∣ q*q+1) : p ∣ 37 := by
  rcases hm with ⟨a,ha⟩
  rcases hq with ⟨b,hb⟩
  refine ⟨b-(q+1-a)*(q-6), ?_⟩
  grind

theorem gap_three_divides_53 (p q : Int)
    (hm : p ∣ q*(p-2)+p-7) (hq : p ∣ q*q+1) : p ∣ 53 := by
  rcases hm with ⟨a,ha⟩
  rcases hq with ⟨b,hb⟩
  refine ⟨4*b-(q+1-a)*(2*q-7), ?_⟩
  grind

set_option maxHeartbeats 5000000 in
example : (List.range 71).all (fun q =>
    ((36*q+31) % (37*37) != 0) || ((q*q+1)%37 != 0)) = true := by decide
set_option maxHeartbeats 5000000 in
example : (List.range 71).all (fun q =>
    ((51*q+46) % (53*53) != 0) || ((q*q+1)%53 != 0)) = true := by decide

#print axioms weighted_eq
#print axioms delete_eval
#print axioms center_coefficient
#print axioms summed_coefficient
#print axioms gap_two_divides_37
#print axioms gap_three_divides_53
end SaturatedSecondAgent19
