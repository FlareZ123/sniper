import Std

namespace PlanarDetection34
abbrev Vec := List Int
abbrev Mat := List Vec

def M0 : Mat := [[1,-4,0,0,0],[0,0,2,4,-12],[0,0,4,2,-12],[4,-14,0,0,0],[0,0,6,6,-23]]
def M1 : Mat := [[1,-4,0,0,0],[0,0,2,4,-12],[4,-14,0,0,0],[0,0,4,2,-12],[0,0,6,6,-23]]
def M2 : Mat := [[1,-4,0,0,0],[4,-14,0,0,0],[0,0,2,4,-12],[0,0,4,2,-12],[0,0,6,6,-23]]
def Ms (i : Nat) : Mat := if i=0 then M0 else if i=1 then M1 else M2

def dot (a b : Vec) : Int := (List.zipWith (· * ·) a b).sum
def mv (A : Mat) (v : Vec) : Vec := A.map (fun r => dot r v)
def cols (A : Mat) : Mat := (List.range 5).map (fun i => A.map (fun r => r[i]?.getD 0))
def vm (v : Vec) (A : Mat) : Vec := (cols A).map (dot v)
def removeCol (j : Nat) (A : Mat) : Mat := A.map (fun r => r.take j ++ r.drop (j+1))
def det : Nat → Mat → Int
  | 0, _ => 1
  | _+1, [] => 0
  | n+1, r::rs => ((List.range r.length).map (fun j => (if j%2=0 then 1 else -1) * (r[j]?.getD 0) * det n (removeCol j rs))).sum

def v : Vec := [-1,-2,-2,-2,-3]
def u : Vec := [-1,2,2,2,-6]
def suffix (w : List Nat) : Vec := w.foldr (fun d c => mv (Ms d) c) v
def W1 : List (List Nat) := [[0,0,0,0,1],[0,0,2,0,2],[0,1,0,2,1],[1,0,0,2,0],[1,0,1,0,1]]
def W2 : List (List Nat) := [[0,0,0,0,1],[0,0,0,1,1],[0,1,0,2,2],[0,2,0,0,0],[1,0,0,0,0]]
def D1 : Int := det 5 (cols (W1.map suffix))
def D2 : Int := det 5 (cols (W2.map suffix))

theorem det_M0 : det 5 M0 = -24 := by decide
theorem determinant_one : D1 = -6015917177295066848821248 := by decide
theorem determinant_two : D2 = 4447103512323910116704256 := by decide
theorem determinant_gcd : Nat.gcd D1.natAbs D2.natAbs = 2^17 * 3^2 := by decide

def degreeGood : List Nat → List Nat → Bool
  | [], _ => true
  | d::ds, deg =>
    let next := deg.map (·+1)
    d < 3 && next.all (· ≤ 7) && degreeGood ds (next.take d ++ next.drop (d+1) ++ [3])
theorem degree_words : (W1 ++ W2).all (fun w => degreeGood w [5,4,3]) = true := by decide

def modVec (a : Vec) : Vec := a.map (· % 3)
def step3 (a : Vec) : Vec := modVec (vm a M0)
def iterate3 : Nat → Vec → Vec
  | 0,a => modVec a
  | n+1,a => step3 (iterate3 n a)
def score3 (n : Nat) : Int := (dot (iterate3 n u) v) % 3

theorem orbit3 : iterate3 14 u = iterate3 1 u := by decide
theorem scores3 : (score3 2, score3 4, score3 10) = (1,1,2) := by decide
theorem cube_period : ((3^1 % 13 : Nat), (3^2 % 13 : Nat), (3^3 % 13 : Nat)) = (3,9,1) := by decide

theorem euler_lower (x y e j : Nat) (h1 : y = x+j) (h2 : 3*y ≤ e) (h3 : e+4 ≤ 2*(x+y)) : 3*j+8 ≤ x+y := by omega
theorem radial_order (x j y : Nat) (hx : x = j+4) (hy : y+4=2*x) : x+y=3*j+8 := by omega

#print axioms det_M0
#print axioms determinant_one
#print axioms determinant_two
#print axioms determinant_gcd
#print axioms degree_words
#print axioms orbit3
#print axioms scores3
#print axioms cube_period
#print axioms euler_lower
#print axioms radial_order
end PlanarDetection34
