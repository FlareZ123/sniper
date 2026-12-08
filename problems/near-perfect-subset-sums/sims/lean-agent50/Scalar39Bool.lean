import Std

namespace Scalar39Agent50
set_option maxRecDepth 100000
set_option maxHeartbeats 0

abbrev Odd := Nat × Nat × Nat × Nat

def moments (u : Odd) : List Nat :=
  let (a,b,c,d) := u
  [1,0,0,a,0,b,6*a*a%11,c,a*b%11,d,(4+7*a*c+6*b*b)%11]

def low (u : Odd) : List Nat := (List.range 11).map fun x =>
  (12 - (((moments u).zipIdx.map fun (v,k) => v * x^(10-k)).sum % 11)) % 11

def scale (s : Nat) (u : Odd) : Odd :=
  let (a,b,c,d) := u
  (a*s^3%11,b*s^5%11,c*s^7%11,d*s^9%11)

def code (u : Odd) : Nat :=
  let (a,b,c,d) := u
  1331*a+121*b+11*c+d

def decode (n : Nat) : Odd := (n/1331%11,n/121%11,n/11%11,n%11)

def canon (u : Odd) : Bool := (List.range 10).all fun i => code u <= code (scale (i+1) u)

-- A radix-256 lane for every (z-degree, residue), 40 rows x 11 lanes.
-- Bit masks isolate the cyclic wrap *within* each row.
def rowRadix : Nat := 256^11
def totalRadix : Nat := rowRadix^40
def rowOnes : Nat := (totalRadix-1)/(rowRadix-1)
def allOnes : Nat := (totalRadix-1)/255

def laneAdd (a b : Nat) : Nat :=
  let s := a+b
  let f := (((s+7*allOnes) &&& (128*allOnes)) >>> 7)
  s-121*f

def laneRotate (x a : Nat) : Nat :=
  let t := x%11
  let q := 256^(11-t)
  ((a &&& ((q-1)*rowOnes))*256^t) + ((a &&& ((rowRadix-q)*rowOnes))/q)

def lane (a k y : Nat) : Nat := a / 256^(11*k+y%11) % 256

def addIndex (x a : Nat) : Nat := laneAdd a ((rowRadix*laneRotate x a)%totalRadix)

def labels (a : List Nat) : List Nat :=
  (a.zipIdx.flatMap fun (c,x) => List.replicate c x)

def lowRows (a : List Nat) : Nat := (labels a).foldl (fun rows x => addIndex x rows) 1

def choose (n k : Nat) : Nat :=
  if k > n then 0 else (List.range k).foldl (fun a i => a*(n-i)/(i+1)) 1

def base (f : Nat) (b k y : Nat) : Nat :=
  ((List.range (min b (k/11)+1)).map fun j => choose b j * lane f (k-11*j) y).sum % 121

def choose11 : List Nat := [1,11,55,165,330,462,462,330,165,55,11,1]

def col (f : Nat) (b x y : Nat) : Nat :=
  ((List.range 10).map fun i =>
    let j := i+1
    (choose11[j]!/11) * base f (b-1) (39-j) ((y+110-x*j)%11)).sum % 11

def target : Nat := 2474274079018093819600

def plus11 (a b : Nat) : Nat :=
  let s := a+b
  let f := (((s+117*((256^5-1)/255)) &&& (128*((256^5-1)/255))) >>> 7)
  s-11*f

def sig (a : List Nat) : Nat := (a.zipIdx.map fun (x,i) => x*256^i).sum

def needed (f : Nat) (b : Nat) : Option Nat :=
  let C := (List.range 5).map fun i => base f b 39 (i+1)
  if C.all (fun c => c%11 == target%11) then
    some (sig (C.map fun c => ((target%121+121-c)%121)/11))
  else none

def columns (f : Nat) (b : Nat) : Array Nat :=
  ((List.range 11).map fun x => sig ((List.range 5).map fun i => col f b x (i+1))).toArray

-- A nondecreasing multiset of b labels is a high-digit weak composition.
def highSearch (cols : Array Nat) (need : Nat) (b start acc : Nat) : List (List Nat) :=
  match b with
  | 0 => if acc == need then [[]] else []
  | b+1 => (List.range (11-start)).flatMap fun i =>
      let x := start+i
      (highSearch cols need b x (plus11 acc cols[x]!)).map (fun xs => x::xs)

def build (a hi : List Nat) : List Nat :=
  (a.zipIdx.map fun (c,x) => c+11*(hi.count x))

def frontier (u : Odd) : List (List Nat) :=
  if !canon u then [] else
  let a := low u
  if a.sum > 78 || a.sum%11 != 1 then [] else
    let b := (78-a.sum)/11
    let f := lowRows a
    match needed f b with
    | none => []
    | some need => (highSearch (columns f b) need b 0 0).map (build a)

def scan (start len : Nat) : List (List Nat) :=
  (List.range' start len).flatMap fun i => frontier (decode i)

-- All 11^4 moment tuples, normalized by scale.
def balanced : List Nat := 8 :: List.replicate 10 7
def exceptional : List Nat := [18,3,6,13,3,10,4,6,6,1,8]

def highCheck (cols : Array Nat) (need : Nat) (a : List Nat) (b start acc : Nat) (hi : List Nat) : Bool :=
  match b with
  | 0 => if acc == need then
      let n := build a hi
      n == balanced || n == exceptional
    else true
  | b+1 => (List.range (11-start)).all fun i =>
      let x := start+i
      highCheck cols need a b x (plus11 acc cols[x]!) (x::hi)

def check (u : Odd) : Bool :=
  if !canon u then true else
  let a := low u
  if a.sum > 78 || a.sum%11 != 1 then true else
    let b := (78-a.sum)/11
    let f := lowRows a
    match needed f b with
    | none => true
    | some need => highCheck (columns f b) need a b 0 0 []

def checkRange (start len : Nat) : Bool := (List.range' start len).all fun i => check (decode i)

theorem checkAppend (s a b : Nat) : checkRange s (a+b) = (checkRange s a && checkRange (s+a) b) := by
  unfold checkRange
  have h : List.range' s (a+b) = List.range' s a ++ List.range' (s+a) b := by
    simpa only [Nat.one_mul] using (List.range'_append (s:=s) (m:=a) (n:=b) (step:=1)).symm
  rw [h, List.all_append]
end Scalar39Agent50
