import Std

set_option warningAsError true

namespace SixEquality130

-- Graph-theoretic hypotheses are supplied by the analytic component lemmas.
theorem noTriangles_leaf_bound (n p h d : Int)
    (hp : -3 <= p) (hpn : p <= 0)
    (hq : d - 2 <= p + 2)
    (hs : h + d <= 32*d + 10)
    (hn : n = 2*(h+d-1)-p) : n <= 277 := by omega

theorem noTriangles_noIsolate_bound (n p h d : Int)
    (hp : 0 <= p) (hpn : p <= 0)
    (hd : d <= 2) (hs : h+d <= 32*d+10)
    (hn : n = 2*(h+d)-p) : n <= 148 := by omega

theorem noTriangles_isolate_bound (n p dIso : Int) (s q2 : Int)
    (hp : -2 <= p) (hpn : p <= 0)
    (hd : dIso <= 2) (hq : q2 <= 4) (hs : s <= 74*q2)
    (hn : n = 2*(1+dIso+s)-p) : n <= 600 := by omega

theorem component_budget (h d q2 : Int)
    (_hd : 0 <= d) (hq : 1 <= q2)
    (hl : 2*d-4 <= q2) (hs : h+d <= 32*d+10) :
    h+d <= 74*q2 := by omega

theorem isolate_triangles_obstruction (d a q2 rest2 : Int)
    (_hd : 0 <= d) (ha : a = 3+d)
    (hq : q2 = 2*d+a-2) (hr : 0 <= rest2)
    (hbudget : q2+rest2 <= 2)
    (hcubic : d = 0 -> 3 <= rest2) : False := by omega

theorem equality_residue (n e t pairs : Nat)
    (hn : n = 6*t) (hp : 3*t = 2*pairs)
    (_he : 4*e = 5*n) : 12 ∣ n := by omega

theorem residue_four (n e : Nat) (hn : n % 12 = 4)
    (hlo : 5*n <= 4*e) (hneq : 5*n ≠ 4*e) : 5*n+4 <= 4*e := by omega

theorem residue_eight (n e : Nat) (hn : n % 12 = 8)
    (hlo : 5*n <= 4*e) (hneq : 5*n ≠ 4*e) : 5*n+4 <= 4*e := by omega

#print axioms noTriangles_leaf_bound
#print axioms noTriangles_noIsolate_bound
#print axioms noTriangles_isolate_bound
#print axioms component_budget
#print axioms isolate_triangles_obstruction
#print axioms equality_residue
#print axioms residue_four
#print axioms residue_eight

end SixEquality130
