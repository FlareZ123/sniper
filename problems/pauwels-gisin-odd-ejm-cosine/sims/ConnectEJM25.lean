import Std
namespace ConnectEJM25

set_option maxRecDepth 100000
set_option maxHeartbeats 0

-- Each term is an integral coefficient times a root of unity times a monomial.
-- We check polynomial identities coefficient by coefficient in Z[zeta_12].
abbrev Mon := List Int
abbrev Term := Mon × Int × Int

def negMon (x : Mon) := x.map Neg.neg

def root12 (k : Int) : List Int :=
  match k % 12 with
  | 0 => [1,0,0,0]
  | 1 => [0,1,0,0]
  | 2 => [0,0,1,0]
  | 3 => [0,0,0,1]
  | 4 => [-1,0,1,0]
  | 5 => [0,-1,0,1]
  | 6 => [-1,0,0,0]
  | 7 => [0,-1,0,0]
  | 8 => [0,0,-1,0]
  | 9 => [0,0,0,-1]
  | 10 => [1,0,-1,0]
  | _ => [0,1,0,-1]

def coeff (ts : List Term) (m : Mon) : List Int :=
  ts.foldl (fun acc (x,k,c) =>
    if x == m then List.zipWith (· + ·) acc ((root12 k).map (c * ·)) else acc) [0,0,0,0]

def eqPoly (a b : List Term) : Bool :=
  ((a ++ b).map Prod.fst).all (fun m => coeff a m == coeff b m)

def parity (x : Nat) : Bool :=
  (List.range 4).foldl (fun p j => p != x.testBit j) false

def rowTriplet (j : Nat) : List (Nat × Nat) :=
  let zrow := (8,16-2^j)
  if j == 0 then [(1,1),(9,14),zrow]
  else if j == 3 then [(4,12),(12,4),zrow]
  else let a := 2^(j-1)+2^j; [(a,a),(a+8,2^(j-1)+(16-2^(j+1))),zrow]

def rows := (List.range 4).flatMap rowTriplet

-- A phase is affine in formal variables: root12 offset and integer exponents.
abbrev Phase := Int × Mon

def phaseDiff (x y : Phase) : Phase := (x.1-y.1,List.zipWith (· - ·) x.2 y.2)

def pairTerms (odd : Bool) (sgn : Int) (p : Phase) : List Term :=
  if odd then [(p.2,p.1-3,sgn),(negMon p.2,3-p.1,sgn)]
  else [(p.2,p.1,-sgn),(negMon p.2,-p.1,-sgn)]

def rowPoly (h : List Phase) (row : Nat × Nat) : List Term :=
  let (d,b) := row
  let odd := parity (Nat.land d b)
  (List.range 16).flatMap (fun z =>
    let t := Nat.xor z d
    if z < t then pairTerms odd (if parity (Nat.land z b) then -1 else 1)
      (phaseDiff (h.getD z (0,[])) (h.getD t (0,[]))) else [])

def oneVar (q v : List Int) : List Phase := List.zipWith (fun a b => (a,[b])) q v

def zeroLine (q v : List Int) : Bool :=
  let h := oneVar (q.map (3*·)) v
  rows.all (fun r => eqPoly (rowPoly h r) [])

def Q : List Int := [0,0,-1,0,2,-2,-2,1,0,0,-1,0,4,0,-4,-1]
def U : List Int := [0,-2,0,1,0,0,1,-2,0,0,-2,1,-2,0,1,0]
def B : List Int := [0,0,-1,-1,0,0,-1,-1,0,0,-1,-1,0,0,-1,-1]
def V : List Int := [0,1,0,1,1,1,0,0,0,0,1,1,1,0,1,0]
def W : List Int := [0,1,0,0,0,1,0,0,0,0,1,0,0,0,1,0]

theorem q_line : zeroLine Q U = true := by decide
theorem bell_line : zeroLine B V = true := by decide
theorem bell_lift_loop : zeroLine B W = true := by decide

theorem lift_identity : List.zipWith (· + ·) Q U =
    List.zipWith (fun p w => p - 4*w) (List.zipWith (fun b v => b+2*v) B V) W := by decide

-- Source Appendix C, both tables bit-reversed to little-endian; gauge f-w.
def g159 : List Int := [0,-5,-3,0,-5,-6,-3,2,-1,-2,-4,0,1,-1,-9,-3]
def v159 : List Int := [0,2,0,-6,2,0,0,-2,-2,-4,-2,-6,2,-2,0,0]
def sign159 : List Int := [1,-1,-1,1,1,1,1,-1,1,1,-1,1]
def branchPoly : List Term := [([2],-2,2),([-2],2,2),([6],0,-1),([-6],0,-1)]
def scale (s : Int) (p : List Term) := p.map (fun (m,k,c) => (m,k,s*c))

theorem exact_159_line : (List.zip rows sign159).all (fun (r,s) =>
    eqPoly (rowPoly (oneVar g159 v159) r) (scale s branchPoly)) = true := by decide

-- Six-monVar affine phase family. Variables in order a,b,c,d,e,f.
def monVar (j : Nat) : Mon := (List.range 6).map (fun k => if k==j then 1 else 0)
def constant (k : Int) : Phase := (3*k,List.replicate 6 0)
def var (j : Nat) (k : Int := 0) : Phase := (3*k,monVar j)

def six : List Phase := [constant 0,var 1,constant (-1),var 3,var 4,constant (-2),var 5,var 0 1,
    var 0,var 2,var 0 (-1),var 3,var 4 2,var 0,var 5 (-2),constant (-1)]

def sinPoly (m : Mon) : List Term := [(m,-3,1),(negMon m,3,1)]
def cosPoly (m : Mon) : List Term := [(m,0,1),(negMon m,0,1)]
def sub (a b : Mon) := List.zipWith (· - ·) a b

def A := monVar 0
def C := monVar 2
def D := monVar 3
def E := monVar 4
def F := monVar 5
def BV := monVar 1

def P0 := scale (-1) (sinPoly BV ++ sinPoly E ++ cosPoly D ++ cosPoly F ++ cosPoly (sub A D) ++ cosPoly (sub A F)) ++ sinPoly (sub A C) ++ sinPoly (sub A E)
def P1 := scale (-1) (sinPoly C ++ sinPoly (sub A BV) ++ cosPoly (sub A D) ++ cosPoly (sub A F)) ++ sinPoly E ++ sinPoly (sub A E) ++ cosPoly D ++ cosPoly F
def P2 := scale 2 (sinPoly A) ++ scale (-1) (sinPoly (sub BV C))
def expected := [P0,P1,P2,P0,scale (-1) P1,scale (-1) P2,scale (-1) P1,scale (-1) P0,scale (-1) P2,P0,P1,scale (-1) P2]

theorem six_phase_identity : (List.zip rows expected).all (fun (r,p) => eqPoly (rowPoly six r) p) = true := by decide

#print axioms q_line
#print axioms bell_line
#print axioms bell_lift_loop
#print axioms lift_identity
#print axioms exact_159_line
#print axioms six_phase_identity
end ConnectEJM25
