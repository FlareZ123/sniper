import Std
set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace HyperfiveReview103

-- The group law uses labels 0..3, with additive zero encoded as 4.
-- Independent enumeration: only use commutativity to reduce row options;
-- test associativity and reversibility directly on all five labels.
def op (cyc : Bool) (a b : Nat) : Nat := if cyc then (a+b)%4 else a ^^^ b
def inv (cyc : Bool) (a : Nat) : Nat := if cyc then (4-a)%4 else a
def bit (a : Nat) : Nat := 2^a
def elems (m : Nat) : List Nat := (List.range 5).filter (fun a => m.testBit a)
def mask (a : List Nat) : Nat := a.foldl (fun m i => m ||| bit i) 0
def translate (cyc : Bool) (a m : Nat) : Nat :=
  mask ((elems m).map fun c => if c=4 then 4 else op cyc a c)
def rowOp (cyc : Bool) (R : List Nat) (a b : Nat) : Nat :=
  if a=4 then bit b else if b=4 then bit a
  else translate cyc a (R.getD (op cyc (inv cyc a) b) 0)
def neg (cyc : Bool) (e a : Nat) : Nat := if a=4 then 4 else op cyc e a

def sumMask (M : Nat) (f : Nat → Nat) : Nat := (elems M).foldl (fun m x => m ||| f x) 0

def rev (cyc : Bool) (e : Nat) (R : List Nat) : Bool :=
  let A := rowOp cyc R
  (List.range 5).all fun b => (List.range 5).all fun c =>
    ((A 0 b).testBit c == (A c e).testBit b)

def valid (cyc : Bool) (e : Nat) (R : List Nat) : Bool :=
  let A := rowOp cyc R
  rev cyc e R &&
  (List.range 4).all (fun b => R.getD b 0 != 0) &&
  (List.range 4).all fun b => (List.range 4).all fun c =>
      (sumMask (A 0 b) (fun d => A d c) == sumMask (A b c) (A 0))

def options (e b : Nat) : List Nat := (List.range 16).map (fun m => m + if b=e then 16 else 0)
def fixed (cyc : Bool) (e b : Nat) : List Nat := (options e b).filter (fun m => translate cyc b m == m)
def candidates (cyc : Bool) (e : Nat) : List (List Nat) :=
  if cyc then
    (options e 0).flatMap fun a => (options e 1).flatMap fun b =>
      (fixed cyc e 2).map fun c => [a,b,c,translate cyc 3 b]
  else
    (options e 0).flatMap fun a => (fixed cyc e 1).flatMap fun b =>
      (fixed cyc e 2).flatMap fun c => (fixed cyc e 3).map fun d => [a,b,c,d]

def autos (cyc : Bool) : List (List Nat) :=
  if cyc then [[0,1,2,3,4],[0,3,2,1,4]] else
  [[0,1,2,3,4],[0,1,3,2,4],[0,2,1,3,4],[0,2,3,1,4],[0,3,1,2,4],[0,3,2,1,4]]

def rename (p R : List Nat) : List Nat :=
  (List.range 4).map fun b => mask ((elems (R.getD (p.idxOf b) 0)).map (fun i => p.getD i 4))
def lexLE : List Nat → List Nat → Bool
  | [], _ => true
  | _::_, [] => false
  | a::as,b::bs => a < b || (a == b && lexLE as bs)

def canonical (cyc : Bool) (e : Nat) (R : List Nat) : Bool :=
  (autos cyc).all fun p => p.getD e 4 != e || lexLE R (rename p R)
def rows (cyc : Bool) (e : Nat) : List (List Nat) :=
  (candidates cyc e).filter (fun R => valid cyc e R && canonical cyc e R)

def C0 : List (List Nat) := [[17,12,10,6],[22,13,15,14],[23,13,15,14],[30,3,5,9],[30,15,15,15],[31,3,5,9],[31,15,15,15]]
def C2 : List (List Nat) := [[1,3,31,9],[2,8,16,4],[3,11,31,13],[5,3,31,9],[6,11,26,13],[7,11,31,13],[11,15,31,15],[14,15,26,15],[15,15,31,15]]
def V0 : List (List Nat) := [[17,12,10,6],[30,3,5,9],[30,15,15,15],[31,3,5,9],[31,15,15,15]]
def V1 : List (List Nat) := [[1,31,5,9],[3,31,5,9],[5,31,5,15],[13,31,15,15],[14,28,15,15],[15,31,15,15]]

#eval [(candidates true 0).length,(candidates true 2).length,(candidates false 0).length,(candidates false 1).length]
#eval rows true 0
#eval rows true 2
#eval rows false 0
#eval rows false 1

theorem c0_exact : rows true 0 = C0 := by decide
theorem c2_exact : rows true 2 = C2 := by decide
theorem v0_exact : rows false 0 = V0 := by decide
theorem v1_exact : rows false 1 = V1 := by decide

-- Independent finite-field calculation: find the first primitive element
-- rather than accepting a generator supplied by the manuscript.
structure FF where
  p : Nat
  degree : Nat
  d : Nat
  deriving DecidableEq, Repr

def FF.q (F : FF) : Nat := F.p ^ F.degree
def FF.mul (F : FF) (a b : Nat) : Nat :=
  if F.degree=1 then a*b%F.p else
  let (x,y,z,w) := (a%F.p,a/F.p,b%F.p,b/F.p)
  (x*z+F.d*y*w)%F.p + F.p*((x*w+y*z)%F.p)
def FF.add1 (F : FF) (a : Nat) : Nat := if F.degree=1 then (a+1)%F.p else (a%F.p+1)%F.p + F.p*(a/F.p)
def FF.powers (F : FF) (g : Nat) : Nat → Nat → List Nat
  | 0, _ => []
  | n+1, x => x :: F.powers g n (F.mul g x)
def FF.generator (F : FF) : Nat :=
  ((List.range' 1 (F.q-1)).find? fun g =>
    let P := F.powers g (F.q-1) 1
    (List.range' 1 (F.q-1)).all (fun a => P.contains a)).getD 0

def FF.row (F : FF) : List Nat :=
  let P := F.powers F.generator (F.q-1) 1
  let lab := fun x => if x=0 then 4 else P.idxOf x % 4
  let R := (List.range 4).map fun b => mask (((List.range' 1 (F.q-1)).filter (fun x => lab x == b)).map (fun x => lab (F.add1 x)))
  let S := rename [0,3,2,1,4] R
  if lexLE R S then R else S

def fields : List FF := [⟨5,1,0⟩,⟨3,2,2⟩,⟨13,1,0⟩,⟨17,1,0⟩,⟨5,2,2⟩,⟨29,1,0⟩,⟨37,1,0⟩,⟨41,1,0⟩,⟨7,2,3⟩,⟨53,1,0⟩]

def expectedFinite : List (List Nat) := [[2,8,16,4],[17,12,10,6],[6,11,26,13],[22,13,15,14],[23,13,15,14],[11,15,31,15],[15,15,31,15],[30,15,15,15],[31,15,15,15],[15,15,31,15]]

#eval fields.map (fun F => (F.q,F.generator,F.row))
theorem fields_primitive : fields.all (fun F => F.generator != 0 && (F.powers F.generator (F.q-1) 1).length == F.q-1 && (List.range' 1 (F.q-1)).all (fun a => (F.powers F.generator (F.q-1) 1).contains a)) = true := by decide
theorem finite_exact : fields.map FF.row = expectedFinite := by decide

-- Independent exact witness checker for rational multiplicative characters.
-- Work with signed numerator/positive denominator; no rounding or real logs.
def strip (p : Int) : Nat → Int → Nat × Int
  | 0, n => (0,n)
  | k+1, n => if n != 0 && n%p == 0 then
      let (v,u) := strip p k (n/p)
      (v+1,u)
    else (0,n)
def splitUnit (p n : Int) : Nat × Int := strip p (n.natAbs+1) n
def valParity (p n d : Int) : Nat := ((splitUnit p n).1+(splitUnit p d).1)%2
def h2 (n d : Int) : Nat :=
  let u := (splitUnit 2 n).2
  let v := (splitUnit 2 d).2
  if u%4 == v%4 then 0 else 1

def residueBit (p n : Int) : Nat :=
  let u := (splitUnit p n).2%p
  if (List.range p.toNat).any (fun j => (Int.ofNat j)^2%p == u) then 0 else 1

def quadBit (p n d : Int) : Nat := (residueBit p n+residueBit p d)%2

def charLabel (kind : Nat) (n d : Int) : Nat :=
  if n=0 then 4 else
  match kind with
  | 0 => valParity 2 n d+2*valParity 3 n d
  | 1 => (if n<0 then 1 else 0)+2*valParity 2 n d
  | 2 => h2 n d+2*valParity 2 n d
  | _ => quadBit 3 n d+2*quadBit 5 n d

-- For each character, independently enumerate bounded rational witnesses,
-- checking both input and output labels. This proves lower inclusions only.
def witnessMask (kind b : Nat) : Nat :=
  mask (((List.range 41).flatMap fun i => (List.range' 1 12).filterMap fun j =>
    let n := Int.ofNat i-20
    let d := Int.ofNat j
    if n != 0 && charLabel kind n d == b then some (charLabel kind (n+d) d) else none))
def rationalRows : List (List Nat) := (List.range 4).map (fun k => (List.range 4).map (witnessMask k))
#eval rationalRows

theorem rational_lower_rows : rationalRows = [[31,15,15,15],[5,31,5,15],[13,31,15,15],[15,31,15,15]] := by decide

-- Arithmetic core of the U upper inclusion, for odd signed 2-units.
theorem odd_same_residue_sum (n d : Int) (hn : n%2=1) (hd : d%2=1) (he : n%4=d%4) : (n+d)%4=2 := by omega
theorem four_divisible_sum (n d : Int) (hn : n%4=0) : (n+d)%4=d%4 := by omega

-- Classification counts; e is the opposite of the multiplicative identity.
def allRows : List (Bool × Nat × List Nat) :=
  [(true,0),(true,2),(false,0),(false,1)].flatMap fun (g,e) => (rows g e).map (fun R => (g,e,R))
def finiteType (x : Bool × Nat × List Nat) : Bool := x.1 && expectedFinite.contains x.2.2
def infiniteType (x : Bool × Nat × List Nat) : Bool := x.2.2.getD x.2.1 0 == 31

theorem exact_counts :
  allRows.length=27 ∧ (allRows.filter finiteType).length=9 ∧
  (allRows.filter infiniteType).length=15 ∧ (allRows.filter (fun x => finiteType x && infiniteType x)).length=3 := by
  simp only [allRows, List.flatMap_cons, List.flatMap_nil, c0_exact, c2_exact, v0_exact, v1_exact]
  decide

#print axioms c0_exact
#print axioms c2_exact
#print axioms v0_exact
#print axioms v1_exact
#print axioms fields_primitive
#print axioms finite_exact
#print axioms rational_lower_rows
#print axioms odd_same_residue_sum
#print axioms four_divisible_sum
#print axioms exact_counts
end HyperfiveReview103
