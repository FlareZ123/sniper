import Lean

/- Scalar checks for the exact even transition-band theorem. The graph
   incidence and small-tree classification are proved in prose. -/
namespace RankTwoEvenTransition80
private theorem sq_nonneg (z : Int) : 0<=z*z := by
  by_cases h : 0<=z
  · exact Int.mul_nonneg h h
  · have hn : 0<= -z := by omega
    have := Int.mul_nonneg hn hn
    grind

theorem earlier_triangle_identity (k M j m x t a : Int)
    (hx : x=m+j*j-1) (ht : t=k+x) (ha : a=M-j) :
    M*(k-1)-(a-m)*t=k-M-x*(M-k-x-1)-j*(j-1)*t := by grind

theorem earlier_large_x (k M x : Int) (_hk : k<M) (hx : 0<=x)
    (h : x*(M-k-x-1)<=k-M) : M-k<=x := by
  by_cases hgood : M-k<=x
  · exact hgood
  · have h1 : 0<=M-k-x-1 := by omega
    have h2 := Int.mul_nonneg hx h1
    omega

theorem j_eight_bound (k j : Int) (hk : 64<=k) (hj : 0<=j)
    (hs : j*j<=k-2) : 8*j<=k := by
  by_cases h : 8*j<=k
  · exact h
  · have hj8 : 8<=j := by omega
    have h1 := Int.mul_le_mul_of_nonneg_right hj8 hj
    omega

theorem earlier_m_lower (k m j : Int) (hj : 8*j<=k)
    (hmj : k<=3*(m+j)) : 5*k<=24*m := by omega

theorem early_incidence_square (k C y : Int) (hC : 3*C<=k) (hy : 0<=y) :
    72*(C*y-2*y*y)<=k*k := by
  have h := Int.mul_le_mul_of_nonneg_right hC hy
  have hs := sq_nonneg (k-12*y)
  have he1 : (3*C)*y=3*(C*y) := by grind
  have he2 : (k-12*y)*(k-12*y)=k*k-24*(k*y)+144*(y*y) := by grind
  have he3 : 72*(C*y-2*y*y)=72*(C*y)-144*(y*y) := by grind
  omega

theorem integer_j_quadratic (j : Int) (hj : 0<=j) : -2<=j*(j-3) := by
  by_cases h : 3<=j
  · have h1 := Int.mul_nonneg hj (show 0<=j-3 by omega)
    omega
  · have hd : j=0 ∨ j=1 ∨ j=2 := by omega
    rcases hd with h0 | h1 | h2
    · simp [h0]
    · simp [h1]
    · simp [h2]

theorem early_margin (k M m J : Int) (hk : 64<=k)
    (hM : k<=3*(M-k)) (hm : 5*k<=24*m) (hJ : -10*k<=3*J) :
    k*k<72*(m*(M-k)+J) := by
  have hm0 : 0<=m := by omega
  have hk0 : 0<=k := by omega
  have h1 := Int.mul_le_mul_of_nonneg_right hM hm0
  have h2 := Int.mul_le_mul_of_nonneg_left hm hk0
  have h3 := Int.mul_le_mul_of_nonneg_right hk hk0
  have he1 : (3*(M-k))*m=3*(m*(M-k)) := by grind
  have he2 : k*(5*k)=5*(k*k) := by grind
  have he3 : k*(24*m)=24*(k*m) := by grind
  have he4 : 72*(m*(M-k)+J)=72*(m*(M-k))+72*J := by grind
  omega

theorem preceding_triangle_identity (k M j m x t a : Int)
    (hx : x=m+j*j-1) (ht : t=k+x) (ha : a=M-j) :
    M*k-(a-m)*t=k-x*(M-k-x-1)-j*(j-1)*t := by grind

theorem preceding_large_x (k M x : Int) (hk : 64<=k)
    (hM : 3*k-2<=2*M) (hx : 3<=x)
    (h : x*(M-k-x-1)<=k) : M-k-3<=x := by
  by_cases hgood : M-k-3<=x
  · exact hgood
  · have h1 : 0<=M-k-x-4 := by omega
    have h2 := Int.mul_nonneg (show 0<=x-3 by omega) h1
    have he : x*(M-k-x-1)=3*(M-k-4)+(x-3)*(M-k-x-4) := by grind
    omega

theorem preceding_m_lower (k m j : Int) (hk : 8<=k)
    (hj : 7*j<=k) (hmj : 3*k-2<=7*(m+j)) : k<=4*m := by omega

theorem preceding_incidence_square (C y : Int) (hC : C<=7) (hy : 0<=y) :
    C*y-2*y*y<=6 := by
  have h := Int.mul_le_mul_of_nonneg_right hC hy
  have hs := sq_nonneg (4*y-7)
  have he : (4*y-7)*(4*y-7)=16*(y*y)-56*y+49 := by grind
  have he2 : 2*y*y=2*(y*y) := by grind
  omega

theorem preceding_margin_j_ge3 (k M m J : Int) (hk : 64<=k)
    (hM1 : 3*k-2<=2*M) (hM2 : 2*M<=3*k)
    (hm : k<=4*m) (hJ : 0<=J) : 2*M+6<m*(M-k)+J := by
  have hm0 : 0<=m := by omega
  have hk0 : 0<=k := by omega
  have h1 := Int.mul_le_mul_of_nonneg_right (show k-2<=2*(M-k) by omega) hm0
  have h2 := Int.mul_le_mul_of_nonneg_right hm (show 0<=k-2 by omega)
  have h3 := Int.mul_le_mul_of_nonneg_right hk hk0
  have he1 : (k-2)*m=k*m-2*m := by grind
  have he2 : (2*(M-k))*m=2*(m*(M-k)) := by grind
  have he3 : k*(k-2)=k*k-2*k := by grind
  have he4 : (4*m)*(k-2)=4*(k*m)-8*m := by grind
  omega

theorem preceding_margin_j_le2 (k M m J : Int) (hk : 64<=k)
    (hM1 : 3*k-2<=2*M) (hM2 : 2*M<=3*k)
    (hm : k-14<=2*m) (hJ : -3*k-4<=J) : 2*M+6<m*(M-k)+J := by
  have hm0 : 0<=m := by omega
  have hk0 : 0<=k := by omega
  have h1 := Int.mul_le_mul_of_nonneg_right (show k-2<=2*(M-k) by omega) hm0
  have h2 := Int.mul_le_mul_of_nonneg_right hm (show 0<=k-2 by omega)
  have h3 := Int.mul_le_mul_of_nonneg_right hk hk0
  have he1 : (k-2)*m=k*m-2*m := by grind
  have he2 : (2*(M-k))*m=2*(m*(M-k)) := by grind
  have he3 : (k-14)*(k-2)=k*k-16*k+28 := by grind
  have he4 : (2*m)*(k-2)=2*(k*m)-4*m := by grind
  omega

theorem canonical_small_loss (k M m : Int) (hk : 64<=k)
    (hM : 3*k-2<=2*M) (hm : m=1 ∨ m=2) :
    M*k<(M-1)*(k+m)-m*(8*m+10) := by
  rcases hm with h1 | h2
  · rw [h1]
    have he : (M-1)*(k+1)-1*(8*1+10)=M*k+M-k-19 := by grind
    omega
  · rw [h2]
    have he : (M-1)*(k+2)-2*(8*2+10)=M*k+2*M-k-54 := by grind
    omega

theorem balanced_small_loss (k M m : Int) (hk : 64<=k)
    (hM : 3*k-2<=2*M) (hm : m=2 ∨ m=3) :
    M*k<M*(k+m-1)-8*m*m := by
  rcases hm with h2 | h3
  · rw [h2]
    have he : M*(k+2-1)-8*2*2=M*k+M-32 := by grind
    omega
  · rw [h3]
    have he : M*(k+3-1)-8*3*3=M*k+2*M-72 := by grind
    omega

theorem canonical_sparse_budget (k M m ti to s h D : Int)
    (hM : 3*k-2<=2*M) (ht : ti+to=k+m) (hto : 0<=to)
    (hs : M-m-2<=s) (hh : h<=m) (hc : 2*s<=3*ti+h)
    (hD : D=3*ti-2*s+h) : k-m-2<=ti ∧ to<=2*m+2 ∧ D<=6*m+6 := by omega

theorem balanced_sparse_budget (k M m ti to s h D : Int)
    (hM : 3*k-2<=2*M) (ht : ti+to=k+m-1) (hto : 0<=to)
    (hs : M-m<=s) (hh : h<=m) (hc : 2*s<=3*ti+h)
    (hD : D=3*ti-2*s+h) : k-m<=ti ∧ to<=2*m-1 ∧ D<=6*m-1 := by omega

theorem preceding_deficit (k M : Int) (hM : M=(3*k+1)/2-1) :
    (k%2=0 -> 3*k-2*M=2) ∧ (k%2=1 -> 3*k-2*M=1) := by omega

theorem early_forest_parameters (k M : Int) (_hk : 64<=k)
    (hM1 : 4*k<=3*M) (hM2 : M<=(3*k+1)/2-2) :
    let t := k-1
    let c := M-t
    let r := t-2*(c-1)
    1<=c ∧ 2<=r ∧ r+2*(c-1)=t ∧ t+c=M := by dsimp; omega

theorem previous_odd_no_spanning (k M : Int) (hM : M=(3*k+1)/2-1)
    (hk : k%2=1) : 3*(k-1)+1<2*M := by omega

#print axioms earlier_triangle_identity
#print axioms earlier_large_x
#print axioms j_eight_bound
#print axioms earlier_m_lower
#print axioms early_incidence_square
#print axioms integer_j_quadratic
#print axioms early_margin
#print axioms preceding_triangle_identity
#print axioms preceding_large_x
#print axioms preceding_m_lower
#print axioms preceding_incidence_square
#print axioms preceding_margin_j_ge3
#print axioms preceding_margin_j_le2
#print axioms canonical_small_loss
#print axioms balanced_small_loss
#print axioms canonical_sparse_budget
#print axioms balanced_sparse_budget
#print axioms preceding_deficit
#print axioms early_forest_parameters
#print axioms previous_odd_no_spanning
end RankTwoEvenTransition80
