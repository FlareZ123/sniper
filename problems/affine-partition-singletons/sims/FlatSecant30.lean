import Std

namespace FlatSecant30

-- The count of uncovered points of one flat label is 2*m*(m-1).
-- If the flat reciprocals span the whole field, only nonflat secants can help.
theorem full_span_impossible (m f n : Int) (hm : 2 <= m) (hf : 1 <= f)
    (hneed : 2*m*(m-1) <= n) (hcap : n <= m*(m-f)) : False := by
  have he : 2*m*(m-1)-m*(m-f) = m*(m+f-2) := by grind
  have hp : 0 < m*(m+f-2) := Int.mul_pos (by omega) (by omega)
  omega

-- If the span is a binary hyperplane, only s-1 nonsecant directions
-- can have any nonconstant triples, where q=4*s, m=2*s.
theorem hyperplane_flat_bound (s f n : Int) (hs : 1 <= s)
    (hneed : 4*s*(2*s-1) <= n)
    (hcap : n <= 2*s*(2*s-f)+6*s*(s-1)) : f <= s-1 := by
  by_cases hn : f <= s-1
  · exact hn
  have he : 4*s*(2*s-1)-(2*s*(2*s-f)+6*s*(s-1)) = 2*s*(f-s+1) := by grind
  have hp : 0 < 2*s*(f-s+1) := Int.mul_pos (by omega) (by omega)
  omega

-- Any two points in one fibre are equal or the unique prescribed mate.
-- Three distinct offsets cannot all have the same quadratic image.
theorem no_three_in_fibre {A B : Type} (w : A -> B) (mate : A -> A)
    (h : forall x y, w x = w y -> x = y \/ y = mate x)
    (x y z : A) (hxy : x ≠ y) (hxz : x ≠ z) (hyz : y ≠ z)
    (h1 : w x = w y) (h2 : w x = w z) : False := by
  have hy : y = mate x := (h x y h1).resolve_left hxy
  have hz : z = mate x := (h x z h2).resolve_left hxz
  exact hyz (hy.trans hz.symm)

-- A two-element affine coset on which the external trace bit is nonconstant
-- has only one external image, hence again no three distinct offsets.
theorem two_image_external_unique {B : Type} (t : B -> Bool) (p q x y : B)
    (hpq : t p ≠ t q) (hx : x = p \/ x = q) (hy : y = p \/ y = q)
    (htx : t x = true) (hty : t y = true) : x = y := by
  rcases hx with rfl | rfl <;> rcases hy with rfl | rfl
  · rfl
  · exact False.elim (hpq (htx.trans hty.symm))
  · exact False.elim (hpq (hty.trans htx.symm))
  · rfl

#print axioms full_span_impossible
#print axioms hyperplane_flat_bound
#print axioms no_three_in_fibre
#print axioms two_image_external_unique
end FlatSecant30
