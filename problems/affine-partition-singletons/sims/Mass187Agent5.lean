import Std
namespace Mass187Agent5
set_option maxHeartbeats 1000000

-- F = number of classes containing no zero-defect direction.
-- U = number of positive-defect directions; cauchy bound after cancellation.
theorem no_large_dual (e F U : Nat)
    (he : 8 <= e ∧ e <= 12)
    (hF : 204*e <= 682+50*F)
    (hU : U <= 12+17*e)
    (hC : 324*F <= U*(F+17)) : False := by
  have cases : e=8 ∨ e=9 ∨ e=10 ∨ e=11 ∨ e=12 := by omega
  have hM : U*(F+17) <= (12+17*e)*(F+17) := Nat.mul_le_mul_right (F+17) hU
  have hC2 : 324*F <= (12+17*e)*(F+17) := Nat.le_trans hC hM
  rw [Nat.mul_add] at hC2
  rcases cases with h8|h9|h10|h11|h12 <;> subst e <;> simp only [Nat.reduceMul, Nat.reduceAdd] at hC2 hF <;> omega

theorem no_middle_dual (e : Nat) (he : 4 <= e) (h : 204*e <= 682) : False := by omega

-- If a bad class of weight 2 or 3 exists, its zero directions force
-- more bad-normal mass than the ordered collision budget allows.
theorem bad_small_weight_two (e S : Nat) (he : e <= 3)
    (hb : S+7*e <= 110) (h : S+9*e >= 146) : False := by omega

theorem bad_small_weight_three (e S : Nat) (he : e <= 3)
    (hb : S+7*e <= 110) (h : S+8*e >= 123) : False := by omega

theorem bad_complement_47 (e S : Nat) (he : e <= 3)
    (hb : S+7*e <= 110) (h : S+11*e >= 142) : False := by omega

theorem bad_complement_56 (e S : Nat) (he : e <= 3)
    (hb : S+7*e <= 110) (h : S+11*e >= 138) : False := by omega

-- The line incidence moments force at least 206 bisecants for mass47.
theorem mass47_bisecants (n2 : Nat) (h : 654+5*75 <= 5*n2) : 206 <= n2 := by omega

theorem mass47_profile_conflict (n2 a n9 n5 : Nat)
    (h2 : 206 <= n2) (ha : a <= 9) (h9 : n9 <= 45)
    (hI : 2*n2 <= 2*a + 8*45+n9)
    (h5 : 8*n9 <= 5*n5) (hCap : 6*n5 <= 274) : False := by omega

-- For mass65, a t=3 minimum secant has total incidence 3.
-- Every simple point lies on at most 9, heavy points have total
-- weight at most 6 and can lie on at most 18.
theorem mass65_profile_conflict (n3 simples heavy : Nat)
    (h3 : 926+5*58 <= 5*n3) (hs : simples <= 62) (hh : heavy <= 6)
    (hI : 3*n3 <= 9*simples+18*heavy) : False := by omega

#print axioms no_large_dual
#print axioms no_middle_dual
#print axioms bad_small_weight_two
#print axioms bad_small_weight_three
#print axioms bad_complement_47
#print axioms bad_complement_56
#print axioms mass47_bisecants
#print axioms mass47_profile_conflict
#print axioms mass65_profile_conflict
end Mass187Agent5
