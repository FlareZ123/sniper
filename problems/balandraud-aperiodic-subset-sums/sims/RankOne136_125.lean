import Lean

-- A proper span drop forces disjoint translates of the remaining support.
-- This is the scalar part of the dichotomy, not a formal group-theoretic proof.
theorem spanDrop_bound (b b' bmax bmin n' nmax : Nat)
    (hb : b = 2*b') (hB : b <= bmax) (hmin : bmin <= b')
    (hN : 2*n' <= nmax) (hproper : b' < n') :
    bmin <= bmax / 2 /\ bmin < nmax / 2 := by omega

-- If d is a lower bound for n-b, use b(n-1)/(n-b)
-- = b + b(b-1)/(n-b); the joint numerator/denominator bound is sharper.
theorem parseval_joint_num (b d D : Int) (hb : 1 <= b)
    (_hd : 0 < d) (hD : d <= D) :
    b*(b+D-1)*d <= b*(b+d-1)*D := by
  have h : 0 <= b*((b-1)*(D-d)) :=
    Int.mul_nonneg (by omega) (Int.mul_nonneg (by omega) (by omega))
  simp only [Int.mul_sub, Int.sub_mul, Int.mul_add, Int.add_mul, Int.mul_assoc] at h ⊢
  rw [Int.mul_comm D d]
  omega

-- The integer lower bound for the maximum boundary uses t shifts and
-- their total word length, with an ordered-pair overlap budget.
theorem exact_boundary_scalar (b t c a : Nat) (_hc : 0 < c)
    (h : b * (t+1) <= b*b + a*c) :
    b * (t+1) - b*b <= a*c := by omega

-- Every proper-span branch has a strictly smaller span cap.
theorem branch_terminates (n : Nat) (h : 2 <= n) : n / 2 < n := by omega

#print axioms spanDrop_bound
#print axioms parseval_joint_num
#print axioms exact_boundary_scalar
#print axioms branch_terminates
