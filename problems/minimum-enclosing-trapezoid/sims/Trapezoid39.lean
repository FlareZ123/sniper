import Std

namespace Trapezoid39

-- Algebraic heart of the variable-offset sweep. The real proof uses the same
-- ordered-ring operations; this check instantiates them in exact rationals.
theorem offset_forward (r q c d s : Rat)
    (hr : 0 < r) (hq : 0 < q) (hc1 : -1 < c) (hc2 : c < 1)
    (hs1 : r + r*c + d*q <= s*q)
    (hs2 : r - r*c - d*q <= s*q) :
    0 < s + d*c := by
  have p1 := Rat.mul_pos hr (show 0 < 1+c by grind)
  have p2 := Rat.mul_pos hr (show 0 < 1-c by grind)
  have e1 : d*q < s*q := by grind
  have e2 : (-d)*q < s*q := by grind
  have h1 := (Rat.mul_lt_mul_right hq).mp e1
  have h2 := (Rat.mul_lt_mul_right hq).mp e2
  by_cases hd : 0 <= d
  · have h := Rat.mul_le_mul_of_nonneg_left (show -1 <= c by grind) hd
    grind
  · have hn : 0 <= -d := by grind
    have h := Rat.mul_le_mul_of_nonneg_left (show c <= 1 by grind) hn
    grind

-- The actual two support inequalities imply the claimed strict
-- contact-speed condition; no floating-point arithmetic enters the check.
theorem offset_dominates (r q c d s : Rat)
    (hr : 0 < r) (hq : 0 < q) (hc1 : -1 < c) (hc2 : c < 1)
    (hs1 : r + r*c + d*q <= s*q)
    (hs2 : r - r*c - d*q <= s*q) : d < s /\ -d < s := by
  have p1 := Rat.mul_pos hr (show 0 < 1+c by grind)
  have p2 := Rat.mul_pos hr (show 0 < 1-c by grind)
  have e1 : d*q < s*q := by grind
  have e2 : (-d)*q < s*q := by grind
  exact ⟨(Rat.mul_lt_mul_right hq).mp e1, (Rat.mul_lt_mul_right hq).mp e2⟩

abbrev Pt := Rat × Rat

def P : List Pt := [(0,0),(1,0),(2,2),(2,3),(0,1)]
def edges (p : List Pt) : List (Pt × Pt) := p.zip (p.drop 1 ++ p.take 1)
def dot (a b : Pt) : Rat := a.1*b.1 + a.2*b.2
def J (a : Pt) : Pt := (-a.2,a.1)
def sub (a b : Pt) : Pt := (a.1-b.1,a.2-b.2)
def normal (e : Pt × Pt) : Pt := J (sub e.2 e.1)
def minList (xs : List Rat) : Rat := xs.foldl min (xs.headD 0)
def maxList (xs : List Rat) : Rat := xs.foldl max (xs.headD 0)
def rangeOf (xs : List Rat) : Rat := maxList xs - minList xs

def sectionValue (w : Pt) (mid : Rat) (e : Pt × Pt) : Option Rat :=
  let a := dot w e.1
  let b := dot w e.2
  let x := dot (J w) e.1
  let y := dot (J w) e.2
  if a = mid then some x
  else if (a < mid ∧ mid < b) ∨ (b < mid ∧ mid < a) then
    some (x+(y-x)*(mid-a)/(b-a))
  else none

def area (p : List Pt) (w : Pt) : Rat :=
  let proj := p.map (dot w)
  let mid := (maxList proj + minList proj)/2
  let sec := (edges p).filterMap (sectionValue w mid)
  rangeOf proj * rangeOf sec / dot w w

-- Each edge's nonincident vertices lie strictly on its interior side.
def strictConvex (p : List Pt) : Bool :=
  (edges p).all fun e => p.all fun v =>
    if v = e.1 ∨ v = e.2 then true else decide (0 < dot (normal e) (sub v e.1))

theorem polygon_is_strictly_convex : strictConvex P = true := by decide +kernel

theorem better_direction : area P (1,2) = 56/15 := by decide +kernel

theorem exhaustive_flush_areas : (edges P).map (fun e => area P (normal e)) =
    [15/4,15/4,4,4,4] := by decide +kernel

theorem no_flush_direction_optimal : (edges P).all (fun e =>
    decide (area P (1,2) < area P (normal e))) = true := by decide +kernel

-- Numerator identities certify the algebraic minima, independently of
-- differentiation or symbolic optimization software.
theorem positive_chart_square (z : Rat) :
    let n := (3*z+2)*(5*z+4)
    let d := 2*(z+1)*(2*z+1)
    (n-2*d)*(n-2*d)-3*d*d = (z*z-2*z-2)*(z*z-2*z-2) := by
  dsimp
  grind

theorem negative_chart_square (z : Rat) :
    let n := (z+2)*(3*z+4)
    let d := 2*(z+1)
    (n-2*d)*(n-2*d)-3*d*d = (3*z*z+6*z+2)*(3*z*z+6*z+2) := by
  dsimp
  grind

-- Four other interval lower bounds after clearing positive denominators.
theorem leftmost_gap (z : Rat) :
    4*((3*z+1)*(5*z+3))-15*(2*(z+1)*(2*z+1)) = -34*z-18 := by grind

theorem left_middle_gap (z : Rat) :
    4*((3*z+1)*(7*z+3))-16*(2*z*(2*z+1)) = 4*(5*z+3)*(z+1) := by grind

theorem third_gap (z : Rat) :
    (z-3)*(z-1)-4*(-2*z) = (z+1)*(z+3) := by grind

theorem fourth_gap (z : Rat) :
    4*(-(z-1)*(z+3))-15*(2*(z+1)) = -2*(z+9)*(2*z+1) := by grind

theorem positive_numerator (z : Rat) :
    (3*z+2)*(5*z+4)-2*(2*(z+1)*(2*z+1)) = 7*z*z+10*z+4 := by grind

theorem negative_numerator (z : Rat) :
    (z+2)*(3*z+4)-2*(2*(z+1)) = 3*(z+1)*(z+1)+1 := by grind

#print axioms offset_forward
#print axioms offset_dominates
#print axioms polygon_is_strictly_convex
#print axioms better_direction
#print axioms exhaustive_flush_areas
#print axioms no_flush_direction_optimal
#print axioms positive_chart_square
#print axioms negative_chart_square
#print axioms leftmost_gap
#print axioms left_middle_gap
#print axioms third_gap
#print axioms fourth_gap
#print axioms positive_numerator
#print axioms negative_numerator

end Trapezoid39
