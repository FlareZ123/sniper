import Std
namespace Agent76.Universal
/- Kernel-checked abstract rank contradiction. The actual graph lemmas that
   realize this interface (planar augmentation, graph contraction, and the
   face-component bound) are proved in the accompanying manuscript. This file
   does not purport to formalize plane topology or the full matroid theorem. -/
structure RankState where
  vertices : Int
  edges : Int
  crossRank : Int
  coreRank : Int
  monoCycles : Int
  compSum : Int
  deriving Repr

def deficit (s : RankState) : Int := s.edges - s.crossRank - s.coreRank

def step (s t : RankState) : Prop :=
  t.vertices = s.vertices ∧ t.edges = s.edges + 1 ∧
  t.crossRank = s.crossRank ∧
  (t.monoCycles = s.monoCycles ∨ t.monoCycles = s.monoCycles + 1) ∧
  t.coreRank - s.coreRank ≤ 1 - (t.monoCycles - s.monoCycles)

inductive Steps (s : RankState) : RankState → Prop where
  | refl : Steps s s
  | tail {t u : RankState} : Steps s t → step t u → Steps s u

theorem deletion_forces_no_rank_drop (m x r m' x' r' : Int)
    (he : m' = m-1) (hx : x' ≤ x) (hr : r' ≤ r)
    (hbad : 0 < m-x-r) (hgood : m'-x'-r' ≤ 0) :
    m-x-r = 1 ∧ x'=x ∧ r'=r := by omega

theorem contraction_increases_deficit (s t : RankState)
    (he : t.edges = s.edges - 1) (hx : t.crossRank = s.crossRank)
    (hr : t.coreRank = s.coreRank - 2) : deficit t = deficit s + 1 := by
  simp [deficit]; omega

theorem step_deficit (s t : RankState) (h : step s t) :
    deficit s + t.monoCycles - s.monoCycles ≤ deficit t := by
  rcases h with ⟨_,he,hx,_,hr⟩
  simp [deficit]; omega

theorem steps_deficit (s t : RankState) (h : Steps s t) :
    deficit s + t.monoCycles - s.monoCycles ≤ deficit t := by
  induction h with
  | refl => omega
  | tail hst htu ih => have h := step_deficit _ _ htu; omega

theorem triangulation_bound (s : RankState)
    (he : s.edges = 3*s.vertices-6)
    (hx : s.crossRank = s.vertices)
    (hr : s.coreRank = 2*s.vertices - s.compSum)
    (hface : s.compSum ≤ s.monoCycles+3) :
    deficit s ≤ s.monoCycles-3 := by
  simp [deficit]; omega

theorem saturated_rank_contradiction (s t : RankState)
    (hforest : s.monoCycles = 0) (hbad : 0 < deficit s)
    (hsteps : Steps s t)
    (he : t.edges = 3*t.vertices-6)
    (hx : t.crossRank = t.vertices)
    (hr : t.coreRank = 2*t.vertices - t.compSum)
    (hface : t.compSum ≤ t.monoCycles+3) : False := by
  have h1 := steps_deficit s t hsteps
  have h2 := triangulation_bound t he hx hr hface
  omega

/- Local edge-class case check: a cross edge is allowed in exactly one core,
   a same-mark edge in exactly two; a distance-two path witnesses that a
   same-mark augmentation is rank-neutral in at least one of its cores. -/
abbrev Color := Fin 3
def allowed (i a b : Color) : Bool := i != a && i != b

theorem cross_unique_core : ∀ a b : Color,
    (a != b) = true → (([0,1,2] : List Color).filter (fun i => allowed i a b)).length = 1 := by decide

theorem same_two_cores : ∀ a : Color,
    (([0,1,2] : List Color).filter (fun i => allowed i a a)).length = 2 := by decide

theorem ear_has_core : ∀ a b : Color,
    ([0,1,2] : List Color).any (fun i => allowed i a b && allowed i a a) = true := by decide

theorem local_three_forest_mark : ∀ a b c d e : Color,
    ([0,1,2] : List Color).any (fun i => ([a,b,c,d,e].filter (· == i)).length ≤ 1) = true := by decide

def shift (a : Color) : Color := ⟨(a.val+1)%3, by omega⟩
theorem shift_injective : ∀ a b : Color, shift a = shift b → a=b := by decide
theorem shift_no_fixed : ∀ a : Color, shift a ≠ a := by decide

/- Marked forest geometry. Each support edge has precisely one tail/head;
   a marked vertex is a leaf of its own color, and never an arc head in
   that color. The offset is measured in units of 1/(4(n+1)). -/
def offset (n d : Int) (marked : Bool) : Int := if marked then 1 else n+1-d

theorem offset_bounds (n d : Int) (hn : 1 ≤ n) (hd1 : 0 ≤ d) (hd2 : d < n)
    (b : Bool) : 1 ≤ offset n d b ∧ offset n d b < 2*(n+1) := by
  cases b <;> simp [offset] <;> omega

theorem offset_step (n d : Int) (hd : d+1 < n) (marked : Bool) :
    offset n (d+1) marked < offset n d false := by
  cases marked <;> simp [offset] <;> omega

-- All possible endpoint routes between distinct same-colour interior centers.
theorem different_endpoints (R a b L : Int) (ha : 0 < a) (hb : 0 < b)
    (hL : 2*R ≤ L) : 2*R < a+L+b := by omega

theorem far_far (R a b : Int) (ha : a < R) (hb : b < R) :
    2*R < (2*R-a)+(2*R-b) := by omega

theorem far_near (R a b : Int) (h : a < b) : 2*R < 2*R-a+b := by omega

theorem vertex_nonincident (R L a : Int) (hL : 2*R ≤ L) (ha : 0 < a) :
    2*R < L+a := by omega

-- Prefix/suffix coverage. This is the exact interval inequality; it does
-- not rely on a finite mesh or checking only the vertices of the graph.
theorem coverage (R t d x : Int) (ht : 1 ≤ t) (hd : d ≤ 1)
    (hx : 0 ≤ x ∧ x ≤ 2*R) : x ≤ R+t ∨ 2*R-x+d ≤ R := by omega

theorem coverage_lengths (R t d : Int) (ht : 1 ≤ t) (hd : d ≤ 1) :
    2*R ≤ (R+t)+(R-d) := by omega

#print axioms deletion_forces_no_rank_drop
#print axioms contraction_increases_deficit
#print axioms steps_deficit
#print axioms saturated_rank_contradiction
#print axioms cross_unique_core
#print axioms same_two_cores
#print axioms ear_has_core
#print axioms local_three_forest_mark
#print axioms shift_injective
#print axioms shift_no_fixed
#print axioms offset_bounds
#print axioms offset_step
#print axioms different_endpoints
#print axioms far_far
#print axioms far_near
#print axioms vertex_nonincident
#print axioms coverage
#print axioms coverage_lengths
end Agent76.Universal
