import Std.Tactic

/-! Arithmetic lemmas for the order-22 witness second-moment proof.
The graph-theoretic hypotheses, double counts and forest cases are proved
in the accompanying manuscript, not formalized by this file. -/
namespace StrictWitnessMoment71

theorem pointwise (r a : Int) (hr : 2 <= r ∧ r <= 7) (ha : 0 <= a)
    (h6 : r = 6 → 2 <= a) (h7 : r = 7 → 5 <= a) :
    (r-2)*(r-3)-3*a <= 2*(r-2) := by
  have h : r=2 ∨ r=3 ∨ r=4 ∨ r=5 ∨ r=6 ∨ r=7 := by omega
  rcases h with h|h|h|h|h|h <;> subst r <;> omega

theorem c5_nonnegative (e w : Int) (he : 0 <= e ∧ e <= 4)
    (hw : 0 <= w) (h : 2*e-5 <= w) : 0 <= 2-e+w := by omega

theorem c5_star (e w b : Int) (he : 2 <= e ∧ e <= 4)
    (hw : 2*w = e*(e-1)) (hb : b = e-2) :
    1+2*e-2*b <= 6*(2-e+w) := by
  have h : e=2 ∨ e=3 ∨ e=4 := by omega
  rcases h with h|h|h <;> subst e <;> omega

theorem c6_low_edges (e w s : Int) (he : 0 <= e ∧ e <= 2)
    (hw : 0 <= w) (hs : s <= 2+2*e) :
    2*s <= 6*(8-2*e+w) := by omega

theorem c6_path_forest (e w s : Int) (he : 4 <= e ∧ e <= 5)
    (hw : 2*e-6 <= w) (hs : s <= 2+2*e) :
    s <= 6*(8-2*e+w) := by omega

theorem c6_branch_forest (e w b s : Int) (he : 4 <= e ∧ e <= 5)
    (hb : 1 <= b) (hw : 2*e-6+b <= w) (hs : s <= 2+2*e-2*b)
    (h : e=4 ∨ 2 <= b) : 2*s <= 6*(8-2*e+w) := by omega

theorem c7_bound (e w b s : Int) (he : 0 <= e ∧ e <= 6)
    (hb : 0 <= b) (hw : 0 <= w) (hw' : 2*e-7 <= w)
    (hs : s <= 3+2*e-2*b) : 2*s <= 6*(19-3*e+w) := by omega

theorem c8_bound (e w b s : Int) (he : 0 <= e ∧ e <= 7)
    (hb : 0 <= b) (hw : 0 <= w) (hs : s <= 4+2*e-2*b) :
    2*s <= 6*(36-4*e+w) := by omega

theorem global_coeff (y2 y3 y4 y5 : Int)
    (h : y2+y3+y4+y5=99)
    (hm : 72*y2+51*y3-12*y4-120*y5 <= 6336) :
    792 <= 21*y3+84*y4+192*y5 := by omega

theorem edge_excess (y3 y4 y5 t : Nat)
    (ht : 3*t=198+y3+2*y4+3*y5) (he : t <= 78)
    (h : 792 <= 21*y3+84*y4+192*y5) :
    71 <= t ∧ 1 <= y4+y5 := by omega

theorem edge_excess_no_five (y3 y4 t : Nat)
    (ht : 3*t=198+y3+2*y4) (h : 792 <= 21*y3+84*y4) :
    73 <= t := by omega

end StrictWitnessMoment71
