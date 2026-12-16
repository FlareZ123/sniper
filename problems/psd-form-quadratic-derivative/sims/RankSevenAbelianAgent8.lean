import Std
set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Agent8RankSeven

def lowCos : Array Int := #[10000,9238,7071,3826,0,-3827,-7072,-9239,
  -10000,-9239,-7072,-3827,0,3826,7071,9238]

def phase (tag a g : Nat) : Nat :=
  (match tag with
   | 0 => a*g
   | 1 => 2*(a/2)*(g/2)+8*(a%2)*(g%2)
   | 2 => 4*(a/4)*(g/4)+4*(a%4)*(g%4)
   | _ => 4*(a/4)*(g/4)+8*((a/2)%2)*((g/2)%2)+8*(a%2)*(g%2)) % 16

def coef (tag a : Nat) (cs : List (Nat × Int)) : Int :=
  (cs.map fun (g,n) =>
    (Int.ofNat n.natAbs) * lowCos[(phase tag a g + (if n < 0 then 8 else 0)) % 16]!).sum

def check (tag mask : Nat) (cs : List (Nat × Int)) : Bool :=
  let chosen := (List.range 16).filter fun a => mask / 2^a % 2 == 1
  let total : Int := 10000 * Int.ofNat ((cs.map fun q => q.2.natAbs).sum)
  chosen.length == 7 &&
    chosen.all (fun a => decide (3*coef tag a cs ≥ total)) &&
    chosen.any (fun a => decide (3*coef tag a cs > total))

def certificates : List (Nat × Nat × List (Nat × Int)) := [
  (0, 3809, [(1, (-2)), (3, 3), (5, 1), (7, 2)]),
  (0, 4064, [(1, (-1))]),
  (0, 5841, [(4, 1), (5, 9), (6, (-4)), (8, 1)]),
  (0, 6096, [(1, (-2)), (6, (-1)), (8, 1)]),
  (0, 6833, [(2, (-1)), (4, 1), (7, 3)]),
  (0, 10921, [(5, 1), (6, 2), (7, 2), (8, (-2))]),
  (0, 11369, [(3, 1), (4, (-2)), (5, 1), (6, 4)]),
  (0, 11624, [(1, (-1)), (4, (-2)), (6, 4), (7, (-1))]),
  (0, 14393, [(2, (-1)), (4, 2), (6, 1)]),
  (0, 18117, [(2, 7), (4, (-3)), (8, 1)]),
  (0, 21589, [(8, 1)]),
  (1, 3523, [(2, (-1)), (4, 2), (6, 1)]),
  (1, 5459, [(1, 1), (3, (-1)), (6, 1), (8, 1)]),
  (1, 5715, [(5, (-4)), (6, 4), (7, 4), (8, 1)]),
  (1, 7377, [(1, 1), (4, (-3)), (6, 6), (9, 1)]),
  (1, 7378, [(5, (-1)), (6, 1)]),
  (1, 12595, [(8, 1)]),
  (1, 13425, [(4, (-3)), (6, 7), (8, 1)]),
  (1, 17735, [(1, 1), (4, 2), (9, (-1))]),
  (1, 19653, [(1, 1), (3, 1), (6, 1), (8, (-1))]),
  (1, 21589, [(1, 1)]),
  (1, 21590, [(1, 1), (5, (-2)), (9, (-1))]),
  (2, 2831, [(8, 1)]),
  (2, 4383, [(1, 2), (2, 1), (4, 2), (8, 1)]),
  (2, 6683, [(1, 2), (8, 1), (10, (-1))]),
  (2, 12443, [(1, 1), (4, 1), (5, 1)]),
  (3, 1807, [(8, 1)]),
  (3, 4383, [(1, 1), (2, 1), (3, 1), (4, 2), (8, 1)]),
  (3, 4887, [(1, 1), (2, 1), (8, 1), (11, (-1))]),
  (3, 12343, [(2, 1), (4, 2), (10, (-1))]),
  (3, 12595, [(2, 1)]),
  (3, 12597, [(1, 1), (2, 1), (9, 1), (10, (-1))]),
  (3, 28785, [(1, 1), (2, 1), (8, (-1)), (11, 1)])
]

theorem allFourierCertificates :
    certificates.all (fun (t,m,c) => check t m c) = true := by decide

-- Squared rational bounds, with common positive denominators cleared.
theorem sqrtTwoBounds : (1414213 : Int)^2 < 2*(10^6)^2 ∧
    2*(10^6)^2 < (1414214 : Int)^2 := by decide

theorem cosPi8Bounds :
    4*(9238 : Int)^2*10^6 < (2*10^6+1414213)*10000^2 ∧
    (2*10^6+1414214)*10000^2 < 4*(9239 : Int)^2*10^6 := by decide

theorem cosPi4Bounds :
    2*(7071 : Int)^2 < 10000^2 ∧ 10000^2 < 2*(7072 : Int)^2 := by decide

theorem cos3Pi8Bounds :
    4*(3826 : Int)^2*10^6 < (2*10^6-1414214)*10000^2 ∧
    (2*10^6-1414213)*10000^2 < 4*(3827 : Int)^2*10^6 := by decide

-- Terminal exceptional A calculation in Z[s]/(s²-7s+1).
abbrev Quad := Int × Int
def qadd (a b : Quad) : Quad := (a.1+b.1, a.2+b.2)
def qneg (a : Quad) : Quad := (-a.1,-a.2)
def qmul (a b : Quad) : Quad :=
    (a.1*b.1-a.2*b.2, a.1*b.2+a.2*b.1+7*a.2*b.2)
def qpow (a : Quad) : Nat → Quad
  | 0 => (1,0)
  | n+1 => qmul a (qpow a n)
def qscale (a : Quad) (n : Int) : Quad := (n*a.1,n*a.2)
def s : Quad := (0,1)
def one : Quad := (1,0)

theorem exceptionalAK :
    qneg (qmul (qadd one (qpow s 2))
      (qadd (qadd one (qscale (qpow s 2) (-10))) (qpow s 4))) = (1813,-12432) := by decide
theorem exceptionalAW :
    qmul (qpow (qadd one s) 4)
      (qadd (qadd one (qscale s (-4))) (qpow s 2)) = (-1701,11664) := by decide
theorem exceptionalAZSquare :
    qpow (qadd one (qscale s (-6))) 2 = qscale (qpow s 3) 5 := by decide
theorem exceptionalAPositive :
    (161 : Int)^2 - 5*72^2 = 1 ∧ (259 : Int) > 243 := by decide

#print axioms allFourierCertificates
#print axioms sqrtTwoBounds
#print axioms cosPi8Bounds
#print axioms cosPi4Bounds
#print axioms cos3Pi8Bounds
#print axioms exceptionalAK
#print axioms exceptionalAW
#print axioms exceptionalAZSquare
#print axioms exceptionalAPositive

end Agent8RankSeven
