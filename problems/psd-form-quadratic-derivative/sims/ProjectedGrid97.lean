import Std

abbrev Q := Rat

-- Coefficient order R^3,T^3,R^2 T,R T^2,C^2,D^2,CD.
def mixed (c2 d2 cd : Q) : List Q :=
  [(11-2*c2)/32,(11-2*d2)/32,45/16,45/16,
   (4*c2-2)/32,(4*d2-2)/32,5*cd/4]

def pureX (c2 : Q) : List Q :=
  [(11-2*c2)/32,0,0,0,(4*c2-2)/32,0,0]

def pureY (c2 : Q) : List Q :=
  [0,(11-2*c2)/32,0,0,0,(4*c2-2)/32,0]

def scale (r : Q) (v : List Q) := v.map (r * .)
def plus (v w : List Q) := List.zipWith (· + ·) v w

def qa : List Q := [3/16,3/16,15/16,15/16,0,0,0]

def reserve (r : Q) := plus (scale 15 qa) (scale (-r) (mixed 1 1 1))

theorem sharp_triangle_reserve :
  reserve (9/4) = plus (scale (11/4) (mixed (9/11) (9/11) (-9/11)))
                    (plus (scale 4 (pureX 0)) (scale 4 (pureY 0))) := by decide_cbv

theorem interior_slack : (9:Q)/4 - 11/5 = 1/20 := by decide_cbv

theorem sharp_cost : (16:Q)/(1+9/4) = 64/13 := by decide_cbv

theorem projected_twenty_budget : (64:Q)/13 + 11 = 207/13 ∧ (207:Q)/13 < 16 := by
  constructor <;> decide_cbv

theorem open_neighborhood_budget : (16:Q)/(1+11/5) + 11 = 16 := by decide_cbv

theorem curve_budget : 2*3+9 = (15:Nat) ∧ 2*4+8 = (16:Nat) := by decide_cbv

theorem square_coeffs : mixed 1 1 1 = ([9/32,9/32,45/16,45/16,1/16,1/16,5/4] : List Q) := by decide_cbv

#print axioms sharp_triangle_reserve
#print axioms interior_slack
#print axioms sharp_cost
#print axioms projected_twenty_budget
#print axioms open_neighborhood_budget
#print axioms curve_budget
#print axioms square_coeffs
