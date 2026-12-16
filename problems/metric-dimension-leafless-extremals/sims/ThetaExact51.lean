import Std
namespace ThetaExact51

/-- A walk of exactly the indicated number of edges. No distance axioms. -/
inductive WalkLen {V : Type} (adj : V -> V -> Prop) (s : V) : V -> Nat -> Prop where
  | nil : WalkLen adj s s 0
  | snoc {u v : V} {n : Nat} : WalkLen adj s u n -> adj u v -> WalkLen adj s v (n+1)

/-- Lipschitz potentials with source value zero are lower bounds on every walk. -/
theorem lower {V : Type} {adj : V -> V -> Prop} {s : V} (d : V -> Nat)
    (hzero : d s = 0) (hlip : forall u v, adj u v -> d v <= d u + 1)
    {v : V} {n : Nat} (w : WalkLen adj s v n) : d v <= n := by
  induction w with
  | nil => omega
  | @snoc u v n w h ih => have hv := hlip u v h; omega

/-- A predecessor dropping the potential by one constructs a realizing walk. -/
theorem achieve {V : Type} {adj : V -> V -> Prop} {s : V} (d : V -> Nat)
    (hzero : forall v, d v = 0 -> v = s)
    (hpred : forall v, 0 < d v -> exists u, adj u v /\ d u + 1 = d v) :
    forall n v, d v = n -> WalkLen adj s v n := by
  intro n
  induction n with
  | zero =>
    intro v hv
    have he := hzero v hv
    subst v
    exact WalkLen.nil
  | succ n ih =>
    intro v hv
    obtain ⟨u, h, hdu⟩ := hpred v (by omega)
    exact WalkLen.snoc (ih u (by omega)) h

structure GraphData where
  n : Nat
  m : Nat
  ends : Fin m -> Fin n × Fin n
  d : Fin n -> Fin n -> Nat

abbrev Adj (g : GraphData) (u v : Fin g.n) : Prop :=
  exists e : Fin g.m,
    g.ends e = (u,v) \/ g.ends e = (v,u)

abbrev Certificate (g : GraphData) : Prop :=
  forall s : Fin g.n,
    g.d s s = 0 /\
    (forall v, g.d s v = 0 -> v = s) /\
    (forall u v, Adj g u v -> g.d s v <= g.d s u + 1) /\
    (forall v, 0 < g.d s v -> exists u, Adj g u v /\ g.d s u + 1 = g.d s v)

/-- Formal correspondence of each table entry to ordinary graph distance:
    a walk of that length exists and no shorter walk does. -/
theorem exact_distance (g : GraphData) (h : Certificate g) (s v : Fin g.n) :
    WalkLen (Adj g) s v (g.d s v) /\
    forall k, WalkLen (Adj g) s v k -> g.d s v <= k := by
  obtain ⟨h0, hz, hl, hp⟩ := h s
  exact ⟨achieve (g.d s) hz hp (g.d s v) v rfl, fun _ w => lower (g.d s) h0 hl w⟩

abbrev SimpleEdges (g : GraphData) : Prop :=
  (forall e : Fin g.m, (g.ends e).1 ≠ (g.ends e).2) /\
  forall e f : Fin g.m,
    g.ends e = g.ends f \/ g.ends e = ((g.ends f).2,(g.ends f).1) -> e = f

def ed (g : GraphData) (s : Fin g.n) (e : Fin g.m) : Nat :=
  min (g.d s (g.ends e).1) (g.d s (g.ends e).2)

/-- Distinguishes every pair of distinct literal graph edges. -/
abbrev Resolves (g : GraphData) (xs : List (Fin g.n)) : Prop :=
  forall e f : Fin g.m, e ≠ f ->
    exists s : Fin g.n, s ∈ xs /\ ed g s e ≠ ed g s f

abbrev NoPair (g : GraphData) : Prop :=
  forall a b : Fin g.n, Not (Resolves g [a,b])

abbrev RootedTriple (g : GraphData) : Prop :=
  forall a : Fin g.n, exists b c : Fin g.n,
    a ≠ b /\ a ≠ c /\ b ≠ c /\ Resolves g [a,b,c]

theorem resolving_mono (g : GraphData) {xs ys : List (Fin g.n)}
    (h : forall s, s ∈ xs -> s ∈ ys) : Resolves g xs -> Resolves g ys := by
  intro hr e f hf
  obtain ⟨s, hs, hd⟩ := hr e f hf
  exact ⟨s,h s hs,hd⟩

/-- The no-pair test includes all resolving sets with at most two vertices,
    not just two distinct vertices. -/
theorem no_small (g : GraphData) (hN : 0 < g.n) (hn : NoPair g)
    (xs : List (Fin g.n)) (hl : xs.length <= 2) : Not (Resolves g xs) := by
  intro hr
  cases xs with
  | nil =>
    let a : Fin g.n := ⟨0,hN⟩
    exact hn a a (resolving_mono g (by simp) hr)
  | cons a xs =>
    cases xs with
    | nil => exact hn a a (resolving_mono g (by simp) hr)
    | cons b xs =>
      cases xs with
      | nil => exact hn a b hr
      | cons c xs => simp at hl

/-- A complete checked certificate for the exact rooted dimension-three claim. -/
abbrev ExactThree (g : GraphData) : Prop :=
  0 < g.n /\ SimpleEdges g /\ Certificate g /\ NoPair g /\ RootedTriple g

-- The literal edge lists below use endpoint codes 0 and 1 and consecutive
-- private interior codes on each of the three named paths. Their order is
-- therefore exactly the order in the 2022 source's seven exceptional thetas.
set_option maxHeartbeats 0
set_option maxRecDepth 20000

-- Paths: 0-1 ; 0-2-1 ; 0-3-1
def theta122 : GraphData where
  n := 4
  m := 5
  ends := fun e => ([(0, 1), (0, 2), (2, 1), (0, 3), (3, 1)] : List (Fin 4 × Fin 4)).getD e.val (0,0)
  d := fun s v => (([[0, 1, 1, 1], [1, 0, 1, 1], [1, 1, 0, 2], [1, 1, 2, 0]] : List (List Nat)).getD s.val []).getD v.val 0
theorem theta122_simple : SimpleEdges theta122 := by decide
theorem theta122_distance : Certificate theta122 := by decide
theorem theta122_lower : NoPair theta122 := by decide
theorem theta122_rooted : RootedTriple theta122 := by decide
theorem theta122_exact : ExactThree theta122 :=
  ⟨by decide, theta122_simple, theta122_distance, theta122_lower, theta122_rooted⟩

-- Paths: 0-2-1 ; 0-3-1 ; 0-4-1
def theta222 : GraphData where
  n := 5
  m := 6
  ends := fun e => ([(0, 2), (2, 1), (0, 3), (3, 1), (0, 4), (4, 1)] : List (Fin 5 × Fin 5)).getD e.val (0,0)
  d := fun s v => (([[0, 2, 1, 1, 1], [2, 0, 1, 1, 1], [1, 1, 0, 2, 2], [1, 1, 2, 0, 2], [1, 1, 2, 2, 0]] : List (List Nat)).getD s.val []).getD v.val 0
theorem theta222_simple : SimpleEdges theta222 := by decide
theorem theta222_distance : Certificate theta222 := by decide
theorem theta222_lower : NoPair theta222 := by decide
theorem theta222_rooted : RootedTriple theta222 := by decide
theorem theta222_exact : ExactThree theta222 :=
  ⟨by decide, theta222_simple, theta222_distance, theta222_lower, theta222_rooted⟩

-- Paths: 0-2-1 ; 0-3-1 ; 0-4-5-1
def theta223 : GraphData where
  n := 6
  m := 7
  ends := fun e => ([(0, 2), (2, 1), (0, 3), (3, 1), (0, 4), (4, 5), (5, 1)] : List (Fin 6 × Fin 6)).getD e.val (0,0)
  d := fun s v => (([[0, 2, 1, 1, 1, 2], [2, 0, 1, 1, 2, 1], [1, 1, 0, 2, 2, 2], [1, 1, 2, 0, 2, 2], [1, 2, 2, 2, 0, 1], [2, 1, 2, 2, 1, 0]] : List (List Nat)).getD s.val []).getD v.val 0
theorem theta223_simple : SimpleEdges theta223 := by decide
theorem theta223_distance : Certificate theta223 := by decide
theorem theta223_lower : NoPair theta223 := by decide
theorem theta223_rooted : RootedTriple theta223 := by decide
theorem theta223_exact : ExactThree theta223 :=
  ⟨by decide, theta223_simple, theta223_distance, theta223_lower, theta223_rooted⟩

-- Paths: 0-2-1 ; 0-3-1 ; 0-4-5-6-1
def theta224 : GraphData where
  n := 7
  m := 8
  ends := fun e => ([(0, 2), (2, 1), (0, 3), (3, 1), (0, 4), (4, 5), (5, 6), (6, 1)] : List (Fin 7 × Fin 7)).getD e.val (0,0)
  d := fun s v => (([[0, 2, 1, 1, 1, 2, 3], [2, 0, 1, 1, 3, 2, 1], [1, 1, 0, 2, 2, 3, 2], [1, 1, 2, 0, 2, 3, 2], [1, 3, 2, 2, 0, 1, 2], [2, 2, 3, 3, 1, 0, 1], [3, 1, 2, 2, 2, 1, 0]] : List (List Nat)).getD s.val []).getD v.val 0
theorem theta224_simple : SimpleEdges theta224 := by decide
theorem theta224_distance : Certificate theta224 := by decide
theorem theta224_lower : NoPair theta224 := by decide
theorem theta224_rooted : RootedTriple theta224 := by decide
theorem theta224_exact : ExactThree theta224 :=
  ⟨by decide, theta224_simple, theta224_distance, theta224_lower, theta224_rooted⟩

-- Paths: 0-2-3-1 ; 0-4-5-1 ; 0-6-7-1
def theta333 : GraphData where
  n := 8
  m := 9
  ends := fun e => ([(0, 2), (2, 3), (3, 1), (0, 4), (4, 5), (5, 1), (0, 6), (6, 7), (7, 1)] : List (Fin 8 × Fin 8)).getD e.val (0,0)
  d := fun s v => (([[0, 3, 1, 2, 1, 2, 1, 2], [3, 0, 2, 1, 2, 1, 2, 1], [1, 2, 0, 1, 2, 3, 2, 3], [2, 1, 1, 0, 3, 2, 3, 2], [1, 2, 2, 3, 0, 1, 2, 3], [2, 1, 3, 2, 1, 0, 3, 2], [1, 2, 2, 3, 2, 3, 0, 1], [2, 1, 3, 2, 3, 2, 1, 0]] : List (List Nat)).getD s.val []).getD v.val 0
theorem theta333_simple : SimpleEdges theta333 := by decide
theorem theta333_distance : Certificate theta333 := by decide
theorem theta333_lower : NoPair theta333 := by decide
theorem theta333_rooted : RootedTriple theta333 := by decide
theorem theta333_exact : ExactThree theta333 :=
  ⟨by decide, theta333_simple, theta333_distance, theta333_lower, theta333_rooted⟩

-- Paths: 0-2-3-1 ; 0-4-5-1 ; 0-6-7-8-1
def theta334 : GraphData where
  n := 9
  m := 10
  ends := fun e => ([(0, 2), (2, 3), (3, 1), (0, 4), (4, 5), (5, 1), (0, 6), (6, 7), (7, 8), (8, 1)] : List (Fin 9 × Fin 9)).getD e.val (0,0)
  d := fun s v => (([[0, 3, 1, 2, 1, 2, 1, 2, 3], [3, 0, 2, 1, 2, 1, 3, 2, 1], [1, 2, 0, 1, 2, 3, 2, 3, 3], [2, 1, 1, 0, 3, 2, 3, 3, 2], [1, 2, 2, 3, 0, 1, 2, 3, 3], [2, 1, 3, 2, 1, 0, 3, 3, 2], [1, 3, 2, 3, 2, 3, 0, 1, 2], [2, 2, 3, 3, 3, 3, 1, 0, 1], [3, 1, 3, 2, 3, 2, 2, 1, 0]] : List (List Nat)).getD s.val []).getD v.val 0
theorem theta334_simple : SimpleEdges theta334 := by decide
theorem theta334_distance : Certificate theta334 := by decide
theorem theta334_lower : NoPair theta334 := by decide
theorem theta334_rooted : RootedTriple theta334 := by decide
theorem theta334_exact : ExactThree theta334 :=
  ⟨by decide, theta334_simple, theta334_distance, theta334_lower, theta334_rooted⟩

-- Paths: 0-2-3-1 ; 0-4-5-1 ; 0-6-7-8-9-1
def theta335 : GraphData where
  n := 10
  m := 11
  ends := fun e => ([(0, 2), (2, 3), (3, 1), (0, 4), (4, 5), (5, 1), (0, 6), (6, 7), (7, 8), (8, 9), (9, 1)] : List (Fin 10 × Fin 10)).getD e.val (0,0)
  d := fun s v => (([[0, 3, 1, 2, 1, 2, 1, 2, 3, 4], [3, 0, 2, 1, 2, 1, 4, 3, 2, 1], [1, 2, 0, 1, 2, 3, 2, 3, 4, 3], [2, 1, 1, 0, 3, 2, 3, 4, 3, 2], [1, 2, 2, 3, 0, 1, 2, 3, 4, 3], [2, 1, 3, 2, 1, 0, 3, 4, 3, 2], [1, 4, 2, 3, 2, 3, 0, 1, 2, 3], [2, 3, 3, 4, 3, 4, 1, 0, 1, 2], [3, 2, 4, 3, 4, 3, 2, 1, 0, 1], [4, 1, 3, 2, 3, 2, 3, 2, 1, 0]] : List (List Nat)).getD s.val []).getD v.val 0
theorem theta335_simple : SimpleEdges theta335 := by decide
theorem theta335_distance : Certificate theta335 := by decide
theorem theta335_lower : NoPair theta335 := by decide
theorem theta335_rooted : RootedTriple theta335 := by decide
theorem theta335_exact : ExactThree theta335 :=
  ⟨by decide, theta335_simple, theta335_distance, theta335_lower, theta335_rooted⟩
#print axioms lower
#print axioms achieve
#print axioms exact_distance
#print axioms resolving_mono
#print axioms no_small
#print axioms theta122_exact
#print axioms theta222_exact
#print axioms theta223_exact
#print axioms theta224_exact
#print axioms theta333_exact
#print axioms theta334_exact
#print axioms theta335_exact

end ThetaExact51
