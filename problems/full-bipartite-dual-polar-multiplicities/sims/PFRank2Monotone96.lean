import Std

namespace PFRank2Monotone96

-- All coordinates are exact integers divided by M. X,Y,d,c bounds share
-- denominator H=8 M^3. No floating point or native compiler axiom is used.
def M : Nat := 65536
def H : Nat := 8*M^3

def Snum (Q V : Nat) : Nat := Q*(V*V+V*M+2*M*M)+2*M^3-V*M*M
def Dnum (Q V : Nat) : Nat := (Snum Q V)^2-4*V*V*(Q+M)^2*M*M

def cqNum (V : Nat) : Nat := 2*M*V*(V+2*M)
-- Clipping a negative cv to 0 does not change max(cq,cv0,cv1).
def cvNum (Q V : Nat) : Nat := 2*(Q*V*V- (2*Q*M*M+2*M^3))

def exclude (Q V : Nat) : Bool := decide ((Q-M)*V*V ≥ 4*V*M*M+8*M^3)

def rootValid (Q V n : Nat) : Bool :=
  decide (4*V*V*(Q+M)^2*M*M < (Snum Q V)^2 ∧
          n*n ≤ Dnum Q V ∧ Dnum Q V < (n+1)*(n+1))

-- The floor-root claim is checked independently by rootValid. Use only
-- primitive natural arithmetic in the kernel reduction.
def sqrtAux : Nat → Nat → Nat → Nat
  | 0, _, x => x
  | k+1, n, x =>
    let y := x + 2^k
    sqrtAux k n (if y*y ≤ n then y else x)
def sqrtFloor (n : Nat) : Nat := sqrtAux 64 n 0

def boundCheck (Q0 Q1 V0 V1 : Nat) : Bool :=
  let s0 := Snum Q0 V0
  let s1 := Snum Q1 V1
  let n0 := sqrtFloor (Dnum Q0 V0)
  let n1 := sqrtFloor (Dnum Q1 V1)
  let xl := s0+n0
  let yl := s0-(n0+1)
  let yu := min H (s1-n1)
  let d := xl-yu
  let c := max (cqNum V1) (max (cvNum Q0 V1) (cvNum Q1 V1))
  rootValid Q0 V0 n0 && rootValid Q1 V1 n1 &&
    decide (0 < yl ∧ yl < H ∧ H < xl ∧ yu < xl ∧ c < d ∧
      (H-yl)*(d+c)^2*H^2 < 25*yl*(xl-H)^2*(d-c)^2)

-- Deterministic complete bisection. Depth 13 keeps all coordinates exact
-- on the 2^16 mesh: starting coordinates are multiples of 2^15.
def verify : Nat → Nat → Nat → Nat → Nat → Bool
  | 0, Q0, Q1, V0, V1 => exclude Q0 V0 || boundCheck Q0 Q1 V0 V1
  | n+1, Q0, Q1, V0, V1 =>
    if exclude Q0 V0 || boundCheck Q0 Q1 V0 V1 then true
    else if Q1-Q0 ≥ V1-V0 then
      let m := (Q0+Q1)/2
      verify n Q0 m V0 V1 && verify n m Q1 V0 V1
    else
      let m := (V0+V1)/2
      verify n Q0 Q1 V0 m && verify n Q0 Q1 m V1

#eval verify 13 (2*M) (13*M) M (11*M/2)
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem continuous_rectangle_certificate : verify 13 (2*M) (13*M) M (11*M/2) = true := by decide

#print axioms continuous_rectangle_certificate

end PFRank2Monotone96
