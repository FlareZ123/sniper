import Std
set_option maxHeartbeats 0
set_option maxRecDepth 8192
namespace TomoThree30

-- A double on a graph line through all seven light slices violates the cap.
-- If the double is itself a light point, a marked equality adds a further unit.
theorem forced_graph (heavy mass d : Nat) (hh : heavy <= 1)
    (lower : 8 + heavy <= mass) (cap : mass <= 8)
    (mark : mass = 8 -> 2 <= d) (extra : 7 + heavy + d <= mass) : False := by
  have h : mass = 8 := by omega
  have hd := mark h
  omega

-- Each of the three cover points is incident with at most three directions.
-- Seven directions, each demanding multiplicity at least two, are impossible.
theorem light_double (a b c : Nat) (ha : a <= 3) (hb : b <= 3)
    (hc : c <= 3) (need : 14 <= a+b+c) : False := by omega

-- The nine-line profile with one triple parallel class has at most nine
-- triple points, each available in at most two of the seven rows.
theorem nine_triple (n occ : Nat) (hn : n <= 9)
    (ho : occ <= 2*n) (need : 21 <= occ) : False := by omega

-- With two double parallel classes, there are at most 11 triple points,
-- at most four of them capable of occurring twice.
theorem nine_double (n m occ : Nat) (pairs : 3*n <= 34)
    (hm : m <= 4) (ho : occ <= n+m) (need : 21 <= occ) : False := by omega

-- Eight lines and one double parallel class: saturation forces six triple
-- points on the parallel lines and eight in total.
theorem eight_saturation (n m occ : Nat) (pairs : 3*n <= 27)
    (hm : m <= 6) (ho : occ <= n+m) (need : 14 <= occ)
    (complete : n = 9 -> m = 6) (cycle : m = 6 -> n <= 8) :
    n = 8 ∧ m = 6 := by
  have h : 5 <= m := by omega
  by_cases h5 : m = 5
  · have hn : n = 9 := by omega
    have := complete hn
    omega
  · have h6 : m = 6 := by omega
    have := cycle h6
    exact ⟨by omega, h6⟩

-- An affine map over F17 cannot induce a 3-cycle. This is literal
-- finite field arithmetic, including all x,a,b, not an external oracle.
def af (a b x : Fin 17) : Fin 17 := a*x+b
theorem no_affine_three_cycle (a b x : Fin 17)
    (h : af a b (af a b (af a b x)) = x) : af a b x = x := by
  revert a b x
  decide

end TomoThree30
#print axioms TomoThree30.forced_graph
#print axioms TomoThree30.light_double
#print axioms TomoThree30.nine_triple
#print axioms TomoThree30.nine_double
#print axioms TomoThree30.eight_saturation
#print axioms TomoThree30.no_affine_three_cycle
