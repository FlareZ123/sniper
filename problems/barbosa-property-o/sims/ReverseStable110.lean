import Std

namespace ReverseStable110

/-- The two stable-sort inequalities for an order and its reversal force
three monotone edges when there are at most 27 edges. -/
theorem pair_bound (m a b c d : Nat)
    (hcount : a + b + c + d = m)
    (hf : 18 <= 5*a+b) (hr : 18 <= 5*d+c)
    (hm : m <= 27) : 3 <= a+d := by omega

/-- If the sum of all forward-plus-reverse counts is exactly m/12 per
order, the pointwise lower bound rules out m <= 27. The equality is
stated without division, so there is no rounding assumption. -/
theorem averaged_bound (m n s : Nat) (hn : 0 < n)
    (havg : 12*s = m*n)
    (hpoint : m <= 27 -> 3*n <= s) : 28 <= m := by
  apply Nat.le_of_not_gt
  intro h
  have hm : m <= 27 := by omega
  have hh : 3*n <= s := hpoint hm
  have h1 := Nat.mul_le_mul_left 12 hh
  have h2 := Nat.mul_le_mul_right n hm
  have h3 : 12*(3*n) = 36*n := by omega
  rw [h3, havg] at h1
  have h4 : 27*n < 36*n := Nat.mul_lt_mul_of_pos_right (by decide) hn
  omega

structure Descents where
  zero : Nat
  one : Nat
  two : Nat
  three : Nat

def total (x : Descents) := x.zero + x.one + x.two + x.three
def monotone (x : Descents) := x.zero + x.three

theorem summed_pair_bound (m : Nat) (xs : List Descents) (hm : m <= 27)
    (h : ∀ x ∈ xs, total x = m ∧ 18 <= 5*x.zero+x.one ∧ 18 <= 5*x.three+x.two) :
    3*xs.length <= (xs.map monotone).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have hrest : ∀ y ∈ xs, total y = m ∧ 18 <= 5*y.zero+y.one ∧ 18 <= 5*y.three+y.two := by
      intro y hy
      exact h y (by simp [hy])
    have hp := pair_bound m x.zero x.one x.two x.three hx.1 hx.2.1 hx.2.2 hm
    have hi := ih hrest
    simp only [List.length_cons, List.map_cons, List.sum_cons, monotone]
    omega

/-- The arithmetic and summation part of the f(4) lower bound.
The hypotheses on descent counts are established in the accompanying
mathematical proof, not assumed to be kernel-verified by this file. -/
theorem reverse_stable_lower (m : Nat) (xs : List Descents)
    (hn : 0 < xs.length)
    (h : ∀ x ∈ xs, total x = m ∧ 18 <= 5*x.zero+x.one ∧ 18 <= 5*x.three+x.two)
    (havg : 12*(xs.map monotone).sum = m*xs.length) : 28 <= m :=
  averaged_bound m xs.length (xs.map monotone).sum hn havg
    (fun hm => summed_pair_bound m xs hm h)

/-- Equality-frontier orders with one increasing edge in either direction
must have exactly thirteen single-descent edges in each direction. -/
theorem frontier (a b c d : Nat) (ha : a = 1) (hd : d = 1)
    (hcount : a+b+c+d = 28) (hf : 18 <= 5*a+b)
    (hr : 18 <= 5*d+c) : b = 13 ∧ c = 13 := by omega

end ReverseStable110

#print axioms ReverseStable110.reverse_stable_lower
#print axioms ReverseStable110.frontier
