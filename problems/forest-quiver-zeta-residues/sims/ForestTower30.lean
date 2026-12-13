import Std.Tactic

set_option maxHeartbeats 0

-- a_i=l_i-s_i, where l increases from 1 to 4, s is a bit.
theorem negative_pair_mass (mi mj ai aj : Int)
    (hm1 : 1 <= mi) (hm2 : mi < mj) (hm3 : mj <= 725)
    (ha1 : -1 <= aj-ai) (ha2 : aj-ai <= 4)
    (hc : (1089*(aj-ai)-(mj-mi)) % 2420 = 1210) :
    aj-ai = -1 /\ mj-mi = 121 := by
  have h : aj-ai = -1 \/ aj-ai = 0 \/ aj-ai = 1 \/ aj-ai = 2 \/ aj-ai = 3 \/ aj-ai = 4 := by omega
  rcases h with h|h|h|h|h|h <;> omega

theorem reciprocal_pair_mass (mi mj ai aj : Int)
    (hm1 : 1 <= mi) (hm2 : mi < mj) (hm3 : mj <= 725)
    (ha1 : 0 <= ai) (ha2 : ai <= 4) (ha3 : 0 <= aj) (ha4 : aj <= 4)
    (hc : (1089*(ai+aj)-(mi+mj)) % 2420 = 1210) :
    (ai+aj) % 2 = 0 /\ mi+mj+121*(ai+aj) = 1210 := by
  have h : ai+aj = 0 \/ ai+aj = 1 \/ ai+aj = 2 \/ ai+aj = 3 \/ ai+aj = 4 \/ ai+aj = 5 \/ ai+aj = 6 \/ ai+aj = 7 \/ ai+aj = 8 := by omega
  rcases h with h|h|h|h|h|h|h|h|h <;> omega

theorem negative_pair_leaf_orientation (li lj si sj : Int)
    (hl : li <= lj) (hs1 : 0 <= si) (hs2 : si <= 1)
    (hs3 : 0 <= sj) (hs4 : sj <= 1)
    (h : (lj-sj)-(li-si) = -1) : li = lj /\ si = 0 /\ sj = 1 := by omega

-- A fivefold distribution uses five distinct masses in two residue classes.
theorem same_residue_gap (a b : Int) (h : a < b) (hm : a % 121 = b % 121) :
    b-a >= 121 := by omega

theorem five_mass_window (a b c d e r : Int)
    (hab : a < b) (hbc : b < c) (hcd : c < d) (hde : d < e)
    (ha : a % 121 = r \/ a % 121 = 121-r)
    (hb : b % 121 = r \/ b % 121 = 121-r)
    (hc : c % 121 = r \/ c % 121 = 121-r)
    (hd : d % 121 = r \/ d % 121 = 121-r)
    (he : e % 121 = r \/ e % 121 = 121-r) : e-a >= 242 := by
  rcases ha with ha|ha <;> rcases hb with hb|hb <;> rcases hc with hc|hc <;>
    rcases hd with hd|hd <;> rcases he with he|he <;> omega

theorem sibling_negative_impossible (s v i j : Int)
    (hs : 1 <= s) (hsv : s < v) (hv : v <= 119)
    (hi : 0 <= i) (hi' : i <= 1) (hj : 0 <= j) (hj' : j <= 1) :
    Not (((1089-s+1210*i)-(1089-v+1210*j)) % 2420 = 1210) := by
  have h1 : i = 0 \/ i = 1 := by omega
  have h2 : j = 0 \/ j = 1 := by omega
  rcases h1 with h1|h1 <;> rcases h2 with h2|h2 <;> omega

theorem sibling_reciprocal_impossible (s v i j : Int)
    (hs : 1 <= s) (hsv : s < v) (hv : v <= 119)
    (hi : 0 <= i) (hi' : i <= 1) (hj : 0 <= j) (hj' : j <= 1) :
    Not (((1089-s+1210*i)+(1089-v+1210*j)) % 2420 = 1210) := by
  have h1 : i = 0 \/ i = 1 := by omega
  have h2 : j = 0 \/ j = 1 := by omega
  rcases h1 with h1|h1 <;> rcases h2 with h2|h2 <;> omega

#print axioms negative_pair_mass
#print axioms reciprocal_pair_mass
#print axioms negative_pair_leaf_orientation
#print axioms five_mass_window
#print axioms sibling_negative_impossible
#print axioms sibling_reciprocal_impossible
