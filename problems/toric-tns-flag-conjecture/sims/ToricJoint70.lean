import Std

namespace ToricJoint70

abbrev Mat := List (List Int)
def atM (A : Mat) (i j : Nat) : Int := (A.getD i []).getD j 0
def removeAt {α : Type} (xs : List α) (j : Nat) : List α := xs.take j ++ xs.drop (j+1)
def determinant : Nat → Mat → Int
  | 0, _ => 1
  | n+1, A => (List.range (n+1)).foldl (fun s j =>
      s + (if j%2=0 then 1 else -1) * atM A 0 j * determinant n (A.drop 1 |>.map (fun row => removeAt row j))) 0

def leading (A : Mat) (n : Nat) : Int := determinant n ((A.take n).map (fun row => row.take n))
def allPositive (A : Mat) (n : Nat) : Bool := (List.range n).all fun j => decide (leading A (j+1) > 0)
def tracePair (A B : Mat) : Int := (List.range 5).foldl (fun s i => s + (List.range 5).foldl (fun s' j => s'+atM A i j*atM B j i) 0) 0

def old (k t h r i l : Int) : Mat :=
  [[t+h-i-l,t+h+r,0,-t,0], [t+h+r,(k-1)*r,t+h+r,-t-h,0],
   [0,t+h+r,(k-2)*h-t-r,h,i], [-t,-t-h,h,t,0], [0,0,i,0,l]]

def v04 (k : Int) : List Int := [1,k-1,1,0,0]
def v24 (k : Int) : List Int := [0,k-1,0,1,0]
def v56 : List Int := [0,1,-1,0,0]

-- Scaled residual H = k^2*(k-1)^2 C - rank-one terms; multiplicities a,b,c.
def residual (k a b c t h r i l : Int) : Mat :=
  let D := k*k*(k-1)*(k-1)
  (List.range 5).map fun x => (List.range 5).map fun y =>
    D * atM (old k t h r i l) x y
      - 4*a*(k-1)*(k-1)*r*(v04 k).getD x 0*(v04 k).getD y 0
      - 4*b*k*k*(t+h+r)*(v24 k).getD x 0*(v24 k).getD y 0
      - 4*c*D*h*v56.getD x 0*v56.getD y 0

def dualA : Mat := [[27176,-15992,36323,-29132,5064],[-15992,31728,-76016,117408,-4104],[36323,-76016,190264,-292840,13588],[-29132,117408,-292840,523656,-13192],[5064,-4104,13588,-13192,27176]]
def dualB : Mat := [[234414,-126149,128466,-425088,101088],[-126149,81810,-83754,275643,-99630],[128466,-83754,130086,-276048,117207],[-425088,275643,-276048,939276,-340848],[101088,-99630,117207,-340848,234414]]
def dualC : Mat := [[45084,-24979,48552,-89590,20808],[-24979,40460,-87567,178024,-12716],[48552,-87567,205768,-406912,22542],[-89590,178024,-406912,819604,-49708],[20808,-12716,22542,-49708,45084]]

def orthogonal (S : Mat) (k a b c : Int) : Bool :=
  [tracePair S (residual k a b c 1 0 0 0 0),tracePair S (residual k a b c 0 1 0 0 0),
   tracePair S (residual k a b c 0 0 1 0 0),tracePair S (residual k a b c 0 0 0 1 0),
   tracePair S (residual k a b c 0 0 0 0 1)].all (· == 0)

set_option maxRecDepth 10000
set_option maxHeartbeats 3000000

theorem dual_04_56 : allPositive dualA 5 = true ∧ orthogonal dualA 15 1 0 1 = true := by decide
theorem dual_24_45 : allPositive dualB 5 = true ∧ orthogonal dualB 19 0 2 0 = true := by decide
theorem dual_24_56 : allPositive dualC 5 = true ∧ orthogonal dualC 18 0 1 1 = true := by decide

theorem primal_04_56 : allPositive (residual 16 1 0 1 1 1 3 0 0) 4 = true := by decide
theorem primal_24_45 : allPositive (residual 20 0 2 0 2 1 7 0 0) 4 = true := by decide
theorem primal_24_56 : allPositive (residual 19 0 1 1 1 1 3 0 0) 4 = true := by decide
theorem primal_04 : allPositive (residual 10 1 0 0 1 1 2 0 0) 4 = true := by decide
theorem primal_24 : allPositive (residual 15 0 1 0 1 1 4 0 0) 4 = true := by decide
theorem primal_56 : allPositive (residual 15 0 0 1 1 1 3 0 0) 4 = true := by decide

theorem scalar_square (s lam b : Int) : s*s*lam*lam - 4*b*(s*lam-b) = (s*lam-2*b)*(s*lam-2*b) := by grind

theorem joint_increment (r h a b x y z w : Int) :
  r*x*x + 2*x*(a*y+b*z) + a*y*y + b*z*z + h*w*w =
  (r-a-b)*x*x+a*(x+y)*(x+y)+b*(x+z)*(x+z)+h*w*w := by grind

#print axioms dual_04_56
#print axioms dual_24_45
#print axioms dual_24_56
#print axioms primal_04_56
#print axioms primal_24_45
#print axioms primal_24_56
#print axioms primal_04
#print axioms primal_24
#print axioms primal_56
#print axioms scalar_square
#print axioms joint_increment
end ToricJoint70
