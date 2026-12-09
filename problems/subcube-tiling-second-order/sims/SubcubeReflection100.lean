import Std

namespace SubcubeReflection100

-- Exactly one object satisfies a covering predicate.
def One {F : Type} (P : F → Prop) : Prop :=
  ∃ x, P x ∧ ∀ y, P y → y = x

def NoneOf {F : Type} (P : F → Prop) : Prop := ∀ x, ¬ P x

def sumPred {F G : Type} (P : F → Prop) (Q : G → Prop) : F ⊕ G → Prop
  | .inl x => P x
  | .inr y => Q y

-- An exactly-once cover in one slice is either supplied by a crossing
-- part (no internal cover), or by one internal part (no crossing cover).
theorem one_sum {F G : Type} (P : F → Prop) (Q : G → Prop) :
    One (sumPred P Q) ↔ (One P ∧ NoneOf Q) ∨ (NoneOf P ∧ One Q) := by
  constructor
  · intro h
    obtain ⟨x, hx, hu⟩ := h
    cases x with
    | inl a =>
      left
      constructor
      · refine ⟨a, hx, ?_⟩
        intro b hb
        have e := hu (.inl b) hb
        exact Sum.inl.inj e
      · intro b hb
        have e := hu (.inr b) hb
        cases e
    | inr a =>
      right
      constructor
      · intro b hb
        have e := hu (.inl b) hb
        cases e
      · refine ⟨a, hx, ?_⟩
        intro b hb
        have e := hu (.inr b) hb
        exact Sum.inr.inj e
  · intro h
    rcases h with ⟨⟨a, ha, hu⟩, hn⟩ | ⟨hn, ⟨a, ha, hu⟩⟩
    · refine ⟨.inl a, ha, ?_⟩
      intro b hb
      cases b with
      | inl b => exact congrArg Sum.inl (hu b hb)
      | inr b => exact False.elim (hn b hb)
    · refine ⟨.inr a, ha, ?_⟩
      intro b hb
      cases b with
      | inl b => exact False.elim (hn b hb)
      | inr b => exact congrArg Sum.inr (hu b hb)

-- A coordinate cube in X × {0,1} is uniquely a crossing cube (free
-- coordinate) or a cube internal to one of the two slices.  The
-- abstract face-incidence relation is sufficient for the cut identity.
def covering {X F : Type} (mem : F → X → Prop) (C : F → Prop) (x : X) : F → Prop :=
  fun f => C f ∧ mem f x

def Tiling {X F : Type} (mem : F → X → Prop)
    (C L R : F → Prop) : Prop :=
  ∀ x : X, One (sumPred (covering mem C x) (covering mem L x)) ∧
           One (sumPred (covering mem C x) (covering mem R x))

-- Given crossing family C, each slice's constraints depend only on C
-- and that slice, with identical residual incidence predicates.
def SliceOK {X F : Type} (mem : F → X → Prop) (C L : F → Prop) : Prop :=
  ∀ x : X, (One (covering mem C x) ∧ NoneOf (covering mem L x)) ∨
           (NoneOf (covering mem C x) ∧ One (covering mem L x))

theorem cut_factorization {X F : Type} (mem : F → X → Prop)
    (C L R : F → Prop) :
    Tiling mem C L R ↔ SliceOK mem C L ∧ SliceOK mem C R := by
  constructor
  · intro h
    exact ⟨fun x => (one_sum _ _).mp (h x).1,
           fun x => (one_sum _ _).mp (h x).2⟩
  · intro h x
    exact ⟨(one_sum _ _).mpr (h.1 x), (one_sum _ _).mpr (h.2 x)⟩

-- The head coordinate of a literal Boolean cube is fixed 0, fixed 1,
-- or free; this is precisely the three-way decomposition used above.
def headMem (h : Option Bool) (b : Bool) : Prop := h = none ∨ h = some b

theorem head_free_both (h : Option Bool) :
    headMem h false ∧ headMem h true ↔ h = none := by
  cases h with
  | none => simp [headMem]
  | some b => cases b <;> simp [headMem]

-- Weighted finite Jensen for the square, proved from a sum of squares,
-- without any probability or analysis axiom.
structure Moment where
  w : Rat
  x : Rat

def mass : List Moment → Rat
  | [] => 0
  | a :: as => a.w + mass as

def first : List Moment → Rat
  | [] => 0
  | a :: as => a.w*a.x + first as

def second : List Moment → Rat
  | [] => 0
  | a :: as => a.w*a.x*a.x + second as

def nonnegWeights : List Moment → Prop
  | [] => True
  | a :: as => 0 <= a.w ∧ nonnegWeights as

theorem square_nonneg (x : Rat) : 0 <= x*x := by
  by_cases h : 0 <= x
  · exact Rat.mul_nonneg h h
  · have hn : 0 <= -x := by grind
    have hh := Rat.mul_nonneg hn hn
    grind

theorem centered_second_nonneg (xs : List Moment) (h : nonnegWeights xs) (c : Rat) :
    0 <= second xs - 2*c*first xs + c*c*mass xs := by
  induction xs with
  | nil => simp [second, first, mass]; grind
  | cons a as ih =>
    have ha := h.1
    have ht := ih h.2
    have hs := Rat.mul_nonneg ha (square_nonneg (a.x-c))
    simp only [second, first, mass]
    grind

theorem weighted_square_Jensen (xs : List Moment) (h : nonnegWeights xs) :
    first xs * first xs <= mass xs * second xs := by
  induction xs with
  | nil => simp [mass, first, second]
  | cons a as ih =>
    have ha := h.1
    have ht := ih h.2
    have hc := centered_second_nonneg as h.2 a.x
    have hm := Rat.mul_nonneg ha hc
    simp only [mass, first, second]
    grind

theorem probability_square_Jensen (xs : List Moment) (h : nonnegWeights xs)
    (hm : mass xs = 1) : first xs * first xs <= second xs := by
  have hj := weighted_square_Jensen xs h
  grind

-- The cut makes the two singleton events conditionally independent and
-- identical; the mixture moments are their marginal and joint weights.
-- Combining Jensen, the merge/split bijection, and disjoint incident
-- edge events gives the squared monomer bound d*p^2 <= z^2.
theorem monomer_square_bound (xs : List Moment) (hw : nonnegWeights xs)
    (hn : mass xs = 1) (p z e d : Rat)
    (hd : 0 <= d) (hp : p = first xs)
    (hmerge : second xs = z*z*e) (hdegree : d*e <= 1) :
    d*p*p <= z*z := by
  have hj := probability_square_Jensen xs hw hn
  have hm := Rat.mul_le_mul_of_nonneg_right hj hd
  have he := Rat.mul_le_mul_of_nonneg_right hdegree (square_nonneg z)
  calc
    d*p*p = first xs * first xs * d := by rw [hp]; grind
    _ <= second xs * d := hm
    _ = d*e*(z*z) := by rw [hmerge]; grind
    _ <= z*z := by grind

-- The exact without-replacement pair probability is at most (t/k)^2;
-- this is its cross-multiplied form for positive denominators k(k-1).
theorem pair_deletion_probability (t k : Rat) (ht : 0 <= t) (hk : t <= k) :
    t*(t-1)*k <= t*t*(k-1) := by
  have hp := Rat.mul_le_mul_of_nonneg_right hk ht
  grind

-- Finite constant check for the lower bound.  If t <= n/(8 sqrt(d)),
-- d>=4, then 16t<=n and 64*d*t^2<=n^2.  The ratio of deletion choices
-- per completion is at least two:
-- n/(2t) >= 2(2+8*d*t/n), written without division.
theorem binary_lower_constant (n d t : Rat) (hn : 0 <= n)
    (ht : 16*t <= n) (hs : 64*d*t*t <= n*n) :
    8*t*n+32*d*t*t <= n*n := by
  have hm := Rat.mul_le_mul_of_nonneg_right ht hn
  grind

-- Uniform binary deletion bound for either edges or squares.  Here
-- x=t/k and y=d*(t/k)^2, with t chosen below N/(64*2^r*sqrt d).
theorem binary_overlap_budget (x y : Rat) (hx : x <= 1/32)
    (hy0 : 0 <= y) (hy : y <= 1/1024) :
    x + 4*y + 4*y*y < 1/12 := by
  have hyy := Rat.mul_le_mul_of_nonneg_right hy hy0
  have hy2 := Rat.mul_le_mul_of_nonneg_right hy (by grind : (0 : Rat) <= 1/1024)
  grind

end SubcubeReflection100
#print axioms SubcubeReflection100.one_sum
#print axioms SubcubeReflection100.cut_factorization
#print axioms SubcubeReflection100.head_free_both
#print axioms SubcubeReflection100.square_nonneg
#print axioms SubcubeReflection100.centered_second_nonneg
#print axioms SubcubeReflection100.weighted_square_Jensen
#print axioms SubcubeReflection100.probability_square_Jensen
#print axioms SubcubeReflection100.monomer_square_bound
#print axioms SubcubeReflection100.pair_deletion_probability
#print axioms SubcubeReflection100.binary_lower_constant

#print axioms SubcubeReflection100.binary_overlap_budget
