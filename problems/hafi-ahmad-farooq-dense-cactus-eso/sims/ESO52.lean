import Std

theorem local_pair_identity (a : Int) (ha : 0 ≤ a ∧ a ≤ 3) :
  a*(a-1) = 2*(a - (if a>0 then 1 else 0) + (if a=3 then 1 else 0)) := by
  have h : a=0 ∨ a=1 ∨ a=2 ∨ a=3 := by omega
  rcases h with h|h|h|h <;> simp [h]

theorem colored_pair_defect (x k u U Z T3 : Int)
  (hu : u=2*x-k) (hU : U=2*x-k+Z+T3) : U-u=Z+T3 := by omega

theorem local_gap_identity (A B C t0 t1 t2 t3 lb bb : Int) :
  (C-A)*(t0+t1+t2+t3)+A*(lb+t1+2*t2+3*t3)+B*(lb+bb+t0+t3)
  = (B+C-A)*t0+C*t1+(A+C)*t2+(2*A+B+C)*t3+(A+B)*lb+B*bb := by grind

theorem positive_z_penalty (y z : Int) (hz : 0 ≤ z) :
  max 0 y - z ≤ max 0 (y-z) := by omega

theorem gap_comparisons (A B C : Int) (hp : 0 < A-C)
  (hBC : B<C) (hBA : A-C < B) :
  0 < B+C-A ∧ B+C-A<B ∧ B<C ∧ C<A ∧ A+B<A+C := by omega

theorem one_B_incidence (a b : Nat) (hab : a+b=3) (hb : b≤1) : 2≤a := by omega

#print axioms local_pair_identity
#print axioms colored_pair_defect
#print axioms local_gap_identity
#print axioms positive_z_penalty
#print axioms gap_comparisons
#print axioms one_B_incidence
