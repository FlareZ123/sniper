import Std

namespace TrackRun115

-- The combinatorial inputs are the cyclic run-interval coverage identities.
theorem coverage_sum (r L z u wsum : Int)
    (hL : L=2*r+3) (hz : L=2*z+u)
    (hw : wsum=z+(r-2)*u) :
    2*(wsum+4*u)=L*(u+1) := by
  rw [hw, hL]
  simp only [Int.mul_add, Int.add_mul, Int.sub_mul, Int.mul_one, Int.mul_assoc]
  omega

theorem coverage_max (w K u : Nat)
    (hw : 2*w=u+1) (hk : w<=K) : u+1<=2*K := by omega

theorem run_degree_bound (L U Q1 Q2 K : Nat)
    (hu : 0<U) (hQ : L*(Q2+2*Q1)=7*U)
    (hmax : U+Q2<=2*K*Q2) : L+7<=14*K := by
  have h1 : L*(U+Q2)<=L*(2*K*Q2) := Nat.mul_le_mul_left L hmax
  have h2 : L*Q2<=7*U := by
    rw [← hQ, Nat.mul_add]
    omega
  have h3 : 1<=K := by
    by_cases hk : K=0
    · simp [hk] at hmax
      omega
    · omega
  have h4 : L*U<= (2*K-1)*(L*Q2) := by
    rw [Nat.mul_add, ← Nat.mul_assoc, Nat.mul_comm L (2*K), Nat.mul_assoc] at h1
    have hh : 2*K=(2*K-1)+1 := by omega
    rw [hh,Nat.add_mul,Nat.one_mul] at h1
    omega
  have h5 : L*U<= (2*K-1)*(7*U) := Nat.le_trans h4 (Nat.mul_le_mul_left _ h2)
  rw [← Nat.mul_assoc] at h5
  have h6 : L<= (2*K-1)*7 := Nat.le_of_mul_le_mul_right h5 hu
  have h7 : (2*K-1)*7+7=14*K := by omega
  omega

theorem k_at_least_two (r k : Nat) (hr : 5<=r) (hk : 2*r+3+7<=14*k) : 2<=k := by omega

theorem r7_residual_impossible (k d : Nat) (hpair : (k,d)=(1,76))
    (hbound : 2*7+3+7<=14*k) : False := by
  have hk : k=1 := congrArg Prod.fst hpair
  omega

-- Unused side-cycle occurrences pair within the same root angle.
theorem even_track_edge (q qi h f fi unused : Int)
    (hr : unused=2*h-q+3*qi+f-fi)
    (he : unused%2=0) (hf : f%2=0) (hfi : fi%2=0) :
    (q-qi)%2=0 := by omega

theorem k2_r8_contradiction (n n0 n2 nh N1 : Nat)
    (hn : 0<n) (hparts : n=n0+n2+nh)
    (hhigh : nh<=2*n0) (hpaths : n2<=2*n0)
    (hzero : n0<=N1) (hruns : 19*N1<=2*n) : False := by omega

theorem k2_r9_zero_free (n0 N1 Q1 : Nat)
    (hzero : n0<=N1) (hruns : N1+3*Q1=0) : n0=0 := by omega

#print axioms coverage_sum
#print axioms coverage_max
#print axioms run_degree_bound
#print axioms k_at_least_two
#print axioms r7_residual_impossible
#print axioms even_track_edge
#print axioms k2_r8_contradiction
#print axioms k2_r9_zero_free
end TrackRun115
