import Std

namespace AdditiveExtremal64

/- Arithmetic cores for the affine-line-code half-translation obstruction.
   The polynomial support and geometric arguments are given in the manuscript. -/
theorem product_deficits (xs : List Nat) :
    1 + xs.sum ≤ (xs.map (fun x => x+1)).prod := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    simp only [List.sum_cons, List.map_cons, List.prod_cons]
    calc
      1 + (a + xs.sum) ≤ (a+1)*(1+xs.sum) := by
        simp only [Nat.mul_add, Nat.add_mul, Nat.mul_one, Nat.one_mul]
        omega
      _ ≤ (a+1)*(List.map (fun x => x+1) xs).prod := Nat.mul_le_mul_left _ ih
#print axioms product_deficits

theorem slice_gap (q r : Int) (hr : 2 ≤ r) (hq : r ≤ q-1) :
    2*(q-1) ≤ r*(q-r+1) := by
  have h : 0 ≤ (r-2)*(q-r-1) := Int.mul_nonneg (by omega) (by omega)
  simp only [Int.sub_mul, Int.mul_sub, Int.mul_add, Int.mul_one] at h ⊢
  omega
#print axioms slice_gap

theorem uniform_plane_impossible (q n a : Nat) (_hq : 0 < q)
    (ha : a < q) (hn : n = q*a) (inc : n+q = (q+1)*a) : False := by
  rw [Nat.add_mul, Nat.one_mul, ← hn] at inc
  omega
#print axioms uniform_plane_impossible

theorem half_line_scaling (q k s n : Nat) (hq : q = 2*k)
    (hn : n=k*s) (hs : 2*(q-1) ≤ s) : q*(q-1) ≤ n := by
  have hm := Nat.mul_le_mul_left k hs
  rw [← Nat.mul_assoc, Nat.mul_comm k 2, ← hq, ← hn] at hm
  exact hm
#print axioms half_line_scaling

theorem sharp_three_dim_count (q k : Nat) (hq : q = 2*k) :
    k*(2*(q-1)) = q*(q-1) := by
  rw [← Nat.mul_assoc, Nat.mul_comm k 2, ← hq]
#print axioms sharp_three_dim_count

/- Strict rank-packing improvement: move one binary rank from a
   smaller positive part to a larger not-yet-full part. -/
theorem strict_rank_transfer (x y : Nat) (hx : 0 < x) (hxy : 2*x ≤ y) :
    2*x+y < x+2*y := by omega
#print axioms strict_rank_transfer

/- The two interior Frobenius exponents yield a forbidden moment. -/
theorem interior_frobenius_degree (a b : Int) (ha : 4 ≤ a) (hb : 4 ≤ b) :
    2*(a+b-2) ≤ a*b-2 := by
  have h := Int.mul_nonneg (a := a-4) (b := b-4) (by omega) (by omega)
  simp only [Int.sub_mul, Int.mul_sub] at h
  omega
#print axioms interior_frobenius_degree

/- Dimension contradictions used in the scattered-subspace cases. -/
theorem scattered_ambient_bound (d h k : Nat) (hh : 3 ≤ h)
    (hk : k + (2*h-1) = d*h) (hs : 2*k ≤ d*h) : d ≤ 3 := by
  by_cases hd : 4 ≤ d
  · have hm := Nat.mul_le_mul_right h hd
    omega
  · omega
#print axioms scattered_ambient_bound

theorem rank_one_ambient_bound (d h k : Nat) (hh : 3 ≤ h)
    (hk : k + (2*h-2) = d*h) (hs : 2*k ≤ d*h) : d ≤ 3 := by
  by_cases hd : 4 ≤ d
  · have hm := Nat.mul_le_mul_right h hd
    omega
  · omega
#print axioms rank_one_ambient_bound

theorem rank_metric_count_gap (h : Nat) (hh : 3 ≤ h) :
    2*(h+1) < 3*h ∧ h+2 < 3*h := by omega
#print axioms rank_metric_count_gap

theorem binary_model_cardinality (r : Nat) :
    (2^r)*(2^r)*2 = 2^(2*r+1) := by
  rw [show 2*r+1 = r+r+1 by omega, Nat.pow_succ, Nat.pow_add]
#print axioms binary_model_cardinality

end AdditiveExtremal64
