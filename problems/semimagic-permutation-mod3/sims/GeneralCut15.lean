import Std

namespace GeneralCut15

def cost (x y t : Int) : Int := y + min (2*x) (3*t-x)
def reserveInside (x y t : Int) : Int := max 0 (x-y-2*t)
def reserveOutside (x y w : Int) : Int := max 0 ((x-y-2*w-2)/3)
def reserve (x y t w : Int) : Int := max (reserveInside x y t) (reserveOutside x y w)

theorem reserve_inside (x y t w : Int) (hx : 0 <= x) (hy : 0 <= y) :
    x-y-3*reserve x y t w <= 2*cost x y t := by
  unfold reserve reserveInside reserveOutside cost
  omega

theorem reserve_outside (x y t w : Int) (hc : (x-y+w-2)%3 = 0) :
    x-y-3*reserve x y t w <= 2*(w-2)+6 := by
  unfold reserve reserveInside reserveOutside
  omega

theorem reserve_bound_nonfull (x y t w p : Int) (hx : 0 <= x) (hy : 0 <= y)
    (hw : 0 <= w) (hxp : x <= p) (ht : p <= 3*t) :
    0 <= reserve x y t w ∧ 3*reserve x y t w <= x := by
  unfold reserve reserveInside reserveOutside
  omega

theorem reserve_bound_full (x y t w p : Int) (hx : 0 <= x) (hy : 0 <= y)
    (hw : 0 <= w) (hxp : x <= p) (ht : 3*t = p-1)
    (hn : 1 <= y ∨ x+3 <= p) :
    0 <= reserve x y t w ∧ 3*reserve x y t w <= x := by
  unfold reserve reserveInside reserveOutside
  omega

theorem residual_cost_nonnegative (x y t p : Int) (hx : 0 <= x) (hy : 0 <= y)
    (hxp : x <= p) (ht : p <= 3*t ∨ (3*t=p-1 ∧ (1 <= y ∨ x+3 <= p))) :
    0 <= cost x y t := by
  unfold cost
  omega

theorem outside_weight_bound (b x y t w : Int) (_hx : 0 <= x) (hy : 0 <= y)
    (hxy : x+y <= b) (hc : (x-y+w-2)%3=0) (ho : w-2 < cost x y t) :
    w <= 2*b-1 := by
  unfold cost at ho
  omega

theorem matching_cut_total (g b ci cr m s mass : Int)
    (hd : 3 <= g-2*b-ci-cr-3*m)
    (hmass : mass <= 2*ci+2*cr+6*s)
    (hm : s <= m+1) : mass <= 2*g-4*b := by
  omega

theorem reservation_marginal (p K a : Int) (_hp : 0 <= p) (_ha : 0 <= a)
    (hK : 2*p <= 3*K) (hr : a <= (p+2)/3) :
    p-a <= 2*(K-a) := by omega

theorem quota_capacity (p q g K : Int) (hp : 0 <= p)
    (hnz : p+q <= g+4) (hd : (p-q+g+4)%3=0)
    (hK : K = min p ((p-q+g+4)/3)) :
    2*p <= 3*K ∧ 0 <= K ∧ K <= p := by omega

theorem ordinary_eligibility (b q z zC L e : Int) (hb : 1 <= b) (hq : 0 <= q)
    (hz : 0 <= z) (_hzC : 0 <= zC) (hbound : z-b <= zC)
    (hL : 3*L=q+2*z-2) (he : e=min zC L) :
    (b+4 < q+z → 4 <= q+e) ∧ (q+e <= 7 → q+z <= b+10) := by
  omega

theorem ordinary_positive_count (n b q z p M : Int) (hn : 2*M+b+10 <= n)
    (hline : p+q+z=n) (hd : q+z <= b+10) : 2*M <= p := by omega

theorem dense_demand_bounds (k b p q z r d : Int) (_hp : 0 <= p) (hq : 0 <= q)
    (hz : 0 <= z) (hb : 1 <= b) (hr : 0 <= r) (hrb : 3*r <= b)
    (hline : p+q+z=3*k) (hres : (q+2*z-2)%3=0) (hD : 3*d=p-q+4)
    (hdense : q+z <= b+4) :
    k-(2*b+4) <= d-r ∧ d-r <= k+1 ∧ q+z+r <= 2*b+4 := by omega

theorem long_negative_feasible (n b qC u : Int) (hn : 4*b <= n)
    (hq : n <= 4*qC) (hu : 0 <= u) (hupper : 3*u <= qC+b-4) :
    u <= qC := by omega

theorem short_negative_deficit (b l p x y qC r u v : Int)
    (hb : b=3*l+1) (hx : 0 <= x) (_hy : 0 <= y) (hxy : x+y <= b)
    (hxp : x <= p) (hr : 3*r <= x) (_hq : 0 <= qC)
    (hu : 3*u=3*r-p+y+qC-4) (hv : v=u-qC/3) (hvpos : 0 < v) :
    p <= b-5 ∧ 3*v <= b-4 := by omega

theorem short_zero_availability (n b pC qC zC : Int) (hb : 1 <= b) (hn : 60*b+240 <= n)
    (hp : pC <= b-5) (hq : 4*qC < n) (hline : pC+qC+zC=n-b) :
    3*n < 5*(zC-6) := by omega

theorem negative_column_slack (g h b p q c : Int)
    (hg : 5*b+4 <= g-h) (hp : p <= h) (hc : 3*c=g-4-p+q) :
    q+2*b <= 3*(c-b) := by omega

theorem down_row_mass (k p q z d L v : Int) (hline : p+q+z=3*k)
    (hd : 3*d=p-q+4) (hL : 3*L=q+2*z-2) (hv : v <= L) :
    p-d+v <= 2*k-2 := by omega

theorem up_row_mass (k p q z r v d : Int) (hline : p+q+z=3*k)
    (hd : 3*d=p-q+4) (hr : 3*r <= p) (hv : 3*v <= 2*z+2) :
    p+r-2*d+v <= 2*k-2 := by omega

theorem template_mass (k b l a f : Int) (hb : b=3*l+1)
    (hfa : f-a=k-2*l-2) (ha : a <= l+1) :
    b-a+2*f <= 2*k-2 ∧ 2*b-3*k+3*(f-a) = -4 := by omega

theorem completion_col_b (n h g P N a : Int) (hng : n=g+h)
    (hres : 2*P+N <= 2*h-2) (ha : 3*a=g+P-N+4) :
    3*(g-a+P) <= 2*n-6 := by omega

theorem completion_col_c (n h g P N f : Int) (hng : n=g+h)
    (hres : P+2*N <= 2*h+2) (hf : 3*f=g-4-P+N) :
    3*(2*f+P) <= 2*n-6 := by omega

theorem hall_large_constants (b f k : Int) (hb : 1 <= b)
    (hf : f=2*b+4) (hk : 16*b+27 <= k) :
    3*f+2*b+1 <= k ∧ 4*b+4*f <= k ∧ 5*f+b <= k := by omega

theorem hall_small_constants (b f k t a : Int) (hb : 1 <= b)
    (hf : f=2*b+4) (hk : 16*b+27 <= k) (ht : 6 <= t ∧ t <= 13)
    (ha : a=(t+2)/3+2) : k*(t-a) >= t*(f+b)+a*(f+1) := by
  have cases : t=6 ∨ t=7 ∨ t=8 ∨ t=9 ∨ t=10 ∨ t=11 ∨ t=12 ∨ t=13 := by omega
  rcases cases with h | h | h | h | h | h | h | h
  · subst t
    have ha' : a=4 := by omega
    subst a
    omega
  · subst t
    have ha' : a=5 := by omega
    subst a
    omega
  · subst t
    have ha' : a=5 := by omega
    subst a
    omega
  · subst t
    have ha' : a=5 := by omega
    subst a
    omega
  · subst t
    have ha' : a=6 := by omega
    subst a
    omega
  · subst t
    have ha' : a=6 := by omega
    subst a
    omega
  · subst t
    have ha' : a=6 := by omega
    subst a
    omega
  · subst t
    have ha' : a=7 := by omega
    subst a
    omega


#print axioms reserve_inside
#print axioms reserve_outside
#print axioms reserve_bound_nonfull
#print axioms reserve_bound_full
#print axioms residual_cost_nonnegative
#print axioms outside_weight_bound
#print axioms matching_cut_total
#print axioms reservation_marginal
#print axioms quota_capacity
#print axioms ordinary_eligibility
#print axioms ordinary_positive_count
#print axioms dense_demand_bounds
#print axioms long_negative_feasible
#print axioms short_negative_deficit
#print axioms short_zero_availability
#print axioms negative_column_slack
#print axioms down_row_mass
#print axioms up_row_mass
#print axioms template_mass
#print axioms completion_col_b
#print axioms completion_col_c
#print axioms hall_large_constants
#print axioms hall_small_constants

end GeneralCut15
