import Std
set_option warningAsError true
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace SixHyper31
def F := List.range 17
def Fstar := (List.range 16).map (·+1)
def sub (a b : Nat) := (a+17-b)%17
def inv (a : Nat) := a^15%17
def denom (A : List Nat) (a : Nat) := (A.filter (· != a)).foldl (fun w b => w*sub a b%17) 1
def poleOK (A c : List Nat) : Bool :=
  [1,2,3].all (fun j => (List.range j).all (fun k =>
    ((A.zip c).foldl (fun t (a,b) => (t+(a^k%17)*(b^j%17))%17) 0)==0))
def slopeBetaOK (A : List Nat) (beta : Nat) : Bool :=
  let opts := (A.drop 1).map (fun a =>
    let d := inv (denom A a)*(denom A 0+beta*a)%17
    Fstar.filter (fun c => c^4%17==d))
  match opts with
  | [B,C,D,E,G] => !(B.any (fun b => C.any (fun c => D.any (fun d => E.any (fun e => G.any (fun g => poleOK A [1,b,c,d,e,g]))))))
  | _ => false
def slopeOK (A : List Nat) : Bool := F.all (slopeBetaOK A)
def slopeReps : List (List Nat) := [
  [0, 1, 2, 3, 4, 5],
  [0, 1, 2, 3, 4, 6],
  [0, 1, 2, 3, 5, 6],
  [0, 1, 2, 4, 5, 6],
  [0, 1, 2, 3, 4, 7],
  [0, 1, 2, 3, 5, 7],
  [0, 1, 2, 4, 5, 7],
  [0, 1, 3, 4, 5, 7],
  [0, 2, 3, 4, 5, 7],
  [0, 1, 2, 3, 6, 7],
  [0, 1, 2, 4, 6, 7],
  [0, 1, 3, 4, 6, 7],
  [0, 1, 2, 5, 6, 7],
  [0, 1, 2, 3, 4, 8],
  [0, 1, 2, 3, 5, 8],
  [0, 1, 2, 4, 5, 8],
  [0, 1, 3, 4, 5, 8],
  [0, 2, 3, 4, 5, 8],
  [0, 1, 2, 3, 6, 8],
  [0, 1, 2, 4, 6, 8],
  [0, 1, 3, 4, 6, 8],
  [0, 2, 3, 4, 6, 8],
  [0, 1, 2, 5, 6, 8],
  [0, 1, 3, 5, 6, 8],
  [0, 1, 4, 5, 6, 8],
  [0, 1, 2, 3, 7, 8],
  [0, 1, 2, 4, 7, 8],
  [0, 1, 2, 5, 7, 8],
  [0, 1, 3, 5, 7, 8],
  [0, 1, 2, 3, 5, 9],
  [0, 1, 2, 4, 5, 9],
  [0, 2, 3, 4, 5, 9],
  [0, 1, 2, 3, 6, 9],
  [0, 1, 2, 4, 6, 9],
  [0, 2, 3, 4, 6, 9],
  [0, 1, 3, 5, 6, 9],
  [0, 2, 4, 5, 6, 9],
  [0, 3, 4, 5, 6, 9],
  [0, 1, 2, 4, 7, 9],
  [0, 2, 3, 4, 7, 9],
  [0, 1, 2, 5, 7, 9],
  [0, 1, 4, 5, 7, 9],
  [0, 1, 2, 5, 8, 9],
  [0, 1, 2, 3, 5, 10],
  [0, 1, 3, 4, 5, 10],
  [0, 2, 3, 4, 5, 10],
  [0, 1, 2, 3, 6, 10],
  [0, 1, 2, 4, 7, 10],
  [0, 2, 5, 6, 7, 10]]
theorem all_hyperbola : slopeReps.all slopeOK = true := by decide
#print axioms all_hyperbola
end SixHyper31
