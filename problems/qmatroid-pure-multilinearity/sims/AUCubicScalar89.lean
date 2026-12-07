import Std
namespace AUCubicScalar89
set_option maxRecDepth 100000
set_option maxHeartbeats 0
def xt (a : Nat) := ((a <<< 1) &&& 7) ^^^ (if a &&& 4 == 4 then 3 else 0)
def fm (a b : Nat) : Nat :=
  (if b &&& 1 == 1 then a else 0) ^^^
  (if b &&& 2 == 2 then xt a else 0) ^^^
  (if b &&& 4 == 4 then xt (xt a) else 0)
def inverse (a : Nat) := ((List.range 8).find? fun b => fm a b == 1).getD 0
def app (p v : Nat) : Nat :=
  (List.range 3).foldl (fun x i => if (v >>> i) &&& 1 == 1 then x ^^^ ((p >>> (3*i)) &&& 7) else x) 0
def parity (x : Nat) : Nat := (List.range 6).foldl (fun z i => z ^^^ ((x >>> i) &&& 1)) 0
def det (p q l1 l2 t : Nat) : Nat :=
  let a := t &&& 7
  let b := t >>> 3
  if b == 0 then 0 else
    parity ((a &&& l1) ^^^ (b &&& l2)) ^^^
      ((fm (fm a (inverse b)) (app p a ^^^ app q b)) >>> 2)
def pairs : List (Nat × Nat) := (List.range 6).flatMap fun i => (List.range 6).filterMap fun j => if i < j then some (i,j) else none
def plucker (p q l1 l2 : Nat) : Nat :=
  (pairs.zipIdx).foldl (fun x ((i,j),k) =>
    let mask := 63 ^^^ (1 <<< i) ^^^ (1 <<< j)
    let coeff := (List.range 64).foldl (fun s t => if t &&& mask == t then s ^^^ det p q l1 l2 t else s) 0
    x ||| (coeff <<< k)) 0
def pb := [2240,1920,3520,1036,2072,1564,144,268,216]
def qb := [1,2,33,33,3,35,2,33,3]
def lb := [32,2,1]
theorem exact_p : (List.range 9).map (fun i => plucker (1 <<< i) 0 0 0) = pb := by decide
theorem exact_q : (List.range 9).map (fun i => plucker 0 (1 <<< i) 0 0) = qb := by decide
theorem exact_l : (List.range 3).map (fun i => plucker 0 0 (1 <<< i) 0) = lb := by decide
theorem exact_l2 : (List.range 3).map (fun i => plucker 0 0 0 (1 <<< i)) = [0,0,0] := by decide
def rank : Nat → List Nat → Nat
  | 0, _ => 0
  | k+1, xs =>
    match xs.find? (fun x => ((x >>> k) &&& 1) == 1) with
    | none => rank k xs
    | some p => 1 + rank k (xs.map (fun x => if ((x >>> k) &&& 1) == 1 then x ^^^ p else x))
def pr (x : Nat) : Nat :=
  rank 6 ((List.range 6).map fun i => (pairs.zipIdx).foldl (fun v ((a,b),k) =>
    if (x >>> k) &&& 1 == 0 then v else
    if i == a then v ||| (1 <<< b) else if i == b then v ||| (1 <<< a) else v) 0)
def lin (xs : List Nat) (p : Nat) := (xs.zipIdx).foldl (fun v (x,i) => if (p >>> i) &&& 1 == 1 then v ^^^ x else v) 0
def scalar (p : Nat) : Bool := (List.range 8).all fun x => app p x == fm (app p 1) x
def check (start len : Nat) : Bool :=
  (List.range len).all fun i =>
    let p := start+i
    rank 3 ((List.range 3).map fun j => (p >>> (3*j)) &&& 7) != 3 || scalar p ||
    [0,1,2,3,32,33,34,35].all (fun q => pr (lin pb p ^^^ q) != 2)
theorem check_0 : check 0 32 = true := by decide
theorem check_32 : check 32 32 = true := by decide
theorem check_64 : check 64 32 = true := by decide
theorem check_96 : check 96 32 = true := by decide
theorem check_128 : check 128 32 = true := by decide
theorem check_160 : check 160 32 = true := by decide
theorem check_192 : check 192 32 = true := by decide
theorem check_224 : check 224 32 = true := by decide
theorem check_256 : check 256 32 = true := by decide
theorem check_288 : check 288 32 = true := by decide
theorem check_320 : check 320 32 = true := by decide
theorem check_352 : check 352 32 = true := by decide
theorem check_384 : check 384 32 = true := by decide
theorem check_416 : check 416 32 = true := by decide
theorem check_448 : check 448 32 = true := by decide
theorem check_480 : check 480 32 = true := by decide
#print axioms exact_p
#print axioms exact_q
#print axioms exact_l
#print axioms exact_l2
#print axioms check_0
#print axioms check_480
end AUCubicScalar89
