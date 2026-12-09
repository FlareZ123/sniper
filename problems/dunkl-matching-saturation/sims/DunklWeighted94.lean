import Std

namespace DunklWeighted94
open Lean.Grind

def Triangle (a b c : Nat) : Prop := a ≤ b+c ∧ b ≤ a+c ∧ c ≤ a+b

/-- The even triangle triples are precisely the vertex degrees of a
    loopless multigraph on three labelled vertices. -/
theorem even_triangle_edges (a b c : Nat) (h : Triangle a b c)
    (he : (a+b+c) % 2 = 0) :
    ∃ x y z : Nat, x+y=a ∧ x+z=b ∧ y+z=c := by
  unfold Triangle at h
  refine ⟨(a+b-c)/2, (a+c-b)/2, (b+c-a)/2, ?_⟩
  omega

theorem edges_unique (x y z u v w : Nat)
    (h1 : x+y=u+v) (h2 : x+z=u+w) (h3 : y+z=v+w) :
    x=u ∧ y=v ∧ z=w := by omega

theorem edges_triangle (x y z : Nat) :
    Triangle (x+y) (x+z) (y+z) ∧ ((x+y)+(x+z)+(y+z)) % 2 = 0 := by
  unfold Triangle
  omega

/-- Subtracting one from each coordinate bijects odd triangle triples with
    even triangle triples at the three capacities decreased by one. -/
theorem odd_triangle_shift (a b c : Nat) (h : Triangle a b c)
    (ho : (a+b+c) % 2 = 1) :
    0<a ∧ 0<b ∧ 0<c ∧ Triangle (a-1) (b-1) (c-1) ∧
      ((a-1)+(b-1)+(c-1)) % 2 = 0 := by
  unfold Triangle at *
  omega

theorem even_triangle_shift (a b c : Nat) (h : Triangle a b c)
    (he : (a+b+c) % 2 = 0) :
    Triangle (a+1) (b+1) (c+1) ∧ ((a+1)+(b+1)+(c+1)) % 2 = 1 := by
  unfold Triangle at *
  omega

def br {R : Type} [CommRing R] (x : Nat → R) (i j : Nat) : R := x i - x j

/-- The near-balanced case resolves a bad path with the two neighbors
    of the marked A vertex, one formerly unmatched. -/
theorem unmatched_buffer {R : Type} [CommRing R] (x : Nat → R)
    (bi d ai u : Nat) (tail : R) :
    br x bi d * br x ai u * tail =
      br x bi ai * br x d u * tail + br x bi u * br x ai d * tail := by
  unfold br
  grind

theorem clean_pair_count (a₁ a₂ b₁ b₂ k : Nat)
    (h1 : b₁=a₁+1) (h2 : b₂=a₂+1) (ha : a₁+a₂+1=k)
    (hA : 0<a₁) (hB : 0<b₂) : (a₁-1)+(b₂-1)=k-2 := by omega

#print axioms even_triangle_edges
#print axioms edges_unique
#print axioms edges_triangle
#print axioms odd_triangle_shift
#print axioms even_triangle_shift
#print axioms unmatched_buffer
#print axioms clean_pair_count
end DunklWeighted94
