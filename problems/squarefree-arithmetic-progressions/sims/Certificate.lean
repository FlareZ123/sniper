import Std

namespace AP
abbrev Word := List Nat

def letters : List Nat := [0, 1, 2]

def sqFree (w : Word) : Bool :=
  (List.range (w.length / 2)).all fun d0 =>
    let d := d0 + 1
    (List.range (w.length - 2*d + 1)).all fun i =>
      (w.drop i).take d != (w.drop (i+d)).take d

def sampleRev (w : Word) (p : Nat) : Word :=
  if p == 1 then w else
    ((List.range w.length).filter (fun i => i % p == 0)).map (fun i => w[i]!)

def eqFirst : Nat → Word → Word → Bool
  | 0, _, _ => true
  | n+1, a::as, b::bs => a == b && eqFirst n as bs
  | _, _, _ => false

def suffixGood (revWord : Word) (p : Nat) : Bool :=
  let s := sampleRev revWord p
  (List.range (s.length / 2)).all fun d0 =>
    let d := d0 + 1
    !eqFirst d s (s.drop d)

def extend (p : Nat) (w : Word) : List Word :=
  (letters.map (fun a => a :: w)).filter (fun v => suffixGood v 1 && suffixGood v p)

def level (p : Nat) : Nat → List Word
  | 0 => [[1,0]]
  | n+1 => (level p n).flatMap (extend p)

-- Level index k means words of length k+2, written in reverse order.
def exactMax (p m : Nat) : Bool :=
  !(level p (m-2)).isEmpty && (level p (m-1)).isEmpty

def maxima : List (Nat × Nat) :=
  [(2,5),(3,7),(4,7),(5,81),(6,30),(7,113),(8,13),(9,17),(10,36),
   (11,41),(12,51),(14,54),(15,45),(16,45),(20,141),(22,123)]

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem exact_maxima : maxima.all (fun (p,m) => exactMax p m) = true := by
  native_decide

def c : Word := [0,1,0,2,2,0,1,2,2,1,0,2,2,0,1,0,2,1,0,1,2]
def e : Word := [0,0,0,0,1,1,1,1,0,0,0,0,1,1,1,1,1,1,1,1,1]
def block (x y : Nat) : Word := (c.zip e).map fun (k,b) => (k + if b == 0 then x else y) % 3

def allBlocks : List Word := letters.flatMap fun x => (letters.filter (· != x)).map (block x)

def allTriples : List Word := letters.flatMap fun x =>
  letters.flatMap fun y => (letters.map fun z => [x,y,z])

def sync : Bool := allTriples.all fun t =>
  if sqFree t then
    let pair := block t[0]! t[1]! ++ block t[1]! t[2]!
    (List.range 20).all fun i => !(allBlocks.contains ((pair.drop (i+1)).take 21))
  else true

def words : Nat → List Word
  | 0 => [[]]
  | n+1 => (words n).flatMap fun w => letters.map (fun a => a::w)

def trans (t : Word) : Word := (t.zip t.tail).flatMap (fun (x,y) => block x y)

def localCheck : Bool := (words 6).all fun t => !sqFree t || sqFree (trans t)

theorem block01 : block 0 1 = [0,1,0,2,0,1,2,0,2,1,0,2,0,1,2,1,0,2,1,2,0] := by decide

theorem block02 : block 0 2 = [0,1,0,2,1,2,0,1,2,1,0,2,1,2,0,2,1,0,2,0,1] := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem synchronization : sync = true := by native_decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem local_squarefree : localCheck = true := by native_decide

#print axioms exact_maxima
#print axioms synchronization
#print axioms local_squarefree
end AP
