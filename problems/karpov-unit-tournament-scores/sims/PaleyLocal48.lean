import Std

namespace PaleyLocal48

def squares (p : Nat) : List Nat :=
  (List.range p).map (fun x => x * x % p)

def wins (p x y : Nat) : Bool :=
  x != y && (squares p).contains ((y + p - x) % p)

def neighborhoodRegular (p : Nat) : Bool := Id.run do
  let q := (List.range p).filter (fun x => x != 0 && (squares p).contains x)
  let nq := (List.range p).filter (fun x => x != 0 && !(squares p).contains x)
  let d := (p - 3) / 4
  let qOk := q.all (fun x => ((q.filter (fun y => wins p x y)).length == d))
  let nqOk := nq.all (fun x => ((nq.filter (fun y => wins p x y)).length == d))
  return qOk && nqOk

example : neighborhoodRegular 7 = true := by native_decide
example : neighborhoodRegular 11 = true := by native_decide
example : neighborhoodRegular 19 = true := by native_decide
example : neighborhoodRegular 23 = true := by native_decide
example : neighborhoodRegular 31 = true := by native_decide
example : neighborhoodRegular 43 = true := by native_decide
example : neighborhoodRegular 47 = true := by native_decide
example : neighborhoodRegular 59 = true := by native_decide
example : neighborhoodRegular 67 = true := by native_decide

end PaleyLocal48
