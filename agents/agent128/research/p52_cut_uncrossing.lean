import Lean

/-!
For two crossing minimum cuts of odd edge-connectivity lambda, the
four nonempty quadrant cuts each have size at least lambda. The cut
identities force the opposite quadrant bundles to be empty and then
force lambda to be twice an integer. This file checks that arithmetic
contradiction. The graph-theoretic edge-count identities are proved in
the accompanying Markdown note.
-/

theorem crossing_min_cut_odd_impossible
    (k a b c d m ad bc x y z : Nat)
    (ha : 2*k+1 <= a) (hb : 2*k+1 <= b)
    (hc : 2*k+1 <= c) (hd : 2*k+1 <= d)
    (hfour : a + b + c + d = 2*m)
    (htwo : 2*(2*k+1) = m + ad + bc)
    (ha_eq : a = x + y)
    (hb_eq : b = x + z)
    (hx_eq : y + ad + bc + z = 2*k+1) : False := by
  omega
