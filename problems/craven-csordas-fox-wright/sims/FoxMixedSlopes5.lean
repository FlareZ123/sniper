import Lean
open Lean.Grind

/- Exact rational certificate for the continuous extreme mixed-slope strip.
   The transcendental estimates and complex analysis are proved in the manuscript. -/
namespace FoxMixedSlopes5

def powRat (x : Rat) (n : Nat) : Rat := x^n

def fact (n : Nat) : Nat := (List.range n).foldl (fun x i => x*(i+1)) 1

def logUpper (y : Rat) (n : Nat := 12) : Rat :=
  let t := (y-1)/(y+1)
  2 * ((List.range n).foldl (fun s i => s + powRat t (2*i+1) / (2*i+1 : Nat)) 0
       + powRat t (2*n+1) / ((2*n+1 : Nat) * (1-t*t)))

def expUpper (x : Rat) : Rat :=
  (List.range 11).foldl (fun s i => s + powRat x i / (fact i : Nat)) 0
  + 2 * powRat x 11 / (fact 11 : Nat)

def decayUpper (x : Rat) : Rat :=
  1/((List.range 17).foldl (fun s i => s + powRat x i / (fact i : Nat)) 0)

def factor : Rat := 1171/1000

def kappaUpper (hi : Rat) : Rat := min 3 (18/(9-2*hi))

def totalUpper (k : Rat) : Rat := factor*(99/70+5/14*(k-2))-1

def weightedIntegralUpper (k : Rat) : Rat :=
  let w := 1/k
  (1/2+w)*logUpper k-1+w-(23/40)*w+(5/6)*w^2-(7/18)*w^3+(9/32)*w^4

def weightedUpper (k : Rat) : Rat := factor*expUpper (weightedIntegralUpper k)-1

def boundsOK (k lo cut : Rat) : Bool :=
  let T := totalUpper k
  let I := weightedIntegralUpper k
  let S1 := weightedUpper k
  let S := S1+(T-S1)*decayUpper lo
  let C := cut*decayUpper lo
  let rhs := (1+S)/8+(1+T)*C
  decide (2 <= k ∧ k <= 3 ∧ 0 <= lo ∧ 0 <= cut ∧
          0 <= I ∧ I <= 1/2 ∧ 0 <= S1 ∧ S1 <= T ∧
          0 <= S ∧ 0 <= C ∧
          1/2-S^2-rhs^2 > 1/100)

def rowOK (i : Nat) : Bool :=
  let lo : Rat := (i : Rat)/40
  let hi : Rat := ((i+1 : Nat) : Rat)/40
  let k := kappaUpper hi
  boundsOK k lo (max ((k-2)/2) (3*hi/10))

-- B factor for the signed small-slope correction.
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem factorMargin : (11/10 : Rat)*expUpper (11/50) < factor^2 := by decide +kernel

-- All contiguous cells from P=0 to P=2, plus a separate unbounded tail.
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem allCells : (List.range 80).all rowOK = true := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem unboundedTail : boundsOK 3 2 (3/5) = true := by decide +kernel

-- Algebra for the uniform lower bound U-S sqrt(2U^2-1).
theorem squareIdentity (u v s : Rat) (h : v*v=2*u*u-1) :
    2*((u-s*v)*(u-s*v)-(1/2-s*s)) = (v-2*s*u)*(v-2*s*u) := by grind

-- Rational tangent upper bound for sqrt(kappa), verified uniformly.
theorem sqrtTangent (k r : Rat) (hk : 2 <= k) (hs : r*r=k) :
    r <= 99/70+5/14*(k-2) := by
  have hu : 0 < (99/70 : Rat)+5/14*(k-2) := by grind
  have hsq : 0 <= (k-2)*(k-2) := Rat.mul_nonneg (by grind) (by grind)
  by_cases hn : r <= 99/70+5/14*(k-2)
  · exact hn
  · have h1 : 0 < r-(99/70+5/14*(k-2)) := by grind
    have h2 : 0 < r+(99/70+5/14*(k-2)) := by grind
    have hp := Rat.mul_pos h1 h2
    grind

-- Exact density error margin after pairing the fractional Laplace measures.
theorem densityMargin :
    ((100/97 : Rat)/3)^2*(12/25)/(5:Rat) < (1/8 : Rat)^2 ∧
    (1/4 : Rat)^2/(4*(25/48)) <= 3/100 := by decide +kernel

-- Elementary scalar inputs to the log-Gamma Taylor bound.
theorem gammaConstantMargin : (7381/2520 : Rat) - 2303/1000 - 1/20 > 23/40 := by decide +kernel

theorem zetaMargins : (22/7 : Rat)^2/6 < 5/3 ∧
    (1 : Rat)+1/8+1/27+1/64 > 7/6 ∧
    (1 : Rat)+1/16+1/24 < 9/8 := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem logTenUpper : logUpper 10 30 < 2303/1000 := by decide +kernel

-- The exact identity behind the kappa bound P >= 9(kappa-2)/(2kappa).
theorem kappaAlgebra (p k : Rat) (h : 9*(k-2) <= 2*k*p) : k*(9-2*p) <= 18 := by grind

-- Uniform small-slope estimates used in the Gamma and cut norms.
theorem smallSlopeBound (a b delta : Rat) (ha : 1 <= a) (hb : b <= 1/5) (hd : 1 <= delta) :
    a+b+delta <= (11/10)*(a+delta) := by grind

theorem cutBound (k h : Rat) (hk : 2 <= k) (hh : 5/6 <= h) : 5/3 <= k*h := by
  have hp := Rat.mul_nonneg (show 0 <= k-2 by grind) (show 0 <= h-5/6 by grind)
  grind

#print axioms factorMargin
#print axioms allCells
#print axioms unboundedTail
#print axioms squareIdentity
#print axioms sqrtTangent
#print axioms densityMargin
#print axioms gammaConstantMargin
#print axioms zetaMargins
#print axioms logTenUpper
#print axioms kappaAlgebra
#print axioms smallSlopeBound
#print axioms cutBound
end FoxMixedSlopes5
