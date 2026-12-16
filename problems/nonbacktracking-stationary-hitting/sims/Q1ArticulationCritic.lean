import Std

namespace Articulation

theorem monotone_gap (D w : Int) (hD : 3 ≤ D) (hw : D ≤ w) :
    w * ((D-1)*(D-2)) ≤ D*(w-1)*(w-2) := by
  have hw3 : 3 ≤ w := by omega
  have hprod : 0 ≤ (w-D)*(D*w-2) := by
    apply Int.mul_nonneg
    · omega
    · have h : 0 ≤ (D-3)*w := Int.mul_nonneg (by omega) (by omega)
      grind
  grind

theorem cut_threshold (D w t : Int) (hD : 3 ≤ D) (hw : D ≤ w)
    (h : D*(w-1)*(w-2) < 2*w*(t-1)) :
    (D-1)*(D-2) < 2*(t-1) := by
  have hm := monotone_gap D w hD hw
  apply Int.lt_of_not_ge
  intro hn
  have hn' : 2*(t-1) ≤ (D-1)*(D-2) := by omega
  have hmul := Int.mul_le_mul_of_nonneg_left hn' (show 0 ≤ w by omega)
  grind

theorem integer_degree_threshold (D w t d : Int) (hD : 3 ≤ D) (hw : D ≤ w)
    (ht : 2*t ≤ d) (h : D*(w-1)*(w-2) < 2*w*(t-1)) :
    D*D - 3*D + 6 ≤ d := by
  have hh := cut_threshold D w t hD hw h
  have heven : ∃ k : Int, (D-1)*(D-2) = 2*k := by
    have hor : (D-1)%2 = 0 ∨ (D-2)%2 = 0 := by omega
    cases hor with
    | inl h =>
      refine ⟨((D-1)/2)*(D-2), ?_⟩
      have he : D-1 = 2*((D-1)/2) := by omega
      grind
    | inr h =>
      refine ⟨(D-1)*((D-2)/2), ?_⟩
      have he : D-2 = 2*((D-2)/2) := by omega
      grind
  obtain ⟨k,hk⟩ := heven
  have hg : (D-1)*(D-2)+4 ≤ 2*t := by omega
  grind

end Articulation
#print axioms Articulation.monotone_gap
#print axioms Articulation.cut_threshold
#print axioms Articulation.integer_degree_threshold
