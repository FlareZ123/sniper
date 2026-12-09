import Std

namespace NestedBand104

theorem failure_other_row (c q c' : Int) (hcap : c <= c' + 1)
    (hfit : c' <= q) : c <= q + 1 := by omega

theorem two_drop (gamma ell C C' : Int)
    (hg : ell - C = gamma) (hd : C' <= C - 2) :
    ell - 1 - C' >= gamma + 1 := by omega

theorem one_drop (gamma ell C C' : Int)
    (hg : ell - C = gamma) (hd : C' <= C - 1) :
    ell - 1 - C' >= gamma := by omega

theorem left_endpoint (S t delta eps u v : Int)
    (h : (delta - 1) * u < eps * v) :
    (S + delta - 1) * u + (t - eps) * v < S * u + t * v := by
  have he : (S + delta - 1) * u + (t - eps) * v =
      S * u + t * v + ((delta - 1) * u - eps * v) := by
    rw [Int.sub_mul, Int.add_mul, Int.sub_mul, Int.sub_mul]
    omega
  omega

theorem right_endpoint (s T delta u v : Int) (hu : 0 < u) (hd : 0 < delta) :
    (s - delta) * u + T * v < s * u + T * v := by
  have hp := Int.mul_pos hd hu
  rw [Int.sub_mul]
  omega

theorem band_shrink (S T s t X Y delta eps P Q de df m : Int)
    (hS : S - s = X - delta) (hT : T - t = Y - eps)
    (hX : X >= P) (hY : Y >= Q) (hP : P >= m) (hQ : Q >= m)
    (hde : de >= delta) (hdf : df >= eps) (hD : de + df <= m - 2)
    (hbaseS : S - X + 1 >= P - de) (hbaseT : T - Y + 1 >= Q - df) :
    S - max s (X - 1) >= eps + 2 ∧
    T - max t (Y - 1) >= delta + 2 := by omega

theorem slope_deficits (delta eps de df : Int)
    (hd : delta >= 2) (he : eps >= 2) (hde : de >= delta)
    (hdf : df >= eps) (hbad : eps < 2 * (delta - 1)) :
    delta >= 3 ∧ de + df >= 5 := by omega

theorem descent_threshold (k R m penalty de df : Int)
    (hk : k <= R + m - penalty - de - df - 1)
    (hp : penalty >= 0) (hd : de + df >= 5) : k <= R + m - 6 := by omega

theorem blocker_spacing (gap inc : Int) (hi : inc >= 1) (hg : inc <= gap - 1) :
    gap >= 2 := by omega

theorem strip_deficits (n a b de df : Int)
    (h : a+b >= n-2) (ha : 2*a <= de) (hb : 2*b <= df) :
    de+df >= 2*(n-2) := by omega

theorem lift_surplus (S T R m n penalty de df : Int)
    (h : S+T = R+m-penalty-de-df) (hp : penalty >= 0)
    (hd : de+df >= 2*(n-2)) : S+T <= R + m - 2*n + 4 := by omega

theorem lift_threshold (k R m n S T : Int)
    (hs : S+T <= R + max 0 (m-2*n+4))
    (hk : k+2*n <= S+T+1) :
    k < R + max 0 (m-2*n+4) + 2 - 2*n := by omega

theorem common_threshold (R m n : Int) (hn : n >= 3) :
    R + max 0 (m-2*n+4) + 2 - 2*n <= R + max 0 (m-6) := by omega

end NestedBand104

#print axioms NestedBand104.failure_other_row
#print axioms NestedBand104.two_drop
#print axioms NestedBand104.one_drop
#print axioms NestedBand104.left_endpoint
#print axioms NestedBand104.right_endpoint
#print axioms NestedBand104.band_shrink
#print axioms NestedBand104.slope_deficits
#print axioms NestedBand104.descent_threshold
#print axioms NestedBand104.blocker_spacing
#print axioms NestedBand104.strip_deficits
#print axioms NestedBand104.lift_surplus
#print axioms NestedBand104.lift_threshold
#print axioms NestedBand104.common_threshold
