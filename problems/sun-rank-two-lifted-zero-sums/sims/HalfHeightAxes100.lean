import Std
namespace HalfHeightAxes100
theorem prefix_budget (m t p : Int) (hm : 2 <= m) (ht : 1 <= t)
    (H : (m - 1) * t <= p - 1) : m + t <= p + 1 := by
  have hn := Int.mul_nonneg (show 0 <= m - 2 by omega) (show 0 <= t - 1 by omega)
  simp only [Int.sub_mul, Int.mul_sub] at H hn
  omega
theorem axial_overshoot (p m t A : Int) (hs : m + t <= p + 1)
    (hA : A <= p - 1 + t) : m + (A - p) <= p := by omega
theorem diagonal_overshoot (p m t A : Int) (hs : m + t <= p + 1)
    (hA : 2 * A - m <= p + 2 * t - 2) : m + 2 * (A - p) <= p := by omega
theorem wedge_exact (p h m A B : Int) (hodd : p = 2*h + 1)
    (hB : B <= A - m) (hA : A <= p - 1) : m + (p-A) + B <= p := by omega
theorem wedge_double_wrap (p h m A B : Int) (hodd : p = 2*h + 1)
    (hB : B <= A - m) (hlarge : h < B) (hA : A <= p - 1) :
    m + (p-A) + (p-B) <= p := by omega
theorem cross_exact (p m A B : Int) (ha : m <= A) (hb : m <= B)
    (hab : B <= A) : 2*m + (p-(A+B)) + (A-B) <= p := by omega
theorem cross_double_wrap (p h m A B : Int) (hodd : p = 2*h+1)
    (hb : m <= B) (hgap : h < A-B) :
    2*m + (p-(A+B)) + (p-(A-B)) <= p := by omega
theorem axis_wedge_budget (p d q r : Int) (hq : 2*q <= d-1)
    (hr : 2*r <= d-1) : (p-d)+q+r <= p-1 := by omega
theorem unit_lower_small (p d M m n q : Int) (hM : M <= 2*m)
    (hn : p-M <= n) (hq : n+2*q <= p-1) (hm : 3*m <= d-1) :
    p-d+1 <= n-q := by omega
theorem unit_lower_large (p d M m n q : Int) (hM : M <= 2*m)
    (hn : p-M <= n) (hq : min m q <= d-1-2*m) (hm : d-1 < 3*m) :
    p-d+1 <= n-q := by
  by_cases h : q <= m
  · rw [Int.min_eq_right h] at hq
    omega
  · have hm' : m <= q := by omega
    rw [Int.min_eq_left hm'] at hq
    omega
theorem half_above_third (p h : Int) (hp : 5 <= p) (hodd : p=2*h+1) :
    p <= 3*h := by omega
theorem three_basis_budget (N p U V W : Int)
    (hu : N-4*p+4 <= U) (hv : N-4*p+4 <= V)
    (hw : N-4*p+4 <= W) (hs : U+V+W <= N) : N <= 6*p-6 := by omega
#print axioms three_basis_budget
#print axioms prefix_budget
#print axioms axial_overshoot
#print axioms diagonal_overshoot
#print axioms wedge_exact
#print axioms wedge_double_wrap
#print axioms cross_exact
#print axioms cross_double_wrap
#print axioms axis_wedge_budget
#print axioms unit_lower_small
#print axioms unit_lower_large
#print axioms half_above_third
end HalfHeightAxes100
