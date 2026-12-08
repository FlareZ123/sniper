import Std
namespace WindmillTwoBlade95

-- The single exceptional right vertex in the parity-family Hall proof
-- has only one excess incident edge. Integrality absorbs that excess.
theorem hall_one_excess (k u v : Nat) (hk : 2 ≤ k)
    (h : k*u ≤ k*v+1) : u ≤ v := by
  apply Classical.byContradiction
  intro hn
  have h1 : v+1 ≤ u := by omega
  have h2 := Nat.mul_le_mul_left k h1
  rw [Nat.mul_add, Nat.mul_one] at h2
  omega

theorem sum_nonneg (l : List Int) (h : ∀ a ∈ l, 0 ≤ a) : 0 ≤ l.sum := by
  induction l with
  | nil => simp
  | cons a t ih =>
    have ha := h a (by simp)
    have ht := ih (fun b hb => h b (by simp [hb]))
    simp only [List.sum_cons]
    omega

theorem sum_nonpos (l : List Int) (h : ∀ a ∈ l, a ≤ 0) : l.sum ≤ 0 := by
  induction l with
  | nil => simp
  | cons a t ih =>
    have ha := h a (by simp)
    have ht := ih (fun b hb => h b (by simp [hb]))
    simp only [List.sum_cons]
    omega

-- A zero-total sequence with all nonnegative terms first and nonpositive
-- terms last has nonnegative prefix sums. Used twice in the balanced
-- clique matching, on P_j-D_j and on D_j-P_{j-1}.
theorem prefix_nonneg (a b : List Int) (ha : ∀ x ∈ a, 0 ≤ x)
    (hb : ∀ x ∈ b, x ≤ 0) (ht : a.sum+b.sum=0) (n : Nat) :
    0 ≤ ((a++b).take n).sum := by
  by_cases hn : n ≤ a.length
  · rw [List.take_append_of_le_length hn]
    exact sum_nonneg _ (fun x hx => ha x (List.mem_of_mem_take hx))
  · rw [List.take_append, List.take_of_length_le (by omega : a.length ≤ n), List.sum_append]
    have hs := congrArg List.sum (List.take_append_drop (n-a.length) b)
    rw [List.sum_append] at hs
    have hd := sum_nonpos (b.drop (n-a.length)) (fun x hx => hb x (List.mem_of_mem_drop hx))
    omega

-- Arithmetic identity for the adjacent profile flow. Nonnegative prefix
-- E_j and E_j≤P_j imply D_j is met by the previous reserved flow and the
-- unreserved portion of the current peripheral-view capacity.
theorem profile_flow (prev cap demand next : Int)
    (_hp : 0 ≤ prev) (_hn : 0 ≤ next) (hc : next ≤ cap)
    (he : next = prev + cap - demand) :
    0 ≤ cap-next ∧ demand = prev+(cap-next) := by omega

theorem profile_sign_first (r j p d : Int) (hj : 0 ≤ j) (hd : 0 ≤ d)
    (he : (j+2)*p=(r+1-j)*d) (hcross : 2*j ≤ r-1) : d ≤ p := by
  have hle : j+2 ≤ r+1-j := by omega
  have hm := Int.mul_le_mul_of_nonneg_right hle hd
  rw [← he] at hm
  apply Classical.byContradiction
  intro hn
  have hp : p < d := by omega
  have hh := Int.mul_lt_mul_of_pos_left hp (show 0<j+2 by omega)
  omega

theorem profile_sign_second (r j p d : Int) (hj : 0 ≤ j) (hd : 0 ≤ d)
    (he : (j+2)*p=(r+1-j)*d) (hcross : r-1 ≤ 2*j) : p ≤ d := by
  have hle : r+1-j ≤ j+2 := by omega
  have hm := Int.mul_le_mul_of_nonneg_right hle hd
  rw [← he] at hm
  apply Classical.byContradiction
  intro hn
  have hp : d < p := by omega
  have hh := Int.mul_lt_mul_of_pos_left hp (show 0<j+2 by omega)
  omega

theorem profile_other_sign (r j z d prev : Int) (hz : 0 ≤ z)
    (hd : d=(r-j)*z) (hp : prev=j*z) :
    (2*j ≤ r → prev ≤ d) ∧ (r ≤ 2*j → d ≤ prev) := by
  constructor
  · intro h
    rw [hd,hp]
    exact Int.mul_le_mul_of_nonneg_right (by omega) hz
  · intro h
    rw [hd,hp]
    exact Int.mul_le_mul_of_nonneg_right (by omega) hz

-- The zero-C-view interval obstruction for a clique of h center colors.
theorem triangle_zero_view (r q : Nat) (h : 2*(q-r-2) ≤ 3*r)
    (hq : r+2 ≤ q) : 2*q ≤ 5*r+4 := by omega

theorem rank4_two_upper_arithmetic : 12*(12-8)^2 > 12^2 := by decide

theorem rank4_three_cap_lower_arithmetic : 2^3 < 13 := by decide

#print axioms hall_one_excess
#print axioms prefix_nonneg
#print axioms profile_flow
#print axioms profile_sign_first
#print axioms profile_sign_second
#print axioms profile_other_sign
#print axioms triangle_zero_view
#print axioms rank4_two_upper_arithmetic
#print axioms rank4_three_cap_lower_arithmetic
end WindmillTwoBlade95
