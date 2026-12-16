import Std

namespace ProductBoxes100

-- Coordinates may have unequal alphabet sizes. A face independently
-- fixes a symbol or frees the entire alphabet in each coordinate.
abbrev Vertex {d : Nat} (q : Fin d → Nat) := (i : Fin d) → Fin (q i)
abbrev Box {d : Nat} (q : Fin d → Nat) := (i : Fin d) → Option (Fin (q i))
abbrev Mask (d : Nat) := Fin d → Bool

def Mem {d : Nat} {q : Fin d → Nat} (v : Vertex q) (B : Box q) : Prop :=
  ∀ i, B i = none ∨ B i = some (v i)

def orientation {d : Nat} {q : Fin d → Nat} (B : Box q) : Mask d :=
  fun i => (B i).isNone

def through {d : Nat} {q : Fin d → Nat} (v : Vertex q) (b : Mask d) : Box q :=
  fun i => if b i then none else some (v i)

theorem through_mem {d : Nat} {q : Fin d → Nat} (v : Vertex q) (b : Mask d) :
    Mem v (through v b) := by
  intro i
  unfold through
  split <;> simp

theorem through_mask {d : Nat} {q : Fin d → Nat} (v : Vertex q) (b : Mask d) :
    orientation (through v b) = b := by
  funext i
  unfold orientation through
  cases b i <;> simp

theorem recover {d : Nat} {q : Fin d → Nat} (v : Vertex q) (B : Box q)
    (h : Mem v B) : through v (orientation B) = B := by
  funext i
  have hi := h i
  unfold through orientation
  rcases hi with hi | hi <;> simp [hi]

theorem mask_bijection {d : Nat} {q : Fin d → Nat} (v : Vertex q) (b : Mask d) :
    ∃ B : Box q, (Mem v B ∧ orientation B = b) ∧
      ∀ C : Box q, Mem v C ∧ orientation C = b → C = B := by
  refine ⟨through v b, ⟨through_mem v b, through_mask v b⟩, ?_⟩
  intro C h
  rw [← h.2]
  exact (recover v C h.1).symm

-- The box through v with mask b contains w iff all differing coordinates
-- belong to b. This exact predicate gives orientation-weighted codegrees.
theorem through_pair {d : Nat} {q : Fin d → Nat} (v w : Vertex q) (b : Mask d) :
    Mem w (through v b) ↔ ∀ i, v i ≠ w i → b i = true := by
  constructor
  · intro h i hne
    have hi := h i
    unfold through at hi
    cases e : b i with
    | true => rfl
    | false => simp [e] at hi
               exact False.elim (hne hi)
  · intro h i
    unfold through
    cases e : b i with
    | true => simp
    | false =>
      simp
      by_cases he : v i = w i
      · exact he
      · have ht := h i he
        simp [e] at ht

-- A Boolean mask test over the literal finite coordinate list.
def compatible {d : Nat} {q : Fin d → Nat} (v w : Vertex q) (b : Mask d) : Bool :=
  (List.finRange d).all (fun i => b i || decide (v i = w i))

theorem compatible_iff {d : Nat} {q : Fin d → Nat} (v w : Vertex q) (b : Mask d) :
    compatible v w b = true ↔ Mem w (through v b) := by
  rw [through_pair]
  simp only [compatible, List.all_eq_true, Bool.or_eq_true, decide_eq_true_eq]
  constructor
  · intro h i hn
    have hi := h i (List.mem_finRange i)
    exact hi.resolve_right hn
  · intro h i _
    by_cases he : v i = w i
    · exact Or.inr he
    · exact Or.inl (h i he)

-- Weighted codegree is monotone under restricting the set of masks.
def weighted {d : Nat} (xs : List (Mask d)) (w : Mask d → Rat) (p : Mask d → Bool) : Rat :=
  match xs with
  | [] => 0
  | b::bs => (if p b then w b else 0) + weighted bs w p

theorem weighted_mono {d : Nat} (xs : List (Mask d)) (w : Mask d → Rat)
    (p r : Mask d → Bool) (hw : ∀ b, 0 ≤ w b)
    (hp : ∀ b, p b = true → r b = true) : weighted xs w p ≤ weighted xs w r := by
  induction xs with
  | nil => simp [weighted]
  | cons b bs ih =>
    unfold weighted
    have hb := hw b
    cases hpb : p b <;> cases hrb : r b
    · grind
    · grind
    · have hrt := hp b hpb
      simp [hrb] at hrt
    · grind

theorem weighted_pair_le_coord {d : Nat} {q : Fin d → Nat}
    (xs : List (Mask d)) (wt : Mask d → Rat) (v w : Vertex q) (i : Fin d)
    (hw : ∀ b, 0 ≤ wt b) (hi : v i ≠ w i) :
    weighted xs wt (compatible v w) ≤ weighted xs wt (fun b => b i) := by
  apply weighted_mono xs wt _ _ hw
  intro b h
  exact ((through_pair v w b).mp ((compatible_iff v w b).mp h)) i hi

-- Coordinate slices are genuinely independent products after crossing
-- tiles are fixed: a free coordinate has the same base in each slice,
-- while a fixed coordinate contributes only to its own slice.
def sliceMem {d : Nat} {q : Fin d → Nat} {a : Nat}
    (v : Vertex q) (x : Fin a) (F : Box q) (s : Option (Fin a)) : Prop :=
  Mem v F ∧ (s = none ∨ s = some x)

theorem crossing_slice {d : Nat} {q : Fin d → Nat} {a : Nat}
    (v : Vertex q) (x : Fin a) (F : Box q) :
    sliceMem v x F none ↔ Mem v F := by
  simp [sliceMem]

theorem fixed_slice {d : Nat} {q : Fin d → Nat} {a : Nat}
    (v : Vertex q) (x y : Fin a) (F : Box q) :
    sliceMem v x F (some y) ↔ Mem v F ∧ y = x := by
  simp [sliceMem]

-- For a candidate touching m+1 tiles in a random ordering, the
-- without-replacement availability factors are <= x/y as long as
-- 0<=x<=y and a removed prefix j does not exceed x. Cross-multiplied.
theorem falling_ratio_factor (x y j : Rat) (_hx : 0 ≤ x) (hxy : x ≤ y)
    (hj : 0 ≤ j) (_hjx : j ≤ x) : (x-j)*y ≤ x*(y-j) := by
  have h := Rat.mul_le_mul_of_nonneg_right hxy hj
  grind

-- Concavity averaging with an absent-volume dummy argument uses
-- a conditional average multiplied by its mass. The clipping inequality
-- below controls the bad-weight term after the mass cancels.
theorem clipped_mass (p a b : Rat) (hp : 0 ≤ p) (hpa : p*b ≤ a)
    (hb : b ≤ 1) : p*b ≤ a ∧ p*b ≤ p := by
  exact ⟨hpa, by
    have h := Rat.mul_le_mul_of_nonneg_left hb hp
    simpa using h⟩

-- Exact substitution algebra behind the Gibbs tilt concentration bound:
-- t*x/2 - x^2/(2*K) <= K*t^2/8, for K>0.
-- Cross-multiplied version avoids square roots and real analysis.
theorem tilt_quadratic (t x K : Rat) :
    4*K*t*x - 4*x*x ≤ K*K*t*t := by
  have h : 0 ≤ (2*x-K*t)*(2*x-K*t) := by
    by_cases hh : 0 ≤ 2*x-K*t
    · exact Rat.mul_nonneg hh hh
    · have hneg : 0 ≤ -(2*x-K*t) := by grind
      have hsq := Rat.mul_nonneg hneg hneg
      grind
  grind

end ProductBoxes100
#print axioms ProductBoxes100.mask_bijection
#print axioms ProductBoxes100.through_pair
#print axioms ProductBoxes100.compatible_iff
#print axioms ProductBoxes100.weighted_mono
#print axioms ProductBoxes100.weighted_pair_le_coord
#print axioms ProductBoxes100.crossing_slice
#print axioms ProductBoxes100.fixed_slice
#print axioms ProductBoxes100.falling_ratio_factor
#print axioms ProductBoxes100.clipped_mass
#print axioms ProductBoxes100.tilt_quadratic
