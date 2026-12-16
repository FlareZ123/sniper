import Std

namespace SameSupportMarked6

-- At a late no-pure-descent rectangle, the total remainder deficit is small.
theorem deficit_budget (k R S T m Q penalty de df : Int)
    (hk : R < k) (hm : 2 <= m) (hs : k <= S+T+1-m)
    (hR : S+T-R=Q-penalty-de-df) (hp : 0<=penalty) :
    de+df <= Q-2 := by omega

-- A positive zero-sum subpair in the first interior block is the whole block.
theorem first_interior_pair (a b i j : Nat)
    (hi : a<i) (hj : b<j) (hI : i<=a+1) (hJ : j<=b+1) :
    i=a+1 /\ j=b+1 := by omega

-- Numerator of the distance from the meet to its first new block boundary.
theorem ratio_numerator (P de delta C x : Int)
    (hde : 0<=de) (hdeP : de<=P-1) (hd : 1<=delta)
    (hx : x=de+1-delta) (hC : P-delta<=C) :
    x*(P-1)<=de*C := by
  have h := Int.mul_nonneg (show 0<=delta-1 by omega) (show 0<=P-1-de by omega)
  have he : de*(P-delta)-(de+1-delta)*(P-1)=(delta-1)*(P-1-de) := by
    simp only [Int.mul_sub,Int.sub_mul,Int.add_mul,Int.mul_one,Int.one_mul]
    rw [Int.mul_comm delta de]
    omega
  have hc := Int.mul_le_mul_of_nonneg_left hC hde
  rw [hx]
  omega

theorem ratio_uniform (P Q de C x : Int)
    (hPQ : Q<=P) (hx : 0<=x) (h : x*(P-1)<=de*C) :
    x*(Q-1)<=de*C := by
  have h1 := Int.mul_le_mul_of_nonneg_left (show Q-1<=P-1 by omega) hx
  omega

-- Strict interior of the triangle in every positive row, without division.
theorem strict_row_envelope (q de df C D x y u v M : Int)
    (hq : 0<q) (hd : de+df<q) (he : 0<=de) (hf : 0<=df)
    (hu : 0<=u) (hv : 0<=v) (hM : 0<M)
    (hx : x*q<=de*C) (hy : y*q<=df*D)
    (hc : C*u<=M) (hD : D*v<=M) : x*u+y*v<M := by
  have hx1 := Int.mul_le_mul_of_nonneg_right hx hu
  have hy1 := Int.mul_le_mul_of_nonneg_right hy hv
  have hc1 := Int.mul_le_mul_of_nonneg_left hc he
  have hD1 := Int.mul_le_mul_of_nonneg_left hD hf
  have e1 : q*(x*u)=(x*q)*u := by simp only [Int.mul_assoc,Int.mul_left_comm,Int.mul_comm]
  have e2 : q*(y*v)=(y*q)*v := by simp only [Int.mul_assoc,Int.mul_left_comm,Int.mul_comm]
  have e3 : de*(C*u)=(de*C)*u := by rw [Int.mul_assoc]
  have e4 : df*(D*v)=(df*D)*v := by rw [Int.mul_assoc]
  rw [e3] at hc1
  rw [e4] at hD1
  have hmul := Int.mul_lt_mul_of_pos_right hd hM
  rw [Int.add_mul,Int.mul_comm q M] at hmul
  have hsum : q*(x*u+y*v)<M*q := by
    rw [Int.mul_add,e1,e2]
    omega
  by_cases hn : x*u+y*v<M
  · exact hn
  · have hm := Int.mul_le_mul_of_nonneg_left (show M<=x*u+y*v by omega) (show 0<=q by omega)
    rw [Int.mul_comm q M] at hm
    omega

-- Strict integral decrease from a hit makes the ordinary cap fit.
theorem hit_drop (z z' r d c : Int)
    (hh : z-r=d*(c-1)+1) (hz : z'<z) : z'-r<=d*(c-1) := by omega

-- A zero-residue mixed count has zero gain by homogeneity.
theorem zero_gain (d s t c : Int)
    (hd : 0<d) (h : d*(s+t)=d*c) : s+t-c=0 := by
  by_cases hn : s+t=c
  · omega
  · by_cases hh : s+t<c
    · have hh1 := Int.mul_lt_mul_of_pos_left hh hd
      omega
    · have hh1 := Int.mul_lt_mul_of_pos_left (show c<s+t by omega) hd
      omega

-- The one remaining augmentation can share a mixed mark with both endpoints.
theorem three_label_mark (s t sL tL sW tW : Nat)
    (hL : 0<sL /\ 0<tL) (hW : 0<sW /\ 0<tW)
    (h : 0<s \/ 0<t) :
    (0<sL /\ 0<sW /\ 0<s) \/ (0<tL /\ 0<tW /\ 0<t) := by
  rcases h with hs | ht
  · exact Or.inl ⟨hL.1,hW.1,hs⟩
  · exact Or.inr ⟨hL.2,hW.2,ht⟩

-- Distinct blocker labels incur an additional directed cap increment.
theorem blocker_gap (s s' t gamma capMeet capNext inc : Int)
    (hm : s+t-gamma<=capMeet) (hn : capNext<=s'+t-gamma-1)
    (hi : inc<=capNext-capMeet) (hpos : 1<=inc) : 2<=s'-s := by omega

theorem spaced_strip_surplus (Q penalty de df de0 df0 n surplus : Int)
    (hp : 0<=penalty) (he : de0<=de) (hf : df0<=df)
    (hstrip : 2*(n-2)<=de0+df0)
    (h : surplus=Q-penalty-de-df) : surplus<=Q-2*n+4 := by omega

theorem improved_lift (k R S T Q n : Int)
    (h : k+2*n<=S+T+1) (hs : S+T<=R+max 0 (Q-2*n+4)) :
    k<R+max 0 (Q-2*n+4)+2-2*n := by omega

theorem ternary_threshold (Q : Int) : max 0 (Q-2)-4<=max 0 (Q-6) := by omega

theorem double_overrun_budget (Q n de df delta eps penalty : Int)
    (hs : 2*(n-2)<=de+df-delta-eps) (hd : 1<=delta) (he : 1<=eps)
    (hp : 0<=penalty) (h : 2*n-1<=Q-penalty-de-df) : 4*n-3<=Q := by omega

#print axioms deficit_budget
#print axioms first_interior_pair
#print axioms ratio_numerator
#print axioms ratio_uniform
#print axioms strict_row_envelope
#print axioms hit_drop
#print axioms zero_gain
#print axioms three_label_mark
#print axioms blocker_gap
#print axioms spaced_strip_surplus
#print axioms improved_lift
#print axioms ternary_threshold
#print axioms double_overrun_budget

end SameSupportMarked6
