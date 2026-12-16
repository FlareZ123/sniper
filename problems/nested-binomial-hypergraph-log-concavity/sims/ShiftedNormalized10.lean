import Std

-- The strict-gap Bernoulli algebra, with denominators cleared.
theorem bernoulli_gap_identity (x y q : Int) :
    (x+y)^2 * q + (1-q)^2*x*y = (x+q*y)*(q*x+y) := by
  grind

theorem degree_elevation_identity (s r : Int) :
    (s+1-r)*(s-1+r) + (1-r)^2 = s^2 := by
  grind

theorem gap_reciprocal_identity (u : Int) :
    4*u-u*u = u*(4-u) := by
  grind

def thresholdOK (t d : Nat) : Bool :=
  8 <= t && 8*(d-1)*(t+18) <= 3*t*t && 8*(d-1)*(3*d*d+7) <= 7*t*t

def thresholds : List Nat := [14,18,22,26,34,40,48,58,66,76]

theorem threshold_schedule :
    ((List.range 10).zip thresholds).all (fun (i,t) => thresholdOK t (i+3)) = true := by decide +kernel

theorem threshold_minimal :
    ((List.range 10).zip thresholds).all (fun (i,t) => !(thresholdOK (t-2) (i+3))) = true := by decide +kernel

#print axioms bernoulli_gap_identity
#print axioms degree_elevation_identity
#print axioms gap_reciprocal_identity
#print axioms threshold_schedule
#print axioms threshold_minimal
