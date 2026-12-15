import Std

namespace DensityCut15

def cost (x y t : Int) : Int := y + min (2*x) (3*t-x)
def reserve (b x pC : Int) : Int := if 2*b+2 <= pC then (x+2)/3 else x/3

theorem reserve_bounds (b x pC : Int) (hb : 1 <= b) (hx : 0 <= x) (hpc : 0 <= pC) :
    0 <= reserve b x pC ∧ reserve b x pC <= x ∧
    x-2 <= 3*reserve b x pC ∧ 3*reserve b x pC <= x+pC := by
  unfold reserve
  split <;> omega

theorem large_charge (b x y t pC : Int) (hxb : x <= b)
    (hpC : 2*b+2 <= pC) (ht : x+pC-1 <= 3*t) :
    cost x y t = y+2*x := by
  unfold cost
  omega

theorem small_x_charge (x y p t b l : Int) (hb : b=3*l+1) (_hl : 0 <= l)
    (hx : 1 <= x ∧ x <= 2) (hy : 0 <= y) (hxp : x <= p)
    (ht : p <= 3*t ∨ (3*t=p-1 ∧ x+y=b ∧ (1 <= y ∨ x+3 <= p))) :
    1 <= cost x y t := by
  unfold cost
  omega

theorem cut_charge (g b ci cr m s : Int) (hd : 3 <= g-2*b-ci-cr-3*m)
    (hcr : -2*s <= cr) (hm : s <= m+1) : ci+s <= g-2*b := by omega

theorem upper_reservation_capacity (p q g b a K : Int) (hb : 1 <= b)
    (hcharge : q+2*a <= g-2*b) (ha : 0 <= a) (hp : 0 <= p)
    (hK : K = min p ((p-q+g+4)/3)) (hdiv : (p-q+g+4)%3=0) :
    0 <= K ∧ K <= p ∧ (p+2*a <= 3*K ∨ K=p) := by omega

theorem lower_reservation_capacity (n b g h p q a L : Int)
    (hn : 60*b+240 <= n) (hb : 1 <= b) (hng : n=g+h)
    (hh : h <= 2*g+3) (hp : p <= h) (hq : 0 <= q) (ha : a <= g-2*b)
    (hL : L=max 0 ((p-q-2*g+4)/3)) :
    L <= 2 ∧ (0 < L → 5*L <= p-a) := by omega

theorem floor_third_rate (x : Int) (hx : 3 <= x) : x <= 5*(x/3) := by omega

theorem large_up_bound (b x pC y qC r u : Int) (hb : 1 <= b) (hx : 0 <= x)
    (hpC : 2*b+2 <= pC) (hxy : x+y <= b) (hr : 3*r <= x+2)
    (hu : 3*u=3*r-(x+pC)+y+qC-4) : 3*u <= qC := by omega

theorem universal_up_bound (b x pC y qC r u : Int) (hb : 1 <= b)
    (hx : 0 <= x) (hpC : 0 <= pC) (hxy : x+y <= b)
    (hr : r=reserve b x pC) (hu : 3*u=3*r-(x+pC)+y+qC-4) :
    3*u <= qC+b-4 := by
  unfold reserve at hr
  split at hr <;> omega

theorem short_up_no_large (b x pC y qC r u v : Int) (hb : 1 <= b) (hx : 0 <= x)
    (hpC : 2*b+2 <= pC) (hxy : x+y <= b) (hr : 3*r <= x+2)
    (hu : 3*u=3*r-(x+pC)+y+qC-4) (hv : v=u-qC/3) : v <= 0 := by omega

theorem sparse_down_zero_slack (n b pC q zC z x r d L e : Int)
    (hn : 60*b+240 <= n) (hb : 1 <= b) (hpC : pC <= 2*b+1)
    (hqc : zC >= n-b-pC-q) (hz : zC <= z) (hq : 0 <= q)
    (hr : r=x/3) (hd : 3*d=x+pC-q+4-3*r) (_hdpos : 1 <= d)
    (hL : 3*L=q+2*z-2) (he : e=min zC L) :
    3*d+4 <= e := by omega

theorem density_bound (n b g h p M : Int) (hb : 1 <= b)
    (hn : 60*b+240 <= n) (hng : n=g+h) (hp : p <= h ∧ p <= g-6*b-8)
    (hm : M=max 100 p) : 2*M+2*b+10 <= n := by omega

theorem large_down_count (n b pC p q z M : Int) (hn : 2*M+2*b+10 <= n)
    (hline : p+q+z=n) (hpc : p-b <= pC) (hqz : q+z <= b+10) :
    2*M <= pC := by omega

theorem dense_bounds (k b x p q z r d : Int) (hb : 1 <= b)
    (hxb : x <= b) (hr : 0 <= r ∧ 3*r <= x+2)
    (hline : p+q+z=3*k) (hq : 0 <= q) (hz : 0 <= z)
    (hd : 3*d=p-q+4-3*r) (hdense : q+z <= b+4) :
    k-(2*b+4) <= d ∧ d <= k+1 ∧ b+q+z <= 2*b+4 := by omega

theorem zero_avail_density (n b g h pC qC zC : Int) (hb : 1 <= b)
    (hn : 60*b+240 <= n) (hng : n=g+h) (hh : h <= 2*g+3)
    (hp : pC <= b-5) (hq : 4*qC < n) (hline : pC+qC+zC=n-b) :
    h < zC-6 := by omega

theorem negative_column_density (g b p q c : Int) (_hb : 1 <= b)
    (hp : p <= g-6*b-8) (hc : 3*c=g-4-p+q) : q+3*b <= 3*(c-b) := by omega

theorem residual_height_ratio (n g h : Int) (hn : 12 <= n) (hng : n=g+h)
    (hh : h <= 2*g+3) : 4*h <= 3*n := by omega

theorem column_completion_bounds (n b g h P N R : Int) (_hb : 1 <= b)
    (_hn : 60*b+240 <= n) (_hng : n=g+h) (hh : h <= 2*g+3)
    (hP : 0 <= P) (hPN : P+2*N <= 2*h+2) (hR : R=P-N) :
    -2*g-4 <= R := by omega

#print axioms reserve_bounds
#print axioms large_charge
#print axioms small_x_charge
#print axioms cut_charge
#print axioms upper_reservation_capacity
#print axioms lower_reservation_capacity
#print axioms floor_third_rate
#print axioms large_up_bound
#print axioms universal_up_bound
#print axioms short_up_no_large
#print axioms sparse_down_zero_slack
#print axioms density_bound
#print axioms large_down_count
#print axioms dense_bounds
#print axioms zero_avail_density
#print axioms negative_column_density
#print axioms residual_height_ratio
#print axioms column_completion_bounds

end DensityCut15
