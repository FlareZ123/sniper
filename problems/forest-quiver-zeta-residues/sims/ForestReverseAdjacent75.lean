import Std

namespace ForestReverseAdjacent75

-- Two exceptional suffixes cannot both consume a single 242-mass
-- block or the entire <=242 zero-mass budget.
theorem exceptional_pair (A cap : Int) (hA : 121 < A)
    (hc : cap ≤ 242) (h : 2*A ≤ cap) : False := by omega

-- P=6 and a=1 cannot pay both maximum leaf cuts and the source
-- block cut of mass 242: the pole bound g-1 is then at most six.
theorem six_one_max (D d e a : Int) (ha : a ≤ 1) (he : 3 ≤ e)
    (hd : d ≤ 6+a-1) (hD : 4 ≤ D) (h : D=d-e) : False := by omega

theorem adjacent_cut_mass (A m : Int) (hA : 0 < A) (hA' : A ≤ 242)
    (hm : A+1 ≤ m) (hm' : m ≤ 725-A) : 0 < m ∧ m < 726 := by omega

-- Clearing the unit denominator of the adjacent attachment transfer.
theorem adjacent_equation {R : Type} [Lean.Grind.CommRing R]
    (F G C Y : R) : F*(1-Y)+G*(1-C*Y)=F+G-Y*(F+C*G) := by grind

-- Opposite tail cut exponent: if e=M*l-m then e'=4719-e.
theorem opposite_tail (m l : Int) :
    1089*(5-l)-(726-m)=4719-(1089*l-m) := by omega

end ForestReverseAdjacent75
#print axioms ForestReverseAdjacent75.exceptional_pair
#print axioms ForestReverseAdjacent75.six_one_max
#print axioms ForestReverseAdjacent75.adjacent_cut_mass
#print axioms ForestReverseAdjacent75.adjacent_equation
#print axioms ForestReverseAdjacent75.opposite_tail
