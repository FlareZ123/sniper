import Std

namespace MedicoMinimum62

-- A walk of exactly k edges, with repetition permitted.
inductive Walk {V : Type} (E : V → V → Prop) : V → V → Nat → Prop where
  | nil (x : V) : Walk E x x 0
  | cons {x y z : V} {k : Nat} : E x y → Walk E y z k → Walk E x z (k+1)

structure MetricCertificate {V : Type} (E : V → V → Prop) (d : V → V → Nat) : Prop where
  zero : ∀ x y, d x y = 0 ↔ x = y
  triangle : ∀ x y z, d x z ≤ d x y + d y z
  edge : ∀ x y, E x y ↔ d x y = 1
  step : ∀ x y, x ≠ y → ∃ z, E x z ∧ d z y + 1 = d x y

theorem walk_lower {V : Type} {E : V → V → Prop} {d : V → V → Nat}
    (h : MetricCertificate E d) {x y : V} {k : Nat} (w : Walk E x y k) : d x y ≤ k := by
  induction w with
  | nil x => exact Nat.le_of_eq ((h.zero x x).2 rfl)
  | @cons x z y k e w ih =>
    have he := (h.edge x z).1 e
    have ht := h.triangle x z y
    omega

theorem walk_exists_aux {V : Type} {E : V → V → Prop} {d : V → V → Nat}
    (h : MetricCertificate E d) (k : Nat) : ∀ x y, d x y = k → Walk E x y k := by
  induction k with
  | zero =>
    intro x y he
    have hxy := (h.zero x y).1 he
    subst y
    exact Walk.nil x
  | succ k ih =>
    intro x y he
    have hxy : x ≠ y := by
      intro hxy
      subst y
      have hz := (h.zero x x).2 rfl
      omega
    obtain ⟨z, ez, hz⟩ := h.step x y hxy
    exact Walk.cons ez (ih z y (by omega))

theorem exact_shortest {V : Type} {E : V → V → Prop} {d : V → V → Nat}
    (h : MetricCertificate E d) (x y : V) :
    Walk E x y (d x y) ∧ ∀ k, Walk E x y k → d x y ≤ k :=
  ⟨walk_exists_aux h (d x y) x y rfl, fun _ w => walk_lower h w⟩

-- Eight connected extensions of K_{2,3} by a path of three new vertices.
-- Base vertices 0,1 are the degree-three side; 2,3,4 are the other side.
-- New path is 5--6--7. The pattern order is (side, same, center),
-- with side=0 attaching path ends to base endpoints, side=1 to middles.
-- same=1 uses the same base vertex for both ends; center=1 adds edge 6--z.
def patterns : Array (List (Nat × Nat)) := #[
  [(0,5), (5,6), (6,7), (7,1)],
  [(0,5), (5,6), (6,7), (7,1), (6,2)],
  [(0,5), (5,6), (6,7), (7,0)],
  [(0,5), (5,6), (6,7), (7,0), (6,2)],
  [(2,5), (5,6), (6,7), (7,3)],
  [(2,5), (5,6), (6,7), (7,3), (6,0)],
  [(2,5), (5,6), (6,7), (7,2)],
  [(2,5), (5,6), (6,7), (7,2), (6,0)]
]

def tables : Array (Array Nat) := #[
  #[0, 2, 1, 1, 1, 1, 2, 3, 2, 0, 1, 1, 1, 3, 2, 1, 1, 1, 0, 2, 2, 2, 3, 2, 1, 1, 2, 0, 2, 2, 3, 2, 1, 1, 2, 2, 0, 2, 3, 2, 1, 3, 2, 2, 2, 0, 1, 2, 2, 2, 3, 3, 3, 1, 0, 1, 3, 1, 2, 2, 2, 2, 1, 0],
  #[0, 2, 1, 1, 1, 1, 2, 3, 2, 0, 1, 1, 1, 3, 2, 1, 1, 1, 0, 2, 2, 2, 1, 2, 1, 1, 2, 0, 2, 2, 3, 2, 1, 1, 2, 2, 0, 2, 3, 2, 1, 3, 2, 2, 2, 0, 1, 2, 2, 2, 1, 3, 3, 1, 0, 1, 3, 1, 2, 2, 2, 2, 1, 0],
  #[0, 2, 1, 1, 1, 1, 2, 1, 2, 0, 1, 1, 1, 3, 4, 3, 1, 1, 0, 2, 2, 2, 3, 2, 1, 1, 2, 0, 2, 2, 3, 2, 1, 1, 2, 2, 0, 2, 3, 2, 1, 3, 2, 2, 2, 0, 1, 2, 2, 4, 3, 3, 3, 1, 0, 1, 1, 3, 2, 2, 2, 2, 1, 0],
  #[0, 2, 1, 1, 1, 1, 2, 1, 2, 0, 1, 1, 1, 3, 2, 3, 1, 1, 0, 2, 2, 2, 1, 2, 1, 1, 2, 0, 2, 2, 3, 2, 1, 1, 2, 2, 0, 2, 3, 2, 1, 3, 2, 2, 2, 0, 1, 2, 2, 2, 1, 3, 3, 1, 0, 1, 1, 3, 2, 2, 2, 2, 1, 0],
  #[0, 2, 1, 1, 1, 2, 3, 2, 2, 0, 1, 1, 1, 2, 3, 2, 1, 1, 0, 2, 2, 1, 2, 3, 1, 1, 2, 0, 2, 3, 2, 1, 1, 1, 2, 2, 0, 3, 4, 3, 2, 2, 1, 3, 3, 0, 1, 2, 3, 3, 2, 2, 4, 1, 0, 1, 2, 2, 3, 1, 3, 2, 1, 0],
  #[0, 2, 1, 1, 1, 2, 1, 2, 2, 0, 1, 1, 1, 2, 3, 2, 1, 1, 0, 2, 2, 1, 2, 3, 1, 1, 2, 0, 2, 3, 2, 1, 1, 1, 2, 2, 0, 3, 2, 3, 2, 2, 1, 3, 3, 0, 1, 2, 1, 3, 2, 2, 2, 1, 0, 1, 2, 2, 3, 1, 3, 2, 1, 0],
  #[0, 2, 1, 1, 1, 2, 3, 2, 2, 0, 1, 1, 1, 2, 3, 2, 1, 1, 0, 2, 2, 1, 2, 1, 1, 1, 2, 0, 2, 3, 4, 3, 1, 1, 2, 2, 0, 3, 4, 3, 2, 2, 1, 3, 3, 0, 1, 2, 3, 3, 2, 4, 4, 1, 0, 1, 2, 2, 1, 3, 3, 2, 1, 0],
  #[0, 2, 1, 1, 1, 2, 1, 2, 2, 0, 1, 1, 1, 2, 3, 2, 1, 1, 0, 2, 2, 1, 2, 1, 1, 1, 2, 0, 2, 3, 2, 3, 1, 1, 2, 2, 0, 3, 2, 3, 2, 2, 1, 3, 3, 0, 1, 2, 1, 3, 2, 2, 2, 1, 0, 1, 2, 2, 1, 3, 3, 2, 1, 0]
]

def roots : Array (List Nat) := #[
  [],
  [0, 1],
  [0, 1, 5, 6, 7],
  [0],
  [],
  [0, 6],
  [0, 1],
  [1, 6]
]

-- Literal graph adjacency, independently specified from the distance tables.
def base (x y : Nat) : Bool :=
  (x < 2 && 2 ≤ y && y < 5) || (y < 2 && 2 ≤ x && x < 5)

def adj (p : Fin 8) (x y : Fin 8) : Bool :=
  base x.val y.val || (patterns[p.val]!).any (fun e =>
    (e.1 == x.val && e.2 == y.val) || (e.1 == y.val && e.2 == x.val))

def E (p : Fin 8) (x y : Fin 8) : Prop := adj p x y = true

def d (p : Fin 8) (x y : Fin 8) : Nat := tables[p.val]![8*x.val+y.val]!

def Median (p : Fin 8) (r a b m : Fin 8) : Prop :=
  d p r m + d p m a = d p r a ∧
  d p r m + d p m b = d p r b ∧
  d p a m + d p m b = d p a b

def IsMedico (p : Fin 8) (r : Fin 8) : Prop :=
  ∀ a b : Fin 8, ∃ m : Fin 8, Median p r a b m ∧ ∀ z : Fin 8, Median p r a b z → z = m

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem table_zero : ∀ p x y, d p x y = 0 ↔ x = y := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem table_triangle : ∀ p x y z, d p x z ≤ d p x y + d p y z := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem table_edge : ∀ p x y, E p x y ↔ d p x y = 1 := by
  unfold E
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem table_step : ∀ p x y, x ≠ y → ∃ z, E p x z ∧ d p z y + 1 = d p x y := by
  unfold E
  decide

theorem table_exact_shortest (p : Fin 8) (x y : Fin 8) :
    Walk (E p) x y (d p x y) ∧ ∀ k, Walk (E p) x y k → d p x y ≤ k :=
  exact_shortest ⟨table_zero p, table_triangle p, table_edge p, table_step p⟩ x y

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem table_roots : ∀ p r, IsMedico p r ↔ r.val ∈ roots[p.val]! := by
  unfold IsMedico Median
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem table_symmetry : ∀ p x y, d p x y = d p y x := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem unique_pattern_iff (p : Fin 8) :
    (∃ r : Fin 8, IsMedico p r ∧ ∀ s : Fin 8, IsMedico p s → s = r) ↔ p = 3 := by
  have h : ∀ q : Fin 8,
      (∃ r : Fin 8, r.val ∈ roots[q.val]! ∧ ∀ s : Fin 8, s.val ∈ roots[q.val]! → s = r) ↔ q = 3 := by
    decide
  constructor
  · rintro ⟨r, hr, hu⟩
    exact (h p).1 ⟨r, (table_roots p r).1 hr, fun t ht => hu t ((table_roots p t).2 ht)⟩
  · intro hp
    obtain ⟨r, hr, hu⟩ := (h p).2 hp
    exact ⟨r, (table_roots p r).2 hr, fun t ht => hu t ((table_roots p t).1 ht)⟩

-- The unique-root pattern is (side=0,same=1,center=1), index 3.
theorem witness_exact_root (r : Fin 8) : IsMedico 3 r ↔ r = 0 := by
  rw [table_roots]
  change r.val ∈ [0] ↔ r = 0
  have h : ∀ x : Fin 8, x.val ∈ [0] ↔ x = 0 := by decide
  exact h r

#print axioms walk_lower
#print axioms walk_exists_aux
#print axioms exact_shortest
#print axioms table_zero
#print axioms table_triangle
#print axioms table_edge
#print axioms table_step
#print axioms table_exact_shortest
#print axioms table_roots
#print axioms table_symmetry
#print axioms unique_pattern_iff
#print axioms witness_exact_root
end MedicoMinimum62
