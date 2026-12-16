import Std

namespace RationalDyckBoard49

-- Literal board and exact facet enumeration, with (x,y) coordinates.
def width : Nat -> Nat
  | 0 => 0 | 1 => 1 | 2 => 2 | 3 => 7 | 4 => 11
  | 5 => 12 | 6 => 15 | _ => 16

def interior : List (Nat × Nat) := (List.range 6).flatMap fun y0 =>
  (List.range (width (y0+1))).map fun x0 => (x0+1,y0+1)

def validGap (p q : Nat × Nat) : Bool :=
  p.1 < q.1 && p.2 < q.2 && (q.1 == p.1+1 || q.2 == p.2+1)

def mark (p q : Nat × Nat) : Nat := if q.1 == p.1+1 && q.2 == p.2+1 then 0 else 1

-- Enumerate exactly k interior vertices after p, followed by (16,7).
-- Each returned number counts non-diagonal predecessor gaps of the chosen
-- interior vertices; the final gap is deliberately not marked.
def restrictions (p : Nat × Nat) : Nat -> List Nat
  | 0 => if validGap p (16,7) then [0] else []
  | k+1 => interior.flatMap fun q =>
    if validGap p q then (restrictions q k).map fun j => j+mark p q else []

def row (k : Nat) : List Nat := (List.range (k+1)).map fun j =>
  ((restrictions (0,0) k).filter (· == j)).length

set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem exact_row : row 5 = [0,5,100,409,489,180] := by decide +kernel

-- Discriminant of a*x^4+b*x^3+c*x^2+d*x+e.
def disc4 (a b c d e : Int) : Int :=
  256*a^3*e^3-192*a^2*b*d*e^2-128*a^2*c^2*e^2+144*a^2*c*d^2*e-27*a^2*d^4+
  144*a*b^2*c*e^2-6*a*b^2*d^2*e-80*a*b*c^2*d*e+18*a*b*c*d^3+16*a*c^4*e-4*a*c^3*d^2-
  27*b^4*e^2+18*b^3*c*d*e-4*b^3*d^3-4*b^2*c^3*e+b^2*c^2*d^2

theorem discriminant_exact : disc4 180 489 409 100 5 = -78575611455 := by decide
theorem discriminant_negative : disc4 180 489 409 100 5 < 0 := by decide

#print axioms exact_row
#print axioms discriminant_exact
#print axioms discriminant_negative
end RationalDyckBoard49
