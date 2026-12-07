import HuttonFinite28

/- The pair-diagonal reduction uses divisibility, not cancellation or an
   Archimedean hypothesis. The real scalar theorem follows by continuity. -/
namespace HuttonFinite28

def Divisible (T : Scalar) := forall a b, a <= b -> exists x, T b x = a

def Diagonal (T : Scalar) (l : Kernel) :=
  forall h t, h <= t -> T (l h t) (l h t) = T (l h t) (l t t)

theorem section_constant_downward (T : Scalar)
    (hc : forall a b, T a b = T b a)
    (ha : forall a b c, T (T a b) c = T a (T b c))
    (hd : Divisible T) {a b d : Rat} (hab : a <= b)
    (h : T b b = T b d) : T a b = T a d := by
  obtain ⟨x, hx⟩ := hd a b hab
  calc
    T a b = T (T b x) b := by rw [hx]
    _ = T (T x b) b := by rw [hc b x]
    _ = T x (T b b) := ha x b b
    _ = T x (T b d) := by rw [h]
    _ = T (T x b) d := (ha x b d).symm
    _ = T (T b x) d := by rw [hc x b]
    _ = T a d := by rw [hx]

theorem diagonal_iff_sorted (T : Scalar) (l : Kernel)
    (hc : forall a b, T a b = T b a)
    (ha : forall a b c, T (T a b) c = T a (T b c))
    (hd : Divisible T) (hm : Mono l)
    (ht : forall a b c, b <= c -> T a b <= T a c) :
    Diagonal T l ↔ Sorted T l := by
  constructor
  · intro H h t u hht htu
    have hAB : l h t <= l h u := hm h h t u (Rat.le_refl : h <= h) htu
    have hBC : l h u <= l t u := hm h t u u hht (Rat.le_refl : u <= u)
    have hCD : l t u <= l u u := hm t u u u htu (Rat.le_refl : u <= u)
    have hdia := H h u (Rat.le_trans hht htu)
    have hs := section_constant_downward T hc ha hd hAB hdia
    exact Rat.le_antisymm (ht _ _ _ hBC) (by rw [hs]; exact ht _ _ _ hCD)
  · intro H h t hht
    exact H h t t hht (Rat.le_refl : t <= t)

theorem diagonal_iff_cocycle (T : Scalar) (l : Kernel)
    (hc : forall a b, T a b = T b a)
    (ha : forall a b c, T (T a b) c = T a (T b c))
    (hd : Divisible T) (hs : Sym l) (hm : Mono l)
    (ht : forall a b c, b <= c -> T a b <= T a c) :
    Diagonal T l ↔ Cocycle T l :=
  (diagonal_iff_sorted T l hc ha hd hm ht).trans (cocycle_iff_sorted T l hc hs).symm

#print axioms section_constant_downward
#print axioms diagonal_iff_sorted
#print axioms diagonal_iff_cocycle
end HuttonFinite28
