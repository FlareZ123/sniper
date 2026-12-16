import Std

namespace VeDegreeFourFlexible104
abbrev Edge := Nat × Nat
abbrev Graph := List Edge
abbrev Set := List Nat

def adj (g : Graph) (a b : Nat) : Bool :=
  g.any fun e => (e.1 == a && e.2 == b) || (e.1 == b && e.2 == a)
def closed (g : Graph) (s : Set) (a : Nat) : Bool :=
  s.any fun b => a == b || adj g a b
def ve (g : Graph) (s : Set) : Bool :=
  g.all fun e => closed g s e.1 || closed g s e.2
def ind (g : Graph) (s : Set) : Bool :=
  g.all fun e => !(s.contains e.1 && s.contains e.2)
def minimal (g : Graph) (s : Set) : Bool :=
  ve g s && s.all (fun a => !(ve g (s.filter (· != a))))
def good (g : Graph) (s : Set) : Bool := ind g s && minimal g s

def c (i : Nat) := i%7
def b (i : Nat) := 7+4*(i%7)
def s (i : Nat) := b i+1
def m (i : Nat) := b i+2
def p (i : Nat) := b i+3

def core : Graph := (List.range 7).flatMap (fun i =>
  [(c i,c (i+1)),(b i,s i),(b i,m i),(b i,p i),
   (m i,c (i+5)),(p i,c (i+2)),(s i,s (i+2))])
def selection : Set := [0,3,8,11,18,22,23,31]
def holes : Set := [9,10,20,21,27]
def leaf (v : Nat) : Bool := v >= 7 && (v-7)%4 != 0

theorem core_exchange : ind core selection = true ∧ ve core selection = true ∧
    selection.length = 8 ∧
    ((List.range 35).filter (fun v => !(closed core selection v))) = holes := by decide

-- All extra dangerous edges would have endpoints joined by a simple path of length <=4.
def paths : List (List Nat) := [[8,16,15,18],[8,28,20,19,22],[18,4,5,22],
  [9,7,10],[9,7,8,28,20],[9,5,22,19,21],
  [10,7,8,28,20],[10,2,1,21],[20,19,21]]
def pathEdges : List Nat → Graph
  | a::b::t => (a,b)::pathEdges (b::t)
  | _ => []
def validPath (q : List Nat) : Bool :=
  q.length >= 3 && q.length <= 5 && q.eraseDups.length == q.length &&
  (pathEdges q).all (fun e => adj core e.1 e.2)
def endpoints (q : List Nat) (u v : Nat) : Bool :=
  (q.head? == some u && q.getLast? == some v) ||
  (q.head? == some v && q.getLast? == some u)
def bad (u v : Nat) : Bool := leaf u && leaf v && u < v &&
  ((selection.contains u && selection.contains v) || (holes.contains u && holes.contains v))

theorem paths_valid : paths.all validPath = true := by decide
theorem all_dangerous_edges_have_short_paths :
  (List.range 35).all (fun u => (List.range 35).all (fun v =>
    !(bad u v) || paths.any (fun q => endpoints q u v))) = true := by decide

def dist (i j : Nat) : Nat := min ((i+7-j)%7) ((j+7-i)%7)
def chosen (i j : Fin 7) : Bool := dist i.val j.val == 2

theorem avoid_three_attachments : ∀ a b c : Fin 7, ∃ i : Fin 7,
    chosen i a = false ∧ chosen i b = false ∧ chosen i c = false := by decide

-- Each independent subset of cycle positions has a rotation which selects all
-- its positions, except possibly the hole itself.
def positions (mask : Fin 128) := (List.range 7).filter (fun i => mask.val.testBit i)
def nonconsecutive (js : List Nat) : Bool :=
  js.all (fun i => js.all (fun j => i == j || dist i j >= 2))
def rotateOK (js : List Nat) (h : Nat) : Bool :=
  js.all (fun j => j == h || dist h j == 2)
theorem rotate_boundary : ∀ mask : Fin 128, nonconsecutive (positions mask) = true →
    (List.range 7).any (rotateOK (positions mask)) = true := by decide

#print axioms core_exchange
#print axioms paths_valid
#print axioms all_dangerous_edges_have_short_paths
#print axioms avoid_three_attachments
#print axioms rotate_boundary
end VeDegreeFourFlexible104
