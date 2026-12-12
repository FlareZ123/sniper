import Std

namespace RetractionTopology105

-- A finite augmented simplex is a list of its ordered vertices.
-- An integer-valued test function on simplices evaluates a formal chain.
def bdEval {α : Type} : List α → (List α → Int) → Int
  | [], _ => 0
  | x :: xs, f => f xs - bdEval xs (fun ys => f (x :: ys))

def up {α : Type} (x : α) : α × Bool := (x, true)
def dn {α : Type} (x : α) : α × Bool := (x, false)

-- The chain lift to the proper part of Q x {0,1}.  All placements of the
-- extra factor's unique rank step are summed with alternating signs.
def suspEval {α : Type} (lo hi : α) : List α → (List (α × Bool) → Int) → Int
  | [], f => f [up lo] - f [dn hi]
  | x :: xs, f => f (up lo :: up x :: xs.map up) -
      suspEval x hi xs (fun ys => f (dn x :: ys))

theorem bdEval_sub {α : Type} (xs : List α) (f g : List α → Int) :
    bdEval xs (fun ys => f ys - g ys) = bdEval xs f - bdEval xs g := by
  induction xs generalizing f g with
  | nil => simp [bdEval]
  | cons x xs ih =>
    simp only [bdEval, ih]
    omega

theorem suspEval_sub {α : Type} (lo hi : α) (xs : List α) (f g : List (α × Bool) → Int) :
    suspEval lo hi xs (fun ys => f ys - g ys) = suspEval lo hi xs f - suspEval lo hi xs g := by
  induction xs generalizing lo f g with
  | nil => simp [suspEval]; omega
  | cons x xs ih =>
    simp only [suspEval, ih]
    omega

theorem bdEval_map {α β : Type} (xs : List α) (a : α → β) (f : List β → Int) :
    bdEval (xs.map a) f = bdEval xs (fun ys => f (ys.map a)) := by
  induction xs generalizing f with
  | nil => rfl
  | cons x xs ih =>
    simp only [List.map_cons, bdEval, ih]

theorem susp_change_lo {α : Type} (lo lo' hi : α) (xs : List α) (f : List (α × Bool) → Int) :
    suspEval lo hi xs f - suspEval lo' hi xs f =
      f (up lo :: xs.map up) - f (up lo' :: xs.map up) := by
  cases xs <;> simp [suspEval] <;> omega

-- Formal chain identity ∂S = -S∂, for all augmented simplices and
-- arbitrary test functions.  Therefore S takes cycles to cycles.
theorem susp_boundary {α : Type} (lo hi : α) (xs : List α) (f : List (α × Bool) → Int) :
    suspEval lo hi xs (fun ys => bdEval ys f) =
      -bdEval xs (fun ys => suspEval lo hi ys f) := by
  induction xs generalizing lo f with
  | nil => simp [suspEval, bdEval]
  | cons x xs ih =>
    simp only [suspEval, bdEval, List.map_cons]
    rw [suspEval_sub]
    rw [ih x (fun ys => f (dn x :: ys))]
    rw [bdEval_map]
    rw [bdEval_sub]
    have h := susp_change_lo lo x hi xs f
    omega

-- Test only simplices starting in the upper copy of the old bottom.
-- This extracts exactly the j=0 summand; all other placements start in
-- the lower copy.  It proves injectivity of the lift on formal chains.
def recoverTest {α : Type} [DecidableEq α] (lo : α) (g : List α → Int) : List (α × Bool) → Int
  | [] => 0
  | (x,b) :: xs => if b = true ∧ x = lo then g (xs.map Prod.fst) else 0

theorem suspEval_zero {α : Type} (lo hi : α) (xs : List α) :
    suspEval lo hi xs (fun _ => 0) = 0 := by
  induction xs generalizing lo with
  | nil => rfl
  | cons x xs ih => simp [suspEval, ih]

theorem map_up_fst {α : Type} (xs : List α) : (xs.map up).map Prod.fst = xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [up, ih]

theorem susp_recover {α : Type} [DecidableEq α] (lo hi : α) (xs : List α) (g : List α → Int) :
    suspEval lo hi xs (recoverTest lo g) = g xs := by
  cases xs with
  | nil => simp [suspEval, recoverTest, up, dn]
  | cons x xs =>
    simp only [suspEval, recoverTest, up, dn, List.map_cons, Prod.fst, Bool.true_eq, and_true, if_true]
    have hzero : (fun ys => recoverTest lo g (dn x :: ys)) = (fun _ => 0) := by
      funext ys
      simp [recoverTest, dn]
    change g (x :: (xs.map up).map Prod.fst) -
      suspEval x hi xs (fun ys => recoverTest lo g (dn x :: ys)) = g (x :: xs)
    rw [hzero, suspEval_zero, map_up_fst]
    omega

-- Concrete n=3 quotient graph and a six-edge cycle with a non-LPM vertex.
-- Bit masks are 1,2,4.  A basis list defines its rank oracle by maximum
-- intersection cardinality, sufficient for these explicitly given matroids.
def pop3 (x : Nat) : Nat := x % 2 + (x / 2) % 2 + (x / 4) % 2

def rank3 (bases : List Nat) (s : Nat) : Nat :=
  bases.foldl (fun r b => max r (pop3 (b &&& s))) 0

def subset3 (s t : Nat) : Bool := (s &&& t) == s

def quotient3 (k l : List Nat) : Bool :=
  (List.range 8).all fun s => (List.range 8).all fun t =>
    !subset3 s t || (rank3 l s + rank3 k t <= rank3 l t + rank3 k s)

def X : List Nat := [1,4] -- rank 1 non-LPM support {1,3}
def U : List Nat := [3,5,6] -- uniform rank 2
def B : List Nat := [1,2,4] -- uniform rank 1
def A : List Nat := [3,5] -- coloop 1 + parallel 2,3
def D : List Nat := [1] -- sole rank 1 basis 1
def C : List Nat := [5] -- sole rank 2 basis 13

theorem cycle_edges : quotient3 X U = true ∧ quotient3 B U = true ∧
    quotient3 B A = true ∧ quotient3 D A = true ∧
    quotient3 D C = true ∧ quotient3 X C = true := by decide

-- Vertex identifiers: X=0, U=1, B=2, A=3, D=4, C=5.
def edgeBoundary (e : Int × Nat × Nat) (v : Nat) : Int :=
  e.1 * ((if e.2.2 = v then 1 else 0) - (if e.2.1 = v then 1 else 0))

def outside : List (Int × Nat × Nat) := [(1,0,1),(-1,0,5)]
def inside : List (Int × Nat × Nat) := [(-1,2,1),(1,2,3),(-1,4,3),(1,4,5)]
def boundaryAt (es : List (Int × Nat × Nat)) (v : Nat) : Int :=
  (es.map (fun e => edgeBoundary e v)).sum

theorem concrete_cycle : ∀ v : Fin 6, boundaryAt (outside ++ inside) v = 0 := by decide

theorem nonzero_relative_boundary : boundaryAt outside 1 = 1 ∧ boundaryAt inside 1 = -1 := by decide

-- Enumerate every proper LPM on [3] by its Gale interval.  The 6 rank-one
-- and 6 rank-two LPMs are dual pairs, excluding noninterval support X.
def properLPMs : List (List Nat) :=
  [[1],[2],[4],[1,2],[2,4],[1,2,4], [3],[5],[6],[3,5],[5,6],[3,5,6]]

theorem no_proper_image : properLPMs.all (fun r => !(quotient3 r U && quotient3 r C)) = true := by decide

#print axioms susp_boundary
#print axioms susp_recover
#print axioms cycle_edges
#print axioms concrete_cycle
#print axioms nonzero_relative_boundary
#print axioms no_proper_image

end RetractionTopology105
