import Std

namespace StrictCut40

-- The two sides of a cut have Euler characteristics that add, plus excess.
theorem cut_identity (chiA bC bU t e : Int)
    (hc : 2*e <= 2*t)
    (hEuler : 1-bU = chiA + (1-bC) + t-e) :
    bC = chiA + bU + (t-e) ∧ 0 <= t-e := by omega

theorem connected_acyclic_cut (bC bU D : Int)
    (h : bC = 1+bU+D) (hU : 0 <= bU) (hD : 0 <= D) : 1 <= bC := by omega

theorem independent_cut (q bC bU D : Int)
    (h : bC = q+bU+D) (hU : 0 <= bU) (hD : 0 <= D) : q <= bC := by omega

theorem outside_identity (c bX bH D : Int)
    (h : 1-bH = 1+c-bX+D) : bX = c+bH+D := by omega

theorem component_count (cX cJ bH bX bJ eJ vJ : Int)
    (hx : bX = cX+bH+eJ-vJ) (hj : bJ=eJ-vJ+cJ)
    (hinj : bJ <= bX) : cJ <= cX+bH := by omega

theorem separator_internal_degree (d s dC : Nat)
    (hd : 7 <= d) (hs : s <= 4) (h : d <= s+dC) : 3 <= dC := by omega

theorem max_degree_order (n d x : Nat) (h : n=d+1+x) (hx : 4 <= x) : d+5 <= n := by omega

#print axioms cut_identity
#print axioms connected_acyclic_cut
#print axioms independent_cut
#print axioms outside_identity
#print axioms component_count
#print axioms separator_internal_degree
#print axioms max_degree_order
end StrictCut40
