import Std

namespace ConnectEJM36

-- All coefficients of physical Pauli expectations, in Z[zeta],
-- zeta=exp(i*pi/6), represented using zeta^4=zeta^2-1.
abbrev C := Int × Int × Int × Int
abbrev Mon := List Int
abbrev Phase := Int × Mon
abbrev Term := Mon × Int × Int

def mulZ (x : C) : C := (-x.2.2.2,x.1,x.2.1+x.2.2.2,x.2.2.1)
def rt (k : Int) : C := ((List.range (k%12).toNat).foldl (fun x _ => mulZ x) (1,0,0,0))
def addC (x y : C) : C := (x.1+y.1,x.2.1+y.2.1,x.2.2.1+y.2.2.1,x.2.2.2+y.2.2.2)
def sc (k : Int) (x : C) : C := (k*x.1,k*x.2.1,k*x.2.2.1,k*x.2.2.2)
def coefficient (xs : List Term) (m : Mon) : C :=
  xs.foldl (fun a (q,k,c) => if q=m then addC a (sc c (rt k)) else a) (0,0,0,0)
def eqP (a b : List Term) : Bool :=
  (((a++b).map Prod.fst).eraseDups).all fun m => coefficient a m == coefficient b m

def wt (x : Nat) : Nat := ((List.range 4).filter (fun j => x.testBit j)).length
def reverseBits (x : Nat) : Nat := (List.range 4).foldl (fun acc j => acc + if x.testBit j then 2^(3-j) else 0) 0

-- Gauge h(z)=(pi/2)(f(z)-wt z). Reconstruct directly from source tables.
def sourceF : List Int := [0,0,0,3,0,0,1,0,0,0,0,2,0,1,3,3]
def source3G : List Int := [0,2,-2,7,0,2,3,0,-2,4,0,8,6,9,11,9]
def gauge3G (z : Nat) : Int := source3G[reverseBits z]! - 3*(wt z : Int)
def slope3 (z : Nat) : Int := 3*sourceF[reverseBits z]! - source3G[reverseBits z]!
def class159 : List Phase := (List.range 16).map (fun z => (gauge3G z,[slope3 z]))

theorem source_gauge : (List.range 16).map gauge3G = [0,-5,-3,0,-5,-6,-3,2,-1,-2,-4,0,1,-1,-9,-3] := by decide
theorem source_slope : (List.range 16).map slope3 = [0,2,0,-6,2,0,0,-2,-2,-4,-2,-6,2,-2,0,0] := by decide

-- Direct source circuit: undo suffix-parity CNOT permutation at output x.
-- Each amplitude scaled by sqrt(32) is the sum of two unit monomials.
def amp (h : List Phase) (x : Nat) : List Phase :=
  let y := x ^^^ (x >>> 1)
  [0,1].map fun k =>
    let z := y%8+8*k
    let (a,m) := h[z]!
    (a+3*(wt z : Int)+(if y.testBit 3 && k=1 then 6 else 0),m)

def dest (p j x : Nat) : Nat := if p=2 then x else x ^^^ 2^j
def factor (p j x : Nat) : Int :=
  if p=0 then 0 else if p=1 then (if x.testBit j then 9 else 3)
  else if x.testBit j then 6 else 0

def negMon (x : Mon) := x.map Neg.neg
def subMon (x y : Mon) := List.zipWith (· - ·) x y

def physPoly (h : List Phase) (j p : Nat) : List Term :=
  (List.range 16).flatMap fun x =>
    (amp h x).flatMap fun (a,m) =>
      (amp h (dest p j x)).map fun (b,q) => (subMon m q,a-b+factor p j x,1)

def sign159 : List Int := [1,-1,-1,1,1,1,1,-1,1,1,-1,1]
def branch : List Term := [([2],-2,2),([-2],2,2),([6],0,-1),([-6],0,-1)]
def scale (s : Int) (ts : List Term) := ts.map fun (m,k,c) => (m,k,s*c)
def adj (j p : Nat) : Int := if j=3 && p=1 then -1 else 1

def checkClass : Bool := (List.range 4).all fun j => (List.range 3).all fun p =>
  eqP (physPoly class159 j p) (scale (2*adj j p*sign159[3*j+p]!) branch)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem literal_class159 : checkClass = true := by decide

-- Six-variable affine gauge as in the analytic path; verify the entire
-- multivariate coefficient identity in the actual circuit, not paired rows.
def mvar (j : Nat) : Mon := (List.range 6).map (fun k => if k=j then 1 else 0)
def con (k : Int) : Phase := (3*k,List.replicate 6 0)
def var (j : Nat) (k : Int := 0) : Phase := (3*k,mvar j)
def six : List Phase := [con 0,var 1,con (-1),var 3,var 4,con (-2),var 5,var 0 1,
    var 0,var 2,var 0 (-1),var 3,var 4 2,var 0,var 5 (-2),con (-1)]
def sin2 (m : Mon) : List Term := [(m,-3,1),(negMon m,3,1)]
def cos2 (m : Mon) : List Term := [(m,0,1),(negMon m,0,1)]
def a := mvar 0
def b := mvar 1
def c := mvar 2
def d := mvar 3
def e := mvar 4
def f := mvar 5
def p0 := scale (-1) (sin2 b ++ sin2 e ++ cos2 d ++ cos2 f ++ cos2 (subMon a d) ++ cos2 (subMon a f)) ++ sin2 (subMon a c) ++ sin2 (subMon a e)
def p1 := scale (-1) (sin2 c ++ sin2 (subMon a b) ++ cos2 (subMon a d) ++ cos2 (subMon a f)) ++ sin2 e ++ sin2 (subMon a e) ++ cos2 d ++ cos2 f
def p2 := scale 2 (sin2 a) ++ scale (-1) (sin2 (subMon b c))
def expect := [p0,p1,p2,p0,scale (-1) p1,scale (-1) p2,scale (-1) p1,scale (-1) p0,scale (-1) p2,p0,p1,scale (-1) p2]
def checkSix : Bool := (List.range 4).all fun j => (List.range 3).all fun p =>
  eqP (physPoly six j p) (scale (2*adj j p) expect[3*j+p]!)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem literal_six_phase : checkSix = true := by decide

-- Exact real phase lift endpoints and zero lines.
def Q : List Int := [0,0,-1,0,2,-2,-2,1,0,0,-1,0,4,0,-4,-1]
def U : List Int := [0,-2,0,1,0,0,1,-2,0,0,-2,1,-2,0,1,0]
def B : List Int := (List.range 16).map fun z => if z.testBit 1 then -1 else 0
def V : List Int := [0,1,0,1,1,1,0,0,0,0,1,1,1,0,1,0]
def W : List Int := [0,1,0,0,0,1,0,0,0,0,1,0,0,0,1,0]
def zeroLine (q v : List Int) : Bool :=
  let h := List.zipWith (fun a b => (3*a,[b])) q v
  (List.range 4).all fun j => (List.range 3).all fun p => eqP (physPoly h j p) []

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem literal_q_line : zeroLine Q U = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem literal_bell_line : zeroLine B V = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem literal_bell_loop : zeroLine B W = true := by decide

theorem exact_join : List.zipWith (·+·) Q U = List.zipWith (fun b w => b-4*w) (List.zipWith (fun b v => b+2*v) B V) W := by decide

-- The real polynomial endpoint of Theorem 2 is w-z2, not just mod four.
def fEJM (z : Nat) : Int := (wt z : Int)-1+(if z=0 then 1 else 0)
def evenPert (z : Nat) : Int := if z=0 || z.testBit 1 then 0 else 1
theorem literal_bell_endpoint : (List.range 16).map (fun z => fEJM z + evenPert z - (wt z : Int)) = B := by decide

-- Source endpoint and four-segment endpoint match the affine table exactly.
def evalPhase (x : Phase) (vals : List Int) : Int := x.1 + (List.zipWith (·*·) x.2 vals).foldl (·+·) 0
theorem literal_start : six.map (fun x => evalPhase x [-1,-5,-2,0,-5,-3]) = (List.range 16).map gauge3G := by decide
theorem literal_finish : six.map (fun x => evalPhase x [0,0,0,0,6,-6]) = Q.map (3*·) := by decide

#print axioms source_gauge
#print axioms source_slope
#print axioms literal_class159
#print axioms literal_six_phase
#print axioms literal_q_line
#print axioms literal_bell_line
#print axioms literal_bell_loop
#print axioms exact_join
#print axioms literal_bell_endpoint
#print axioms literal_start
#print axioms literal_finish
end ConnectEJM36
