import Std
set_option linter.constructorNameAsVariable false

inductive Branch where
  | n | a | b
  deriving DecidableEq, Repr

def signedRadius (b : Branch) (r : Rat) : Rat :=
  match b with
  | .n => -r
  | .a => r
  | .b => r

def merge (b c : Branch) (x y : Rat) : Branch × Rat :=
  if b = c then (b,x+y) else if y ≤ x then (b,x-y) else (c,y-x)

def signedPoint (p : Branch × Rat) : Rat := signedRadius p.1 p.2

-- x,y are the two nonnegative weighted masses in one coordinate.
theorem mergeConvex (b c : Branch) (x y : Rat) (hx : 0 ≤ x) (hy : 0 ≤ y) :
    signedPoint (merge b c x y) ≤ signedRadius b x + signedRadius c y := by
  by_cases h : y ≤ x <;> cases b <;> cases c <;>
    simp [merge, h, signedPoint, signedRadius] <;> grind

theorem conflictStrict (x y : Rat) (hx : 0 < x) (hy : 0 < y) :
    signedPoint (merge .a .b x y) < x+y := by
  by_cases h : y ≤ x <;> simp [merge, h, signedPoint, signedRadius] <;> grind

abbrev TripodPoint := Branch × Rat
abbrev Triple := TripodPoint × TripodPoint × TripodPoint

def midpoint (p q : TripodPoint) : TripodPoint := merge p.1 q.1 (p.2/2) (q.2/2)

def midpoint3 (p q : Triple) : Triple :=
  (midpoint p.1 q.1, midpoint p.2.1 q.2.1, midpoint p.2.2 q.2.2)

def potential (p : Triple) : Rat := signedPoint p.1 + signedPoint p.2.1 + signedPoint p.2.2

def p1 : Triple := ((.a,1),(.n,7),(.a,1))
def p2 : Triple := ((.b,1),(.a,1),(.n,7))
def p3 : Triple := ((.n,7),(.b,1),(.b,1))
def q1 : Triple := ((.n,1/7),(.n,25/7),(.n,9/7))
def q2 : Triple := ((.n,9/7),(.n,1/7),(.n,25/7))
def q3 : Triple := ((.n,25/7),(.n,9/7),(.n,1/7))

theorem equalPotential : potential p1 = -5 ∧ potential p2 = -5 ∧ potential p3 = -5 ∧ potential q1 = -5 := by decide +kernel

theorem cycle1 : midpoint3 p1 q2 = q1 := by decide +kernel
theorem cycle2 : midpoint3 p2 q3 = q2 := by decide +kernel
theorem cycle3 : midpoint3 p3 q1 = q3 := by decide +kernel
theorem fixedCycle : midpoint3 p1 (midpoint3 p2 (midpoint3 p3 q1)) = q1 := by decide +kernel

theorem initialStrict : potential (midpoint3 p1 p2) < -5 ∧ potential (midpoint3 p2 p3) < -5 ∧ potential (midpoint3 p3 p1) < -5 := by decide +kernel

#print axioms mergeConvex
#print axioms conflictStrict
#print axioms equalPotential
#print axioms cycle1
#print axioms cycle2
#print axioms cycle3
#print axioms fixedCycle
#print axioms initialStrict
