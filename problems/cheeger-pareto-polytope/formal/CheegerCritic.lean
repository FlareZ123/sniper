import Std

namespace CheegerCritic
abbrev V := Fin 10
abbrev Subset := V → Bool

-- Hub 0; triangles 123, 456, 789; connectors 1,4,7;
-- hub adjacent to 1,2,4,5,7,8. Each unordered edge appears once.
def edges : List (V × V) :=
  [(1,2),(1,3),(2,3),(4,5),(4,6),(5,6),(7,8),(7,9),(8,9),
   (1,4),(1,7),(4,7),(0,1),(0,2),(0,4),(0,5),(0,7),(0,8)]

def members (s : Subset) : List V := (List.finRange 10).filter s
def card (s : Subset) : Nat := (members s).length
def cut (s : Subset) : Nat := edges.countP (fun (u,v) => s u != s v)
def spike (v : V) : Nat := if v = 0 then 6 else 0
def mass (s : Subset) : Nat := ((members s).map spike).sum
def massQ (x : V → Rat) (s : Subset) : Rat := ((members s).map x).sum

def bits (a b c d e f g h i j : Bool) : Subset := fun v =>
  match v.val with
  | 0 => a | 1 => b | 2 => c | 3 => d | 4 => e | 5 => f
  | 6 => g | 7 => h | 8 => i | 9 => j | _ => false

theorem bits_repr (s : Subset) : bits (s 0) (s 1) (s 2) (s 3) (s 4) (s 5) (s 6) (s 7) (s 8) (s 9) = s := by
  funext v
  have hv : ∀ v : V, v = 0 ∨ v = 1 ∨ v = 2 ∨ v = 3 ∨ v = 4 ∨ v = 5 ∨ v = 6 ∨ v = 7 ∨ v = 8 ∨ v = 9 := by decide
  rcases hv v with h | h | h | h | h | h | h | h | h | h <;> subst v <;> rfl

theorem simple_edges : edges.Nodup ∧ ∀ e ∈ edges, e.1.val < e.2.val := by decide

def Valid (s : Subset) : Prop := 0 < card s ∧ card s ≤ 5
def Good (s : Subset) : Prop := Valid s → mass s ≤ cut s ∧ 4 * card s ≤ 3 * cut s
instance (s : Subset) : Decidable (Valid s) := by unfold Valid; infer_instance
instance (s : Subset) : Decidable (Good s) := by unfold Good; infer_instance

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem exhaustive : ∀ a b c d e f g h i j : Bool, Good (bits a b c d e f g h i j) := by decide

theorem all_subsets (s : Subset) : Good s := by
  rw [← bits_repr s]
  exact exhaustive (s 0) (s 1) (s 2) (s 3) (s 4) (s 5) (s 6) (s 7) (s 8) (s 9)

def lobe : Subset := fun v => decide (v = 1 ∨ v = 2 ∨ v = 3)
def t1 : Subset := fun v => decide (v = 0 ∨ v = 1 ∨ v = 2 ∨ v = 3)
def t2 : Subset := fun v => decide (v = 0 ∨ v = 4 ∨ v = 5 ∨ v = 6)
def t3 : Subset := fun v => decide (v = 0 ∨ v = 7 ∨ v = 8 ∨ v = 9)
def total : Subset := fun _ => true

theorem witness : Valid lobe ∧ card lobe = 3 ∧ cut lobe = 4 := by decide

theorem cover : Valid t1 ∧ Valid t2 ∧ Valid t3 ∧
  mass t1 = cut t1 ∧ mass t2 = cut t2 ∧ mass t3 = cut t3 ∧
  (∀ v : V, t1 v = true ∨ t2 v = true ∨ t3 v = true) ∧ mass total = 6 ∧ card total = 10 := by decide

theorem strict_gap : 3 * mass total < 5 * 4 := by decide

-- All weights in the exhibited vector are nonnegative integers. The next
-- theorem models arbitrary rational competitors (real competitors follow by
-- the same tight-set sum argument, which uses only ordered addition).
def feasibleQ (x : V → Rat) : Prop :=
  (∀ v, 0 ≤ x v) ∧ ∀ s : Subset, Valid s → massQ x s ≤ (cut s : Rat)

def spikeQ (v : V) : Rat := (spike v : Rat)

theorem cast_sum (l : List V) : ((l.map spike).sum : Rat) = (l.map spikeQ).sum := by
  induction l with
  | nil => rfl
  | cons v l ih => simp only [List.map_cons, List.sum_cons, Rat.natCast_add, ih, spikeQ]

theorem feasible_spikeQ : feasibleQ spikeQ := by
  constructor
  · intro v
    exact Rat.natCast_nonneg
  · intro s hs
    unfold massQ
    rw [← cast_sum]
    exact Rat.natCast_le_natCast.mpr ((all_subsets s hs).1)

theorem no_dominator (y : V → Rat) (hy : feasibleQ y)
    (dom : ∀ v, (spike v : Rat) ≤ y v) : ∀ v, y v = (spike v : Rat) := by
  have h1 := hy.2 t1 (by decide)
  have h2 := hy.2 t2 (by decide)
  have h3 := hy.2 t3 (by decide)
  change y 0 + (y 1 + (y 2 + (y 3 + 0))) ≤ 6 at h1
  change y 0 + (y 4 + (y 5 + (y 6 + 0))) ≤ 6 at h2
  change y 0 + (y 7 + (y 8 + (y 9 + 0))) ≤ 6 at h3
  have d0 := dom 0
  change (6 : Rat) ≤ y 0 at d0
  have d1 := hy.1 1; have d2 := hy.1 2; have d3 := hy.1 3
  have d4 := hy.1 4; have d5 := hy.1 5; have d6 := hy.1 6
  have d7 := hy.1 7; have d8 := hy.1 8; have d9 := hy.1 9
  have hv : ∀ v : V, v = 0 ∨ v = 1 ∨ v = 2 ∨ v = 3 ∨ v = 4 ∨ v = 5 ∨ v = 6 ∨ v = 7 ∨ v = 8 ∨ v = 9 := by decide
  intro v
  rcases hv v with h | h | h | h | h | h | h | h | h | h <;> subst v <;> change _ = _ <;> simp [spike] <;> grind

#print axioms simple_edges
#print axioms exhaustive
#print axioms all_subsets
#print axioms witness
#print axioms cover
#print axioms strict_gap
#print axioms feasible_spikeQ
#print axioms no_dominator
end CheegerCritic

namespace CoverBoundCritic

def indices (m : Nat) := List.range m
def pairs (m : Nat) := (indices m).flatMap fun i => (indices m).filterMap fun j => if i < j then some (i,j) else none
def pop (m a : Nat) := (indices m).countP (fun i => a.testBit i)
def dist (m a b : Nat) := (indices m).countP (fun i => a.testBit i != b.testBit i)
def absent (a : Nat) (p : Nat × Nat) := !(a.testBit p.1 || a.testBit p.2)
def dDist (m a b : Nat) := (pairs m).countP (fun p => absent a p != absent b p)
def levelDist (m a b : Nat) := ((List.range (m+1)).map fun j =>
  if j ≥ 3 && (decide (j ≤ pop m a) != decide (j ≤ pop m b)) then j-2 else 0).sum

def edgeGood (m a b : Nat) : Bool :=
  if a = 0 || b = 0 then true else decide (dDist m a b + levelDist m a b ≤ (m-2)*dist m a b)

def edgeTable (m : Nat) := (List.range (2^m)).all fun a => (List.range (2^m)).all fun b => edgeGood m a b

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem edge_3_4_5 : edgeTable 3 = true ∧ edgeTable 4 = true ∧ edgeTable 5 = true := by decide

def sizeWeight (m a : Nat) := (m-2)*pop m a + (pairs m).countP (absent a)
def levelWeight (m a : Nat) := ((List.range (m+1)).map fun j => if 3 ≤ j && j ≤ pop m a then j-2 else 0).sum

def vertexGood (m a : Nat) : Bool :=
  if a = 0 then true else
    decide ((m-2)*(m+1) ≤ 2*sizeWeight m a) &&
    decide (4*(m-2)*pop m a ≤ (m-2)*(3*m+1) + 2*levelWeight m a)

def vertexTable (m : Nat) := (List.range (2^m)).all (vertexGood m)

theorem vertex_3_4_5 : vertexTable 3 = true ∧ vertexTable 4 = true ∧ vertexTable 5 = true := by decide

def unions (m a : Nat) := (pairs m).countP (fun p => !(absent a p))
theorem six_union_count : (List.range 64).all (fun a => decide (unions 6 a ≤ 3*pop 6 a+3)) = true := by decide

theorem six_scalar (N M U T : Int) (h1 : 15*(N-M) ≤ U) (h2 : U ≤ 3*T+3*N)
    (h3 : T ≤ 6*M) : 4*N ≤ 11*M := by omega

theorem low_cover_scalar (N M : Int) (hn : 0 ≤ N)
    (h : 5*N ≤ 13*M ∨ 3*N ≤ 8*M ∨ 2*N ≤ 5*M) : 4*N ≤ 11*M := by omega

#print axioms edge_3_4_5
#print axioms vertex_3_4_5
#print axioms six_union_count
#print axioms six_scalar
#print axioms low_cover_scalar
end CoverBoundCritic
