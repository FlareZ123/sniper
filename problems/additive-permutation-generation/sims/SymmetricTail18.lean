import Lean
namespace SymmetricTail18

-- c = r-2*t, D = min(t+1,2*c-3).  The integer assumption on k
-- follows from k*(d-1)<=t and d-1>=2*c-3, not nonlinear automation.

theorem short_halves (t r c d h : Int) (ht : 1<=t)
    (hc : 3<=c) (hr : r=2*t+c) (hd : 1<=d ∧ d<=t+1 ∧ d<=2*c-3)
    (hh : 2*h<=d ∧ d<2*h+2) :
    r-h-t>=t+2 ∧ 2*r+1-d>3*t := by omega

theorem min_isolation_ranges (t r c d k : Int)
    (hc : 3<=c) (hr : r=2*t+c) (hd : 1<=d ∧ d<=t+1)
    (hk : 0<=k ∧ 2*k<3*c+1) :
    2*r+1-d>3*t+k ∧ 3*r-6*t+1>2*k ∧ 2*r-4*t>k := by omega

theorem slack_tail (t c d h H p x X : Int)
    (ht : 1<=t) (hc : 3<=c) (hd : 1<=d)
    (hh : 2*h<=d ∧ d<2*h+2) (hH : 0<=H ∧ H<=h-c)
    (hp : p=x+d ∧ p>=t+2*c+1 ∧ 1<=x) (hX : X=p-2*(h-c)-1) :
    H+1<d ∧ X>=x ∧ p>H := by omega

theorem central_width_half (t c d x P v : Int)
    (hc : 3<=c) (hx : x>=t+2*c+1-d)
    (hP : 2*P<=t) (hv : v=t-2*(d-1)) : 2*x>2*P+v := by omega

theorem extension_window (r p x d R M j : Int)
    (hp : p=x+d) (hR : R=r-p) (hd : 1<=d)
    (hM : 2<=M ∧ M<=R+1) (hx : 1<=x)
    (hj : M<=j ∧ j<=M-1+x) :
    1<=j ∧ j<=r ∧ 1<=j-(M-1) ∧ j-(M-1)<=x := by omega

theorem no_mixed_representations (t r c p R PB PC LB LC UB UC : Int)
    (hc : 3<=c) (hr : r=2*t+c) (hp : p>=t+2*c+1)
    (hR : R=r-p) (hbudget : 2*PB<=t ∧ 2*PC<=t ∧ LB+UB<=PB ∧ LC+UC<=PC)
    (hcover : R<=LB+UC ∧ R<=LC+UB) : p>R ∧ 2*R<=t := by omega

theorem merge_after_tail (t r c d x p R v PB PC : Int)
    (hc : 3<=c) (hr : r=2*t+c) (hp : p=x+d) (hR : R=r-p)
    (hsmall : 2*R<=t) (hv : v=t-2*(d-1)) (hbudget : 2*PB<=t ∧ 2*PC<=t) :
    2*x>2*(PB+PC)+v+2 := by omega

theorem square_sufficient (t c : Int) (hc : 3<=c)
    (ht : t<=3*(c-2)*(c-2)) : 2*t < (3*c+1)*(2*c-3) := by
  have h1 : (3*c+1)*(2*c-3) = 6*(c*c)-7*c-3 := by
    have a : (3*c)*(2*c) = 6*(c*c) := by
      calc
        (3*c)*(2*c) = 3*(c*(2*c)) := Int.mul_assoc _ _ _
        _ = 3*(2*(c*c)) := by rw [Int.mul_left_comm c 2 c]
        _ = 6*(c*c) := by rw [← Int.mul_assoc]; rfl
    rw [Int.mul_sub, Int.add_mul, Int.add_mul, Int.one_mul, Int.one_mul, a]
    have b : (3*c)*3 = 9*c := by
      rw [Int.mul_comm (3*c) 3, ← Int.mul_assoc]; rfl
    rw [b]
    omega
  have h2 : 3*(c-2)*(c-2) = 3*(c*c)-12*c+12 := by
    simp only [Int.mul_sub, Int.sub_mul, Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
    omega
  rw [h2] at ht
  rw [h1]
  omega

#print axioms short_halves
#print axioms min_isolation_ranges
#print axioms slack_tail
#print axioms central_width_half
#print axioms extension_window
#print axioms no_mixed_representations
#print axioms merge_after_tail
#print axioms square_sufficient
end SymmetricTail18
