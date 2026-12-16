import Std

namespace ClippedBlocker6

-- Weighted maximization on a clipped triangular block box.
theorem weighted_cutoff (P Q a b aStar bStar : Int)
    (hPQ : Q<=P) (hQ : 0<=Q) (ha : a<=aStar)
    (hs : a+b<=aStar+bStar) :
    P*a+Q*b<=P*aStar+Q*bStar := by
  have h1 := Int.mul_nonneg (show 0<=P-Q by omega) (show 0<=aStar-a by omega)
  have h2 := Int.mul_le_mul_of_nonneg_left hs hQ
  simp only [Int.mul_add,Int.mul_sub,Int.sub_mul] at h1 h2
  omega

theorem clipped_surplus (P Q a b aStar bStar e f R S T : Int)
    (hs : S=P*a+e) (ht : T=Q*b+f)
    (hcut : R=P*aStar+Q*bStar+P+Q-2)
    (hg : a+b=aStar+bStar+1) :
    S+T-R=Q-(P-Q)*(aStar-a)-(P-1-e)-(Q-1-f) := by
  have hh : Q*(a+b)=Q*(aStar+bStar+1) := congrArg (fun z : Int => Q*z) hg
  simp only [Int.mul_add,Int.mul_sub,Int.sub_mul,Int.mul_one] at hh ⊢
  omega

theorem tight_budget (n k R Q de df delta eps h pen : Int)
    (hk : k=R+Q-4*n+5) (hh : h+de+df+pen=Q-2*n+1-(k-R))
    (hs : 2*(n-2)<=de+df-delta-eps)
    (hd : 0<=delta) (he : 0<=eps) (h0 : 0<=h) (hp : 0<=pen) :
    h=0 /\ pen=0 /\ delta=0 /\ eps=0 /\ de+df=2*(n-2) := by omega

-- A blocker cannot lie in the convex envelope of the two others; at
-- the first exactly spaced strip point its slope must point outwards.
theorem left_strip_slope (C D gap : Int)
    (hC : 0<C) (hgap : 2<=gap) (hout : gap*C<2*D) : C<D := by
  have h := Int.mul_le_mul_of_nonneg_right hgap (show 0<=C by omega)
  omega

theorem right_strip_slope (C D gap : Int)
    (hD : 0<D) (hgap : 2<=gap) (hout : gap*D<2*C) : D<C := by
  have h := Int.mul_le_mul_of_nonneg_right hgap (show 0<=D by omega)
  omega

theorem both_strips_impossible (C D gl gr : Int)
    (hC : 0<C) (hD : 0<D) (hl : 2<=gl) (hr : 2<=gr)
    (hlout : gl*C<2*D) (hrout : gr*D<2*C) : False := by
  have h1 := left_strip_slope C D gl hC hl hlout
  have h2 := right_strip_slope C D gr hD hr hrout
  omega

-- In the single-strip case a two-count meet has no remaining cap
-- budget away from the adjacent exceptional row.
theorem zero_other_increment (incOther incOwn : Int)
    (h0 : 0<=incOther) (h1 : 1<=incOwn) (h : incOther+incOwn<=1) :
    incOther=0 := by omega

theorem one_strip_mass (d D n A v : Int)
    (hd : 0<d) (hD : 0<D) (hA : A=D-2*n+3)
    (hcap : d*A<=D*v) (hsmall : 2*v<d) : D<4*n-6 := by
  have h1 := Int.mul_lt_mul_of_pos_left hsmall hD
  have h2 := Int.mul_le_mul_of_nonneg_left hcap (show 0<= (2:Int) by omega)
  have h3 : D*(2*v)=2*(D*v) := by rw [Int.mul_left_comm]
  have h4 : 2*(d*A)=d*(2*A) := by rw [Int.mul_left_comm]
  rw [h3] at h1
  rw [h4] at h2
  have h5 : d*(2*A)<d*D := by rw [Int.mul_comm D d] at h1; omega
  by_cases hh : D<4*n-6
  · exact hh
  · have h6 := Int.mul_le_mul_of_nonneg_left (show D<=2*A by omega) (show 0<=d by omega)
    omega

theorem top_blocker_threshold (Q n k R D : Int)
    (hk : R<=k) (htop : k=R+Q-4*n+5)
    (hD : Q<=D) (hm : D<4*n-6) : False := by omega

#print axioms weighted_cutoff
#print axioms clipped_surplus
#print axioms tight_budget
#print axioms left_strip_slope
#print axioms right_strip_slope
#print axioms both_strips_impossible
#print axioms zero_other_increment
#print axioms one_strip_mass
#print axioms top_blocker_threshold

end ClippedBlocker6
