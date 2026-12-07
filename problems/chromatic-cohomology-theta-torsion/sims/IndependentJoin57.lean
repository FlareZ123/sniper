import Std
set_option autoImplicit false

namespace IndependentJoin57

open Lean.Grind

section RingIdentities
variable {R : Type} [CommRing R]

def edge (x y : R) : R := x^2+x*y+y^2

theorem cube_difference (z x : R) :
    z^3 - x^3 = (z-x)*edge x z := by
  unfold edge
  grind

theorem edge_difference (z x b : R) :
    edge z b - edge x b = (z-x)*(z+x+b) := by
  unfold edge
  grind

theorem reflection (x b : R) :
    edge x (-x-b) = edge x b := by
  unfold edge
  grind

theorem collapsed_edge (b : R) : edge b b = 3*b^2 := by
  unfold edge
  grind

theorem edge_rectangle (x y u v : R) :
    edge u v - edge u y - edge x v + edge x y =
      (u-x)*(v-y) := by
  unfold edge
  grind

theorem translated_vertex (x a : R) (hx : x^3=0) :
    (x+a)^3=0 ↔ a*edge x (x+a)=0 := by
  have h := cube_difference (x+a) x
  grind

theorem translated_edge (x a b : R) (hxb : edge x b=0) :
    edge (x+a) b=0 ↔ a*(a+2*x+b)=0 := by
  have h := edge_difference (x+a) x b
  grind

theorem selected_clone {ι : Type} (x z : R) (b : ι → R) (j : ι)
    (hb : ∀ i, edge x (b i)=0) :
    (edge x z=0 ∧ ∀ i, z+x+b i=0) ↔
    (z= -x-b j ∧ ∀ i, b i=b j) := by
  constructor
  · intro h
    have hj := h.2 j
    refine ⟨by grind, ?_⟩
    intro i
    have hi := h.2 i
    grind
  · intro h
    constructor
    · rw [h.1, reflection, hb]
    · intro i
      rw [h.1, h.2 i]
      grind

theorem leaf_cube (x b : R) (hb : b^3=0) (h : edge b x=0) :
    x^3=0 := by
  have h1 := cube_difference x b
  grind

theorem marked_degree_two_generator (x b : R)
    (h : edge x b=0) : 3*b^2 = -3*(x^2+x*b) := by
  unfold edge at h
  grind

theorem marked_degree_three_generator (x b : R)
    (h : edge x b=0) (hx : x^3=0) :
    x*(3*(x^2+x*b)) = 3*x^2*b := by
  grind

theorem marked_generator_times_b (x b : R)
    (h : edge x b=0) (hx : x^3=0) :
    b*(3*(x^2+x*b))=0 := by
  unfold edge at h
  grind

end RingIdentities

section SupportSplitting
variable {I S K : Type} [DecidableEq S]

def lc (col : K → I → Int) (l : List (Int × K)) (i : I) : Int :=
  (l.map (fun p => p.1 * col p.2 i)).sum

def proj (cl : I → S) (s : S) (v : I → Int) (i : I) : Int :=
  if cl i=s then v i else 0

/-- Each column is supported in its stated block. Arbitrary integral relation
combinations project to the literal sublist of columns in that block. -/
theorem project_lc (cl : I → S) (label : K → S)
    (col : K → I → Int)
    (h : ∀ k i, cl i ≠ label k → col k i=0)
    (s : S) (l : List (Int × K)) :
    proj cl s (lc col l) =
      lc col (l.filter (fun p => decide (label p.2=s))) := by
  funext i
  induction l with
  | nil => simp [lc, proj]
  | cons p l ih =>
    by_cases hc : cl i=s
    · by_cases hp : label p.2=s
      · simp [proj, lc, hc, hp] at ih ⊢
        rw [ih]
      · have hz := h p.2 i (by intro he; exact hp (he.symm.trans hc))
        simp [proj, lc, hc, hp, hz] at ih ⊢
        exact ih
    · by_cases hp : label p.2=s
      · have hz := h p.2 i (by simpa [hp] using hc)
        simp [proj, lc, hc, hp, hz] at ih ⊢
        exact ih
      · simp [proj, lc, hc, hp] at ih ⊢
        exact ih

theorem homogeneous_relation_restrict (cl : I → S) (label : K → S)
    (col : K → I → Int)
    (h : ∀ k i, cl i ≠ label k → col k i=0)
    (s : S) (v : I → Int)
    (hv : proj cl s v=v)
    (l : List (Int × K)) (hl : lc col l=v) :
    lc col (l.filter (fun p => decide (label p.2=s)))=v := by
  rw [← project_lc cl label col h s l, hl, hv]

end SupportSplitting

theorem degreeTwoQuotient (a b c d : Int) :
    (∃ k : Int, a-c=3*k ∧ b-d=3*k) ↔
      (a-b=c-d ∧ a%3=c%3) := by
  constructor
  · rintro ⟨k,h1,h2⟩
    omega
  · rintro ⟨h1,h2⟩
    refine ⟨a/3-c/3, ?_, ?_⟩ <;> omega

theorem degreeThreeQuotient (a b : Int) :
    (∃ k : Int, a-b=3*k) ↔ a%3=b%3 := by
  constructor
  · rintro ⟨k,h⟩
    omega
  · intro h
    exact ⟨a/3-b/3, by omega⟩

end IndependentJoin57
#print axioms IndependentJoin57.cube_difference
#print axioms IndependentJoin57.edge_difference
#print axioms IndependentJoin57.reflection
#print axioms IndependentJoin57.collapsed_edge
#print axioms IndependentJoin57.edge_rectangle
#print axioms IndependentJoin57.translated_vertex
#print axioms IndependentJoin57.translated_edge
#print axioms IndependentJoin57.selected_clone
#print axioms IndependentJoin57.leaf_cube
#print axioms IndependentJoin57.marked_degree_two_generator
#print axioms IndependentJoin57.marked_degree_three_generator
#print axioms IndependentJoin57.marked_generator_times_b
#print axioms IndependentJoin57.project_lc
#print axioms IndependentJoin57.homogeneous_relation_restrict
#print axioms IndependentJoin57.degreeTwoQuotient
#print axioms IndependentJoin57.degreeThreeQuotient
