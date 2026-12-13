import Lean
open Lean.Grind
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace QuarticRankOne41
variable {R : Type} [CommRing R]

-- Four repeated line positions and one outlier. The two pairing switches
-- yield the two annihilations, without cancelling a factor of the ring.
theorem repeatedLine (E x k : R)
    (h : E*(2*x)*(2*x+2*k)=E*(2*x+k)^2) : E*k^2=0 := by grind

theorem outlierSwitch (E x k s : R) (h1 : E*k^2=0)
    (h2 : E*(2*x+k)*(2*x+k+s)=E*(2*x+s)*(2*x+2*k)) : E*k*s=0 := by grind

theorem swapCubic (E x k s : R) (h1 : E*k^2=0) :
    E*(2*x+k)*(2*x+k+s)-E*(2*x+k)*(2*x+s)=2*E*k*x := by grind

theorem nonzeroContraction (E x k : R) (h1 : E*k^2=0)
    (h : Not (E*k*(2*x+k)^2 = 0)) : Not (E*k*x^2 = 0) := by grind

-- Central difference of an even quartic with rank-one cubic contraction.
theorem centralDifference (a b c d e f x y : R) :
    (a*(x+1)^4+b*y^4+c*(x+1)^2+d*(x+1)*y+e*y^2+f)-
      (a*(x-1)^4+b*y^4+c*(x-1)^2+d*(x-1)*y+e*y^2+f) =
    8*a*x^3+(8*a+4*c)*x+2*d*y := by grind

-- The root set of X^3+X in F5, and the shifted nonzero fourth powers.
def cubePlus (x : Nat) : Nat := (x^3+x)%5
theorem cubicRoots : ((List.range 5).filter (fun x => cubePlus x == 0)) = [0,2,3] := by decide
theorem shiftedRoots : ([0,2,3] : List Nat).all (fun x => (x+1)^4%5 == 1 && (x+4)^4%5 == 1) = true := by decide
theorem fourthIndicator : (List.range 5).all (fun x => x^4%5 == (if x == 0 then 0 else 1)) = true := by decide

-- Odd product of six signs gives signed half-sums exactly 0, +/-2 mod 5.
def negCount (n : Nat) : Nat := n%2 + n/2%2 + n/4%2 + n/8%2 + n/16%2 + n/32%2

def halfSum (n : Nat) : Nat := ((6+15-2*negCount n)*3)%5

theorem oddSix : ((List.range 64).filter (fun n => negCount n%2==1)).all
    (fun n => ([0,2,3] : List Nat).contains (halfSum n)) = true := by decide

def delta (x : Nat) : Nat := if x%5==0 then 1 else 0
-- Sum of -a*delta_x + b*delta_y along x-axis is -a, independent of y.
def axisSum (a b x y : Nat) : Nat :=
    ((List.range 5).foldl (fun s t => s+4*a*delta (x+t)+b*delta y) 0)%5

theorem axisNonzero : (List.range 4).all (fun a => (List.range 5).all (fun b =>
    (List.range 5).all (fun x => (List.range 5).all (fun y => axisSum (a+1) b x y == 4*(a+1)%5)))) = true := by decide

-- Direct covering-radius lower bound: six binary labels in a hyperplane
-- outside one line, with eleven zero binary columns.
def wt (m : Nat) : Nat := m%2 + m/2%2 + m/4%2 + m/8%2

def sixOutside (w : Nat) : List Nat := (List.range 12).map (fun i => i+4) |>.filter (fun g => wt (w &&& g)%2==0)

def rowWeight (w : Nat) (s : List Nat) : Nat := (s.filter (fun g => wt (w &&& g)%2==1)).length

theorem sixHyperplaneRadius : ((List.range 16).filter (fun w => (sixOutside w).length==6)).all
    (fun w => (List.range 16).all (fun v => rowWeight v (sixOutside w)<=4)) = true := by decide

theorem radiusContradiction : 11+6-4 > 3*(5-1) := by decide

#print axioms repeatedLine
#print axioms outlierSwitch
#print axioms swapCubic
#print axioms nonzeroContraction
#print axioms centralDifference
#print axioms cubicRoots
#print axioms shiftedRoots
#print axioms fourthIndicator
#print axioms oddSix
#print axioms axisNonzero
#print axioms sixHyperplaneRadius
#print axioms radiusContradiction
end QuarticRankOne41
