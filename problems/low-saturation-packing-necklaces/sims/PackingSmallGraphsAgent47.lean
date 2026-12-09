import Std
namespace PackingSmallGraphsAgent47
abbrev Edge := Nat × Nat
abbrev Edges := List Edge

def adj (es : Edges) (a b : Nat) : Bool :=
  es.any fun (x,y) => (a == x && b == y) || (a == y && b == x)
def close2 (n : Nat) (es : Edges) (a b : Nat) : Bool :=
  adj es a b || (List.range n).any (fun c => adj es a c && adj es c b)
def allClose2 (n : Nat) (es : Edges) : Bool :=
  (List.range n).all fun a => (List.range n).all fun b => a == b || close2 n es a b
def deg (n : Nat) (es : Edges) (a : Nat) : Nat :=
  ((List.range n).filter fun b => adj es a b).length
def clawfreeSubcubic (n : Nat) (es : Edges) : Bool :=
  (List.range n).all fun a => deg n es a <= 3 &&
    (deg n es a != 3 || (List.range n).any (fun b => (List.range n).any fun c =>
      adj es a b && adj es a c && adj es b c))
def validSquare (n k : Nat) (es : Edges) (cs : List Nat) : Bool :=
  cs.length == n && cs.all (fun c => c < k) &&
  (List.range n).all fun a => (List.range n).all fun b =>
    a == b || cs.getD a k != cs.getD b k || !close2 n es a b

def ex : Edges := [(0,1),(0,2),(1,2),(3,4),(3,5),(4,5),(0,3),(1,4),(2,6),(5,6)]
def insertD (a b : Nat) : Edges :=
  (ex.filter fun (x,y) => !((x == a && y == b) || (x == b && y == a))) ++
  [(a,7),(7,8),(7,9),(8,9),(8,10),(9,10),(10,b)]

theorem exInClass : clawfreeSubcubic 7 ex = true := by decide
theorem exDiameterTwo : allClose2 7 ex = true := by decide
theorem directExpansionSix : validSquare 11 6 (insertD 0 3) [0,1,3,3,2,0,4,2,1,4,5] = true := by decide
theorem subdividedExpansionSix : validSquare 11 6 (insertD 2 6) [1,2,0,3,4,0,1,3,2,4,5] = true := by decide
#print axioms exInClass
#print axioms exDiameterTwo
#print axioms directExpansionSix
#print axioms subdividedExpansionSix
end PackingSmallGraphsAgent47
