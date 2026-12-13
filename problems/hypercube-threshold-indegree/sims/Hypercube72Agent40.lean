import Std

/-! Finite certificate for the lower witnesses and scalar checks of the
search-free Q7 extremal theorem. `IsOrientation` is the literal cube-edge
orientation condition, and `highCount` counts actual incoming edges. The
upper bound uses Harper's theorem and real Gram matrix arguments in the paper. -/
namespace Hypercube72Agent40
set_option maxRecDepth 20000
set_option maxHeartbeats 0

abbrev Masks := List (Nat × Nat)
def vertices (d : Nat) : List Nat := List.range (2^d)
def coordinates (d : Nat) : List Nat := List.range d
def neighbor (v i : Nat) : Nat := v ^^^ (1 <<< i)
def weight (d v : Nat) : Nat := (coordinates d).countP (fun i => v.testBit i)
def odd (d v : Nat) : Bool := weight d v % 2 == 1
def mask (m : Masks) (v : Nat) : Nat :=
  match m.find? (fun p => p.1 == v) with
  | some p => p.2
  | none => 0

def arc (d : Nat) (m : Masks) (v i : Nat) : Bool :=
  if odd d v then (mask m (neighbor v i)).testBit i
  else !(mask m v).testBit i

def IsOrientation (d : Nat) (a : Nat → Nat → Bool) : Prop :=
  ∀ v, v < 2^d → ∀ i, i < d →
    neighbor v i < 2^d ∧ neighbor (neighbor v i) i = v ∧
    a v i = !(a (neighbor v i) i)
def indegree (d : Nat) (a : Nat → Nat → Bool) (v : Nat) : Nat :=
  (coordinates d).countP (fun i => a (neighbor v i) i)
def highCount (d : Nat) (a : Nat → Nat → Bool) (k : Nat) : Nat :=
  (vertices d).countP (fun v => decide (k ≤ indegree d a v))
def Attains (d k n : Nat) : Prop :=
  ∃ a : Nat → Nat → Bool, IsOrientation d a ∧ highCount d a k = n

def check (d k n : Nat) (m : Masks) : Bool :=
  ((vertices d).all (fun v => (coordinates d).all (fun i =>
    decide (neighbor v i < 2^d) &&
    (neighbor (neighbor v i) i == v) &&
    (arc d m v i == !(arc d m (neighbor v i) i))))) &&
  (highCount d (arc d m) k == n)

theorem checkSound {d k n : Nat} {m : Masks} (h : check d k n m = true) : Attains d k n := by
  simp only [check, Bool.and_eq_true, beq_iff_eq] at h
  refine ⟨arc d m, ?_, h.2⟩
  intro v hv i hi
  have h1 := List.all_eq_true.mp h.1 v (List.mem_range.mpr hv)
  have h2 := List.all_eq_true.mp h1 i (List.mem_range.mpr hi)
  simp only [Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at h2
  exact ⟨h2.1.1, h2.1.2, h2.2⟩

def target (d k : Nat) : Nat := d * 2^(d-1) / k

def m32 : Masks := [(5,5),(6,5)]
def m43 : Masks := [(9,14),(12,14)]
def m53 : Masks := [(0,28),(3,26),(5,19),(9,28),(10,25),(12,22),(17,13),(23,13),(29,19),(30,28)]
def m54 : Masks := [(5,27),(10,27),(17,27),(30,27)]
def m64 : Masks := [(3,27),(6,27),(9,29),(10,27),(15,27),(17,15),(30,43),(36,58),(39,15),(40,27),(45,30),(48,58),(51,30),(53,39),(58,57),(60,51)]
def m65 : Masks := [(0,62),(3,62),(29,55),(46,47),(53,55),(58,47)]
def m74 : Masks := [(0,27),(3,120),(5,105),(9,43),(10,43),(15,113),(17,85),(20,90),(23,29),(24,99),(29,27),(30,116),(33,89),(34,114),(36,51),(39,53),(43,90),(45,83),(46,113),(51,46),(54,105),(57,102),(58,90),(60,60),(65,60),(68,54),(71,113),(72,46),(75,45),(77,116),(78,23),(80,77),(83,29),(85,114),(89,114),(90,75),(92,51),(96,113),(101,90),(102,108),(106,86),(108,92),(113,75),(114,116),(116,86),(119,30),(123,29),(125,99)]
def m75 : Masks := [(6,55),(10,59),(12,59),(15,55),(17,55),(33,59),(46,94),(51,61),(53,59),(57,55),(58,110),(65,59),(71,87),(72,118),(86,94),(89,118),(92,118),(95,118),(96,118),(101,107),(106,59),(111,103),(113,59),(116,107),(119,59)]
def m76 : Masks := [(0,127),(30,127),(45,127),(51,127),(75,127),(85,127),(102,127),(120,127)]

theorem att32 : Attains 3 2 (target 3 2) := checkSound (m := m32) (by decide)
theorem att43 : Attains 4 3 (target 4 3) := checkSound (m := m43) (by decide)
theorem att53 : Attains 5 3 (target 5 3) := checkSound (m := m53) (by decide)
theorem att54 : Attains 5 4 (target 5 4) := checkSound (m := m54) (by decide)
theorem att64 : Attains 6 4 (target 6 4) := checkSound (m := m64) (by decide)
theorem att65 : Attains 6 5 (target 6 5) := checkSound (m := m65) (by decide)
theorem att74 : Attains 7 4 (target 7 4) := checkSound (m := m74) (by decide)
theorem att75 : Attains 7 5 (target 7 5) := checkSound (m := m75) (by decide)
theorem att76 : Attains 7 6 72 := checkSound (m := m76) (by decide)

theorem allEarlierPairs (d k : Nat) (hd : d ≤ 7) (h1 : d/2 < k) (h2 : k < d)
    (hex : d ≠ 7 ∨ k ≠ 6) : Attains d k (target d k) := by
  have h : (d = 3 ∧ k = 2) ∨ (d = 4 ∧ k = 3) ∨
    (d = 5 ∧ k = 3) ∨ (d = 5 ∧ k = 4) ∨ (d = 6 ∧ k = 4) ∨
    (d = 6 ∧ k = 5) ∨ (d = 7 ∧ k = 4) ∨ (d = 7 ∧ k = 5) := by omega
  rcases h with h | h | h | h | h | h | h | h
  all_goals rcases h with ⟨rfl,rfl⟩
  · exact att32
  · exact att43
  · exact att53
  · exact att54
  · exact att64
  · exact att65
  · exact att74
  · exact att75

-- Harper initial segments of the 6-cube; weights then lexicographic subsets.
def simplicial6 : List Nat := (List.range 7).flatMap (fun w =>
  (vertices 6).reverse.filter (fun v => weight 6 v == w))
def closedBall6 (v : Nat) : List Nat := v :: (coordinates 6).map (neighbor v)
def shadow6 (m : Nat) : Nat :=
  (vertices 6).countP (fun v => (simplicial6.take m).any (fun u => (closedBall6 u).contains v)) - m

theorem harper6Boundary : (List.range 28).all (fun m =>
    if 9 ≤ m then decide (20 ≤ shadow6 m) else true) = true := by decide

theorem harper6BoundaryPointwise (m : Nat) (h9 : 9 ≤ m) (h27 : m ≤ 27) :
    20 ≤ shadow6 m := by
  have h := List.all_eq_true.mp harper6Boundary m (List.mem_range.mpr (by omega))
  simpa [h9] using h

theorem smallMinorityCases : (List.range 9).all (fun m =>
    if 4 ≤ m then
      let h := 7 - 10 / m
      decide (h * (h-1) / 2 > h + m - 1)
    else true) = true := by decide

theorem smallMinorityInequality (m : Nat) (hm : 4 ≤ m) (hm' : m ≤ 8) :
    let h := 7 - 10 / m
    h * (h-1) / 2 > h + m - 1 := by
  have h := List.all_eq_true.mp smallMinorityCases m (List.mem_range.mpr (by omega))
  simpa [hm] using h

-- Krawtchouk pair-count reduction for nine centers, in terms of actual
-- unordered counts p=distance two, y=distance six.
theorem nineCenterPairs (p y : Int) (hp : 0 ≤ p) (hy : 0 ≤ y)
    (hm : 2*p ≤ 9) (hk1 : 0 ≤ -9+8*(p-y))
    (hk2 : 0 ≤ -27+8*p+24*y) :
    (p = 3 ∧ y = 1) ∨ (p = 4 ∧ y = 0) ∨
    (p = 4 ∧ y = 1) ∨ (p = 4 ∧ y = 2) := by omega

-- Rational inequalities underlying the rank-two perturbation after deleting
-- one endpoint of a distance-six pair. Denominators are positive; these
-- are cleared versions of (1/4-g_uv)^2 > g_uu*g_vv.
theorem gramMM3 : (9-1 : Int)^2 > 7*7 := by decide
theorem gramMU3 : (6-1 : Int)^2 * 36 * 16 > 7*3*24^2 := by decide
theorem gramMM4 : (12-1 : Int)^2 > 9*9 := by decide

#print axioms checkSound
#print axioms att32
#print axioms att43
#print axioms att53
#print axioms att54
#print axioms att64
#print axioms att65
#print axioms att74
#print axioms att75
#print axioms att76
#print axioms allEarlierPairs
#print axioms harper6BoundaryPointwise
#print axioms smallMinorityInequality
#print axioms nineCenterPairs
#print axioms gramMM3
#print axioms gramMU3
#print axioms gramMM4
end Hypercube72Agent40
