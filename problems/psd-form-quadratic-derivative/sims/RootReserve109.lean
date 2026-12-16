import Std

namespace RootReserve109

-- All declarations below are exact rational algebra/finite arithmetic.
-- Real cone duality, differentiation, and the supporting polynomial argument
-- are supplied in the companion manuscript, not asserted as Lean axioms.

theorem uniform_dual_trace (n : Rat) :
    2*n^2+38*n-24-18*(n-2)-12*(n+3) = 2*(n+6)*(n-2) := by grind

theorem uniform_dual_ratio (n : Rat) :
    n*(2*(n+6)*(n-2)) = (n*(n+6)/2)*(4*(n-2)) := by grind

theorem variance_numerator (n : Rat) :
    -(n-2)*(n^2-22*n+48)*(2*n+3)-81*(n-2)^2 =
      -(n-3)*(n-2)*(2*n^2-35*n+6) := by grind

theorem pair_binomial (a b : Rat) :
    ((a+b)^6+(a-b)^6)/2 = a^6+b^6+15*(a^4*b^2+a^2*b^4) := by grind

theorem pair_extraction (x y h : Rat) :
    x^2*(y-h)-y*(x-h)^2 = h*(y*(y-h)-(x-y)^2) := by grind

theorem derivative_numerator (t u : Rat) :
    8*t^7*u^3*(u^7*t^4-1)-7*u^6*t^4*(t^7*u^4-1) =
      t^4*u^3*(t^7*u^7-8*t^3+7*u^3) := by grind

theorem cube_ratio : (117/100 : Rat)^7 > 3 := by decide +kernel

def pv (n k j : Nat) : Rat :=
  let g := Nat.gcd n k
  let a : Rat := (n-k)/g
  let b : Rat := -(k/g : Nat)
  (k : Rat)*a^j + ((n-k) : Rat)*b^j

def mv (n k i : Nat) : Rat :=
  match i with
  | 0 => pv n k 6
  | 1 => pv n k 4 * pv n k 2
  | 2 => pv n k 3 ^ 2
  | _ => pv n k 2 ^ 3

def reserve (n : Nat) : Rat := (n : Rat)*((n : Rat)+6)/2

def target (n i : Nat) : Rat :=
  let a : Rat := n
  let N := a*(a-1)/2
  let r := reserve n
  match i with
  | 0 => 30*N*(a-1)-2*N*r
  | 1 => N*(2*a^2+38*a-24)-4*N*r
  | 2 => 18*N*(a-2)
  | _ => 12*N*a*(a+3)-8*N*r

def check (n : Nat) (data : List (Nat × Rat)) : Bool :=
  data.all (fun (_,c) => c>0) &&
    (List.range 4).all (fun i => (data.map fun (k,c) => c*mv n k i).foldl (·+·) 0 == target n i)

-- Primitive integer two-value vectors are used, not unit normalizations.
theorem reserve3 : check 3 [(1,3/2)] = true := by decide +kernel
theorem reserve4 : check 4 [(1,3/8),(2,51/8)] = true := by decide +kernel
theorem reserve5 : check 5 [(1,17/125),(2,7/125)] = true := by decide +kernel
theorem reserve6 : check 6 [(1,13/216),(2,40/27),(3,45/8)] = true := by decide +kernel
theorem reserve7 : check 7 [(1,72/2401),(2,57/4802),(3,15/2401)] = true := by decide +kernel
theorem reserve8 : check 8 [(1,1/64),(2,35/64),(4,105/8)] = true := by decide +kernel
theorem reserve9 : check 9 [(1,7/729),(2,2/729),(3,28/9)] = true := by decide +kernel
theorem reserve10 : check 10 [(1,3/500),(2,36/625),(3,9/2500)] = true := by decide +kernel
theorem reserve11 : check 11 [(1,40/14641),(2,79/29282),(4,18/14641)] = true := by decide +kernel
theorem reserve12 : check 12 [(1,1/648),(2,77/648),(4,110/27)] = true := by decide +kernel
theorem reserve13 : check 13 [(1,24/28561),(2,255/199927),(4,165/199927)] = true := by decide +kernel
theorem reserve14 : check 14 [(1,1/2401),(2,533/9604),(4,429/9604)] = true := by decide +kernel
theorem reserve15 : check 15 [(1,8/50625),(2,7/12150),(4,91/151875)] = true := by decide +kernel
theorem reserve16 : check 16 [(2,3/128),(4,273/128)] = true := by decide +kernel
theorem reserve17 : check 17 [(1,37/2171546),(3,196/1085773),(4,434/1085773)] = true := by decide +kernel

-- Fixed multiplier weighted K8 endpoint polynomials.  Bernstein coefficients
-- are computed from the exact rational power coefficients.
def choose : Nat → Nat → Nat
  | 0, 0 => 1
  | 0, _+1 => 0
  | _+1, 0 => 1
  | n+1,k+1 => choose n k + choose n (k+1)

def isum (n : Nat) (f : Nat → Rat) : Rat :=
  ((List.range n).map f).foldl (·+·) 0

def pcoef (i : Nat) : Rat :=
  let a : Rat := if i>=11 && i<=14 then 15 else 0
  let b : Rat := if i<=3 then 41 else 0
  let c (j : Nat) : Rat := if j<=6 then j+1 else if j<=12 then 13-j else 0
  a+b+27*c i-(if i=0 then 0 else 27*c (i-1))

def T : Rat := 117/100

def qcoef (i : Nat) : Rat :=
  (if i=15 then 15*T^7 else 0) + (if i=11 then -15 else 0) +
  (if i=4 then 41*T^7 else 0) + (if i=0 then -68 else 0) +
  (if i=14 then -27*T^8 else 0) + (if i=7 then 54*T^4 else 0)

def powerShift (d : Nat) (p : Nat → Rat) (j : Nat) : Rat :=
  isum (d+1-j) (fun k => p (j+k) * (choose (j+k) j : Rat) * (T-1)^j)

def bern (d : Nat) (p : Nat → Rat) (i : Nat) : Rat :=
  isum (i+1) (fun j => powerShift d p j * (choose i j : Rat) / (choose d j : Rat))

-- Avoid compiler/native_decide: all proofs are ordinary kernel reduction.
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem lower_bernstein : (List.range 15).all (fun i => bern 14 pcoef i > 0) = true := by decide +kernel
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem upper_bernstein : (List.range 16).all (fun i => bern 15 qcoef i > 0) = true := by decide +kernel

#print axioms uniform_dual_trace
#print axioms uniform_dual_ratio
#print axioms variance_numerator
#print axioms pair_binomial
#print axioms pair_extraction
#print axioms derivative_numerator
#print axioms cube_ratio
#print axioms reserve3
#print axioms reserve4
#print axioms reserve5
#print axioms reserve6
#print axioms reserve7
#print axioms reserve8
#print axioms reserve9
#print axioms reserve10
#print axioms reserve11
#print axioms reserve12
#print axioms reserve13
#print axioms reserve14
#print axioms reserve15
#print axioms reserve16
#print axioms reserve17
#print axioms lower_bernstein
#print axioms upper_bernstein

end RootReserve109
