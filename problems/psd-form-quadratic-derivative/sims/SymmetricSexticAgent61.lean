import Std

/- Exact integer interpolation checker for positivity of the S_14-invariant
   sextic on the 13-dimensional zero-sum subspace. -/
namespace SymmetricSexticAgent61

def inv720 : List (List Int) := [
  [720,0,0,0,0,0,0],
  [-1764,4320,-5400,4800,-2700,864,-120],
  [1624,-6264,10530,-10160,5940,-1944,274],
  [-735,3480,-6915,7440,-4605,1560,-225],
  [175,-930,2055,-2420,1605,-570,85],
  [-21,120,-285,360,-255,96,-15],
  [1,-6,15,-20,15,-6,1]]

def inverseCheck : Bool := (List.range 7).all fun j =>
  (List.range 7).all fun k =>
    ((List.range 7).map (fun i => (inv720[j]!)[i]! * (Int.ofNat i)^k)).sum ==
      (if j == k then 720 else 0)

def moment (a b c s t : Int) (k : Nat) : Int :=
  a*(-(b+c)*s-c*t)^k + b*(a*s-c*t)^k + c*(a*s+(a+b)*t)^k

def form (a b c s t : Int) : Int :=
  let p := moment a b c s t
  251*(p 2)^3 - 3500*(p 2)*(p 4) + 12000*(p 3)^2 + 12000*(p 6)

/- Interval [l/2^d,(l+1)/2^d] maps S,T>=0 via
   s=(l+1)S+lT, t=(2^d-l-1)S+(2^d-l)T. Evaluate at S=i,T=1;
   degree-six interpolation gives 720 times each homogeneous coefficient. -/
def coefficients720 (a b c : Int) (d l : Nat) : List Int :=
  let Q : Int := (2^d : Nat)
  let L : Int := l
  let vals := (List.range 7).map fun i =>
    form a b c ((L+1)*(Int.ofNat i)+L) ((Q-L-1)*(Int.ofNat i)+Q-L)
  inv720.map fun row => ((row.zip vals).map (fun (x,y) => x*y)).sum

def check (a b c : Nat) (fuel d l : Nat) : Option Nat :=
  if (coefficients720 a b c d l).all (0 < ·) then some 1
  else match fuel with
  | 0 => none
  | f+1 => do
    let x ← check a b c f (d+1) (2*l)
    let y ← check a b c f (d+1) (2*l+1)
    return x+y
termination_by structural fuel

def triples (n : Nat) : List (Nat × Nat × Nat) :=
  ((List.range n).flatMap (fun a => (List.range n).map (fun b => (a,b,n-a-b)))).filter
    (fun (a,b,c) => a>0 && b>0 && c>0 && a<=c && a+b+c==n)

def checks : List (Option Nat) := (triples 14).map (fun (a,b,c) => check a b c 6 0 0)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem interpolationIdentity : inverseCheck = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem exactCoverage : (triples 14).length = 42 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem positiveCertificates : checks.all (fun a => a.isSome) = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem intervalCount : (checks.map (fun x => x.getD 0)).sum = 80 := by decide

/- Seven times the coefficients of the intrinsic H_14 Laplacian. -/
def lapA : Int := 7*251*102-3500*78-12000*9
def lapB : Int := -7*3500*42+7*12000*18+12000*195

theorem lapCoefficients : lapA = -201786 ∧ lapB = 2823000 := by decide
theorem balancedNegative : lapA*14^2+lapB*14 = -28056 := by decide
theorem simplexPositive : lapA*(14*13)^2+lapB*(13^4+13) = 73980442536 := by decide

#print axioms interpolationIdentity
#print axioms exactCoverage
#print axioms positiveCertificates
#print axioms intervalCount
#print axioms lapCoefficients
#print axioms balancedNegative
#print axioms simplexPositive
end SymmetricSexticAgent61
