import Std

/-! Independent arithmetic and literal construction certificates for the
    small-uniformity weighted-cover proof. The incidence-rank argument
    in the companion manuscript is mathematical, not hidden in axioms. -/
namespace HypertreeSmall101

-- At a point with d incident supports and total size excess A, the
-- manuscript proves that its scaled charge is at least
-- d + (k-1)*A/(k+A).  We record the exact cross-multiplied tests.
-- Check the charge predicates using natural cross-products.  The bounds
-- d,A <= n-k follow from the budget, so this is not a heuristic search.
def cov (n k d A : Nat) : Bool :=
  decide (2 ≤ d ∧ d+A ≤ n-k ∧ n-1 ≤ d*(k-1)+A)

def scaledAtLeast (k d A r p q : Nat) : Bool :=
  decide (q*(d*(k+A)+(k-1)*A) ≥ (q*r+p)*(k+A))

def localTest (n k r p q minA : Nat) : Bool :=
  (List.range (n-k+1)).all fun d =>
    (List.range (n-k+1)).all fun A =>
      !(cov n k d A && decide (minA ≤ A)) || scaledAtLeast k d A r p q

-- For the middle orders, compare to the entire scaled budget per point.
def strictAverageTest (n k : Nat) : Bool :=
  (List.range (n-k+1)).all fun d =>
    (List.range (n-k+1)).all fun A =>
      !cov n k d A || decide (n*(d*(k+A)+(k-1)*A) > k*(n-k)*(k+A))

theorem k5_middle10 : strictAverageTest 10 5 = true := by decide
theorem k5_middle11 : strictAverageTest 11 5 = true := by decide
theorem k5_middle12 : strictAverageTest 12 5 = true := by decide

theorem strictAverage_sound (n k d A : Nat)
    (h : strictAverageTest n k = true) (hd : 2 ≤ d)
    (hb : d+A ≤ n-k) (hc : n-1 ≤ d*(k-1)+A) :
    n*(d*(k+A)+(k-1)*A) > k*(n-k)*(k+A) := by
  simp only [strictAverageTest, List.all_eq_true] at h
  have hd' : d ∈ List.range (n-k+1) := List.mem_range.mpr (by omega)
  have ha' : A ∈ List.range (n-k+1) := List.mem_range.mpr (by omega)
  have h' := h d hd' A ha'
  simp [cov, hd, hb, hc] at h'
  exact h'

-- Kernel evaluation, no native_decide or external solver.
theorem k5_endpoint_base : localTest 13 5 3 0 1 0 = true := by decide
theorem k5_endpoint_large : localTest 13 5 3 2 3 1 = true := by decide
-- For n=18..21, the base scaled charge is 4. Oversized blocks consume
-- strictly positive excess at every one of their vertices.
theorem k6_base18 : localTest 18 6 4 0 1 0 = true := by decide
theorem k6_base19 : localTest 19 6 4 0 1 0 = true := by decide
theorem k6_base20 : localTest 20 6 4 0 1 0 = true := by decide
theorem k6_base21 : localTest 21 6 4 0 1 0 = true := by decide
theorem k6_large19 : localTest 19 6 4 2 3 1 = true := by decide
theorem k6_large20 : localTest 20 6 4 5 7 1 = true := by decide
theorem k6_big21 : localTest 21 6 4 9 8 2 = true := by decide

-- Semantic bridge from a passing local test to every feasible charge.
theorem local_sound (n k r p q minA d A : Nat)
    (h : localTest n k r p q minA = true) (hd : 2 ≤ d)
    (hb : d+A ≤ n-k) (hc : n-1 ≤ d*(k-1)+A) (ha : minA ≤ A) :
    q*(d*(k+A)+(k-1)*A) ≥ (q*r+p)*(k+A) := by
  simp only [localTest, List.all_eq_true] at h
  have hd' : d ∈ List.range (n-k+1) := List.mem_range.mpr (by omega)
  have ha' : A ∈ List.range (n-k+1) := List.mem_range.mpr (by omega)
  have h' := h d hd' A ha'
  simp [cov, hd, hb, hc, ha, scaledAtLeast] at h'
  exact h'

-- If all blocks have excess <=1 at n=21, even the low-degree charge
-- exceptions disappear by the pair-capacity bound.
theorem k6_endpoint_degree (d A : Nat) (hd : 2 ≤ d)
    (ha : A ≤ d) (hc : 20 ≤ 5*d+A) : 4 ≤ d := by omega

-- Literal 18-vertex affine-plane witness, two copies of each point.
-- Each triple is a line of AG(2,3) on row-major points 0..8.
def triples : List (List Nat) :=
  [[0,1,2], [3,4,5], [6,7,8],
   [0,3,6], [1,4,7], [2,5,8],
   [0,4,8], [1,5,6], [2,3,7],
   [0,5,7], [1,3,8], [2,4,6]]

def edges : List (List Nat) := triples.map fun L => L.flatMap fun i => [2*i,2*i+1]

def pairCover (n : Nat) (E : List (List Nat)) : Prop :=
  ∀ x y : Fin n, x ≠ y → ∃ B, B ∈ E ∧ x.val ∈ B ∧ y.val ∈ B

def pairCoverBool (n : Nat) (E : List (List Nat)) : Bool :=
  (List.range n).all fun x => (List.range n).all fun y =>
    x == y || E.any fun B => B.contains x && B.contains y

theorem pairCover_sound (n : Nat) (E : List (List Nat))
    (h : pairCoverBool n E = true) : pairCover n E := by
  intro x y hxy
  simp only [pairCoverBool, List.all_eq_true] at h
  have hx : x.val ∈ List.range n := List.mem_range.mpr x.isLt
  have hy : y.val ∈ List.range n := List.mem_range.mpr y.isLt
  have hn : x.val ≠ y.val := fun h => hxy (Fin.ext h)
  have hh := h x.val hx y.val hy
  simp [hn, List.any_eq_true] at hh
  exact hh

theorem witness_pairCover : pairCover 18 edges :=
  pairCover_sound 18 edges (by decide)

theorem witness_blockSizes : ∀ B ∈ edges, B.length = 6 ∧ B.Nodup ∧ ∀ x ∈ B, x < 18 := by
  decide

theorem witness_count : edges.length = 12 := by decide

theorem witness_distinct : edges.Nodup := by decide

def overlap (B C : List Nat) : Nat := (B.filter fun x => C.contains x).length

theorem witness_overlap : ∀ B ∈ edges, ∀ C ∈ edges, B ≠ C → overlap B C ≤ 4 := by
  decide

theorem witness_budget : edges.length + 6 ≤ 18 := by decide

#print axioms strictAverage_sound
#print axioms k5_middle10
#print axioms k5_middle11
#print axioms k5_middle12
#print axioms local_sound
#print axioms k5_endpoint_base
#print axioms k5_endpoint_large
#print axioms k6_base18
#print axioms k6_base19
#print axioms k6_base20
#print axioms k6_base21
#print axioms k6_large19
#print axioms k6_large20
#print axioms k6_big21
#print axioms k6_endpoint_degree
#print axioms witness_pairCover
#print axioms witness_blockSizes
#print axioms witness_count
#print axioms witness_distinct
#print axioms witness_overlap
#print axioms witness_budget
end HypertreeSmall101
