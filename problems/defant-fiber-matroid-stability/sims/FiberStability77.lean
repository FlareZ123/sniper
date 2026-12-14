import Std

/- Exact finite certificate for the explicit marked-forest fiber obstruction.
   The general stability theorem uses the analytic Grace-Walsh-Szego theorem;
   these declarations check its finite application and the algebraic core. -/
namespace FiberStability77

def pi : List Nat := [2,1,4,3,5,12,7,6,9,8,10,11,13,14,15]
def val (i : Nat) : Nat := pi[i-1]?.getD 0

def adoptable (a b : Nat) : Bool :=
  decide (0 < a ∧ a < b ∧ b < pi.length) &&
  (List.range (b-a)).all (fun j => decide (val (a+j+1) ≤ val b)) &&
  (List.range (b-a+1)).all (fun j => decide (val (a+j) < val (b+1)))

def left (b : Nat) : Nat := ((List.range (b-1)).map (·+1) |>.filter (fun a => adoptable a b)).head?.getD b

def intervals : List Nat := (List.range (pi.length-1)).map (fun b => left (b+1))
def descents : List Nat := ((List.range (pi.length-1)).map (·+1)).filter (fun b => decide (val b > val (b+1)))

theorem literal_perm : pi.length = 15 ∧ (List.range 15).all (fun n => pi.contains (n+1)) = true := by decide

theorem literal_intervals : intervals = [1,1,3,3,1,6,7,7,9,9,7,6,1,1] := by decide

theorem literal_descents : descents = [1,3,6,7,9] := by decide

abbrev Poly := List Int
def coeff (p : Poly) (k : Nat) : Int := p[k]?.getD 0
def sumI (xs : List Int) : Int := xs.foldl (·+·) 0
def trim (p : Poly) : Poly := (p.reverse.dropWhile (· == 0)).reverse
def add (p q : Poly) : Poly := trim ((List.range (max p.length q.length)).map (fun i => coeff p i + coeff q i))
def mul (p q : Poly) : Poly := trim ((List.range (p.length+q.length-1)).map fun i => sumI ((List.range (i+1)).map fun j => coeff p j * coeff q (i-j)))

-- Polynomial in size s, with coefficients polynomials in the tested variable t.
abbrev B := List Poly
def bcoeff (p : B) (k : Nat) : Poly := p[k]?.getD []
def bmul (p q : B) : B :=
  (List.range (p.length+q.length-1)).map fun i =>
    ((List.range (i+1)).map (fun j => mul (bcoeff p j) (bcoeff q (i-j)))).foldl add []

def node (capacity : Nat) (children : List B) (x y : Poly) : B :=
  (bmul (children.foldl bmul [[1]]) [[1],add x y,mul x y]).take (capacity+1)
def marked : B := [[1]]
def A : B := node 5 [node 2 [marked] [1] [1],node 2 [marked] [1] [1]] [1] [1]
def Bgroup : B := node 5 [node 2 [marked] [-1] [-1],node 2 [marked] [-1] [-1]] [-1] [-1]
def barrier : B := node 7 [marked,Bgroup] [2] [-2]
def F : B := bmul A barrier
def V : B := node 13 [A,barrier] [0,1] [3]
def W : B := node 14 [V] [0,1] [0,1]

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
theorem top_F : bcoeff F 12 = [144] ∧ bcoeff F 11 = [] ∧ bcoeff F 10 = [24] := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
theorem literal_witness : bcoeff W 14 = [0,864,432,72] := by decide

theorem discriminant : (6 : Int)^2 - 4*12 = -12 := by decide

theorem scaled_star_delta (n : Int) : 4*(n-2)-3*(n-1)=n-5 := by omega

theorem square_completion (a r s d e : Int) :
  4*(3*a*a+3*a*(r+s)+d*r*r+e*s*s+r*s) =
  3*(2*a+r+s)^2+(4*d-2)*r*r+(4*e-2)*s*s-(r+s)^2 := by grind

-- A smaller exact signed obstruction for the rank-five two-block minor.
theorem minor_laguerre : (60 : Int)^2 - (-12)*(-600) = -3600 := by decide

#print axioms literal_perm
#print axioms literal_intervals
#print axioms literal_descents
#print axioms top_F
#print axioms literal_witness
#print axioms discriminant
#print axioms scaled_star_delta
#print axioms square_completion
#print axioms minor_laguerre
end FiberStability77
