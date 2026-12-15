import Std

/-!
Exact finite obstruction: the induced Paley(11) tournament on vertices
{0,1,2,3,4,5,6,8} is not a three-ballot unit tournament.
The recursive insertion generator enumerates every linear order exactly once.
The third ballot is forced pairwise by the no-unanimity condition.
-/
namespace Paley11NoThree48

def vertices : List Nat := [0, 1, 2, 3, 4, 5, 6, 8]
def squares : List Nat := [1, 3, 4, 5, 9]
def allV : List Nat := List.range 8

def insertEverywhere (x : Nat) : List Nat → List (List Nat)
  | [] => [[x]]
  | y :: ys => (x :: y :: ys) :: (insertEverywhere x ys).map (fun zs => y :: zs)

def permutations : List Nat → List (List Nat)
  | [] => [[]]
  | x :: xs => (permutations xs).flatMap (insertEverywhere x)

def orders : List (List Nat) := permutations allV

def arc (i j : Nat) : Bool :=
  i != j && squares.contains ((vertices.getD j 0 + 11 - vertices.getD i 0) % 11)

def back (l : List Nat) (i j : Nat) : Bool :=
  arc i j && l.idxOf i > l.idxOf j

def backTransitive (l : List Nat) : Bool :=
  allV.all (fun i => allV.all (fun j => allV.all (fun k =>
    !(back l i j && back l j k) || back l i k)))

def extendsBack (l1 l2 : List Nat) : Bool :=
  allV.all (fun i => allV.all (fun j =>
    !(back l1 i j) || l2.idxOf i < l2.idxOf j))

def thirdArc (l1 l2 : List Nat) (i j : Nat) : Bool :=
  if back l1 i j then true
  else if back l1 j i then false
  else l2.idxOf i > l2.idxOf j

def thirdTransitive (l1 l2 : List Nat) : Bool :=
  allV.all (fun i => allV.all (fun j => allV.all (fun k =>
    !(thirdArc l1 l2 i j && thirdArc l1 l2 j k) || thirdArc l1 l2 i k)))

def hasSecondExtension (l1 : List Nat) : Bool :=
  orders.any (fun l2 => extendsBack l1 l2 && thirdTransitive l1 l2)

def noThreeBallotRealizer : Bool :=
  orders.all (fun l1 => !(backTransitive l1 && hasSecondExtension l1))

example : orders.length = 40320 := by native_decide
example : noThreeBallotRealizer = true := by native_decide

end Paley11NoThree48
