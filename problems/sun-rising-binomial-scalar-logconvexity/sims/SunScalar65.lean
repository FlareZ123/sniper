import Std

set_option maxHeartbeats 0
set_option maxRecDepth 10000

namespace SunScalar65

def choose : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _+1 => 0
  | n+1,k+1 => choose n k + choose n (k+1)

/-- Integer numerator of q^(-n) R_n^m(q), for q=1/Q. -/
def scaledSum (n m Q : Nat) : Nat :=
  ((List.range (n+1)).map fun k => choose (n+k) k ^ m * Q^(n-k)).sum

/-- A scalar (not merely negative coefficient) counterexample at q=2^-32. -/
theorem scalar_counterexample :
  scaledSum 21 8 (2^32) * scaledSum 23 8 (2^32) < scaledSum 22 8 (2^32)^2 := by
  decide +kernel

theorem large_power_margin : 24 * 24^78 < 25^78 := by decide

/-- A polynomial identity for the m=2 coefficientwise telescoping proof.
    Here k=s-d, l=s+d, t=2s. The identity holds over the rationals. -/
theorem square_flux_identity (n s d : Rat) :
    let k := s-d
    let l := s+d
    let D := n^2*((n+1+l)*(n+l))^2 + n^2*((n+1+k)*(n+k))^2
             - 2*(n+1)^2*((n+k)*(n+l))^2
    let G := (l*(n+k))^2*(1-2*d)+(k*(n+l))^2*(1+2*d)
    let B := (n+1)^2*(n+s)^2-n^2*(n+s+1)^2
    s^2*D+B*G = 4*n*s*d^2*(d^2*(4*n^2+4*n*s+5*n+2*s+1)
      +(n+s)*((n+s)*(n-2*s)+n-s)) := by
  dsimp
  grind

/-- Exact normalized reverse product, with the zero extended convention. -/
def normalized (n j : Nat) : Rat :=
  ((List.range j).map fun i => (2 * (n-i) : Nat) / ((2*n-i : Nat) : Rat)).prod

def scale : Nat := 2^64

def ceilDiv (a b : Nat) : Nat := (a+b-1)/b

def incAux (n : Nat) (i : Nat) (v w aPower acc : Nat) : Nat → Nat
  | 0 => acc
  | j+1 =>
    let v' := ceilDiv (v * 2*(n-i)) (2*n-i)
    let w' := w * 2*(n-1-i) / (2*n-2-i)
    let aPower' := ceilDiv (aPower*9) 20
    incAux n (i+1) v' w' aPower' (acc+aPower'*v'*(v'-w')) j

def incrementBound (n : Nat) : Bool :=
  decide (incAux n 0 scale scale scale 0 n * (n+1) * (2*n-1) * 20 < 29*scale^3)

theorem finite_bounds : (List.range 198).all (fun k => incrementBound (k+2)) = true := by
  decide +kernel

def largeBound : Rat :=
  let a : Rat := 9/20
  let K : Rat := 2005/3591
  let total := a^2/(1-a)^2
  let tail := a^22*(21-20*a)/(1-a)^2
  2*(K*total+(3-K)*tail)/(1-a^2)

theorem large_bound_lt_one : largeBound < 1 := by decide +kernel

#print axioms scalar_counterexample
#print axioms large_power_margin
#print axioms square_flux_identity
#print axioms large_bound_lt_one
#print axioms finite_bounds

end SunScalar65
