import Std

set_option maxRecDepth 10000
set_option maxHeartbeats 0

namespace PlanarEntropy81

/-- The seven-vertex block. Vertices 0,5,6 are the subdivision points;
    vertices 1,3,4 form the triangle; 2 is the opposite branch. -/
def adj (i j : Fin 7) : Bool :=
  [(0,1),(0,2),(1,3),(1,4),(2,5),(2,6),(3,4),(3,5),(4,6)].contains
    (min i.val j.val,max i.val j.val)

def dist (i j : Fin 7) : Nat :=
  ([[0,1,1,2,2,2,2], [1,0,2,1,1,2,2], [1,2,0,2,2,1,1],
    [2,1,2,0,1,1,2], [2,1,2,1,0,2,1], [2,2,1,1,2,0,2],
    [2,2,1,2,1,2,0]].getD i.val []).getD j.val 99

def deg (i : Fin 7) : Nat :=
  (List.finRange 7 |>.filter (adj i)).length

theorem block_interface :
  (∀ i j : Fin 7, adj i j = adj j i) ∧
  (∀ i : Fin 7, adj i i = false) ∧
  (∀ i j : Fin 7, dist i j = 0 ↔ i = j) ∧
  (∀ i j k : Fin 7, adj j k = true →
       dist i j ≤ dist i k + 1 ∧ dist i k ≤ dist i j + 1) ∧
  (∀ i j : Fin 7, i ≠ j →
       ((List.finRange 7).filter (fun k => adj j k &&
         (dist i k + 1 == dist i j))).length = 1) := by decide

theorem block_degrees :
  (∀ i : Fin 7, deg i ≤ 3) ∧ deg 0 = 2 ∧ deg 5 = 2 ∧ deg 6 = 2 ∧
  deg 1 = 3 ∧ deg 2 = 3 ∧ deg 3 = 3 ∧ deg 4 = 3 := by decide

theorem block_bearing_zero :
  ∀ i j : Fin 7, (adj i j = true ∧ dist 0 i + 1 = dist 0 j) ↔
    (i.val,j.val) ∈ [(0,1),(0,2),(1,3),(1,4),(2,5),(2,6)] := by decide

/-- A profile (complete rooted types, marked bridge-arm types at each depth). -/
structure P where
  a : Nat
  b : List Nat
  deriving DecidableEq, Repr

def leaf : P := ⟨1,[1]⟩
def unary (p : P) : P := ⟨p.a,p.a::p.b⟩
def choose2 (n : Nat) := n*(n+1)/2
def dot (x y : List Nat) : Nat := (x.zip y |>.map (fun (a,b) => a*b)).sum

def join (same : Bool) (bonus : Nat) (p q : P) : P :=
  ⟨(if same then choose2 p.a + (p.b.map choose2).sum
     else p.a*q.a + dot p.b q.b) + bonus,
   0 :: ((List.range (max p.b.length q.b.length)).map (fun d =>
      q.a * p.b.getD d 0 + (if same then 0 else p.a * q.b.getD d 0)))⟩

-- The named shapes and exact extra tetrahedral-root counts are documented in
-- the analytic manuscript. The two bonuses are a(C) and a(S10), respectively.
def cherry := join true 0 leaf leaf
def oneArm := unary cherry
def D := join false 0 leaf oneArm
def E := join false 0 leaf (unary leaf)
def S10 := join false cherry.a cherry D
def S11 := join false 0 E D
def S17 := join false S10.a cherry (join false 0 leaf (unary S10))

theorem seed10 : S10 = ⟨14,[0,0,12,0,2]⟩ := by decide
theorem seed11 : S11 = ⟨16,[0,0,16,4,2]⟩ := by decide
theorem seed17 : S17 = ⟨98,[0,0,84,0,0,24,0,4]⟩ := by decide

theorem amplify (a b c d u v : Nat) (h : a*c+b*d ≤ u) (hv : v = c*b+a*d) :
    (a+b)*(c+d) ≤ u+v := by
  subst v
  have h1 := Nat.add_le_add_right h (c*b+a*d)
  simpa only [Nat.add_mul, Nat.mul_add, Nat.add_assoc, Nat.add_left_comm,
    Nat.add_comm, Nat.mul_comm] using h1

theorem seed_product :
  (S10.a + S10.b.getD 2 0) * (S11.a + S11.b.getD 2 0) *
    (S17.a + S17.b.getD 2 0) = 151424 := by decide

theorem strict_separation : 13353^41 < 151424 * 10000^41 := by decide

#print axioms block_interface
#print axioms block_degrees
#print axioms block_bearing_zero
#print axioms seed10
#print axioms seed11
#print axioms seed17
#print axioms amplify
#print axioms seed_product
#print axioms strict_separation

end PlanarEntropy81
