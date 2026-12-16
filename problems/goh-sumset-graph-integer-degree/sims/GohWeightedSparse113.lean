import Std

namespace GohWeightedSparse113

-- All final normalized upper-bound constants are strictly below 3/70.
theorem constants :
    70 * 4 * 1003 * 1006 < 3 * 95 * 1000 * 1000 ∧
    70 * 4 * 1005 * 1006 < 3 * 95 * 1000 * 1000 ∧
    70 * 4 * 1009 * 1003 < 3 * 95 * 1000 * 1000 ∧
    70 * (423 * 100144 * 2 + 49 * 10000) < 3 * 10000 * 100000 * 2 ∧
    70 * 7004 * 7012 < 3 * 39 * 7000 * 7000 ∧
    70 * 4 * 7003 * 7003 < 3 * 95 * 7000 * 7000 ∧
    70 * 7007 * 7090 < 3 * 25 * 7000 * 7000 ∧
    70 * 7004 * 7009 < 3 * 28 * 7000 * 7000 ∧
    70 * 4 * 7003 * 7081 < 3 * 95 * 7000 * 7000 := by decide

theorem filled_J_constants :
    10000 * 4 * 100003 * 100006 < 423 * 95 * 100000 * 100000 ∧
    10000 * 100001 * 100006 < 423 * 24 * 100000 * 100000 := by decide

theorem inverse_band (p K b u t : Nat)
    (hp : p >= 210 * (K+2)) (hb : 70*b > 3*p)
    (ht : 35*t > 3*p) (hu : u+1 >= 2*t) :
    b >= 9*(K+2) ∧ u >= 29*(K+2) ∧ t > K := by omega

theorem sparseS_inverse (p H b u t ell : Nat)
    (_hH : H >= 1) (hp : p >= 1000*H) (hb : 70*b > 3*p)
    (ht : 35*t > 3*p) (hu : u+H+1 >= 2*t) (he : ell+2 <= 3*H) :
    b >= 9*(ell+2) ∧ u >= 29*(ell+2) ∧ t > 4*H := by omega

theorem sparseC_margins (p H t c q g : Nat)
    (hH : H >= 1) (hp : p >= 7000*H) (ht : 35*t > 3*p)
    (hc : c+31*H < 2*t) (hq : q+1 = c+H) (hg : g+t = q+1) :
    p >= 210*(31*H+2) ∧ t > 600*H ∧ t >= g+30*H+1 ∧
    2*t > q+2*H := by omega

theorem two_cluster_cap (b t g H : Nat)
    (hH : H >= 1) (hb : b > 300*H) (hbg : b <= 3*g+1)
    (ht : t >= g+30*H+1) :
    g >= 100*H ∧ 2*g > 27*H+1 ∧
    t+2*g > b+27*H+2 ∧ t+3*g > b+3*H+1 := by omega

theorem deficit_gain (r t b0 : Nat) (hr : r >= 2)
    (ht : t >= 1) (hb : b0 < 4*t-4) :
    r*(2*t-2) > b0 := by
  have h := Nat.mul_le_mul_right (2*t-2) hr
  omega

theorem dense_end_deficit (q H G r t : Nat)
    (hH : H >= 1) (ht : t > 600*H) (hq : q+1 >= t+H)
    (hG : G <= 2*r) (hJ : q <= 2*(G+H-1)) :
    r > 149*H := by omega

#print axioms constants
#print axioms filled_J_constants
#print axioms inverse_band
#print axioms sparseS_inverse
#print axioms sparseC_margins
#print axioms two_cluster_cap
#print axioms deficit_gain
#print axioms dense_end_deficit
end GohWeightedSparse113
