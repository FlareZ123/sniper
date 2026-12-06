import Std

/-! Exact finite integer certificates for Agent39's 18-edge descendant theorem.
    The analytic paper supplies the real PSD/Sylvester and monotonicity arguments. -/
namespace ToricEdgeSubdivision39

abbrev Mat := List (List Int)

def get (m : Mat) (i j : Nat) : Int := (m[i]?.getD [])[j]?.getD 0

def det : Nat → Mat → Int
  | 0, _ => 1
  | n+1, m =>
    ((List.range (n+1)).map fun j =>
      (if j % 2 = 0 then 1 else -1) * get m 0 j *
        det n (m.drop 1 |>.map fun row => row.take j ++ row.drop (j+1))).sum

def principal (n : Nat) (m : Mat) : Mat := m.take n |>.map (·.take n)
def minors (m : Mat) : List Int := (List.range 6).map fun j => det (j+1) (principal (j+1) m)
def traceProd (a b : Mat) : Int :=
  ((List.range 6).map fun i => ((List.range 6).map fun j => get a i j * get b j i).sum).sum

def C (k t h r i l : Int) : Mat :=
  [[t+h-i-l,t+h+r,0,-t,0],
   [t+h+r,(k-1)*r,t+h+r,-t-h,0],
   [0,t+h+r,(k-2)*h-t-r,h,i],
   [-t,-t-h,h,t,0],
   [0,0,i,0,l]]

def D (e : Nat) (k t h r i l a : Int) : Mat :=
  let (b,v,s) := if e = 4 then (r,[1,k-1,1,0,0],k)
    else if e = 24 then (t+h+r,[0,k-1,0,1,0],k-1)
    else (h,[0,1,-1,0,0],-1)
  let w := v.map (a * ·)
  ((C k t h r i l).zipWith (fun row x => row ++ [x]) w) ++ [w ++ [a*s-b]]

def S24 : Mat :=
 [[3718,-4563,7098,-17745,845,11661],
  [-4563,6770,-9971,24778,-1183,-16328],
  [7098,-9971,16354,-39377,1859,26026],
  [-17745,24778,-39377,98358,-4563,-64558],
  [845,-1183,1859,-4563,3718,3042],
  [11661,-16328,26026,-64558,3042,42588]]

def S56 : Mat :=
 [[1014,-1352,4394,-6760,0,-11492],
  [-1352,4314,-10816,17082,-338,29237],
  [4394,-10816,31746,-48334,507,-84162],
  [-6760,17082,-48334,75712,-1014,130468],
  [0,-338,507,-1014,1014,-1690],
  [-11492,29237,-84162,130468,-1690,226798]]

def traces (e : Nat) (s : Mat) : List Int :=
  [traceProd s (D e 14 1 0 0 0 0 0),traceProd s (D e 14 0 1 0 0 0 0),
   traceProd s (D e 14 0 0 1 0 0 0),traceProd s (D e 14 0 0 0 1 0 0),
   traceProd s (D e 14 0 0 0 0 1 0),traceProd s (D e 14 0 0 0 0 0 1)]

set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem primal04 : minors (D 4 10 2 2 5 0 1 1) = [3,54,243,54,54,48] := by decide
theorem primal24 : minors (D 24 15 3 2 9 0 1 2) = [4,308,3528,952,952,784] := by decide
theorem primal56 : minors (D 56 15 2 2 6 0 1 (-4)) = [3,152,2436,952,952,112] := by decide

theorem dual24 : minors S24 = [3718,4349891,6292937404,15179723206544,
  53162398950550656,8215063499915418172] := by decide
theorem dual56 : minors S56 = [1014,2546492,7434823760,10422218272752,
  9929710354980312,8600078810497062096] := by decide

theorem trace24 : traces 24 S24 = [0,0,0,0,0,0] := by decide
theorem trace56 : traces 56 S56 = [0,0,0,0,0,0] := by decide

#print axioms primal04
#print axioms primal24
#print axioms primal56
#print axioms dual24
#print axioms dual56
#print axioms trace24
#print axioms trace56
end ToricEdgeSubdivision39
