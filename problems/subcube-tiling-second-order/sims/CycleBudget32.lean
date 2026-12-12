import Std.Tactic

namespace CycleBudget32

-- The excess of B after separating a connected tree S and c components.
theorem star_excess (nB eB nS eS nC eC ports comps excessC : Nat)
    (hn : nB = nS + nC) (he : eB = eS + eC + ports)
    (ht : eS + 1 = nS) (hc : excessC + nC = eC + comps)
    (hp : comps <= ports) :
    eB + 1 = nB + excessC + (ports - comps) := by omega

-- Multi-source BFS (one auxiliary edge per root) pays for its added cycles
-- with ports that are already charged in the original excess.
theorem source_forest_excess (ell cycles ports roots comps : Nat)
    (hcr : comps <= roots) (hrp : roots <= ports)
    (hbudget : cycles + (ports - comps) <= ell) :
    cycles + (roots - comps) + (ports - roots) <= ell := by omega

-- Each non-tree incidence marks at most two branches; each extra port at
-- most one.  This improves the naive 3*ell budget to 2*ell.
theorem two_mark_budget (ell cycles ports roots comps bad missing : Nat)
    (hcr : comps <= roots) (hrp : roots <= ports)
    (hbudget : cycles + (ports - comps) <= ell)
    (hm : bad + missing <= 2 * (cycles + (roots - comps)) + (ports - roots)) :
    bad + missing <= 2 * ell := by omega

theorem kept_root_budget (D ell removed kept : Nat)
    (hs : kept + removed = D) (hr : removed <= 2 * ell) :
    D - 2 * ell <= kept := by omega

theorem kept_cavity_budget (m ell removed missing kept : Nat)
    (hs : kept + removed + missing = m) (hr : removed + missing <= 2 * ell) :
    m - 2 * ell <= kept := by omega

-- Equivalent deficit bookkeeping when roots have lost the one designated
-- parent incidence and arbitrary extra incidences.
theorem designated_ports (ports roots extra : Nat)
    (hs : ports = roots + extra) : ports - roots = extra := by omega

#print axioms star_excess
#print axioms source_forest_excess
#print axioms two_mark_budget
#print axioms kept_root_budget
#print axioms kept_cavity_budget
#print axioms designated_ports

end CycleBudget32
