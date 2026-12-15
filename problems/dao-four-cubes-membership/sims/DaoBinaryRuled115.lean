import Lean

namespace DaoBinaryRuled115

-- All declarations below check scalar implications of the manuscript's
-- geometric estimates. They do not formalize the geometry or the local ideals.
theorem s_linear_saving (k sj aj b save : Int)
    (h : sj = 3*k) (hb : b <= sj+aj) (hs : 2*aj <= save) :
    2*b-save <= 6*k := by omega

theorem s2_middle (k j b save : Int)
    (_h : k < j) (h' : j < 2*k) (hb : b <= 2*j) (hs : j <= save) :
    2*b-save <= 6*k := by omega

theorem enough_saving (k b save : Int) (hb : b <= 4*k) (hs : 2*k <= save) :
    2*b-save <= 6*k := by omega

theorem s5_low (k j b save : Int)
    (h : 3*j < 2*k) (hj : 0 <= j) (hb : b <= 5*j) (hs : 3*j <= save) :
    2*b-save <= 6*k := by omega

theorem s6_low (k j b save : Int)
    (h : 2*j < k) (hb : b <= 6*j) (hs : 3*j <= save) (hk : 0 <= k) :
    2*b-save <= 6*k := by omega

theorem s6_middle (k j b save : Int)
    (h : k <= 2*j) (_h' : 3*j <= 2*k) (hb : b <= 4*k)
    (hs : 3*j + min j (k-j) <= save) : 2*b-save <= 6*k := by omega

theorem s7_low (k j b save : Int)
    (h : 5*j < 2*k) (hb : b <= 7*j) (hs : 3*j <= save) (hk : 0 <= k) :
    2*b-save <= 6*k := by omega

theorem s7_middle (k j b save : Int)
    (h : 2*k <= 5*j) (h' : 3*j <= 2*k) (hb : b <= 4*k)
    (hs : 3*j + 2*min j (k-j) <= save) : 2*b-save <= 6*k := by omega

theorem strict_low_degree (e b : Int) (he : e <= 3) (hb : b <= 4*e) :
    0 < 24+e-2*b := by omega

theorem strict_quartic (b : Int) (h : b <= 13) : 0 < 28-2*b := by omega

theorem enough_simple_sextic_fiber : (9:Int)*6-3*(6-2)-1 > 40 := by decide

theorem enough_simple_septic_fiber : (9:Int)*7-2*(7-2) > 50 := by decide

theorem cross_partition (d : Int) : 3*(d-2)+1 < 3*d := by omega

theorem off_intersection_even (a n : Int)
    (h : a = 6-2*n) (ha : 0 <= a) (ha' : a <= 1) : a = 0 := by omega

theorem off_intersection_odd (n : Int) : Not (7-2*n = 0) := by omega

theorem conic_degree_conflict (deg mults : Int)
    (h : 3*deg = 192-mults) (hm : mults <= 84) : Not (deg = 33) := by omega

theorem profile_multiplicity_totals :
    (3*4+2)*6 = (84:Int) ∧ (3*3+1+4)*6 = 84 ∧ (3*2+2*4)*6 = 84 := by decide

theorem section_degree : (7:Int)*3+4-14 = 11 := by decide

#print axioms s_linear_saving
#print axioms s2_middle
#print axioms enough_saving
#print axioms s5_low
#print axioms s6_low
#print axioms s6_middle
#print axioms s7_low
#print axioms s7_middle
#print axioms strict_low_degree
#print axioms strict_quartic
#print axioms enough_simple_sextic_fiber
#print axioms enough_simple_septic_fiber
#print axioms cross_partition
#print axioms off_intersection_even
#print axioms off_intersection_odd
#print axioms conic_degree_conflict
#print axioms profile_multiplicity_totals
#print axioms section_degree
end DaoBinaryRuled115
