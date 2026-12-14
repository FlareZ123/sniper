import Std

namespace ThreeTerminal91
local instance : Monad List where
  pure a := [a]
  bind xs f := xs.flatMap f

abbrev V := Nat × Nat × Nat
abbrev Shape := Nat × Nat × Nat × List V
abbrev Signs := Nat × Nat × Nat

def triples (u v w : Nat) : List V := do
  let x ← List.range (u+1)
  let y ← List.range (v+1)
  let z ← List.range (w+1)
  pure (x,y,z)

def mass : V → Nat
  | (x,y,z) => x+y+z

def lexLE : V → V → Bool
  | (x,y,z),(a,b,c) => x<a || (x==a && (y<b || (y==b && z≤c)))

-- Sorted component-stub multisets. Each component has boundary >=3,
-- at most 2 stubs at the third terminal, and >=1 at the first two.
def groups : Nat → Nat → Nat → Nat → V → List (List V)
  | fuel,u,v,w,last =>
    if u+v+w==0 then [[]]
    else match fuel with
    | 0 => []
    | fuel+1 => do
      let g ← triples u v (min w 2)
      let (x,y,z) := g
      if mass g≥3 && x+y≥1 && lexLE last g then
        let gs ← groups fuel (u-x) (v-y) (w-z) g
        pure (g::gs)
      else []

def cutContribution (i : Nat) (g : V) : Nat :=
  let (x,y,z) := g
  let a := if i==0 then x else if i==1 then y else z
  min a (mass g-a)

def cutOK (a b c : Nat) (gs : List V) : Bool :=
  let sums := fun i => (gs.map (cutContribution i)).sum
  a+b+sums 0≥3 && a+c+sums 1≥3 && b+c+sums 2≥3

def shapes (d : Nat) : List Shape := do
  let a ← List.range 4
  let b ← List.range (4-a)
  let c ← List.range (4-a)
  if b+c>d then [] else
    let gs ← groups 6 (3-a-b) (3-a-c) (d-b-c) (0,0,0)
    if cutOK a b c gs then pure (a,b,c,gs) else []

def bits : Nat → List (List Nat)
  | 0 => [[]]
  | n+1 => (bits n).flatMap (fun xs => [0::xs,1::xs])

def add : V → V → V
  | (a,b,c),(x,y,z) => ((a+x)%4,(b+y)%4,(c+z)%4)

def conv (xs ys : List V) : List V :=
  (xs.flatMap fun x => ys.map (add x)).eraseDups

def groupSet (g : V) (p : Nat) : List V :=
  let (u,v,w) := g
  ((triples u v w).filter (fun t => mass t%2==p)).map
    (fun (x,y,z) => (x%4,y%4,z%4)) |>.eraseDups

def pairSet (i j n neg : Nat) : List V := (do
  let a ← List.range (n-neg+1)
  let b ← List.range (neg+1)
  let v := fun k => if k==i then (a+b)%4 else if k==j then (a+neg-b)%4 else 0
  pure (v 0,v 1,v 2) : List V).eraseDups

def profileStates (s : Shape) (ns : Signs) (ps : List Nat) : List V :=
  let (a,b,c,gs) := s
  let (x,y,z) := ns
  let base := conv (conv (pairSet 0 1 a x) (pairSet 0 2 b y)) (pairSet 1 2 c z)
  (gs.zip ps).foldl (fun acc (g,p) => conv acc (groupSet g p)) base

def response (s : Shape) (ns : Signs) (ps : List Nat) : List Nat :=
  (((profileStates s ns ps).filter (fun (x,y,z) => x%2==0 && y%2==0 && z%2==0)).map
    (fun (x,y,z) => 2*((x/2+y/2)%2)+((x/2+z/2)%2))).eraseDups

def compatibleProfiles (s : Shape) : List (Signs × List Nat) := do
  let (a,b,c,gs) := s
  let ns ← triples a b c
  let ps ← bits gs.length
  if (mass ns+ps.sum)%2==0 then pure (ns,ps) else []

def isExceptional (s : Shape) (ns : Signs) : Bool :=
  s == (1,1,1,[(1,1,1)]) && mass ns==1

def missing (ns : Signs) : Nat :=
  let (x,y,_) := ns
  if x==1 then 1 else if y==1 then 2 else 3

-- 64-bit support of residues x+4*y+16*z. For each axis rotate
-- within its groups of four residue values. These masks split the
-- nonwrapping and wrapping positions exactly.
def rotate (m stride a : Nat) : Nat :=
  if a==0 then m else
  let low := if stride==1 then
      if a==1 then 8608480567731124087 else if a==2 then 3689348814741910323 else 1229782938247303441
    else if stride==4 then
      if a==1 then 1152657617789587455 else if a==2 then 71777214294589695 else 4222189076152335
    else
      if a==1 then 281474976710655 else if a==2 then 4294967295 else 65535
  ((m &&& low) <<< (a*stride)) ||| ((m &&& (18446744073709551615-low)) >>> ((4-a)*stride))

def shift (m : Nat) (t : V) : Nat :=
  let (x,y,z) := t
  rotate (rotate (rotate m 1 x) 4 y) 16 z

def convMask (m : Nat) (ts : List V) : Nat :=
  ts.foldl (fun acc t => acc ||| shift m t) 0

def profileMask (s : Shape) (ns : Signs) (ps : List Nat) : Nat :=
  let (a,b,c,gs) := s
  let (x,y,z) := ns
  let base := convMask (convMask (convMask 1 (pairSet 0 1 a x)) (pairSet 0 2 b y)) (pairSet 1 2 c z)
  (gs.zip ps).foldl (fun acc (g,p) => convMask acc (groupSet g p)) base

def attainable (m k : Nat) : Bool :=
  let b := k/2
  let c := k%2
  m.testBit (8*b+32*c) || m.testBit (2+8*(1-b)+32*(1-c))

-- Independent check of the rotation masks on all 64 singletons and
-- all 64 shifts; distributivity over bitwise OR extends it to supports.
def checkShift : Bool := (List.range 64).all fun n => (triples 3 3 3).all fun (x,y,z) =>
  let i := ((n%4+x)%4)+4*((n/4%4+y)%4)+16*((n/16+z)%4)
  shift (1<<<n) (x,y,z) == (1<<<i)

def checkProfile (s : Shape) (ns : Signs) (ps : List Nat) : Bool :=
  let m := profileMask s ns ps
  (List.range 4).all fun k => attainable m k == (!isExceptional s ns || k != missing ns)

def checkDegree (d : Nat) : Bool :=
  (shapes d).all fun s => (compatibleProfiles s).all fun (ns,ps) => checkProfile s ns ps

def profileCount (d : Nat) : Nat := ((shapes d).map (fun s => (compatibleProfiles s).length)).sum

#eval [(3, (shapes 3).length, profileCount 3), (5, (shapes 5).length, profileCount 5),
       (7, (shapes 7).length, profileCount 7), (9, (shapes 9).length, profileCount 9),
       (11, (shapes 11).length, profileCount 11)]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem all3 : checkDegree 3 = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem all5 : checkDegree 5 = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem all7 : checkDegree 7 = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem all9 : checkDegree 9 = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem all11 : checkDegree 11 = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem coverage : ([(3,14,48),(5,36,217),(7,28,280),(9,11,192),(11,2,64)] : List (Nat×Nat×Nat)).all
  (fun (d,s,p) => (shapes d).length==s && profileCount d==p) = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem shifts : checkShift = true := by decide +kernel

-- The unique omitted relation of the exceptional triangle, applied to
-- the one-center palette pins. g1,g2 are baseline color differences;
-- b1,b2 are B differences, and s is the diagonal's gauged sign.
def checkPaletteException : Bool :=
  (triples 1 1 1).all fun (g1,g2,s) =>
    ((triples 1 1 0).all fun (b1,b2,_) =>
      let ns := (1-g1,1-g2,s)
      if mass ns==1 && 2*((b1+g1)%2)+(b2+g2)%2==missing ns then
        b1==0 && b2==0 && g1+g2≥1 && s==(1+g1+g2)%2
      else true)

theorem paletteException : checkPaletteException = true := by decide

def checkCycleFour : Bool := (bits 4).all fun cs =>
  if cs.sum%2==1 then
    (List.range 4).any fun i =>
      cs[i]! == cs[(i+1)%4]! && cs[i]! == cs[(i+3)%4]!
  else true

theorem cycleFour : checkCycleFour = true := by decide
#print axioms all3
#print axioms all5
#print axioms all7
#print axioms all9
#print axioms all11
#print axioms coverage
#print axioms shifts
#print axioms paletteException
#print axioms cycleFour
end ThreeTerminal91
