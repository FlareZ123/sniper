import Std

set_option maxHeartbeats 0

-- The one-extra-row obstruction: an injective quotient forces the
-- purported strictly positive weight vector to be supported at one point.
theorem column_obstruction {I J : Type} [DecidableEq I]
    (T : (I → Int) → J) (inj : Function.Injective T)
    (j j' : I) (hne : j' ≠ j) (x : I → Int) (d : Int)
    (pos : ∀ i, 0 < x i)
    (h : T x = T (fun i => if i = j then d else 0)) : False := by
  have e := congrFun (inj h) j'
  simp [hne] at e
  have := pos j'
  omega

-- If the profile does not use all annihilator forms, the sharp lower
-- numerator is a universal upper bound, since all other fibers cost order.
theorem lower_profile_bound (Q p t : Int) (hQ : 4 ≤ Q)
    (hp : p ≤ Q - 2) (ht : 0 ≤ t) :
    Q*p - (Q-1)*t ≤ Q*(Q-2) := by
  have h1 := Int.mul_le_mul_of_nonneg_left hp (by omega : 0 ≤ Q)
  have h2 := Int.mul_nonneg (by omega : 0 ≤ Q-1) ht
  omega

theorem many_fibers_bound (Q t : Int) (hQ : 4 ≤ Q) (ht : 2 ≤ t) :
    Q*(Q-1) - (Q-1)*t ≤ Q*(Q-2) := by
  have h1 := Int.mul_le_mul_of_nonneg_left ht (by omega : 0 ≤ Q-1)
  have e1 : Q*(Q-1) = Q*(Q-2)+Q := by simp [Int.mul_sub]; omega
  have e2 : (Q-1)*2 = 2*Q-2 := by simp [Int.sub_mul]; omega
  omega

theorem top_profile_identity (Q : Int) :
    Q*(Q-1) - (Q-1) = (Q-1)*(Q-1) := by
  simp [Int.mul_sub, Int.sub_mul]

theorem gap_of_numerators (Q : Int) :
    (Q-1)*(Q-1) - Q*(Q-2) = 1 := by
  simp [Int.mul_sub, Int.sub_mul]
  omega

theorem top_div4_bound (Q : Int) (hQ : 4 ≤ Q) :
    (Q-1)*(Q-1) ≤ 2*(Q*(Q-2)) := by
  have hp := Int.mul_nonneg (by omega : 0 ≤ Q) (by omega : 0 ≤ Q-3)
  have e : Q*(Q-3) = Q*Q - 3*Q := by simp [Int.mul_sub, Int.mul_comm]
  simp [Int.mul_sub, Int.sub_mul]
  omega

theorem full_annihilator_bound (Q : Int) (hQ : 4 ≤ Q) :
    2*(Q-1) ≤ Q*(Q-2) := by
  have hp := Int.mul_nonneg (by omega : 0 ≤ Q) (by omega : 0 ≤ Q-4)
  have e : Q*(Q-4) = Q*Q - 4*Q := by simp [Int.mul_sub, Int.mul_comm]
  simp [Int.mul_sub]
  omega

#print axioms column_obstruction
#print axioms lower_profile_bound
#print axioms many_fibers_bound
#print axioms top_profile_identity
#print axioms gap_of_numerators
#print axioms top_div4_bound
#print axioms full_annihilator_bound
