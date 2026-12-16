import Std

/-! Independent finite rational arithmetic certificate of the twelve-facet
construction. Transparent reduced fractions allow kernel computation; no
floating point and no external mathematics library. The geometric and
real fixed-point implications are in the companion manuscript. -/
namespace Schneider12Facet39

structure Q where
  num : Int
  denMinusOne : Nat
  deriving Repr, DecidableEq
namespace Q
def den (x : Q) : Nat := x.denMinusOne + 1
def norm (n : Int) (d : Nat) : Q :=
  if d == 0 then ⟨0,0⟩ else
    let g := Nat.gcd n.natAbs d
    ⟨n / Int.ofNat g, d/g-1⟩
instance : OfNat Q n where ofNat := ⟨Int.ofNat n,0⟩
instance : Neg Q where neg x := ⟨-x.num,x.denMinusOne⟩
instance : Add Q where add x y := norm (x.num*Int.ofNat y.den+y.num*Int.ofNat x.den) (x.den*y.den)
instance : Sub Q where sub x y := x + -y
instance : Mul Q where mul x y := norm (x.num*y.num) (x.den*y.den)
instance : Div Q where div x y := norm (x.num * Int.ofNat y.den * (if y.num<0 then -1 else 1)) (x.den*y.num.natAbs)
def lt (x y : Q) : Bool := x.num*Int.ofNat y.den < y.num*Int.ofNat x.den
def eq (x y : Q) : Bool := x.num*Int.ofNat y.den == y.num*Int.ofNat x.den
def abs (x : Q) : Q := ⟨Int.ofNat x.num.natAbs,x.denMinusOne⟩
def ofInt (n : Int) : Q := ⟨n,0⟩
end Q
abbrev V3 := Q × Q × Q
abbrev Trip := Nat × Nat × Nat
abbrev Vec := List Q
abbrev Mat := List Vec

def sumQ (xs : Vec) : Q := xs.foldl (· + ·) 0
def get (xs : Vec) (i : Nat) : Q := xs.getD i 0
def dot (x y : V3) : Q := x.1*y.1+x.2.1*y.2.1+x.2.2*y.2.2
def cross (x y : V3) : V3 :=
  (x.2.1*y.2.2-x.2.2*y.2.1,x.2.2*y.1-x.1*y.2.2,x.1*y.2.1-x.2.1*y.1)
def scale (t : Q) (x : V3) : V3 := (t*x.1,t*x.2.1,t*x.2.2)
def add (x y : V3) : V3 := (x.1+y.1,x.2.1+y.2.1,x.2.2+y.2.2)
def qrat (n : Int) (d : Nat) : Q := Q.norm n d
def row (x y z : Int) : V3 := (qrat x 10000,qrat y 10000,qrat z 10000)
def rows : List V3 := [row 10000 0 0,row 0 10000 0,row 0 0 10000,
  row 11954 (-3691) 1693,row 1306 1948 (-8593),row (-11926) 3732 (-1506)]
def normals : List V3 := rows ++ rows.map (scale (-1))
def n (i : Nat) : V3 := normals.getD i (0,0,0)
def s0 : Vec := [10007440218161519,10005239433840811,9991653707681265,
  9993648375878054,9994709917232356,9981195963338824].map (fun x : Int => qrat x 10000000000000000)
def oddA : Vec := [0,0,0,12150,10412,-9430].map (fun x : Int => qrat x 10000)
def even (x : Vec) : Vec := x ++ x
def odd (x : Vec) : Vec := x ++ x.map Neg.neg
def h0 := even s0
def radiusFan : Q := 1/1000
def radius : Q := 1/10000000000
def t : Q := 1/2000
def margin : Q := 1/10000000
def ids (t : Trip) : List Nat := [t.1,t.2.1,t.2.2]
def allTriples : List Trip := (List.range 12).flatMap fun i =>
  (List.range 12).flatMap fun j =>
    ((List.range 12).filter fun k => i < j && j < k).map fun k => (i,j,k)
def det (tr : Trip) : Q := dot (n tr.1) (cross (n tr.2.1) (n tr.2.2))
def weights (tr : Trip) : V3 × V3 × V3 :=
  let a := n tr.1; let b := n tr.2.1; let c := n tr.2.2
  let d := dot a (cross b c)
  (scale (1/d) (cross b c),scale (1/d) (cross c a),scale (1/d) (cross a b))
def vertexFrom (tr : Trip) (w : V3 × V3 × V3) (h : Vec) : V3 :=
  add (add (scale (get h tr.1) w.1) (scale (get h tr.2.1) w.2.1)) (scale (get h tr.2.2) w.2.2)
def vertex (tr : Trip) (h : Vec) : V3 := vertexFrom tr (weights tr) h

/-- 0 singular; 1 robustly feasible; 2 robustly excluded; 3 unclassified.
All inequalities use exact rational cross multiplication. -/
def classify (tr : Trip) : Nat :=
  if Q.eq (det tr) 0 then 0 else
    let w := weights tr
    let v := vertexFrom tr w h0
    let js := (List.range 12).filter fun j => !(ids tr).contains j
    let bounds := js.map fun j =>
      let sl := get h0 j - dot (n j) v
      let dv := radiusFan * (1+Q.abs (dot (n j) w.1)+Q.abs (dot (n j) w.2.1)+Q.abs (dot (n j) w.2.2))
      (sl,dv)
    if bounds.all (fun (sl,dv) => Q.lt margin (sl-dv)) then 1
    else if bounds.any (fun (sl,dv) => Q.lt margin (-sl-dv)) then 2 else 3

def classes := allTriples.map fun tr => (tr,classify tr)
def fanCheck : Bool :=
  allTriples.length == 220 &&
  (classes.filter fun c => c.2 == 0).length == 60 &&
  (classes.filter fun c => c.2 == 1).length == 20 &&
  (classes.filter fun c => c.2 == 2).length == 140 &&
  (classes.all fun c => c.2 != 3)
def supportCheck : Bool :=
  !(Q.eq (det (0,1,2)) 0) &&
  h0.all (Q.lt radiusFan) && oddA.all (fun a => Q.lt (radius+t*Q.abs a) radiusFan)

def cycles : List (List Trip) := [
 [(0,2,3),(0,3,11),(0,4,11),(0,1,4),(0,1,2)],
 [(0,1,2),(0,1,4),(1,4,9),(1,5,9),(1,2,5)],
 [(1,2,5),(2,5,10),(2,3,10),(0,2,3),(0,1,2)],
 [(2,3,10),(3,7,10),(3,7,11),(0,3,11),(0,2,3)],
 [(0,1,4),(0,4,11),(4,8,11),(4,8,9),(1,4,9)],
 [(1,2,5),(1,5,9),(5,6,9),(5,6,10),(2,5,10)],
 [(6,8,9),(6,7,8),(6,7,10),(5,6,10),(5,6,9)],
 [(6,7,10),(6,7,8),(7,8,11),(3,7,11),(3,7,10)],
 [(4,8,9),(4,8,11),(7,8,11),(6,7,8),(6,8,9)],
 [(4,8,9),(6,8,9),(5,6,9),(1,5,9),(1,4,9)],
 [(2,3,10),(2,5,10),(5,6,10),(6,7,10),(3,7,10)],
 [(3,7,11),(7,8,11),(4,8,11),(0,4,11),(0,3,11)]]
def cyc (i : Nat) := cycles.getD i []
def cyclePairs (c : List Trip) := c.zip (c.drop 1 ++ c.take 1)
def area (i : Nat) (h : Vec) : Q :=
  let c := (cyc i).map fun tr => vertex tr h
  (sumQ ((c.zip (c.drop 1++c.take 1)).map fun (v,w) => dot (n i) (cross v w)))/2

def cycleCheck : Bool :=
  let feasible := (classes.filter fun x => x.2 == 1).map Prod.fst
  (List.range 12).all fun i =>
    let c := cyc i
    let expected := feasible.filter fun tr => (ids tr).contains i
    c.length == 5 && c.eraseDups.length == 5 && expected.length == 5 &&
    c.all expected.contains && expected.all c.contains &&
    (cyclePairs c).all (fun (a,b) => ((ids a).filter (ids b).contains).length == 2) &&
    Q.lt 0 (area i h0)

def range6 := List.range 6
def basis (j : Nat) : Vec := range6.map fun k => if j==k then 1 else 0
def plus (x y : Vec) : Vec := List.zipWith (· + ·) x y
def coeff (i j k : Nat) : Q :=
  if j==k then area i (even (basis j)) else
    (area i (even (plus (basis j) (basis k)))-area i (even (basis j))-area i (even (basis k)))/2
def matrix (i : Nat) : Mat := range6.map fun j => range6.map fun k => coeff i j k
def mats : List Mat := (List.range 12).map matrix
def getMat (ms : List Mat) (i : Nat) : Mat := ms.getD i []
def entry (m : Mat) (i j : Nat) : Q := get (m.getD i []) j
def matEq (m n : Mat) : Bool := range6.all fun i => range6.all fun j => Q.eq (entry m i j) (entry n i j)
def quad (m : Mat) (x : Vec) : Q := sumQ (range6.flatMap fun i => range6.map fun j => get x i * entry m i j * get x j)
def bvals : Vec := (List.range 12).map fun i => area i (odd oddA)

def areaCheck : Bool :=
  let ms := mats; let b := bvals
  range6.all (fun i => matEq (getMat ms i) (getMat ms (i+6)) &&
    Q.eq (get b i) (get b (i+6)) && Q.lt (get b i) 0 &&
    Q.eq (quad (getMat ms i) s0) (area i h0))

-- Rational rounded inverse, independently checked by ||I-LJ||_infty.
def L : Mat := [[-15203701,9958675,15070120,-3549558,16367459,-3544907],
 [9958675,-15089761,15039802,9442802,14288650,9413639],
 [15070120,15039802,-15048794,9328502,-10054454,9426986],
 [-5657564,15050679,14868498,-9446193,18801551,-9070482],
 [12985941,11336614,-7977203,9359025,-19007440,9435133],
 [-5616031,14913589,14934734,-9015707,18839984,-9574457]].map
 (fun row : List Int => row.map fun x => qrat x 100000000)

def contractionCheck : Bool :=
  let ms := mats.take 6
  let J := range6.map fun i => range6.map fun j =>
    2 * sumQ (range6.map fun k => entry (getMat ms i) j k * get s0 k)
  let F0 := range6.map fun i => quad (getMat ms i) s0 + get bvals i
  let etaBound : Q := 1/100000000000
  let deltaBound : Q := 1/100000
  let cBound : Q := 100
  let etaOK := range6.all fun i => Q.lt (Q.abs (sumQ (range6.map fun j => entry L i j * get F0 j))) etaBound
  let deltaOK := range6.all fun i => Q.lt (sumQ (range6.map fun j => Q.abs ((if i==j then 1 else 0)-sumQ (range6.map fun k => entry L i k * entry J k j)))) deltaBound
  let cOK := range6.all fun i => Q.lt (sumQ (range6.flatMap fun j => range6.map fun k => Q.abs (sumQ (range6.map fun l => entry L i l * entry (getMat ms l) j k)))) cBound
  etaOK && deltaOK && cOK && Q.lt (etaBound+deltaBound*radius+cBound*radius*radius) radius && Q.lt (deltaBound+2*cBound*radius) 1

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem support_verified : supportCheck = true := by native_decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem fan_verified : fanCheck = true := by native_decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem cycles_verified : cycleCheck = true := by native_decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem areas_verified : areaCheck = true := by native_decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem contraction_verified : contractionCheck = true := by native_decide

#print axioms support_verified
#print axioms fan_verified
#print axioms cycles_verified
#print axioms areas_verified
#print axioms contraction_verified
end Schneider12Facet39
