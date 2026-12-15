import Std.Tactic

/-! Integer capacity inequalities for near-extremal pure-p-group stability.
    The group-algebra support, projective pairing, and cyclic fiber arguments
    remain analytic. The alternating coefficient identity is proved in
    OlsonPureInverse100.lean. -/
namespace OlsonPureStability100

-- Q = p*q, Z = p*z. When z is positive, Z-z >= p-1.
theorem high_kernel_excluded (p d z r Q Z B : Int)
    (hp : 3 <= p) (hd : 1 <= d) (hd' : d <= p-2)
    (hz : 0 <= z) (hr : 0 <= r) (hr' : r <= p-1)
    (hZ0 : z = 0 -> Z = 0) (hZ1 : 0 < z -> p-1 <= Z-z)
    (hB : B = Q+r-p+1+d+z) (lack : Q+Z < B) :
    z = 0 /\ p-d <= r := by omega

theorem high_greedy_ceiling (p n P h z d B w : Int)
    (hn : p <= n) (hP : 3*n <= P) (hd : d <= p-2)
    (hh : h+z <= n+2*p-4) (hB : B = h+z-2*p+2+d)
    (hw : w <= B+n-1) : w <= P-1 := by omega

theorem low_weight_available (p d h z Z : Int)
    (hd : d <= p-2) (hh : 0 <= h) (hz : 0 <= z)
    (hZ : 0 < z -> p-1 <= Z-z) (hZ0 : z = 0 -> Z = 0)
    (bad : 0 < z \/ d <= h) : z+d-h <= Z := by omega

theorem low_greedy_ceiling (p n P z d h w : Int)
    (hn : p <= n) (hP : 3*n <= P) (hd : d <= p-2)
    (hz : z <= n-1) (hh : 0 <= h) (hw : w <= z+d-h+n-1) :
    w <= P-1 := by omega

theorem low_swap_capacity (p P d h z M A k w L : Int)
    (hd : d <= p-2) (hh : h <= p-2) (hk : k = p-1-h)
    (hM : M = P+2*p-3-d-h-z) (hA : A+z <= P-1)
    (hw : z+d-h <= w) (hcap : w <= P-1)
    (hL : L = P-1-w+k) :
    0 <= k /\ k <= L /\ L+k <= M /\ k <= M-A := by omega

theorem low_triple_capacity (p P d h M A t u : Int)
    (hp : 3 <= p) (hP : p <= P) (hd : 2*d <= p-1)
    (hh : 0 <= h) (hh' : h < d) (ht : t = d-h)
    (hu : u = p-1-d) (hM : M = P+2*p-3-d-h)
    (hA : A <= P-1) :
    1 <= t /\ t <= u /\ 3*t <= M /\ 2*t <= M-A /\
    2*(u-t) <= M-3*t /\ u-t <= M-3*t-A := by omega

theorem low_fixed_count (p P d h M t u k L : Int)
    (ht : t = d-h) (hu : u = p-1-d) (hk : k = p-1-h)
    (hM : M = P+2*p-3-d-h) (hL : L = P-1+k) :
    M-u = L /\ M-2*u = P-1+t /\ k-u = t := by omega

theorem high_extra_blocks (p n P d e Q h M k f B w L : Int)
    (hp : 3 <= p) (hn : p <= n) (hP : 3*n <= P)
    (hd : 2*d <= p-1) (he : 0 <= e) (he' : e <= d-1)
    (hQ : Q <= n) (hh : h = Q+2*p-2-e)
    (hM : M = P-Q-1-d+e) (hk : k = e+1)
    (hf : f = p-1-k) (hB : B = Q+d+e+2)
    (hw : B <= w) (hw' : w <= B+n-1) (hL : L = P-1-w+k) :
    0 <= f /\ f <= p-1 /\ h-f = Q+p /\ B <= Q+p /\
    w <= P-1 /\ k <= L /\ L+k <= M := by omega

theorem high_horizontal_short (p n P d e Q h M b B w : Int)
    (hp : 3 <= p) (hn : p <= n) (hP : 3*n <= P)
    (hd : 1 <= d) (hd' : 2*d <= p-1)
    (he : 0 <= e) (he' : e <= d-1) (hQ : Q <= n)
    (hh : h = Q+2*p-2-e) (hM : M = P-Q-1-d+e)
    (hb : b = p-1-e) (hB : B = P-1-M)
    (hw : w <= B+n-1) :
    2*b >= p+1 /\ h-b-(p-1) = Q /\ B <= Q+p /\
    w <= P-1 := by omega

theorem small_kernel_high_impossible (p e Q h : Int)
    (hp : 3 <= p) (he : 0 <= e) (he' : 2*e <= p-3)
    (hQ : 0 <= Q) (hh : h = Q+2*p-2-e) : p-1 < h := by omega

theorem deficit_two_h1 (p P M A b k w L : Int)
    (hp : 5 <= p) (hM : M = P+2*p-6) (hA : A <= P-3)
    (hb : b = p-1) (hk : k = p-2) (hw : w = p)
    (hL : L = P-1-w+k) (hP : 2*p <= P) :
    k <= L /\ L+k <= M-b /\ k <= M-b-A := by omega

theorem deficit_two_h0 (p P M A b k w L : Int)
    (hp : 5 <= p) (hM : M = P+2*p-5) (hA : A <= P-2)
    (hb : b = p-2) (hk : k = p-1) (hw : w = p)
    (hL : L = P-1-w+k) (hP : 2*p <= P) :
    k <= L /\ L+k <= M-b /\ k <= M-b-A := by omega

theorem deficit_two_double_collision (p P M A k w L : Int)
    (hp : 5 <= p) (hM : M = P+2*p-5) (hA : A <= P-3)
    (hk : k = p-1) (hw : w = 2*p)
    (hL : L = P-1-w+k) (hP : 3*p <= P) :
    k <= L /\ L+k <= M-2*(p-1) /\
    k <= M-2*(p-1)-(A-(p-1)) := by omega

theorem deficit_two_three_slope (p P M A L : Int)
    (hp : 5 <= p) (hP : 2*p <= P) (hM : M = P+p-4)
    (hA : A <= P-3) (hL : L = P-2) :
    M-3 >= 2*(p-3) /\ M-3-(A-1) >= p-3 /\
    M-(p-2) = L /\ M-2*(p-2) = P-p := by omega

theorem two_deficit_pure_fiber (p r : Int)
    (hp : 5 <= p) (hr : 0 <= r) (hr' : r <= p-1)
    (short : r < p-1) (gap : 2*p-4-r < p) :
    (r = p-3 \/ r = p-2) /\ 1 <= r-p+4 /\ r-p+4 <= 2 := by omega

theorem two_deficit_mixed_rectangle (p r l s : Int)
    (hp : 5 <= p) (hr : 0 <= r) (hr' : r <= p-1)
    (hl : l = r-p+5) (hs : s = p-1-r)
    (hl' : 2 <= l) (hs' : 2 <= s) :
    l = 2 /\ s = 2 /\ r = p-3 := by omega

#print axioms high_kernel_excluded
#print axioms high_greedy_ceiling
#print axioms low_weight_available
#print axioms low_greedy_ceiling
#print axioms low_swap_capacity
#print axioms low_triple_capacity
#print axioms low_fixed_count
#print axioms high_extra_blocks
#print axioms high_horizontal_short
#print axioms small_kernel_high_impossible
#print axioms deficit_two_h1
#print axioms deficit_two_h0
#print axioms deficit_two_double_collision
#print axioms deficit_two_three_slope
#print axioms two_deficit_pure_fiber
#print axioms two_deficit_mixed_rectangle
end OlsonPureStability100
