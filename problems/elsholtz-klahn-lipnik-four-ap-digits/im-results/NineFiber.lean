import Std

namespace Agent74NineFiber

-- A vertex i+9*a represents position i/9 on sheet a, a=0,1.
def bit (i : Nat) : UInt32 := (1 : UInt32) <<< i.toUInt32

def rowEdge (a b pa pb : Nat) : Option UInt32 := Id.run do
  let x : Int := a
  let y : Int := b
  let c := (2*y-x)%9
  let d := (3*y-2*x)%9
  let k := (2*y-x-c)/9
  let j := (3*y-2*x-d)/9
  let pc := (Int.ofNat pa-k)%2
  let pd := (Int.ofNat pb-j)%2
  if (k != 0 || j != 0) && Int.ofNat pa + pd - Int.ofNat pb - pc <= 0 then
    return some (bit (a+9*pa) ||| bit (b+9*pb) ||| bit (c.toNat+9*pc.toNat) ||| bit (d.toNat+9*pd.toNat))
  else
    return none

def edges : List UInt32 := (((List.range 9).flatMap fun a =>
  (List.range 9).flatMap fun b =>
    (List.range 2).flatMap fun pa =>
      (List.range 2).filterMap fun pb => rowEdge a b pa pb)).eraseDups

def valid (s : UInt32) : Bool := !(edges.any fun e => (e &&& s) == e)

def count6 (m : Nat) : Nat := ((List.range 6).filter (fun i => (m &&& (1 <<< i)) != 0)).length

def embed (c m : Nat) : UInt32 := (List.range 6).foldl (fun s i =>
  if (m &&& (1 <<< i)) != 0 then s ||| bit (c+3*i) else s) 0

def patterns4 : List Nat := [15,39,27,45,54]
def triples : List Nat := (List.range 64).filter (fun m => count6 m == 3)

def localOK : Bool := (List.range 3).all fun c =>
  (List.range 64).all fun m =>
    !valid (embed c m) || (count6 m <= 4 && (count6 m != 4 || patterns4.contains m))

def crossOK : Bool := [(0,1,2),(0,2,1),(1,2,0)].all fun (i,j,k) =>
  patterns4.all fun a => patterns4.all fun b => triples.all fun c =>
    !valid (embed i a ||| embed j b ||| embed k c)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem local_certificate : localOK = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem cross_certificate : crossOK = true := by decide

#eval edges.length
#eval patterns4
#eval triples.length
#print axioms local_certificate
#print axioms cross_certificate

end Agent74NineFiber
