import Std

namespace SparseBlockBridge114

/-- The defect is twice rich excess plus the length overhead. -/
theorem defect_excess (d j L R : Nat) (h : d + L + 1 = 2*j)
    (hr : R + L = j) : 2*R + L = d + 1 := by omega

/-- Big sites contain their excess and two compulsory ranks each. -/
theorem large_projection_budget (d L R Rs b N : Nat)
    (h : 2*R + L = d+1) (_hs : Rs <= R)
    (hN : N + Rs = R + 2*b) : N <= d/2 + 2*b + 1 := by omega

/-- All small ranks include the two boundary atoms. -/
theorem small_projection_budget (L Rs b S : Nat) (_hb : b <= L)
    (hS : S + 2*b = Rs + 2*L + 2) : S <= Rs + 2*L + 2 := by omega

/-- With one rich site, the even defect is exact. -/
theorem even_single_rich (m : Nat) : 2*(m+1) = 2*m+1+1 := by omega

/-- With a rich and a one-extra site, the odd defect is exact. -/
theorem odd_single_rich (m : Nat) : 2*(m+2) = (2*m+1)+2+1 := by omega

/-- Merging large-block sizes never exceeds the half-total rank budget. -/
theorem merge_floor (a b : Nat) : a/2 + b/2 <= (a+b)/2 := by omega

theorem list_merge_floor (xs : List Nat) :
    (xs.map (fun x => x/2)).sum <= xs.sum/2 := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    simp only [List.map_cons, List.sum_cons]
    have h := merge_floor a xs.sum
    omega

/-- The largest possible normalized minimum insertion ratio is polynomial. -/
theorem insertion_product_bound (n : Nat) :
    (3*n+3)*(3*n+2)*(3*n+1) <= 30*(n+1)*(n+1)*(n+1) := by
  have ha : 3*n+3 <= 3*(n+1) := by omega
  have hb : 3*n+2 <= 3*(n+1) := by omega
  have hc : 3*n+1 <= 3*(n+1) := by omega
  calc
    (3*n+3)*(3*n+2)*(3*n+1) <= (3*(n+1))*(3*(n+1))*(3*(n+1)) :=
      Nat.mul_le_mul (Nat.mul_le_mul ha hb) hc
    _ = 27*(n+1)*(n+1)*(n+1) := by simp [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] 
    _ <= 30*(n+1)*(n+1)*(n+1) := by
      exact Nat.mul_le_mul_right _ (Nat.mul_le_mul_right _ (Nat.mul_le_mul_right _ (by decide : 27 <= 30)))

#print axioms defect_excess
#print axioms large_projection_budget
#print axioms small_projection_budget
#print axioms even_single_rich
#print axioms odd_single_rich
#print axioms merge_floor
#print axioms list_merge_floor
#print axioms insertion_product_bound

end SparseBlockBridge114
