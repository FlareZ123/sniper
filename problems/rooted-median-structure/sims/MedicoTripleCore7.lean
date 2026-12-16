import Std

namespace MedicoTripleContext7
set_option maxHeartbeats 0
set_option maxRecDepth 1000000

def bits (d : Nat) : List Nat := (List.range d).map (fun i => 2^i)
def iso (d : Nat) (F : List Nat) : Bool := F.all fun x => F.all fun y =>
  x == y || (bits d).any (fun b => ((x ^^^ y) &&& b != 0) && F.contains (x ^^^ b))
def boundary (F : List Nat) (b : Nat) : List Nat := F.filter fun x => (x &&& b == 0) && F.contains (x ^^^ b)
def am (d : Nat) (F : List Nat) : Bool := iso d F && (bits d).all (fun b => iso d (boundary F b))
def bad (d : Nat) (F : List Nat) : Bool := (bits d).any fun a => (bits d).any fun b => (bits d).any fun c =>
  a < b && b < c && (List.range (2^d)).any fun x =>
    let t := a ||| b ||| c
    x &&& t == 0 && [0,a,b,c].any fun z =>
      !F.contains (x ||| z) && [0,a,b,c,a|||b,a|||c,b|||c,t].all (fun u => u == z || F.contains (x|||u))
def core5 : List Nat := [5,7,12,13,14,15,17,19,21,23,26,27,30,31]
def core6 : List Nat := [9,11,13,15,26,27,30,31,37,39,45,47,50,52,53,54,55,58,62,63]
def strong (F : List Nat) (vs : List Nat) : Bool := F.all (fun x => x &&& 7 != 0) && vs.all F.contains

theorem core5_verified : am 5 core5 = true ∧ bad 5 core5 = false ∧ strong core5 [17,26,12] = true := by decide
theorem core6_verified : am 6 core6 = true ∧ bad 6 core6 = false ∧ strong core6 [9,50,52] = true := by decide

#print axioms core5_verified
#print axioms core6_verified
end MedicoTripleContext7
