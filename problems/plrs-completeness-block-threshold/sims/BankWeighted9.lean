import Std

namespace BankWeighted9

-- All inequalities use integer scaling, not floating-point division.
theorem weightedBlock (x y z a d : Int)
    (hx : x ≤ 2*y) (hy : y ≤ 2*z) (ha : 0 ≤ a) (hd : 0 < d) :
    (10*d+a)*(x+y+z) ≤ 7*(d*(x+2*y+2*z)+a*z) := by
  have h1 : 0 ≤ d*(4*y+4*z-3*x) := Int.mul_nonneg (by omega) (by omega)
  have h2 : 0 ≤ a*(6*z-x-y) := Int.mul_nonneg ha (by omega)
  grind

-- Adding the universal fourth startup bank cap E_4 <= 7.
theorem fourthBlock (K x y z u A B : Int)
    (hK : 7 ≤ K) (hx : x ≤ 2*y) (hy : y ≤ 2*z) (hz : z ≤ 4*u)
    (hab : x+2*y+2*z+(K-7)*u ≤ A+B) :
    (K+33)*(x+y+z) ≤ 28*(A+B) := by
  have h : (K-7)*z ≤ (K-7)*(4*u) := Int.mul_le_mul_of_nonneg_left hz (by omega)
  have hb := weightedBlock x y z (K-7) 4 hx hy (by omega) (by omega)
  grind

theorem fourthIndividual (K x y z u P M A : Int)
    (hK : 7 ≤ K) (hx : x ≤ 2*y) (hy : y ≤ 2*z) (hz : z ≤ 4*u)
    (hp : 8*P ≤ 8*(M-1)+x)
    (hab : x+2*y+2*z+(K-7)*u ≤ A+(K-2)*P) :
    (37-K)*x ≤ 16*A+16*(K-2)*(M-1) := by
  have h : (K-7)*x ≤ (K-7)*(16*u) := Int.mul_le_mul_of_nonneg_left (by omega) (by omega)
  have hp' := Int.mul_le_mul_of_nonneg_left hp (show 0 ≤ K-2 by omega)
  grind

theorem monotoneColumn (r w next D known Q : Int)
    (_hc : 0 ≤ D) (_hw : next ≤ w)
    (hknown : D*w ≤ known)
    (hdom : Q*r ≤ (D+1)*w-next) :
    Q*r ≤ w-next+known := by
  simp only [Int.add_mul, Int.one_mul] at hdom
  omega

theorem correlatedWeight (r w next D low Q d beta A : Int)
    (hr : d*r ≤ A+beta*D) (hD : low ≤ D)
    (hd : 0 < d) (hQ : 0 ≤ Q)
    (hslope : Q*beta ≤ d*w)
    (hstart : Q*(A+beta*low)+d*next ≤ d*(low+1)*w) :
    Q*r ≤ (D+1)*w-next := by
  have h1 := Int.mul_le_mul_of_nonneg_left hr hQ
  have h2 := Int.mul_le_mul_of_nonneg_right hslope (show 0 ≤ D-low by omega)
  have h3 : d*(Q*r) ≤ d*((D+1)*w-next) := by
    grind
  exact Int.le_of_mul_le_mul_left h3 hd

-- Combining the residual mass identity with a nonnegative dual bound.
theorem coupledDelta (P L s delta t Q total first : Int)
    (hs : s = P-L-delta) (_hQ : 0 ≤ Q)
    (hu : Q*(P-L+delta*t) ≤ s*total-first) :
    Q*delta*(t+1) ≤ s*(total-Q)-first := by
  subst s
  grind

end BankWeighted9

#print axioms BankWeighted9.weightedBlock
#print axioms BankWeighted9.fourthBlock
#print axioms BankWeighted9.fourthIndividual
#print axioms BankWeighted9.monotoneColumn
#print axioms BankWeighted9.correlatedWeight
#print axioms BankWeighted9.coupledDelta
