import Std

namespace Endpoint100

-- A list of nonnegative deficits failing the parking inequality at i
-- has at least i*(n+1-i) total deficit.
theorem count_mul_le_sum (l : List Nat) (i : Nat) :
    i * l.countP (fun x => decide (i ≤ x)) ≤ l.sum := by
  induction l with
  | nil => simp
  | cons x xs ih =>
    simp only [List.countP_cons, List.sum_cons]
    split <;> simp_all [Nat.mul_add] <;> omega

theorem rectangle_ge_length (n i : Nat) (h1 : 1 ≤ i) (h2 : i ≤ n) :
    n ≤ i * (n + 1 - i) := by
  have h : n + 1 - i = 1 + (n-i) := by omega
  rw [h, Nat.mul_add, Nat.mul_one]
  have := Nat.mul_le_mul_right (n-i) h1
  simp at this
  omega

theorem small_deficit_parking (l : List Nat) (hs : l.sum < l.length)
    (i : Nat) (hi : 1 ≤ i) (hi' : i ≤ l.length) :
    l.countP (fun x => decide (i ≤ x)) ≤ l.length-i := by
  by_cases hn : l.countP (fun x => decide (i ≤ x)) ≤ l.length-i
  · exact hn
  · exfalso
    have h1 : l.length+1-i ≤ l.countP (fun x => decide (i ≤ x)) := by omega
    have h2 := Nat.mul_le_mul_left i h1
    have h3 := count_mul_le_sum l i
    have h4 := rectangle_ge_length l.length i hi hi'
    omega

-- The scalar polynomial identity needed for pairwise convexity of the
-- falling-factorial ratios. This identity is in Z[X,Y,C], so it also
-- holds over R by the ordinary polynomial identity principle.
theorem pair_identity (a b c : Int) :
    8 * (c*(a+c)*(b+c) - b*(b+c)^2 - a*(a+c)^2) =
    2*c^2*((c-2*a)+(c-2*b)) +
    7*c*(c-2*a)*(2*a) + 7*c*(c-2*b)*(2*b) +
    2*c*(c-2*a)*(c-2*b) + (c-2*a)^3 + (c-2*b)^3 := by
  grind

theorem pair_nonnegative (a b c : Int) (ha : 0 ≤ a) (hb : 0 ≤ b)
    (ha' : 2*a ≤ c) (hb' : 2*b ≤ c) :
    0 ≤ c*(a+c)*(b+c) - b*(b+c)^2 - a*(a+c)^2 := by
  have hc : 0 ≤ c := by omega
  have hx : 0 ≤ c-2*a := by omega
  have hy : 0 ≤ c-2*b := by omega
  have h1 : 0 ≤ 2*c^2*((c-2*a)+(c-2*b)) :=
    Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg hc)) (by omega)
  have h2 : 0 ≤ 7*c*(c-2*a)*(2*a) :=
    Int.mul_nonneg (Int.mul_nonneg (Int.mul_nonneg (by decide) hc) hx) (by omega)
  have h3 : 0 ≤ 7*c*(c-2*b)*(2*b) :=
    Int.mul_nonneg (Int.mul_nonneg (Int.mul_nonneg (by decide) hc) hy) (by omega)
  have h4 : 0 ≤ 2*c*(c-2*a)*(c-2*b) :=
    Int.mul_nonneg (Int.mul_nonneg (Int.mul_nonneg (by decide) hc) hx) hy
  have h5 : 0 ≤ (c-2*a)^3 := Int.pow_nonneg hx
  have h6 : 0 ≤ (c-2*b)^3 := Int.pow_nonneg hy
  have h := pair_identity a b c
  omega

#print axioms count_mul_le_sum
#print axioms rectangle_ge_length
#print axioms small_deficit_parking
#print axioms pair_identity
#print axioms pair_nonnegative
end Endpoint100
