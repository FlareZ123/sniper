import Std
namespace CubicObstructions114

-- Integer forms of the exact signed-shell energy cancellations. A common
-- denominator scales rational cut weights into these integer variables.
theorem two_shell (w0 w1 w2 k s e : Int)
    (h1 : w0 + w1 = k) (h2 : w1 + w2 = s - 2*e) :
    1600*w0 + 1681*w1 + 81*w2 = 1600*k + 81*s - 162*e := by omega

theorem three_shell_a (w0 w1 w2 w3 k : Int) (h : w0+w1=k) :
    289*w0 + 361*w1 + 81*w2 + 9*w3 =
    289*k + 72*(w1+w2) + 9*(w2+w3) := by omega

theorem three_shell_b (w0 w1 w2 w3 k : Int) (h : w0+w1=k) :
    36*w0 + 36*w1 + 4*w2 + 4*w3 = 36*k + 4*(w2+w3) := by omega

theorem three_shell_c (w0 w1 w2 w3 k : Int) (h : w0+w1=k) :
    484*w0 + 529*w1 + 81*w2 + 36*w3 =
    484*k + 45*(w1+w2) + 36*(w2+w3) := by omega

-- A nonzero zero-row-sum active triangle is impossible over F_23.
theorem triangle_zero (x y z : Int)
    (h1 : (x+y)%23=0) (h2 : (y+z)%23=0) (h3 : (z+x)%23=0) :
    x%23=0 /\ y%23=0 /\ z%23=0 := by omega

-- The exact diagonal transfer gives residue 2, whereas an independent
-- column gives residue 0. The valuation/matrix transfer is analytic.
theorem diagonal_residue :
    ((8*8*19 - 2*8*13*5*16 - 8)*2 : Int)%23=2 /\
    (9*9*2 : Int)%23=1 := by decide

theorem diagonal_incompatibility (x : Int) (h1 : x%23=2) (h2 : x%23=0) :
    False := by omega

theorem three_edge_cover (q1 q2 q3 : Nat)
    (h1 : q1<=1074) (h2 : q2<=1074) (h3 : q3<=1074)
    (hc : 3286<=q1+q2+q3) : False := by omega

-- Exact fractions reconstructed from the Green formulas by
-- cone_cubic_pole3_114.py. These theorems check the integer rounding step.
theorem adjacent_contrast (l : Nat)
    (h : 701937297698311012188045476834014032430937103429514175907 <= 4871369523646700661010521519842992437516571250934066248 * l) : 145 <= l := by omega

theorem nonadjacent_contrast (l : Nat)
    (h : 72858794632646533765153245988380372018917917065985 <= 274420429676315386161785359583158901896044219232 * l) : 266 <= l := by omega

-- Full-column variance: the real Schur bound forces c <= this exact
-- fraction. The graph-to-scalar inequality is proved in the manuscript.
theorem eight_vertex_full_count (c : Nat)
    (h : 318008019455139970476223320197727782560 * c <= 56743592316930175118884254901561157221651) : c <= 178 := by omega

theorem nonadjacent_neighbor_contrast (l : Nat)
    (h1 : 266<=l) (h2 : l%23=3) : 279<=l := by omega

theorem adjacent_neighbor_contrast (l : Nat)
    (h1 : 145<=l) (h2 : l%23=4) : 165<=l := by omega

theorem full_triangle_count (c : Nat)
    (h1 : 186<=c) (h2 : c%23=19) : 203<=c := by omega

theorem eight_component_impossible (c : Nat)
    (h1 : 203<=c) (h2 : c<=178) : False := by omega

-- The full ring-Gram and Smith-invariant argument is analytic. These exact
-- remainders exclude orders 8, 20 and 66 after its norm identity; the real
-- component-size theorem excludes order 54.
theorem modulus529_constants :
    (2*120*120*(39+263)-8*8*39 : Int)%529=460 /\
    (2*114*114*(39+263)-20*20*39 : Int)%529=23 /\
    (2*97*97*(39+263)-54*54*39 : Int)%529=0 /\
    (2*91*91*(39+263)-66*66*39 : Int)%529=483 /\
    460≠0 /\ 23≠0 /\ 483≠0 := by decide

end CubicObstructions114
