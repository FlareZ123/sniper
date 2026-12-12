import Std
namespace MatchingEntropyStar105
set_option exponentiation.threshold 512

-- Exact integer power comparisons, avoiding floating-point logarithms.
theorem c3_upper_exact : (3 : Nat)^31 * 2^84 < 3^84 := by decide
theorem c3_lower_exact : (3 : Nat)^3 * 2^8 > 3^8 := by decide
theorem c4_upper_exact : (3 : Nat)^135 < 4^107 := by decide
theorem c5_upper_exact : (5 : Nat)^61 * 4^440 < 5^440 := by decide

-- Integer cross products for the rational identities in the manuscript.
theorem degree_bounds : (45 : Nat)*1550 ≤ 2503*28 ∧ (110 : Nat)*620 ≤ 1119*61 := by decide
theorem star_weight : (0 : Nat)*20 < 9*1 ∧ (9 : Nat)*1 < 1*20 := by decide
theorem thresholds : (39 : Nat)*50 = 39*50 ∧ (97 : Nat)*100 = 97*100 ∧ (29 : Nat)*25 = 29*25 ∧ (27 : Nat)*20 = 27*20 := by decide
theorem slopes : (0 : Nat)*355262502335 < 8510641953*1 ∧ (8510641953 : Nat)*720613595 < 19446546*355262502335 ∧ (19446546 : Nat)*504985 < 15498*720613595 ∧ (15498 : Nat)*85 < 3*504985 := by decide
theorem intercepts : (0 : Nat)*1 ≤ 0*1 ∧ (0 : Nat)*77690 ≤ 279*1 ∧ (279 : Nat)*1441227190 ≤ 10353783*77690 ∧ (10353783 : Nat)*24500862230 ≤ 262134729*1441227190 := by decide
theorem trace0 : (84 : Nat)*31+9*31=3*31*31 := by decide
theorem trace1 : (3271629 : Nat)*1204195+340956*1204195=3*1204195*1204195 := by decide
theorem trace2 : (60852509253 : Nat)*22339021445+6164555082*22339021445=3*22339021445*22339021445 := by decide
theorem trace3 : (1037162390259 : Nat)*379763364565+102127703436*379763364565=3*379763364565*379763364565 := by decide
theorem junction1 : ((0 : Nat)*4250+117*1)*77690*971125=(279*971125+23247*77690)*1*4250 := by decide
theorem junction2 : ((279 : Nat)*25249250+751653*77690)*1441227190*36030679750=(10353783*36030679750+943157481*1441227190)*77690*25249250 := by decide
theorem junction3 : ((10353783 : Nat)*18015339875+563949834*1441227190)*24500862230*306260777875=(262134729*306260777875+8510641953*24500862230)*1441227190*18015339875 := by decide
theorem final_bound : (307900500489771 : Nat)*500 < 699*220262751447700 := by decide
theorem all_order : (4 : Nat)*500 < 699*3 ∧ (699 : Nat)*193 < 282*500 := by decide
theorem low_marginal_gap : (4 : Nat)*31 < 42*3 ∧ (10 : Nat)*31 > 9*31 := by decide
theorem missing_degree (degree : Nat) (h : 4 ≤ degree) (h' : degree ≤ 5) : 5-degree ≤ 1 := by omega
#print axioms c3_upper_exact
#print axioms c3_lower_exact
#print axioms c4_upper_exact
#print axioms c5_upper_exact
#print axioms degree_bounds
#print axioms star_weight
#print axioms thresholds
#print axioms slopes
#print axioms intercepts
#print axioms trace0
#print axioms trace1
#print axioms trace2
#print axioms trace3
#print axioms junction1
#print axioms junction2
#print axioms junction3
#print axioms final_bound
#print axioms all_order
#print axioms low_marginal_gap
#print axioms missing_degree
end MatchingEntropyStar105
