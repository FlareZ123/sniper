import Std
namespace ThreeDefect104
def words : Nat -> List (List Nat)
  | 0 => [[]]
  | n+1 => (List.range 3).flatMap (fun x => (words n).map (fun w => x::w))
def reflectable (a b c : Nat) : Bool := b <= a+c && a+c <= b+2
def tieOK (w : List Nat) (p q i j k : Nat) : Bool :=
  let a := w[i]!
  let b := w[j]!
  let c := w[k]!
  !(reflectable a b c) || (i==p && b<c) || (i==q && c<b) ||
    (k==p && b<a) || (k==q && a<b)
def triples (n : Nat) : List (Nat × Nat × Nat) :=
  (List.range n).flatMap fun i => (List.range n).flatMap fun j =>
    (List.range n).filterMap fun k => if i<j && j<k then some (i,j,k) else none
def admissible (w : List Nat) (p q : Nat) : Bool :=
  p != q && (List.range 3).all (fun a => (w.filter (·==a)).length<=2) &&
    (triples w.length).all (fun (i,j,k) => tieOK w p q i j k)
def cases (n : Nat) : List (List Nat × Nat × Nat) :=
  (words n).flatMap fun w => (List.range n).flatMap fun p =>
    (List.range n).filterMap fun q => if admissible w p q then some (w,p,q) else none
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem five_cases : cases 5 =
  [([0,0,2,1,2],0,4),([0,1,0,2,2],0,4),([0,1,2,0,2],0,4),([0,2,0,1,2],0,4),
   ([2,0,2,1,0],4,0),([2,1,0,2,0],4,0),([2,1,2,0,0],4,0),([2,2,0,1,0],4,0)] := by decide
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem six_cases : cases 6 = [] := by decide
#print axioms five_cases
#print axioms six_cases
end ThreeDefect104
