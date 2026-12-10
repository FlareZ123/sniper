import Std

/-! Independent finite arithmetic of the 7-line class obstruction over F17.
The Python program performs the local conic/profile census and global geometry.
Here kernel reduction checks the quadratic classification, interpolation degree
bounds, and the concurrent pure-hyperbola pole equations on all 25 affine-orbit representatives (orbit coverage replayed by Python). -/
namespace SevenParallel31
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def F := List.range 17
def Fstar := (List.range 16).map (·+1)
def sq (a : Nat) : Bool := F.any (fun b => b*b%17==a)
def qv (a b c x : Nat) := (a+b*x+c*x*x)%17

def qOK (a b c : Nat) : Bool :=
  let vals := F.map (qv a b c)
  if vals.countP sq < 10 then true
  else if c==0 then b==0 && sq a
  else (sq c && b*b%17==4*a*c%17) || (!sq c && vals.count 0==2)

-- Complete the square in x and scale z; c is then 1 or 3.
theorem quadratic_shape : [1,3].all (fun c => F.all (fun a => qOK a 0 c)) = true := by decide
theorem linear_shape : (F.map (qv 0 1 0)).countP sq = 9 := by decide

-- The degree bound in rational interpolation, after clearing denominators,
-- is j + j*(n-1)/(j-1) <= 8 for n<=4, j=2,3,4.
theorem rational_bound : (List.range 4).all (fun n =>
  [2,3,4].all (fun j => j*(j-1)+j*n < 10*(j-1))) = true := by decide

def sub (a b : Nat) := (a+17-b)%17
def inv (a : Nat) := a^15%17
def denom (A : List Nat) (a : Nat) := (A.filter (· != a)).foldl (fun w b => w*sub a b%17) 1
def fourthOptions (A : List Nat) (a : Nat) :=
  Fstar.filter (fun c => c^4%17==denom A 0*inv (denom A a)%17)

def poleOK (A c : List Nat) : Bool :=
  [1,2,3].all (fun j => (List.range j).all (fun k =>
    ((A.zip c).foldl (fun t (a,b) => (t+(a^k%17)*(b^j%17))%17) 0)==0))

def slopeOK (A : List Nat) : Bool :=
  let opts := (A.drop 1).map (fourthOptions A)
  match opts with
  | [B,C,D,E] => !(B.any (fun b => C.any (fun c => D.any (fun d => E.any (fun e => poleOK A [1,b,c,d,e])))))
  | _ => false

def normalizedSlopes : List (List Nat) :=
  F.flatMap (fun a => F.flatMap (fun b => (F.filter (fun c => 2<=a && a<b && b<c)).map (fun c => [0,1,a,b,c])))

theorem normalized_count : normalizedSlopes.length = 455 := by decide

-- Check per first free coordinate to keep kernel reductions small.
def slopeReps : List (List Nat) := [
 [0,1,2,3,4], [0,1,2,3,5], [0,1,2,3,6], [0,1,2,3,7], [0,1,2,3,8],
 [0,1,2,3,9], [0,1,2,3,10], [0,1,2,4,5], [0,1,2,4,7], [0,1,2,4,8],
 [0,1,2,4,10], [0,1,2,4,11], [0,1,2,4,12], [0,1,2,4,14], [0,1,2,5,6],
 [0,1,2,5,7], [0,1,2,5,8], [0,1,2,5,13], [0,1,2,5,14], [0,1,2,6,7],
 [0,1,2,6,8], [0,1,2,6,13], [0,1,2,7,8], [0,1,2,7,11], [0,1,3,7,8]]
theorem all_hyperbola : slopeReps.all slopeOK = true := by decide

-- The fourth-power comparison plus equal square of all five scales cannot
-- yield a sum of zero: any sum of five signs lies in {-5,-3,-1,1,3,5}.
theorem five_signs : (List.range 6).all (fun k => (17+2*k-5)%17 != 0) = true := by decide

#print axioms quadratic_shape
#print axioms linear_shape
#print axioms rational_bound
#print axioms normalized_count
#print axioms all_hyperbola
#print axioms five_signs
end SevenParallel31
