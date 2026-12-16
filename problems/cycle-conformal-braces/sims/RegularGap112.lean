import Lean

namespace RegularGap112

-- A path's internal A-minus-B count is -1, 0, or 1
-- according to the number of A endpoints.
def used (e : Int) : Int := 1 - e

def fits (d a b : Int) : Prop := -a <= d ∧ d <= b

-- Omit one port of each color in separate cycles, prescribing an AB segment.
theorem opposite_omissions (d : Int)
    (ha : fits (d - used 1) 1 0)
    (hb : fits (d - used 1) 0 1) : d = 0 := by
  simp [fits, used] at ha hb
  omega

-- A same-color segment with omission of that same color is then impossible.
theorem same_A (d : Int) (h : d = 0) : ¬ fits (d - used 2) 1 0 := by
  subst d
  simp [fits, used]

theorem same_B (d : Int) (h : d = 0) : ¬ fits (d - used 0) 0 1 := by
  subst d
  simp [fits, used]

-- In a t-1 full-component cut, choose a fixed omission allowing both AA and BB.
theorem full_components_mixed (d a b : Int)
    (hs : a+b=1) :
    ¬ (fits (d-used 2) a b ∧ fits (d-used 0) a b) := by
  unfold fits used
  omega

-- Hall forces all components to contribute >=1 if one cut color is a singleton.
theorem minority_one (t r d : Int) (hr : t-1 <= r) (hd : r <= d)
    (hs : d = t-2) : False := by omega

-- Three low columns (at most three incidences each) cannot occur in the
-- n-by-(n+1) graph with at most 2n missing incidences, n>=10.
theorem at_most_two_low (n m : Int) (hn : 10 <= n)
    (hl : 3*(n-3) <= m) (hm : m <= 2*n) : False := by omega

-- At most one low column (at most two incidences) for n-1 rows, one miss each.
theorem at_most_one_low (n m : Int) (hn : 10 <= n)
    (hl : 2*(n-1-2) <= m) (hm : m <= n-1) : False := by omega

-- If both minority ports are low, adding both back leaves >=n-5 shores;
-- the now-monochromatic cut of size n-1 cannot accommodate them.
theorem two_low_minority (n c : Int) (hn : 10 <= n) (hc : n-5 <= c)
    (hs : 2*c <= n-1) : False := by omega

-- At least four good rows remain when at most two low columns have <=3 neighbors.
theorem good_rows (n b : Int) (hn : 10 <= n) (hb : b <= 6) : 4 <= n-b := by omega

-- Closure threshold after deleting one column and restricting a special row.
theorem closure_two_misses (n dr dc : Int) (hr : n-2 <= dr) (hc : 3 <= dc) :
    n+1 <= dr+dc := by omega
theorem closure_one_miss (m dr dc : Int) (hr : m-1 <= dr) (hc : 2 <= dc) :
    m+1 <= dr+dc := by omega

-- In the monochromatic twin-class case, any separation of the suppressed torso
-- by at most two interior vertices would require too many disjoint port labels.
theorem twin_torso_three_connected (n z p q : Int) (hn : 10 <= n) (hz : z <= 2)
    (hp : n-2-z <= p) (hq : n-2-z <= q) (hs : p+q <= n) : False := by omega

-- All possible small relative-toughness obstructions have one of three sizes.
theorem toughness_cut_sizes (d z r : Int) (h0 : d-2 <= z) (h1 : z <= r) (h2 : r <= d) :
    z = d-2 ∨ z = d-1 ∨ z = d := by omega

-- From the prior bound k>=8 and the improved regular gap, d>=11.
theorem degree_frontier (d k : Int) (hk : 8 <= k) (hg : k <= d-3) : 11 <= d := by omega

#print axioms opposite_omissions
#print axioms same_A
#print axioms same_B
#print axioms full_components_mixed
#print axioms minority_one
#print axioms at_most_two_low
#print axioms at_most_one_low
#print axioms two_low_minority
#print axioms good_rows
#print axioms closure_two_misses
#print axioms closure_one_miss
#print axioms twin_torso_three_connected
#print axioms toughness_cut_sizes
#print axioms degree_frontier
end RegularGap112
