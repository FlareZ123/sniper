import Std
set_option warningAsError true
namespace Edge20Moment108

-- The clipped recurrence is monotone in the direction needed by box pruning.
-- For actual previous/central/next clique counts p,c,q, let P>=p and C<=c.
-- The conclusion is the same inequality at the relaxed inputs P,C.
theorem moment_relax (A B N p c q P C : Int)
    (ha : 0 ≤ A) (hb : 0 ≤ B) (hn : 0 ≤ N)
    (hp : 0 ≤ p) (hP : p ≤ P) (hq : 0 ≤ q)
    (hC : 0 ≤ C) (hc : C ≤ c)
    (h : A*c*c ≤ p*(B*q+N*c)) :
    A*C*C ≤ P*(B*q+N*C) := by
  have hP0 : 0 ≤ P := by omega
  have hc0 : 0 ≤ c := by omega
  have hbq := Int.mul_nonneg hb hq
  have hnc := Int.mul_nonneg hn hc0
  have hnc' := Int.mul_nonneg hn hC
  have hrel := Int.mul_le_mul_of_nonneg_right hP (show 0 ≤ B*q+N*c by omega)
  have h1 : A*c*c ≤ P*(B*q+N*c) := by omega
  by_cases hsmall : A*C ≤ N*P
  · have hh := Int.mul_le_mul_of_nonneg_right hsmall hC
    have hpp := Int.mul_nonneg hP0 hbq
    have ht : N*P*C = P*(N*C) := by ac_rfl
    rw [Int.mul_add]
    omega
  · have hnA := Int.mul_nonneg ha hc0
    have hmul := Int.mul_nonneg (show 0 ≤ c-C by omega)
      (show 0 ≤ A*c + A*C - N*P by omega)
    have heq : (c-C)*(A*c + A*C - N*P) =
        A*c*c - A*C*C - P*(N*c) + P*(N*C) := by
      simp only [Int.sub_mul, Int.mul_sub, Int.mul_add]
      have e1 : c*(A*c) = A*c*c := by ac_rfl
      have e2 : c*(A*C) = C*(A*c) := by ac_rfl
      have e3 : C*(A*C) = A*C*C := by ac_rfl
      have e4 : c*(N*P) = P*(N*c) := by ac_rfl
      have e5 : C*(N*P) = P*(N*C) := by ac_rfl
      omega
    rw [heq] at hmul
    simp only [Int.mul_add] at h1 ⊢
    omega

-- An exact ratio recurrence can be used without explicitly introducing rationals.
theorem ceil_cut (num den q : Int) (hden : 0 < den) (h : num ≤ den*q) :
    (num + den - 1)/den ≤ q := by
  apply (Int.ediv_le_iff_le_mul hden).2
  rw [Int.mul_comm q den]
  omega

#print axioms moment_relax
#print axioms ceil_cut
end Edge20Moment108
