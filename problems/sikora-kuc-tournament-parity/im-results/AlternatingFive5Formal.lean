import Std

/-! Independent finite checker for the sharp five-set SOS certificate.
Every orientation and colour mask is included. The graph-to-density
square averaging is proved separately in the manuscript. -/
namespace AlternatingFive5
set_option maxHeartbeats 0
set_option maxRecDepth 1000000
set_option exponentiation.threshold 4096

structure Root where
  x : Nat
  y : Nat
  z : Nat
  u : Nat
  v : Nat
  deriving Repr

def roots : List Root :=
  (List.range 5).flatMap fun x =>
  (List.range 5).flatMap fun y =>
  (List.range 5).flatMap fun z =>
  if x == y || y == z || x == z then [] else
    match (List.range 5).filter (fun u => u != x && u != y && u != z) with
    | [u,v] => [⟨x,y,z,u,v⟩]
    | _ => []

def bit (m i : Nat) : Nat := if m.testBit i then 1 else 0

def edgeIndex (u v : Nat) : Nat := u * (9-u) / 2 + (v-u-1)

def arc (m u v : Nat) : Nat :=
  if u < v then bit m (edgeIndex u v)
  else if v < u then 1-bit m (edgeIndex v u) else 0

def col (c v : Nat) : Nat := bit c v

def degree (m u : Nat) : Nat :=
  (List.range 5).foldl (fun s v => s+arc m u v) 0

def isAlt (m c : Nat) : Bool :=
  let ds := (List.range 5).map (degree m)
  -- In a tournament, distinct outdegrees 0..4 are equivalent to transitivity.
  -- The unique order decreases in degree, so adjacent degrees differ by 1.
  (List.range 5).all fun u => (List.range 5).all fun v =>
    if u < v then
      let a := ds[u]!
      let b := ds[v]!
      a != b && (if a+1 == b || b+1 == a then col c u != col c v else true)
    else true

structure Row where
  cyc : Nat
  color : Nat
  w : Int
  f : Array Int
  deriving Repr

def rows : List Row := [
  ⟨1, 1, 12, #[0, 1, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0]⟩,
  ⟨0, 0, 6, #[1, 0, 0, 0, -1, 0, 1, -1, -1, 0, 0, 0, 1, 0, -1, 1]⟩,
  ⟨0, 2, 1, #[1, 0, 0, 0, -1, 0, 1, -1, -1, 0, 0, 0, 1, 0, -1, 1]⟩,
  ⟨0, 2, 14, #[1, 0, 0, 0, -1, 0, 1, -1, -1, 0, -1, 0, 1, 1, -1, 1]⟩,
  ⟨0, 2, 15, #[1, 0, 1, 0, -1, -1, 1, -1, -1, 0, 0, 0, 1, 0, -1, 1]⟩,
  ⟨0, 1, 4, #[1, -1, 0, 0, -1, 0, 1, -1, -1, 0, 1, 0, 1, 1, -1, 1]⟩,
  ⟨1, 1, 6, #[-1, -1, 0, 0, 0, 0, 1, 1, 1, 1, 0, 0, 0, 0, -1, -1]⟩,
  ⟨0, 1, 2, #[-1, 1, 0, 0, 1, 0, -1, 1, 1, 0, 0, 0, -1, 0, 1, -1]⟩,
  ⟨1, 0, 2, #[1, 0, 0, 0, 0, 0, 0, 1, 1, -1, -1, -1, -1, -1, -1, 1]⟩,
  ⟨0, 1, 6, #[-1, 1, 0, 0, 1, 1, -1, 1, 1, 0, 0, 0, -1, 0, 1, -1]⟩
]

-- Combined coefficients D times the sum of weighted products for each type.
def coeff (cyc c i j : Nat) : Int :=
  rows.foldl (fun acc r =>
    if r.cyc == cyc && r.color == c then acc + r.w * r.f[i]! * r.f[j]!
    else acc) 0

def contrib (m c : Nat) (r : Root) : Int :=
  if arc m r.x r.y == 1 && arc m r.y r.z == 1 then
    let cyc := arc m r.z r.x
    let cc := 4*col c r.x + 2*col c r.y + col c r.z
    let i := 8*col c r.u + 4*arc m r.x r.u + 2*arc m r.y r.u + arc m r.z r.u
    let j := 8*col c r.v + 4*arc m r.x r.v + 2*arc m r.y r.v + arc m r.z r.v
    2 * coeff cyc cc i j
  else 0

def rhs (m c : Nat) : Int :=
  roots.foldl (fun acc r => acc+contrib m c r+contrib (1023-m) c r+
    contrib m (31-c) r+contrib (1023-m) (31-c) r) 0

def slack (m c : Nat) : Int := (if isAlt m c then -720 else 48) - rhs m c

def checkMask (m : Nat) : Bool := (List.range 32).all fun c => decide (0 <= slack m c)
def checkAll : Bool := (List.range 1024).all checkMask

theorem rootCount : roots.length = 60 := by decide

theorem weightsPositive : rows.all (fun r => decide (r.w > 0) && r.f.size == 16) = true := by decide

#print axioms rootCount
#print axioms weightsPositive

-- Ordinary kernel-reduced certificate on orbit representatives, with
-- independent exact coverage of all orientation masks for each normalized
-- color profile. Relabeling/reversal/color-swap invariance follows from the
-- root sum and the alternating-transitive predicate (manuscript).
def reps : List (Nat × Nat) := [
  (0,0), (2,0), (4,0), (5,0), (8,0), (10,0), (12,0), (40,0), (41,0), (76,0),
  (0,1), (1,1), (2,1), (3,1), (4,1), (5,1), (6,1), (8,1), (10,1), (12,1),
  (32,1), (33,1), (35,1), (39,1), (40,1), (41,1), (43,1), (47,1), (64,1), (65,1),
  (66,1), (67,1), (68,1), (69,1), (70,1), (72,1), (74,1), (76,1), (0,2), (2,2),
  (3,2), (4,2), (5,2), (6,2), (7,2), (8,2), (9,2), (10,2), (11,2), (12,2),
  (13,2), (14,2), (15,2), (18,2), (20,2), (21,2), (22,2), (23,2), (24,2), (25,2),
  (26,2), (27,2), (28,2), (29,2), (36,2), (40,2), (41,2), (42,2), (43,2), (44,2),
  (45,2), (72,2), (76,2), (77,2), (256,2), (258,2), (259,2), (262,2), (263,2), (270,2),
  (271,2), (274,2), (276,2), (277,2), (278,2), (279,2), (282,2), (283,2), (284,2), (285,2)
]

def sortedColor (b : Nat) : Nat := 32-2^b

def repOK : Bool := reps.all fun r => decide (0 <= slack r.1 (sortedColor r.2))

theorem representativeInequalities : repOK = true := by decide

-- All permutations of five indices from the 60 ordered triples and the
-- two possible orders of their complement.
def perms5 : List (Array Nat) := roots.flatMap fun r =>
  [#[r.x,r.y,r.z,r.u,r.v], #[r.x,r.y,r.z,r.v,r.u]]

def pairList : List (Nat × Nat) :=
  (List.range 5).flatMap fun u => ((List.range 5).filter (u < ·)).map fun v => (u,v)

def relabel (m : Nat) (p : Array Nat) : Nat :=
  pairList.foldl (fun s (u,v) => s + (arc m p[u]! p[v]!) * 2^(edgeIndex u v)) 0

def colorPreserving (b : Nat) (p : Array Nat) : Bool :=
  (List.range 5).all fun u => (u < b) == (p[u]! < b)

-- A 1024-bit bitset; bit k is present exactly when orientation mask k
-- is obtained from a representative by a color-preserving relabeling
-- or by reversing all arcs of such a relabeling.
def cover (b : Nat) : Nat :=
  let ps := perms5.filter (colorPreserving b)
  (reps.filter (fun r => r.2 == b)).foldl (fun s r =>
    ps.foldl (fun s p =>
      let m := relabel r.1 p
      s ||| (1 <<< m) ||| (1 <<< (1023-m))) s) 0

theorem permsCount : perms5.length = 120 := by decide
theorem repCount : reps.length = 90 := by decide
theorem cover0 : cover 0 = 2^1024-1 := by decide
theorem cover1 : cover 1 = 2^1024-1 := by decide
theorem cover2 : cover 2 = 2^1024-1 := by decide

#print axioms representativeInequalities
#print axioms permsCount
#print axioms repCount
#print axioms cover0
#print axioms cover1
#print axioms cover2
-- A second definition uses the actual existence of a transitive order
-- with adjacent colours different, not degree sorting.
def orderAlt (m c : Nat) : Bool := perms5.any fun p =>
  pairList.all (fun (u,v) => arc m p[u]! p[v]! == 1) &&
  (List.range 4).all (fun u => col c p[u]! != col c p[u+1]!)

theorem orderPredicateBridge : reps.all (fun r =>
    isAlt r.1 (sortedColor r.2) == orderAlt r.1 (sortedColor r.2)) = true := by decide

theorem permsValid : perms5.all (fun p => p.size == 5 &&
    (List.range 5).all (fun u => p[u]! < 5) &&
    pairList.all (fun (u,v) => p[u]! != p[v]!)) = true := by decide

theorem permsDistinct : perms5.Nodup := by decide

-- Exact square-averaging identity used in the global proof.
def pairSum : List Int → Int
  | [] => 0
  | x :: xs => 2*x*xs.sum + pairSum xs

theorem pairSumIdentity (xs : List Int) :
    pairSum xs = xs.sum * xs.sum - (xs.map (fun x => x*x)).sum := by
  induction xs with
  | nil => simp [pairSum]
  | cons x xs ih =>
    simp only [pairSum, List.sum_cons, List.map_cons, ih, Int.add_mul, Int.mul_add]
    rw [Int.mul_comm xs.sum x]
    rw [Int.mul_assoc, show (2:Int) * (x * xs.sum) = x*xs.sum + x*xs.sum by omega]
    omega

theorem squareSumBound (xs : List Int) (M : Int)
    (h : ∀ x ∈ xs, x*x ≤ M) : (xs.map (fun x => x*x)).sum ≤ (xs.length : Int)*M := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    simp only [List.map_cons, List.sum_cons, List.length_cons, Int.natCast_succ, Int.add_mul, Int.one_mul]
    omega

theorem pairSumLower (xs : List Int) (M : Int)
    (h : ∀ x ∈ xs, x*x ≤ M) : -(xs.length : Int)*M ≤ pairSum xs := by
  rw [pairSumIdentity]
  have hs := squareSumBound xs M h
  have hn : 0 ≤ xs.sum * xs.sum := by simpa [Int.pow_succ] using Int.sq_nonneg xs.sum
  rw [Int.neg_mul]
  omega

#print axioms orderPredicateBridge
#print axioms permsValid
#print axioms permsDistinct
#print axioms pairSumIdentity
#print axioms squareSumBound
#print axioms pairSumLower
end AlternatingFive5
