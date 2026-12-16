import Lean

/-
Algebraic core of the sliding medial-triangle construction.
The field is abstract: no coordinate rationality assumption is needed for the
identities. Real positivity, circle/angle geometry, partition coverage and the
Archimedean synchronization step are justified separately in the manuscript.
The doubled coordinates avoid division by 2 in the first identities.
-/
namespace EqualCircumradius64
open Lean.Grind

structure V (K : Type) where
  x : K
  y : K

section Ring
variable {K : Type} [CommRing K]

def add (p q : V K) : V K := ⟨p.x + q.x, p.y + q.y⟩
def sub (p q : V K) : V K := ⟨p.x - q.x, p.y - q.y⟩
def smul (s : K) (p : V K) : V K := ⟨s * p.x, s * p.y⟩
def rot (p : V K) : V K := ⟨-p.y, p.x⟩
def sq (p : V K) : K := p.x*p.x + p.y*p.y
def det (p q : V K) : K := p.x*q.y - p.y*q.x

def slide (o b c : V K) (u : K) : V K :=
  add (add b c) (smul u (rot (sub (smul 2 o) (add b c))))

def transform (p : V K) (u : K) : V K := add (smul (-1) p) (smul u (rot p))

-- If B and C have the same distance from O, the sliding direction is along BC.
theorem slide_parallel (o b c : V K) (h : sq (sub b o) = sq (sub c o)) :
    det (rot (sub (smul 2 o) (add b c))) (sub c b) = 0 := by
  simp [sq, sub] at h
  simp [det, rot, smul, sub, add]
  grind

-- The three doubled moving midpoints are one similarity image of A,B,C.
theorem slide_difference (o a b c : V K) (u : K) :
    sub (slide o c a u) (slide o b c u) = transform (sub b a) u := by
  cases o; cases a; cases b; cases c
  simp [slide, transform, add, sub, smul, rot, V.mk.injEq]
  constructor <;> grind

-- Squared length factor for the doubled similarity M=-I+uJ.
theorem transform_sq (p : V K) (u : K) :
    sq (transform p u) = (1+u*u)*sq p := by
  simp [sq, transform, add, smul, rot]
  grind

-- Signed double-area factor for the same similarity.
theorem transform_det (p q : V K) (u : K) :
    det (transform p u) (transform q u) = (1+u*u)*det p q := by
  simp [det, transform, add, smul, rot]
  grind

-- Each doubled boundary point lies on its side line, in determinant form.
theorem slide_on_side (o b c : V K) (u : K)
    (h : sq (sub b o) = sq (sub c o)) :
    det (sub (slide o b c u) (smul 2 b)) (sub c b) = 0 := by
  have hp := slide_parallel o b c h
  simp [det, rot, smul, sub, add] at hp
  simp [slide, det, rot, smul, sub, add]
  grind

-- Polynomial circumradius numerator and double-area denominator (factor 4
-- added in the actual radius formula).
def radNum (p q : V K) : K := sq p * sq q * sq (sub p q)
def areaSq (p q : V K) : K := det p q * det p q

-- The central triangle's doubled radius squared scales by 1+u^2.
-- Cross-multiplied; no nonzero assumptions are concealed in the identity.
theorem central_radius_identity (p q : V K) (u : K) :
    radNum (transform p u) (transform q u) * areaSq p q =
      (1+u*u)*radNum p q * areaSq (transform p u) (transform q u) := by
  have hsub : sub (transform p u) (transform q u) = transform (sub p q) u := by
    cases p; cases q
    simp [transform, add, smul, sub, rot, V.mk.injEq]
    constructor <;> grind
  simp [radNum, areaSq, hsub, transform_sq, transform_det]
  grind

-- The corner triangle has rays on the original rays. If its opposite chord
-- has the scaled squared length, its radius has the same scale factor.
-- This is the exact algebraic version of the sine-law argument.
theorem corner_radius_identity (p q : V K) (a b s : K)
    (h : sq (sub (smul a p) (smul b q)) = s * sq (sub p q)) :
    radNum (smul a p) (smul b q) * areaSq p q =
      s * radNum p q * areaSq (smul a p) (smul b q) := by
  have h1 : sq (smul a p) = a*a*sq p := by
    simp [sq, smul]; grind
  have h2 : sq (smul b q) = b*b*sq q := by
    simp [sq, smul]; grind
  have h3 : det (smul a p) (smul b q) = a*b*det p q := by
    simp [det, smul]; grind
  simp [radNum, areaSq, h, h1, h2, h3]
  grind

end Ring

section Field
variable {K : Type} [Field K]

def radiusSq (p q : V K) : K := radNum p q / (4 * areaSq p q)

-- Nondegenerate central triangle: the rational formula for the circumradius
-- scales exactly, in the abstract field.
theorem central_radius (p q : V K) (u : K)
    (h0 : 4 * areaSq p q ≠ 0)
    (h1 : 4 * areaSq (transform p u) (transform q u) ≠ 0) :
    radiusSq (transform p u) (transform q u) = (1+u*u)*radiusSq p q := by
  have h := central_radius_identity p q u
  unfold radiusSq
  grind

-- Nondegenerate corner triangle: equal scale factor of squared radius.
theorem corner_radius (p q : V K) (a b s : K)
    (h : sq (sub (smul a p) (smul b q)) = s * sq (sub p q))
    (h0 : 4 * areaSq p q ≠ 0)
    (h1 : 4 * areaSq (smul a p) (smul b q) ≠ 0) :
    radiusSq (smul a p) (smul b q) = s * radiusSq p q := by
  have hh := corner_radius_identity p q a b s h
  unfold radiusSq
  grind

end Field

-- Grid count: k(k+1)/2 up-triangles and k(k-1)/2 down-triangles.
-- The doubled equality avoids a natural-number division convention.
theorem grid_count (k : Nat) (hk : k ≥ 1) :
    k*(k+1)+k*(k-1)=2*k*k := by
  cases k with
  | zero => omega
  | succ k => simp; grind

#print axioms slide_parallel
#print axioms slide_difference
#print axioms transform_sq
#print axioms transform_det
#print axioms slide_on_side
#print axioms central_radius_identity
#print axioms corner_radius_identity
#print axioms central_radius
#print axioms corner_radius
#print axioms grid_count
end EqualCircumradius64
