import Std
namespace UnitaryBase16
set_option warningAsError true
set_option maxRecDepth 100000
set_option maxHeartbeats 0

-- GF(9) = F_3[i] / (i^2+1), encode a+b*i as a+3*b.
def add (a b : Nat) : Nat := ((a%3+b%3)%3)+3*((a/3+b/3)%3)
def mul (a b : Nat) : Nat := ((a%3*(b%3)+2*(a/3)*(b/3))%3)+3*((a%3*(b/3)+(a/3)*(b%3))%3)
def conj (a : Nat) : Nat := a%3+3*((3-a/3)%3)
def norm (a : Nat) : Nat := mul a (conj a)

abbrev Vec := Nat × Nat × Nat
def herm (a b : Vec) : Nat := add (add (mul a.1 (conj b.1)) (mul a.2.1 (conj b.2.1))) (mul a.2.2 (conj b.2.2))
def first (a : Vec) : Nat := if a.1 != 0 then a.1 else if a.2.1 != 0 then a.2.1 else a.2.2

def points : List Vec := (((List.range 9).flatMap (fun x => (List.range 9).flatMap (fun y => (List.range 9).map (fun z => (x,y,z))))).filter (fun a => first a==1 && herm a a != 0))
def pt (j : Nat) : Vec := points[j]?.getD (0,0,0)
def tangent (x y : Nat) : Bool := mul (herm (pt x) (pt x)) (herm (pt y) (pt y)) == norm (herm (pt x) (pt y))
def edge (tan : Bool) (x y : Nat) : Bool := x != y && tangent x y==tan
def side (tan : Bool) (x y : Nat) : List Nat := (List.range points.length).filter (fun z=>z != y && edge tan x z && !(edge tan y z))
def checked (tan : Bool) (x y : Nat) (m : List (Nat × Nat)) : Bool :=
  m.map Prod.fst == side tan x y && (m.map Prod.snd).isPerm (side tan y x) && m.all (fun e=>edge tan e.1 e.2)

-- A successful check is literal matching, not an asserted count.
theorem checked_edges (tan : Bool) (x y : Nat) (m : List (Nat × Nat)) (h : checked tan x y m = true) :
  m.map Prod.fst = side tan x y ∧ (m.map Prod.snd).Perm (side tan y x) ∧ ∀ e ∈ m, edge tan e.1 e.2 = true := by
  unfold checked at h
  simp only [Bool.and_eq_true, beq_iff_eq, List.isPerm_iff, List.all_eq_true] at h
  exact ⟨h.1.1,h.1.2,h.2⟩

theorem count : points.length=63 := by decide
-- The three representatives (x=6) have normalized Gram norm ratios 0,1,2.
theorem representatives : pt 6=(1,0,0) ∧ pt 1=(0,1,0) ∧ pt 12=(1,1,4) ∧ pt 11=(1,1,0) := by decide

def t0 : List (Nat × Nat) := [(26,62),(27,58),(28,30),(31,32),(34,61),(35,37),(36,38),(39,41),(47,53),(48,40),(49,50),(52,54),(55,59),(56,51),(57,33),(60,29)]
def c0 : List (Nat × Nat) := [(29,55),(30,49),(32,35),(33,34),(37,47),(38,48),(40,28),(41,52),(50,56),(51,60),(53,57),(54,26),(58,39),(59,36),(61,31),(62,27)]
def t1 : List (Nat × Nat) := [(13,29),(14,21),(15,58),(24,51),(25,32),(26,62),(27,4),(35,50),(36,7),(44,9),(46,1),(49,41),(52,42),(55,37),(60,2)]
def c1 : List (Nat × Nat) := [(1,49),(2,44),(4,46),(7,27),(9,36),(21,60),(29,52),(32,35),(37,24),(41,55),(42,26),(50,15),(51,25),(58,14),(62,13)]
def t2 : List (Nat × Nat) := [(12,62),(13,61),(14,10),(15,8),(17,3),(18,38),(19,37),(20,59),(34,9),(35,40),(36,5),(39,4),(55,58),(56,41),(57,7),(60,2)]
def c2 : List (Nat × Nat) := [(2,57),(3,60),(4,15),(5,35),(7,55),(8,34),(9,39),(10,36),(37,20),(38,19),(40,56),(41,17),(58,14),(59,12),(61,18),(62,13)]

theorem tangent0 : checked true 6 1 t0=true := by decide
theorem complement0 : checked false 6 1 c0=true := by decide
theorem tangent1 : checked true 6 12 t1=true := by decide
theorem complement1 : checked false 6 12 c1=true := by decide
theorem tangent2 : checked true 6 11 t2=true := by decide
theorem complement2 : checked false 6 11 c2=true := by decide
end UnitaryBase16
#print axioms UnitaryBase16.checked_edges
#print axioms UnitaryBase16.count
#print axioms UnitaryBase16.representatives
#print axioms UnitaryBase16.tangent0
#print axioms UnitaryBase16.complement0
#print axioms UnitaryBase16.tangent1
#print axioms UnitaryBase16.complement1
#print axioms UnitaryBase16.tangent2
#print axioms UnitaryBase16.complement2
