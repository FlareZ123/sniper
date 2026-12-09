import Lean

/- Finite arithmetic certificates; mathematical interpretation in the manuscript. -/
def digits (q n : Nat) (x : Nat) : List Nat :=
  (List.range n).map (fun i => x / q^i % q)

def polyMul (q : Nat) (a b : List Nat) : List Nat :=
  (List.range 12).map fun i => ((List.range (i+1)).foldl (fun s j => s + a[j]! * b[i-j]!) 0) % q

def prodCol (q : Nat) (p : List Nat) (i : Nat) : List Nat :=
  (List.range 4).foldl (fun a j => polyMul q a (digits q 12 p[2*j + i / 2^j % 2]!)) ([1] ++ List.replicate 11 0)

def lincomb (q : Nat) (bs : List (List Nat)) (cs : List Nat) (n : Nat) : List Nat :=
  (List.range n).map fun j => ((List.range bs.length).foldl (fun s i => s + cs[i]! * bs[i]![j]!) 0) % q

def proj4 (q : Nat) : List (List Nat) :=
  (List.range 4).flatMap fun i =>
    (List.range (q^(3-i))).map fun k => List.replicate i 0 ++ [1] ++ digits q (3-i) k

def invMod (q a : Nat) : Nat := ((List.range q).find? fun b => a*b%q == 1).getD 0

def eliminate (q : Nat) (cols : List (List Nat)) : List (List Nat) :=
  cols.foldl (fun piv c => Id.run do
    let mut v := c
    for u in piv do
      let k := ((List.range 12).find? fun i => u[i]! != 0).getD 12
      if k < 12 then
        let s := v[k]!
        v := (List.range 12).map fun j => (v[j]! + (q - s)*u[j]!) % q
    match (List.range 12).find? (fun i => v[i]! != 0) with
    | none => return piv
    | some k => return piv ++ [v.map fun x => x * invMod q v[k]! % q]
  ) []

def subMod (q a b : Nat) : Nat := (a % q + q - b % q) % q

def slice (q : Nat) (v : List Nat) (mode c : Nat) : List Nat :=
  let bits := (List.range 4).filter (· != mode)
  (List.range 8).map fun i =>
    let j := (List.range 3).foldl (fun s k => s + (i / 2^k % 2) * 2^bits[k]!) 0
    if c == q then v[j+2^mode]! else (v[j]! + c*v[j+2^mode]!)%q

def anis (q : Nat) (b : List Nat) : Bool :=
  let a := subMod q (b[0]! * b[3]!) (b[1]! * b[2]!)
  let c := subMod q (b[0]! * b[7]! + b[4]! * b[3]!) (b[1]! * b[6]! + b[5]! * b[2]!)
  let d := subMod q (b[4]! * b[7]!) (b[5]! * b[6]!)
  d != 0 && (List.range q).all (fun x => (a+c*x+d*x*x)%q != 0)

def rejected (q : Nat) (v : List Nat) : Bool :=
  (List.range 4).any fun mode => (List.range (q+1)).any fun c => anis q (slice q v mode c)

def certify (q : Nat) (p : List Nat) (b : List (List Nat)) : Bool :=
  let cols := (List.range 16).map (prodCol q p)
  b.length == 4 && (eliminate q cols).length == 12 &&
  b.all (fun c => lincomb q cols c 12 == List.replicate 12 0) &&
  (List.range 4).all (fun i => (List.range 4).all (fun j => b[i]![[7,13,14,15][j]!]! == if i == j then 1 else 0)) &&
  (proj4 q).all (fun c => rejected q (lincomb q b c 16))

def B7 : List (List Nat) := [[3,1,3,6,5,5,2,1,0,0,0,0,0,0,0,0],[4,3,0,3,0,6,2,0,0,3,5,1,3,1,0,0],[4,3,0,6,4,4,3,0,6,1,4,2,0,0,1,0],[0,0,0,1,6,4,5,0,5,5,5,4,4,0,0,1]]
def B11 : List (List Nat) := [[10,8,10,6,4,10,6,1,0,0,0,0,0,0,0,0],[1,8,4,8,7,6,4,0,1,7,3,9,2,1,0,0],[7,7,0,1,5,4,4,0,0,0,9,8,3,0,1,0],[3,10,4,2,10,4,2,0,0,4,3,0,10,0,0,1]]
def B13 : List (List Nat) := [[7,10,12,1,2,5,0,1,0,0,0,0,0,0,0,0],[8,12,5,4,6,1,5,0,2,0,10,0,8,1,0,0],[11,11,3,0,10,2,4,0,10,3,1,0,8,0,1,0],[12,5,1,6,9,8,1,0,10,10,1,1,1,0,0,1]]

theorem cert7 : certify 7 [1,7,1,49,1469,1493,24097,77450] B7 = true := by native_decide
theorem cert11 : certify 11 [1,11,1,121,13214,2484,1668652,1207481] B11 = true := by native_decide
theorem cert13 : certify 13 [1,13,1,169,13246,16468,265145,4466024] B13 = true := by native_decide

#print axioms cert7
#print axioms cert11
#print axioms cert13
