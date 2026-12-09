import Std

namespace ExceptionalThreeQAgent6

-- For q=9, plane moments force the profiles (a,b,c)=(13,0,0)
-- and all 351 unordered pairs to lie on exact three-point secants.
theorem nineMoments (a b c x : Nat)
    (hp : 9*a+7*b+4*c=117)
    (ht : 3*x+702=81*a+77*b+52*c)
    (hc : 3*x ≤ 351) : a=13 ∧ b=0 ∧ c=0 ∧ x=117 := by omega

-- F9 = F3[i]/(i^2+1); encode a+bi by a+3*b, 0 <= a,b <3.
def add (x y : Nat) : Nat := ((x%3+y%3)%3)+3*((x/3+y/3)%3)
def mul (x y : Nat) : Nat :=
  ((x%3*(y%3)+ 2*(x/3)*(y/3))%3)+3*((x%3*(y/3)+(x/3)*(y%3))%3)
def pow (x : Nat) : Nat → Nat
  | 0 => 1
  | k+1 => mul x (pow x k)
def fieldElems := List.range 9
def sum9 (l : List Nat) : Nat := l.foldl add 0

def ringTest : Bool := fieldElems.all fun x =>
  fieldElems.all fun y =>
    add x y < 9 && mul x y < 9 && add x y == add y x && mul x y == mul y x &&
    fieldElems.all (fun z =>
      add (add x y) z == add x (add y z) &&
      mul (mul x y) z == mul x (mul y z) &&
      mul x (add y z) == add (mul x y) (mul x z))
def unitTest : Bool := fieldElems.all fun x =>
  add x 0 == x && mul x 1 == x && mul x 0 == 0 &&
  fieldElems.any (fun y => add x y == 0) &&
  (x == 0 || fieldElems.any (fun y => mul x y == 1))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem finiteFieldLaws : ringTest && unitTest = true := by decide

-- Power sums over the nine field elements, k=0,...,6.
theorem powerSums : (List.range 7).all (fun k => sum9 (fieldElems.map fun x => pow x k) == 0) = true := by decide

-- Sum of x^2*y^2*z^2 over the embedded F3 cube is 2, not 0.
def cubeWeights : List Nat := (List.range 3).flatMap fun x =>
  (List.range 3).flatMap fun y => (List.range 3).map fun z =>
    mul (pow x 2) (mul (pow y 2) (pow z 2))
theorem cubeWeight : sum9 cubeWeights = 2 := by decide

end ExceptionalThreeQAgent6
#print axioms ExceptionalThreeQAgent6.nineMoments
#print axioms ExceptionalThreeQAgent6.finiteFieldLaws
#print axioms ExceptionalThreeQAgent6.powerSums
#print axioms ExceptionalThreeQAgent6.cubeWeight
