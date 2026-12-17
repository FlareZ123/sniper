import Std

/-! Algebraic kernel for the fixed-area dissection finiteness proof.
The combinatorial disk completion and projective properness arguments are in
its companion manuscript; the lemmas here apply over every field, including
complex affine coordinates of the projective compactification. -/
namespace DissectionFiniteness37
open Lean.Grind

variable {K : Type u} [Field K]

abbrev Point (K : Type u) := K × K

def cross (p q : Point K) : K := p.1*q.2-p.2*q.1

def subP (p q : Point K) : Point K := (p.1-q.1,p.2-q.2)

def det (p q r : K × K × K) : K :=
  p.1 * (q.2.1*r.2.2-q.2.2*r.2.1) -
  p.2.1 * (q.1*r.2.2-q.2.2*r.1) +
  p.2.2 * (q.1*r.2.1-q.2.1*r.1)

def finite (p : Point K) : K × K × K := (p.1,p.2,1)
def infinity (d : Point K) : K × K × K := (d.1,d.2,0)

/-- The area determinant of three finite vertices is the sum of their
oriented edge contributions, twice their signed area. -/
theorem finite_det (p q r : Point K) :
    det (finite p) (finite q) (finite r) = cross p q + cross q r + cross r p := by
  simp [det, finite, cross]
  grind

/-- Two consecutive nonzero infinite directions incident with a finite
vertex of a zero-determinant face are proportional. -/
theorem two_infinite (p d e : Point K) :
    det (finite p) (infinity d) (infinity e) = cross d e := by
  simp [det, finite, infinity, cross]
  grind

/-- A face with two finite vertices and an infinite direction forces
its finite edge to be parallel to that direction. Coincident finite
vertices are allowed, as required in the complex solution variety. -/
theorem one_infinite (p q d : Point K) :
    det (finite p) (finite q) (infinity d) = cross (subP q p) d := by
  simp [det, finite, infinity, subP, cross]
  grind

theorem cross_trans (a b c : Point K) (hb : b.1 ≠ 0 ∨ b.2 ≠ 0)
    (hab : cross a b = 0) (hbc : cross b c = 0) : cross a c = 0 := by
  have h1 : b.1 * cross a c = a.1 * cross b c + c.1 * cross a b := by
    simp [cross]
    grind
  have h2 : b.2 * cross a c = a.2 * cross b c + c.2 * cross a b := by
    simp [cross]
    grind
  rw [hab,hbc] at h1 h2
  rcases hb with hb | hb
  · have hh : b.1 * cross a c = 0 := by grind
    rcases Field.of_mul_eq_zero hh with h | h
    · exact False.elim (hb h)
    · exact h
  · have hh : b.2 * cross a c = 0 := by grind
    rcases Field.of_mul_eq_zero hh with h | h
    · exact False.elim (hb h)
    · exact h

theorem parallel_chain (d p q r : Point K)
    (hpq : cross (subP q p) d = 0) (hqr : cross (subP r q) d = 0) :
    cross (subP r p) d = 0 := by
  have h : cross (subP r p) d = cross (subP q p) d + cross (subP r q) d := by
    simp [cross,subP]
    grind
  grind

theorem collinear_edge (base p q d : Point K) (hd : d.1 ≠ 0 ∨ d.2 ≠ 0)
    (hp : cross (subP p base) d = 0) (hq : cross (subP q base) d = 0) :
    cross p q = cross base q - cross base p := by
  have hq' : cross d (subP q base) = 0 := by
    simp [cross,subP] at hq ⊢
    grind
  have h := cross_trans (subP p base) d (subP q base) hd hp hq'
  simp [cross,subP] at h ⊢
  grind

/-- Arbitrary finite walk area, with the final endpoint stored separately.
This handles repeated vertices and repeated oriented edges of a face walk. -/
def walkArea (p : Point K) : List (Point K) → K
  | [] => 0
  | q::rest => cross p q + walkArea q rest

def endPoint (p : Point K) : List (Point K) → Point K
  | [] => p
  | q::rest => endPoint q rest

def parallelWalk (d p : Point K) : List (Point K) → Prop
  | [] => True
  | q::rest => cross (subP q p) d = 0 ∧ parallelWalk d q rest

/-- Telescoping along a walk parallel to one nonzero direction. -/
theorem walk_telescope (d base p : Point K) (hd : d.1 ≠ 0 ∨ d.2 ≠ 0)
    (hp : cross (subP p base) d = 0) (xs : List (Point K))
    (hw : parallelWalk d p xs) :
    walkArea p xs = cross base (endPoint p xs) - cross base p := by
  induction xs generalizing p with
  | nil => simp [walkArea,endPoint]; grind
  | cons q rest ih =>
    change cross (subP q p) d = 0 ∧ parallelWalk d q rest at hw
    obtain ⟨hpq,hrest⟩ := hw
    have hq := parallel_chain d base p q hp hpq
    have he := collinear_edge base p q d hd hp hq
    have hi := ih q hq hrest
    simp [walkArea,endPoint,he,hi]
    grind

theorem closed_parallel_walk (d p : Point K) (hd : d.1 ≠ 0 ∨ d.2 ≠ 0)
    (xs : List (Point K)) (hw : parallelWalk d p xs) (hc : endPoint p xs = p) :
    walkArea p xs = 0 := by
  have hp : cross (subP p p) d = 0 := by simp [cross,subP]; grind
  have h := walk_telescope d p p hd hp xs hw
  rw [hc] at h
  grind

/-- Edge contribution is antisymmetric, including loops at coincident images. -/
theorem cross_reverse (p q : Point K) : cross q p = - cross p q := by
  simp [cross]
  grind

def Edge (V : Type v) := V × V

def edgeArea {V : Type v} (p : V → Point K) (e : Edge V) : K :=
  cross (p e.1) (p e.2)

def edgeSum {V : Type v} (p : V → Point K) : List (Edge V) → K
  | [] => 0
  | e::es => edgeArea p e + edgeSum p es

theorem edgeSum_append {V : Type v} (p : V → Point K) (xs ys : List (Edge V)) :
    edgeSum p (xs ++ ys) = edgeSum p xs + edgeSum p ys := by
  induction xs with
  | nil => simp [edgeSum]; grind
  | cons e es ih => simp [edgeSum,ih]; grind

theorem edgeSum_perm {V : Type v} (p : V → Point K) {xs ys : List (Edge V)}
    (h : xs.Perm ys) : edgeSum p xs = edgeSum p ys := by
  induction h with
  | nil => rfl
  | cons e h ih => simp [edgeSum,ih]
  | swap e f es => simp [edgeSum]; grind
  | trans h1 h2 ih1 ih2 => exact ih1.trans ih2

/-- Opposite oriented edge incidences cancel. No simplicity or injectivity
of the coordinate map is required. -/
theorem cancel_reverse_pair {V : Type v} (p : V → Point K) (a b : V)
    (es : List (Edge V)) :
    edgeSum p ((a,b)::(b,a)::es) = edgeSum p es := by
  simp [edgeSum,edgeArea,cross_reverse (p a) (p b)]
  grind

/-- A combinatorial cancellation certificate may reorder and delete paired
opposite directed incidences. This accommodates bridges and parallel edges. -/
inductive Cancels {V : Type v} : List (Edge V) → List (Edge V) → Prop
  | refl (es) : Cancels es es
  | perm {es fs gs} : es.Perm fs → Cancels fs gs → Cancels es gs
  | pair (a b : V) {es fs} : Cancels es fs → Cancels ((a,b)::(b,a)::es) fs

theorem cancellation_conservation {V : Type v} (p : V → Point K)
    {es fs : List (Edge V)} (h : Cancels es fs) : edgeSum p es = edgeSum p fs := by
  induction h with
  | refl => rfl
  | perm hp hc ih => exact (edgeSum_perm p hp).trans ih
  | pair a b hc ih => exact (cancel_reverse_pair p a b _).trans ih

/-- Adjacent infinite directions propagate through a finite chain (e.g.
a sector of the rotation system). The first direction need not itself
be nonzero for the conclusion, but all intermediates must be. -/
def directionChain (d : Point K) : List (Point K) → Prop
  | [] => True
  | e::es => cross d e = 0 ∧ (e.1 ≠ 0 ∨ e.2 ≠ 0) ∧ directionChain e es

theorem directionChain_all (d : Point K) (es : List (Point K))
    (h : directionChain d es) : ∀ e ∈ es, cross d e = 0 := by
  induction es generalizing d with
  | nil => simp
  | cons e es ih =>
    change cross d e = 0 ∧ (e.1 ≠ 0 ∨ e.2 ≠ 0) ∧ directionChain e es at h
    obtain ⟨hde,hne,ht⟩ := h
    intro f hf
    rcases List.mem_cons.mp hf with heq | hm
    · subst f; exact hde
    · exact cross_trans d e f hne hde (ih e ht f hm)

/-- If all collapsed boundary-edge directions belong to the same
projective direction, every oriented finite boundary edge is parallel
 to the first chosen representative. -/
theorem common_direction (d e p q : Point K) (he : e.1 ≠ 0 ∨ e.2 ≠ 0)
    (hde : cross e d = 0) (hdet : det (finite p) (finite q) (infinity e) = 0) :
    cross (subP q p) d = 0 := by
  rw [one_infinite] at hdet
  exact cross_trans (subP q p) e d he hdet hde

section Ordered
open Std
variable {R : Type v} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

def sumWeights : List R → R
  | [] => 0
  | x::xs => x + sumWeights xs

theorem sum_nonneg (xs : List R) (h : ∀ x ∈ xs, 0 ≤ x) : 0 ≤ sumWeights xs := by
  induction xs with
  | nil => simp [sumWeights]
  | cons x xs ih =>
    have hx := h x (by simp)
    have hs := ih (fun y hy => h y (by simp [hy]))
    simp [sumWeights]
    grind

theorem sum_pos_of_member (xs : List R) (h : ∀ x ∈ xs, 0 ≤ x)
    (hpos : ∃ x ∈ xs, 0 < x) : 0 < sumWeights xs := by
  induction xs with
  | nil => simp at hpos
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht : ∀ y ∈ xs, 0 ≤ y := fun y hy => h y (by simp [hy])
    obtain ⟨y,hy,hyp⟩ := hpos
    rcases List.mem_cons.mp hy with heq | hm
    · subst y
      have hs := sum_nonneg xs ht
      simp [sumWeights]; grind
    · have hp := ih ht ⟨y,hm,hyp⟩
      simp [sumWeights]; grind

/-- The nonnegative face masses cannot be conserved after discarding a
collection of faces containing at least one positive triangle. This
argument uses only ordered field axioms, not rationality. -/
theorem positive_mass_loss (kept lost : List R)
    (hn : ∀ x ∈ lost, 0 ≤ x) (hp : ∃ x ∈ lost, 0 < x) :
    sumWeights kept + sumWeights lost ≠ sumWeights kept := by
  have hh := sum_pos_of_member lost hn hp
  grind

end Ordered

end DissectionFiniteness37
#print axioms DissectionFiniteness37.finite_det
#print axioms DissectionFiniteness37.two_infinite
#print axioms DissectionFiniteness37.one_infinite
#print axioms DissectionFiniteness37.cross_trans
#print axioms DissectionFiniteness37.parallel_chain
#print axioms DissectionFiniteness37.collinear_edge
#print axioms DissectionFiniteness37.walk_telescope
#print axioms DissectionFiniteness37.closed_parallel_walk

#print axioms DissectionFiniteness37.cancellation_conservation
#print axioms DissectionFiniteness37.directionChain_all
#print axioms DissectionFiniteness37.common_direction
#print axioms DissectionFiniteness37.sum_nonneg
#print axioms DissectionFiniteness37.sum_pos_of_member
#print axioms DissectionFiniteness37.positive_mass_loss
