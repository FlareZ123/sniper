import Std
namespace VeDoubleFiveBranch104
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

def base : Graph := [(0,1),(0,2),(0,3),(4,5),(4,6),(4,7),(1,5),(2,6),
  (8,9),(8,10),(8,11),(1,9),(2,10),(7,11),(12,13),(12,14),(12,15),
  (1,13),(3,14),(16,17),(16,18),(16,19),(1,17),(3,18),(15,19)]
def optional : Graph := [(6,15),(6,19),(7,14),(7,15),(7,18),(7,19),
  (10,15),(10,19),(11,14),(11,15),(11,18),(11,19)]
def extra (m : Nat) : Graph := (optional.zipIdx).filterMap fun (e,i) => if m.testBit i then some e else none
def graph (m : Nat) : Graph := base ++ extra m
def forbiddenTriple : Graph := [(2,15),(2,19),(3,7),(3,11)]
def V : List Nat := List.range 20
def step (s : List Nat) : List Nat := V.filter (closed base s)
def reach4 (u : Nat) : List Nat := step (step (step (step [u])))
def leaf : List Nat := V.filter (fun v => v%4 != 0)
-- Any internal nonedge not listed either closes a short cycle, or would
-- be a third edge between already double-adjacent blocks.
theorem optional_complete : leaf.all (fun u => leaf.all fun v =>
    (reach4 u).contains v || adj optional u v || adj forbiddenTriple u v) = true := by decide

def forbidden : List (Nat × List Nat) := [
 (3,[6,19,15]),(9,[4,6,15,7]),(10,[4,6,19,15,7]),(12,[7,14,12,15]),
 (20,[3,18,7,14]),(24,[7,18,16,19,15]),(33,[4,6,15,19,7]),(34,[4,6,19,7]),
 (36,[7,19,15,12,14]),(40,[7,19,15]),(48,[7,19,16,18]),(65,[2,10,15,6]),
 (66,[2,10,15,19,6]),(72,[7,11,8,10,15]),(129,[2,10,19,15,6]),(130,[2,10,19,6]),
 (160,[7,19,10,8,11]),(192,[10,19,15]),(260,[7,11,14]),(264,[7,11,14,12,15]),
 (272,[3,18,7,11,14]),(513,[4,6,15,11,7]),(516,[7,11,15,12,14]),(520,[7,11,15]),
 (544,[7,19,15,11]),(576,[8,10,15,11]),(640,[8,10,19,15,11]),(768,[11,15,12,14]),
 (1028,[3,18,11,7,14]),(1040,[7,18,11]),(1056,[7,19,16,18,11]),(1280,[3,18,11,14]),
 (1536,[11,18,16,19,15]),(2050,[4,6,19,11,7]),(2056,[7,11,19,15]),(2064,[7,18,16,19,11]),
 (2080,[7,19,11]),(2112,[8,10,15,19,11]),(2176,[8,10,19,11]),(2304,[11,19,15,12,14]),
 (2560,[11,19,15]),(3072,[11,18,16,19])]
def cycle (g : Graph) (s : List Nat) : Bool :=
  s.length >= 3 && s.length <= 5 && s.eraseDups.length == s.length &&
  (s.zip (s.drop 1 ++ s.take 1)).all (fun (u,v) => adj g u v)
theorem forbidden_cycles : forbidden.all (fun (m,s) => cycle (graph m) s) = true := by decide

def cert : List (Nat × Set) := [
 (1,[6,8,13,18]),(2,[6,8,13,18]),(4,[5,10,14,16]),(5,[5,10,14,19]),
 (6,[1,8,14,19]),(8,[5,10,15,18]),(16,[5,10,12,18]),(17,[1,8,15,18]),
 (18,[5,10,15,18]),(32,[5,10,14,19]),(64,[4,10,13,18]),(68,[1,7,10,16]),
 (80,[4,10,13,18]),(96,[1,3,7,10]),(128,[4,10,13,18]),(132,[4,10,13,18]),
 (136,[1,3,7,10]),(144,[1,7,10,12]),(256,[5,10,14,16]),(257,[1,6,11,16]),
 (258,[5,10,14,16]),(288,[1,2,14,19]),(320,[4,10,14,17]),(352,[1,2,14,19]),
 (384,[1,4,14,19]),(512,[5,10,15,18]),(514,[1,3,6,11]),(528,[1,2,15,18]),
 (530,[1,2,15,18]),(1024,[5,10,12,18]),(1025,[5,10,12,18]),(1026,[1,6,11,12]),
 (1032,[1,2,15,18]),(1088,[1,4,15,18]),(1152,[4,10,13,18]),(1160,[1,2,15,18]),
 (2048,[5,10,14,19]),(2049,[1,3,6,11]),(2052,[1,2,14,19]),(2053,[1,2,14,19])]
def coveredMask (m : Nat) : Bool := m==0 || forbidden.any (fun (k,_) => m &&& k == k) || cert.any (fun (k,_) => m==k)
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem all_masks : (List.range 4096).all coveredMask = true := by decide

theorem four_for_five : cert.all (fun (m,s) => ind (graph m) s && ve (graph m) s && s.length == 4 && s.eraseDups.length == 4) = true := by decide

def T6 : Set := [2,3,7,8,13,16]
def T5 : Set := [3,7,10,13,16]
theorem core_exchange_sets : good base T6 = true ∧ good base T5 = true ∧ T6.length=6 ∧ T5.length=5 := by decide
#print axioms optional_complete
#print axioms forbidden_cycles
#print axioms all_masks
#print axioms four_for_five
#print axioms core_exchange_sets
end VeDoubleFiveBranch104
