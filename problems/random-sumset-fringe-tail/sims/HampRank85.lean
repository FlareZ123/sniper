import Std
namespace HampRank85

/-! Independent integer-minor census. No floating point or RREF. -/

def choose : Nat → List Nat → List (List Nat)
  | 0, _ => [[]]
  | _+1, [] => []
  | k+1, a::as => (choose k as).map (a::·) ++ choose (k+1) as

def ix (m k : Nat) := choose k (List.range m)

abbrev Vec := List Int

def gapRow (m : Nat) (s : List Nat) : Vec :=
  let w : List Int := if s.length == 3 then [1,-2,1] else [1,-1,-1,1]
  (List.range (m-1)).map fun j => (s.zip w).foldl (fun z (i,c) => if i > j then z+c else z) 0

def supports (m : Nat) := ix m 3 ++ ix m 4

def vat (v : Vec) (i : Nat) := v[i]!

def d2 (a b : Vec) (i j : Nat) : Int := vat a i * vat b j - vat a j * vat b i

def d3 (a b c : Vec) (i j k : Nat) : Int :=
  vat a i * d2 b c j k - vat a j * d2 b c i k + vat a k * d2 b c i j

def piv (a b : Vec) : Option (List Nat) :=
  (ix a.length 2).find? fun ij => d2 a b ij[0]! ij[1]! != 0

def inSpan (a b c : Vec) (ij : List Nat) : Bool :=
  let i := ij[0]!
  let j := ij[1]!
  let d := d2 a b i j
  let x := d2 c b i j
  let y := d2 a c i j
  (List.range a.length).all fun k => d * vat c k == x * vat a k + y * vat b k

def sub (a b : Vec) := a.zipWith (·-·) b

def interval (m : Nat) (ij : List Nat) : Vec :=
  (List.range (m-1)).map fun k => if ij[0]! ≤ k ∧ k < ij[1]! then 1 else 0

def classes (a b : Vec) (ij : List Nat) : List Vec :=
  (ix (a.length+1) 2).foldl (fun vs e =>
    let v := interval (a.length+1) e
    if vs.any (fun w => inSpan a b (sub v w) ij) then vs else v::vs) []

def loss (m : Nat) (a b : Vec) (ij : List Nat) := m*(m-1)/2 - (classes a b ij).length

def dot (a b : Vec) := (a.zipWith (·*·) b).sum

def primitive (z : Vec) : Vec :=
  let g := z.foldl (fun g v => Nat.gcd g v.natAbs) 0
  z.map (· / (Int.ofNat g))

def ray (a b : Vec) (s : List Nat) : Option Vec := do
  let u := s.map (vat a)
  let v := s.map (vat b)
  let z : Vec ← match s.length with
    | 1 => some [1]
    | 2 =>
      let w := if u.any (· != 0) then u else v
      some [vat w 1, -(vat w 0)]
    | 3 => some [d2 u v 1 2, d2 u v 2 0, d2 u v 0 1]
    | _ => none
  let z := if z.all (· < 0) then z.map (-·) else z
  if !(z.all (· > 0)) || dot u z != 0 || dot v z != 0 then none else
  let w := s.zip (primitive z)
  some ((List.range a.length).map fun i => ((w.find? (fun p => p.1 == i)).map Prod.snd).getD 0)

def rays (a b : Vec) := ((ix a.length 1 ++ ix a.length 2 ++ ix a.length 3).filterMap (ray a b)).eraseDups

def fact (n : Nat) : Nat := (List.range n).foldl (fun a i => a*(i+1)) 1

def minor (rs : List Vec) (s : List Nat) : Int :=
  match rs.length with
  | 1 => vat rs[0]! s[0]!
  | 2 => d2 rs[0]! rs[1]! s[0]! s[1]!
  | 3 => d3 rs[0]! rs[1]! rs[2]! s[0]! s[1]! s[2]!
  | _ => 0

def simplexCoeff (rs : List Vec) : Rat :=
  if rs.isEmpty then 0 else
  let g := (ix rs[0]!.length rs.length).foldl (fun g s => Nat.gcd g (minor rs s).natAbs) 0
  (Rat.ofInt (Int.ofNat g)) / (Rat.ofInt (Int.ofNat (fact (rs.length+1)) * (rs.map List.sum).prod))

/- In dimension 3 choose any independent coordinate triple.  Pair {i,j}
   is a boundary edge iff all other signed determinants have the same strict sign.
   Fan from vertex 0; this is independent of the Python convex-hull implementation. -/
def fan (rs : List Vec) : List (List Vec) :=
  let p := (ix rs[0]!.length 3).find? fun s =>
    (ix rs.length 3).any fun t => minor (t.map fun i => rs[i]!) s != 0
  match p with
  | none => []
  | some s =>
    (ix (rs.length-1) 2).filterMap fun ij =>
      let i := ij[0]!+1
      let j := ij[1]!+1
      let ds := (List.range rs.length).filterMap fun k =>
        if k == i || k == j then none else some (minor [rs[i]!,rs[j]!,rs[k]!] s)
      if ds.all (· > 0) || ds.all (· < 0) then some [rs[0]!,rs[i]!,rs[j]!] else none

def coefficient (a b : Vec) : Rat :=
  let rs := rays a b
  if rs.isEmpty || !(List.range a.length).all (fun j => rs.any (fun r => vat r j > 0)) then 0 else
  if a.length - 2 ≤ 2 then simplexCoeff rs else ((fan rs).map simplexCoeff).sum

structure Flat where
  a : Vec
  b : Vec
  ij : List Nat
  key : List Nat
  deriving Inhabited, BEq

def flatList (m : Nat) : List Flat := Id.run do
  let ss := supports m
  let rows := ss.map (gapRow m)
  let mut fs : List Flat := []
  for ij in ix ss.length 2 do
    let i := ij[0]!
    let j := ij[1]!
    if ((ss[i]! ++ ss[j]!).eraseDups).length != m then continue
    let a := rows[i]!
    let b := rows[j]!
    let some p := piv a b | continue
    let key := (List.range ss.length).filter fun k => inSpan a b rows[k]! p
    if fs.any (fun f => f.key == key) then continue
    fs := {a:=a,b:=b,ij:=p,key:=key} :: fs
  return fs

def census (m : Nat) : Nat × List (Nat × Nat × Rat) :=
  let fs := flatList m
  let lc := fs.filterMap fun f =>
    let c := coefficient f.a f.b
    if c == 0 then none else some (loss m f.a f.b f.ij, c)
  (fs.length, (List.range 7).filterMap fun k =>
    let cs := (lc.filter (fun x => x.1 == k)).map Prod.snd
    if cs.isEmpty then none else some (k,cs.length,cs.sum))

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem census4 : census 4 = (6, [(2,2,1/4),(3,1,1/6)]) := by decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem census5 : census 5 = (43, [(2,11,1/4),(3,12,23/72),(4,6,1/4)]) := by decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem census6 : census 6 = (103, [(2,9,1/32),(3,54,49/192),(4,18,5/48),(5,5,1/24),(6,1,1/96)]) := by decide +kernel

/- Arithmetic threshold polynomial.  Rewriting x = y+9 yields positive coefficients.
   Use exact coefficient normalization by distributivity in the separate prose proof;
   these finite evaluations are independent check values, not the full asymptotics. -/
def posPoly (y : Nat) : Nat := 10*y^4 + 522*y^3 + 9521*y^2 + 72499*y + 193140

theorem pos_poly (y : Nat) : 0 < posPoly y := by unfold posPoly; omega

theorem coeff_identity (x : Int) :
  10*x*(x+1)*(x+2)*(x+3) + 102*(x+1)*(x+2)*(x+3)
    - 435*(x+2)*(x+3) - 200*(x+3) - 480 =
  10*x^4 + 162*x^3 + 287*x^2 - 1193*x - 3078 := by grind

theorem shifted_identity (y : Int) :
    10*(y+9)^4 + 162*(y+9)^3 + 287*(y+9)^2 - 1193*(y+9) - 3078 =
    10*y^4 + 522*y^3 + 9521*y^2 + 72499*y + 193140 := by grind

theorem shifted_three_identity (y : Int) :
    10*(y+3)^4 + 162*(y+3)^3 + 287*(y+3)^2 - 1193*(y+3) - 3078 =
    10*y^4 + 282*y^3 + 2285*y^2 + 5983*y + 1110 := by grind

#print axioms shifted_three_identity
#print axioms coeff_identity
#print axioms shifted_identity
#print axioms census4
#print axioms census5
#print axioms census6
#print axioms pos_poly
end HampRank85
