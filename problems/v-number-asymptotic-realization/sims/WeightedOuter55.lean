import Std

namespace WeightedOuter55

-- All budgets and weights below are integers.  The simplicial and
-- monomial-ideal identities that supply the premises are proved in prose.

theorem one_high (t dh : Int)
    (h : dh = t) (hcap : dh < t) : False := by omega

theorem two_high (t ell t0 t1 t2 : Int)
    (hpos : ell < t) (hn : 0 <= t0) (hcap : t2 <= ell)
    (hcount : t = t0+t1+t2) (hmass : t1+2*t2=t+ell)
    (hstar : t2=ell -> t1=0) : False := by
  have he : t2=ell := by omega
  have hz := hstar he
  omega

theorem three_high_c3 (m t0 t2 t3 : Int)
    (hm : 0 < m) (h0 : 0 <= t0) (h3 : 0 <= t3) (h31 : t3 <= 1)
    (hcap : t2+m*t3 <= 2*m) (hmass : t2+2*t3=2*(m+1)+t0) : False := by
  have hh : t3=0 \/ t3=1 := by omega
  rcases hh with hh | hh <;> subst t3 <;> simp at hcap <;> omega

theorem general_gap_bound (x u v d c : Int)
    (h1 : v <= x+u+3) (h2 : v <= 2*x-2*u-6*c+14)
    (hd : x-c+3 <= d) : 3*v <= 4*d-2*c+8 := by omega

theorem fourth_codim (x u v d c : Int)
    (hc : 4 <= c) (h1 : v <= x+u+3) (h2 : v <= 2*x-2*u-6*c+14)
    (hd : x-c+3 <= d) : 3*v <= 4*d := by omega

theorem fifth_codim_strict (x u v d c : Int)
    (hc : 5 <= c) (h1 : v <= x+u+3) (h2 : v <= 2*x-2*u-6*c+14)
    (hd : x-c+3 <= d) : 3*v < 4*d := by omega

theorem third_codim (n x u v d : Int)
    (hn : 7<=n) (hX : 3*u+3*(n-4)<=x)
    (h1 : v<=x+u+3) (hd : x<=d) : 3*v<=4*d := by omega

theorem third_codim_strict (n x u v d : Int)
    (hn : 8<=n) (hX : 3*u+3*(n-4)<=x)
    (h1 : v<=x+u+3) (hd : x<=d) : 3*v<4*d := by omega

-- This factorization establishes the monotonicity of the weighted
-- bound without any division or floating point.
theorem balanced_factor (N q s x : Int) :
  (6*s+2)*N*(x-q) - (3*N-q)*(2*s*x+2*N) =
  (2*N+2*s*q)*(x-3*N) := by
  simp only [Int.add_mul, Int.mul_add, Int.sub_mul, Int.mul_sub,
    Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
  simp
  omega

theorem balanced_bound (N q s x v d : Int)
    (hN : 0<N) (hs : 0<=s) (hq : 0<=q) (hx : 3*N<=x)
    (hd : x-q<=d) (ht : 0<=3*N-q)
    (hv : N*v<=2*s*x+2*N) : (3*N-q)*v <= (6*s+2)*d := by
  have hh := Int.mul_nonneg (show 0<=2*N+2*s*q by
    have hsq := Int.mul_nonneg (Int.mul_nonneg (show (0:Int)<=2 by decide) hs) hq
    omega) (show 0<=x-3*N by omega)
  rw [<- balanced_factor N q s x] at hh
  have hL := Int.mul_le_mul_of_nonneg_left hv ht
  have hR := Int.mul_le_mul_of_nonneg_left hd (show 0<=(6*s+2)*N by
    apply Int.mul_nonneg <;> omega)
  have hmain : N*((3*N-q)*v) <= N*((6*s+2)*d) := by
    simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm] at *
    simp at *
    omega
  exact Int.le_of_mul_le_mul_left hmain hN

theorem plane_bound (v d : Int) (h : 15*v<=20*d) : 3*v<=4*d := by omega

theorem balanced_13_10 (n s v d : Int) (hs : 4<=s) (hn : 2*s<=n)
    (hv : 0<=v) (hd : 0<=d) (hb : (2*n+s)*v <= (6*s+2)*d) : 10*v<=13*d := by
  have hl := Int.mul_le_mul_of_nonneg_right (show 5*s<=2*n+s by omega) hv
  have hr := Int.mul_le_mul_of_nonneg_right (show 10*(6*s+2)<=65*s by omega) hd
  have hm := Int.mul_le_mul_of_nonneg_left (Int.le_trans hl hb) (show (0:Int)<=10 by decide)
  have hh : s*(50*v)<=s*(65*d) := by
    simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm] at *
    simp at *
    omega
  have := Int.le_of_mul_le_mul_left hh (show 0<s by omega)
  omega

#print axioms two_high
#print axioms three_high_c3
#print axioms general_gap_bound
#print axioms fourth_codim
#print axioms fifth_codim_strict
#print axioms third_codim
#print axioms third_codim_strict
#print axioms balanced_factor
#print axioms balanced_bound
#print axioms plane_bound
#print axioms balanced_13_10
end WeightedOuter55
