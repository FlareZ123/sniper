import Lean

/-! Cleared-denominator scalar consequences of the class-six +7 incidence.
The group, module and centralizer bridges are analytic, not Lean formalized. -/
namespace OrbitDepth22

theorem weighted_cap27 (N h m l n q : Int)
    (_hN : 0 ≤ N) (_hh : 0 ≤ h) (_hm : 0 ≤ m) (hl : 0 ≤ l)
    (_hn : 0 ≤ n) (hq : 0 ≤ q)
    (hs : h + m + l + n = N)
    (cap : 27 * (h + q) ≤ N)
    (inc : 4 * (m + 3 * h) ≤ 9 * n + 18 * q) :
    39 * (27 * h + 3 * m + l) ≤ 113 * N := by
  omega

theorem low_only_bound (N m l n : Int)
    (_hN : 0 ≤ N) (_hm : 0 ≤ m) (hl : 0 ≤ l) (_hn : 0 ≤ n)
    (hs : m + l + n = N) (inc : 4 * m ≤ 27 * n) :
    31 * (3 * m + l) ≤ 81 * N := by
  omega

theorem low_bound_stronger (N s : Int) (_hN : 0 ≤ N)
    (h : 31 * s ≤ 81 * N) : 39 * s ≤ 113 * N := by
  omega

theorem wreath_uniform (N m : Int) (_hN : 0 ≤ N)
    (h : 729 * m ≤ 17 * N) : 27 * m ≤ N := by
  omega

theorem wreath_quotient (N m : Int) (_hN : 0 ≤ N)
    (h : 81 * m ≤ N) : 27 * m ≤ N := by
  omega

theorem normal_center (N m : Int) (_hN : 0 ≤ N)
    (h : 81 * m ≤ N) : 27 * m ≤ N := by
  omega

theorem count_fibers (N i d s : Int) (_hN : 0 ≤ N)
    (hi : 81 * i ≤ N) (hd : 729 * d ≤ 2 * N)
    (hs : 729 * s ≤ 6 * N) : 729 * (i + d + s) ≤ 17 * N := by
  omega

theorem threshold_strict (N : Int) (h : 0 < N) : 113 * N < 117 * N := by omega

#print axioms weighted_cap27
#print axioms low_only_bound
#print axioms low_bound_stronger
#print axioms wreath_uniform
#print axioms wreath_quotient
#print axioms normal_center
#print axioms count_fibers
#print axioms threshold_strict
end OrbitDepth22
