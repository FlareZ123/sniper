import Std

namespace ChainCount4

-- The exact final algebra from N/4 <= Q U, U^2 N <= c M k.
theorem cube_bound (N Q U c M k : Int)
    (hN : 0<=N) (hQ : 0<=Q) (hU : 0<=U)
    (hcount : N<=4*Q*U) (hwidth : U*U*N<=c*M*k) :
    N*N*N <= 16*Q*Q*c*M*k := by
  have hR : 0<=4*Q*U := Int.mul_nonneg (by omega) hU
  have h1 := Int.mul_le_mul_of_nonneg_right hcount hN
  have h2 := Int.mul_le_mul_of_nonneg_left hcount hR
  have h3 : N*N<=(4*Q*U)*(4*Q*U) := by grind
  have h4 := Int.mul_le_mul_of_nonneg_right h3 hN
  have h5 := Int.mul_le_mul_of_nonneg_left hwidth (show 0<=16*Q*Q by
    have h := Int.mul_nonneg hQ hQ
    grind)
  grind

-- Boundary side length gate after selecting a long chain.
theorem width_from_side (A M N k B ell U : Int)
    (hM : 0<=M) (hk : 0<=k) (hB : 0<=B)
    (hell : 0<=ell) (hU : 0<=U)
    (hArea : N*A<=60*k*B*B*ell*ell)
    (hThin : ell*U<=M) :
    U*U*N*A <= 60*k*B*B*M*M := by
  have hU2 := Int.mul_nonneg hU hU
  have hK : 0<=60*k*B*B := Int.mul_nonneg (Int.mul_nonneg (by omega) hB) hB
  have h1 := Int.mul_le_mul_of_nonneg_left hArea hU2
  have hprod := Int.mul_nonneg hell hU
  have h2 := Int.mul_le_mul_of_nonneg_right hThin hprod
  have h3 := Int.mul_le_mul_of_nonneg_left hThin hM
  have h4 : (ell*U)*(ell*U)<=M*M := by grind
  have h5 := Int.mul_le_mul_of_nonneg_left h4 hK
  grind

-- If the population estimate is in cubic form, area closure yields quartic.
theorem quartic_bound (r M n T k c : Int)
    (hr : 0<=r) (hT : 0<=T) (hk : 0<=k) (hc : 0<=c)
    (hCube : r*r*r<=c*T*T*M*k) (hArea : r*M<=12*n*n) :
    r*r*r*r <= 12*c*T*T*k*n*n := by
  have h1 := Int.mul_le_mul_of_nonneg_right hCube hr
  have hCoeff : 0<=c*T*T*k := Int.mul_nonneg (Int.mul_nonneg (Int.mul_nonneg hc hT) hT) hk
  have h2 := Int.mul_le_mul_of_nonneg_left hArea hCoeff
  grind

-- A long chain contributes a distinct leaf per good one-core node.
-- Counting top half of long chains: if small chains total <=N/2, the
-- top-halves of the others total >=N/4 (integer ceiling only helps).
theorem half_chain_count (N small large tops : Nat)
    (hs : N=small+large) (hsmall : 2*small<=N)
    (htop : large<=2*tops) : N<=4*tops := by omega

-- Triangle base and other side product bound is a geometric premise.
-- If two integer lengths have product bounded by area, the shorter
-- upper bound may be used without rounding (the division count uses floor).
theorem positive_width (ell w M : Int) (he : 0<ell) (hw : 0<w)
    (h : ell*w<=M) : ell<=M := by
  have h' := Int.mul_le_mul_of_nonneg_left (show 1<=w by omega) (show 0<=ell by omega)
  rw [Int.mul_one] at h'
  omega

-- An integral normalized parent of area P has at least r/6 leaves.
-- If at most r/12 are outside its dominant child, the child has at
-- least r/12 leaves, paying a constant rather than 1/r energy weight.
theorem dominant_weight (r P m S : Int) (hr : 0<=r) (hP : 1<=P)
    (h : 6*(m+S)=r*P) (hs : 12*S<=r) : r<=12*m := by
  have hRP := Int.mul_le_mul_of_nonneg_left hP hr
  rw [Int.mul_one] at hRP
  omega

-- A proper complement of area strictly between 0 and one normalized
-- triangular unit forces the large child's area to be nonintegral.
theorem nonintegral_child (K other P p j : Int) (hp : 0<p)
    (ho : 0<other) (hsmall : other<p*p) (hparent : K+other=P*p*p)
    (hchild : K=j*p*p) : False := by
  have hid : other=(P-j)*(p*p) := by grind
  have hpp := Int.mul_pos hp hp
  by_cases h : j<P
  · have hh := Int.mul_le_mul_of_nonneg_right (show 1<=P-j by omega) (show 0<=p*p by omega)
    rw [Int.one_mul] at hh
    omega
  · have hh := Int.mul_le_mul_of_nonneg_right (show P-j<=0 by omega) (show 0<=p*p by omega)
    rw [Int.zero_mul] at hh
    omega

#print axioms cube_bound
#print axioms width_from_side
#print axioms quartic_bound
#print axioms half_chain_count
#print axioms positive_width
#print axioms dominant_weight
#print axioms nonintegral_child
end ChainCount4
