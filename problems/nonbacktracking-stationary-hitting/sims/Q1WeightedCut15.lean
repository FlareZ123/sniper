import Std
set_option autoImplicit false
set_option warningAsError true
namespace Q1WeightedCut15

theorem alt_margin (r q : Rat) (h : r < q) : r * (1-q) < (1-r)*q := by grind

theorem two_port_cross (d : Rat) :
    6*(2*d/3-1) - (6-d)*(d-1) = d*(d-3) := by grind

theorem split_energy_unit (s j : Rat) :
    s*(1-j)*(1-j)+(1-s)*j*j = s*(1-s)+(j-s)*(j-s) := by grind

theorem high_degree_margin (d k : Rat) (hd : 9 ≤ d) (hk : k ≤ d-1) :
    8*(k-1) ≤ (d-2)*(d-1) := by
  have h : 0 ≤ (d-2)*(d-9) := Rat.mul_nonneg (by grind) (by grind)
  grind

def gate (d k i j x y : Rat) : Rat :=
  (1-i*x-j*y)^2-(x+y)*(k-1-i*i*x-j*j*y)/(d-2)

def dxGate (_d k i j x y : Rat) : Rat :=
  k-1-2*i*i*x-(i*i+j*j)*y

def dyGate (_d k i j x y : Rat) : Rat :=
  k-1-2*j*j*y-(i*i+j*j)*x

def row (d k i j x y f : Rat) : Bool :=
  decide (gate d k i j x y = f ∧ 0 ≤ f ∧ 0 ≤ dxGate d k i j x y ∧
    0 ≤ dyGate d k i j x y ∧ i*x+j*y ≤ 1)

theorem small_gate_table :
    row 5 4 0 0 (1/4) (1/4) (1/2) = true ∧
    row 5 4 0 1 (1/4) (1/4) (5/48) = true ∧
    row 5 4 0 2 (1/4) (1/5) (3/100) = true ∧
    row 6 5 0 0 (1/5) (1/5) (3/5) = true ∧
    row 6 5 0 1 (1/5) (1/5) (13/50) = true ∧
    row 6 5 0 2 (1/5) (1/5) (1/25) = true ∧
    row 6 5 1 1 (1/5) (1/5) 0 = true ∧
    row 7 6 0 0 (1/6) (1/6) (2/3) = true ∧
    row 7 6 0 1 (1/6) (1/6) (67/180) = true ∧
    row 7 6 0 2 (1/6) (1/6) (7/45) = true ∧
    row 7 6 1 1 (1/6) (1/6) (2/15) = true ∧
    row 7 6 0 3 (1/6) (1/7) (71/735) = true := by
  simp only [row, gate, dxGate, dyGate]
  repeat' apply And.intro
  all_goals grind

theorem three_cut_constants :
    (23:Rat)/32 + 2/7 = 225/224 ∧ (225:Rat)/224 > 1 ∧
    (1:Rat)/4 - 1/12 = 1/6 := by grind

theorem degree8_margin : (1-(3:Rat)/7)^2 > 2/7 := by grind

def e2 (a b : Rat) : Rat := 6*a*a+8*a*b+6*b*b-6*a-6*b+3

def e3 (a b : Rat) : Rat := 18*a*a+36*a*b+32*b*b-(27/2)*a-18*b+5

theorem e2_x (a b : Rat) :
    e2 a b+(a+b)*(12*a+8*b-6) =
    14*(a+b-3/7)^2+3/7+4*a*a := by
  unfold e2
  grind

theorem e2_y (a b : Rat) :
    e2 a b+(a+b)*(8*a+12*b-6) =
    14*(a+b-3/7)^2+3/7+4*b*b := by
  unfold e2
  grind

theorem e3_x (a b : Rat) :
    e3 a b+(a+b)*(36*a+36*b-27/2) =
    54*(a+b-7/24)^2+13/32+(9/2)*a+14*b*b := by
  unfold e3
  grind

theorem e3_y (a b : Rat) :
    e3 a b+(a+b)*(36*a+64*b-18) =
    54*(a+b-7/24)^2+14*(b-9/56)^2+5/112+28*(a+b)*b := by
  unfold e3
  grind

theorem e2_corner : ((1/5+1/5:Rat)*e2 (1/5) (1/5)) = 14/25 := by unfold e2; grind

theorem e3_corner : ((1/7+1/7:Rat)*e3 (1/7) (1/7)) = 221/343 := by unfold e3; grind

#print axioms alt_margin
#print axioms two_port_cross
#print axioms split_energy_unit
#print axioms high_degree_margin
#print axioms small_gate_table
#print axioms three_cut_constants
#print axioms degree8_margin
#print axioms e2_x
#print axioms e2_y
#print axioms e3_x
#print axioms e3_y
#print axioms e2_corner
#print axioms e3_corner
end Q1WeightedCut15
