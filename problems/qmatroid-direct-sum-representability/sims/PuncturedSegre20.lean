import Std

namespace PuncturedSegre20

-- Counting identities only: the geometric hypotheses are proved in the manuscript.
theorem fiber_count (n1 n2 n3 n4 r : Nat)
    (points : n1 + 2*n2 + 3*n3 + 4*n4 = 961)
    (pairs : n2 + 3*n3 + 6*n4 = 15*r) :
    n1+n2+n3+n4+15*r = 961+n3+3*n4 := by omega

theorem analytic_lower (n1 n2 n3 n4 r : Nat)
    (points : n1 + 2*n2 + 3*n3 + 4*n4 = 961)
    (pairs : n2 + 3*n3 + 6*n4 = 15*r) (rb : r <= 16) :
    721 <= n1+n2+n3+n4 := by omega

theorem aggregate_points :
    26565800 + 2*2708364 + 3*129144 + 4*2974 = 216*156*961 := by decide

theorem aggregate_pairs :
    2708364 + 3*129144 + 6*2974 = 15*216*961 := by decide

theorem aggregate_holes :
    34186628+39858141+22020454+5538573+574173+16214+16111 =
    216*156*3906 - (26565800+2708364+129144+2974) := by decide

theorem global_edge_count (n0 n1 n2 n3 n6 x : Nat)
    (total : n0+n1+n2+n3+n6=24336)
    (incidence : n1+2*n2+3*n3+6*n6=29016)
    (edge : x=n2+3*n3+15*n6) :
    x=4680+n0+n3+10*n6 := by omega

end PuncturedSegre20
