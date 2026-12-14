import Std
namespace Agent70Delta7Relations

def vx : List Int := [1,0,1,1,1,1]
def vy : List Int := [0,1,1,2,3,4]
def dot (a b : List Int) : Int :=
  (List.zipWith (· * ·) a b).foldl (· + ·) 0

def beta2 : List Int := [1,1,-1,0,0,0]
def beta3 : List Int := [1,2,0,-1,0,0]
def beta4 : List Int := [1,3,0,0,-1,0]
def beta5 : List Int := [1,4,0,0,0,-1]
def lambda0 : List Int := [0,-4,4,0,4,-3]
def lambda1 : List Int := [-4,-4,0,3,1,0]
def lambda2 : List Int := [-1,-4,3,3,0,0]
def lambda3 : List Int := [-3,-2,4,4,0,0]
def lambda4 : List Int := [-4,0,4,4,1,0]
def lambda5 : List Int := [-4,0,2,3,4,0]

def withinFour (a : List Int) : Bool := a.all fun x => -4 <= x && x <= 4

theorem beta2_relation : dot beta2 vx = 0 ∧ dot beta2 vy = 0 := by decide
theorem beta3_relation : dot beta3 vx = 0 ∧ dot beta3 vy = 0 := by decide
theorem beta4_relation : dot beta4 vx = 0 ∧ dot beta4 vy = 0 := by decide
theorem beta5_relation : dot beta5 vx = 0 ∧ dot beta5 vy = 0 := by decide

theorem lambda0_relation : dot lambda0 vx = 5 ∧ dot lambda0 vy = 0 := by decide
theorem lambda1_relation : dot lambda1 vx = 0 ∧ dot lambda1 vy = 5 := by decide
theorem lambda2_relation : dot lambda2 vx = 5 ∧ dot lambda2 vy = 5 := by decide
theorem lambda3_relation : dot lambda3 vx = 5 ∧ dot lambda3 vy = 10 := by decide
theorem lambda4_relation : dot lambda4 vx = 5 ∧ dot lambda4 vy = 15 := by decide
theorem lambda5_relation : dot lambda5 vx = 5 ∧ dot lambda5 vy = 20 := by decide

theorem all_vectors_bounded :
    withinFour beta2 && withinFour beta3 && withinFour beta4 && withinFour beta5 &&
    withinFour lambda0 && withinFour lambda1 && withinFour lambda2 &&
    withinFour lambda3 && withinFour lambda4 && withinFour lambda5 = true := by decide

def det (i j : Nat) : Int :=
  vx.getD i 0 * vy.getD j 0 - vx.getD j 0 * vy.getD i 0

def pairOK (a : List Int) (i j : Nat) : Bool :=
  a.getD i 0 == 0 && a.getD j 0 == 0 && det i j % 5 != 0

theorem beta2_zero_pair : pairOK beta2 3 4 = true := by decide
theorem beta3_zero_pair : pairOK beta3 2 4 = true := by decide
theorem beta4_zero_pair : pairOK beta4 2 3 = true := by decide
theorem beta5_zero_pair : pairOK beta5 2 3 = true := by decide
theorem lambda0_zero_pair : pairOK lambda0 0 3 = true := by decide
theorem lambda1_zero_pair : pairOK lambda1 2 5 = true := by decide
theorem lambda2_zero_pair : pairOK lambda2 4 5 = true := by decide
theorem lambda3_zero_pair : pairOK lambda3 4 5 = true := by decide
theorem lambda4_zero_pair : pairOK lambda4 1 5 = true := by decide
theorem lambda5_zero_pair : pairOK lambda5 1 5 = true := by decide

def scale (c : Int) (a : List Int) : List Int := a.map (fun x => c * x)
def add (a b : List Int) : List Int := List.zipWith (· + ·) a b
def sub (a b : List Int) : List Int := List.zipWith (· - ·) a b
def fiveE (j : Nat) : List Int := (List.range 6).map fun i => if i = j then 5 else 0
def combo4 (a b c d : Int) : List Int :=
  add (add (scale a beta2) (scale b beta3))
      (add (scale c beta4) (scale d beta5))

theorem lambda0_basis_identity : sub lambda0 (fiveE 0) = combo4 (-4) 0 (-4) 3 := by decide
theorem lambda1_basis_identity : sub lambda1 (fiveE 1) = combo4 0 (-3) (-1) 0 := by decide
theorem lambda2_basis_identity : sub lambda2 (fiveE 2) = combo4 2 (-3) 0 0 := by decide
theorem lambda3_basis_identity : sub lambda3 (fiveE 3) = combo4 (-4) 1 0 0 := by decide
theorem lambda4_basis_identity : sub lambda4 (fiveE 4) = combo4 (-4) (-4) 4 0 := by decide
theorem lambda5_basis_identity : sub lambda5 (fiveE 5) = combo4 (-2) (-3) (-4) 5 := by decide

#print axioms beta2_relation
#print axioms lambda0_relation
#print axioms all_vectors_bounded
#print axioms lambda0_zero_pair
#print axioms lambda0_basis_identity

end Agent70Delta7Relations
