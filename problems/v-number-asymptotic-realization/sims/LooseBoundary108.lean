import Std

/-! Arithmetic and additive core of the loose-boundary matching reduction.
The incidence-forest pairing, graph connectivity, and algebraic slice/colon
arguments are proved in the accompanying manuscript, not asserted here. -/
namespace LooseBoundary108

/-- A loose tree has h-1 paired internal incidences.  The unpaired boundary
has cardinality surplus + 2. -/
theorem loose_boundary (h M C B : Nat)
    (hh : 1 <= h) (hc : M = C + 2*h)
    (hb : B + 2*(h-1) = M) : B = C+2 := by omega

/-- The contribution to half the improvement over the empty packing is
one minus the number of boundary vertices outside U. -/
theorem component_gain (C B outside gain : Int)
    (hb : B = C+2) (hg : 2*gain = B-C-2*outside) :
    gain = 1-outside := by omega

/-- Nonnegative outside counts, so the sole strictly positive case is
outside=0. -/
theorem positive_iff (outside : Nat) : (0 : Int) < 1-(outside : Int) ↔ outside = 0 := by omega

/-- Summing the exact gain over any list of parts. -/
theorem sum_gain (xs : List Int) :
    (xs.map (fun x => (1 : Int) - x)).sum =
      (xs.length : Int) - xs.sum := by
  induction xs with
  | nil => simp
  | cons a xs ih => simp only [List.map_cons, List.sum_cons, List.length_cons, ih]; omega

/-- Repeated projected edges have strictly positive surplus. Cancellation
would strictly improve the deficit for a fixed boundary. -/
theorem cancellation_improves (C delta surplus : Nat)
    (hs : 1 <= surplus) (hc : 2*surplus <= C) :
    C - 2*surplus + delta < C+delta := by omega

/-- For q>=3, a family with total surplus C has at most C edges. -/
theorem count_le_surplus (sizes : List Nat)
    (hs : ∀ a ∈ sizes, 3 <= a) :
    sizes.length <= (sizes.map (fun a => a-2)).sum := by
  induction sizes with
  | nil => simp
  | cons a xs ih =>
    simp only [List.length_cons, List.map_cons, List.sum_cons]
    have ha : 3 <= a := hs a (by simp)
    have ht : ∀ b ∈ xs, 3 <= b := by
      intro b hb
      exact hs b (by simp [hb])
    have := ih ht
    omega

/-- If a matching consists of m loose trees using h original edges, its
paired incidences are 2(h-m), and the boundaries are pairwise disjoint.
The number of incidences at a single vertex is thus at most
1+2(h-m), and also at most 2m. -/
theorem degree_bounds (m h D n deg : Nat)
    (hmh : m <= h) (hc : h <= D) (hn : n = D+2*m)
    (hd : deg <= 1+2*(h-m)) (hd2 : deg <= 2*m) :
    deg <= 1+3*D-n ∧ deg <= n-D := by omega

/-- The 3-to-1 lower deficit bound follows from total boundary packing
size at least three per matching edge. -/
theorem deficit_third (n D m : Nat) (hn : n = D+2*m)
    (hm : 3*m <= n) : n <= 3*D := by omega

/-- At a largest-cardinality maximum, adding an even nonempty set of
outside vertices strictly reduces deficit by at least two; the matching
number increases by at least half the new size plus one. -/
theorem largest_maximum_even (n D m s t D' m' : Nat)
    (h : n = D+2*m) (hs : s = 2*t) (_ht : 1 <= t)
    (h' : n+s = D'+2*m') (hd : D'+2 <= D) : m+t+1 <= m' := by omega

/-- General coordinate-maximum witness: if every chosen high packing
has at most D-1 edges, the capacity cost is at most ell*(D+1).
Here all quantities except b are natural, with the colon bound written
in doubled form. -/
theorem witness_bound (b ell D d c M L W : Int)
    (hb : 2*b <= M + D + 2*L + 2*W - 2)
    (hM : M <= ell*(D+1)) (hL : L <= c*(d+1-D))
    (hW : W <= 3*d) :
    2*b <= ell*(D+1)+D+2*(c*(d+1-D))+6*d-2 := by omega

/-- Sharp scalar completion of the square-only quadratic envelope.
This lemma records the algebraic square completion without Mathlib. -/
theorem square_completion (R D : Int) :
    8*(9*R*D-6*D*D) = 27*R*R-3*((4*D-3*R)*(4*D-3*R)) := by
  grind

/-- With R=d+1, the scaled final estimate is
16 b <= 27 R^2 + 72 R - 88 (retaining D>=1). -/
theorem final_envelope (b R D : Int)
    (hD : 1 <= D)
    (h : 2*b <= 9*R*D - D - 6*D*D + 9*R - 10)
    (hsq : 0 <= (4*D-3*R)*(4*D-3*R)) :
    16*b <= 27*R*R + 72*R - 88 := by
  have heq := square_completion R D
  omega

#print axioms loose_boundary
#print axioms component_gain
#print axioms positive_iff
#print axioms sum_gain
#print axioms cancellation_improves
#print axioms count_le_surplus
#print axioms degree_bounds
#print axioms deficit_third
#print axioms largest_maximum_even
#print axioms witness_bound
#print axioms square_completion
#print axioms final_envelope
end LooseBoundary108
