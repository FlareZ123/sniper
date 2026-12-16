import Std
open Lean.Grind

namespace MedialCubicLoad115

-- The exact centered-product cancellation on complementary root pairs.
theorem centered_product_zero (a b : Int) (h : a=1 ∨ b=1) :
    (a-1)*(b-1)=0 := by
  rcases h with h | h <;> simp [h]

theorem trace_overlap_exact (q n : Nat) (hq : q≥1) :
    n*(q-1)*(q-1)+n*(q-1)=n*q*(q-1) := by
  have h : q-1+1=q := by omega
  calc
    n*(q-1)*(q-1)+n*(q-1) = n*(q-1)*(q-1+1) := by grind
    _ = n*q*(q-1) := by rw [h]; grind

-- Pointwise lower bound for shared-label minima in terms of deficits.
theorem min_deficit (x y m dx dy : Rat)
    (hx : x≥m-dx) (hy : y≥m-dy) (hdx : dx≥0) (hdy : dy≥0) :
    min x y ≥ m-dx-dy := by
  grind

-- Chord bound on the positive part of 1/2-c for c between 1/3 and 1/2+t.
theorem deficit_chord_scaled (c t d : Rat)
    (ht : t≥0) (hl : c≥1/3) (hu : c≤1/2+t)
    (hd : d = max 0 (1/2-c)) :
    (1+6*t)*d ≤ 1/2+t-c := by
  by_cases h : c≤1/2
  · have he : d=1/2-c := by grind
    rw [he]
    have hp : t*(6*c-2)≥0 := Rat.mul_nonneg ht (by grind)
    grind
  · have he : d=0 := by grind
    rw [he]
    grind

-- phi(t)=t/(1+6t) is concave, via its tangent identity with positive denominators.
theorem concavity_tangent (t s : Rat) (ht : t≥0) (hs : s≥0) :
    (s + (t-s)/(1+6*s))*(1+6*t) - t*(1+6*s) ≥ 0 := by
  have hpos : 1+6*s > 0 := by grind
  have he : ((s+(t-s)/(1+6*s))*(1+6*t)-t*(1+6*s))*(1+6*s) = 6*(t-s)*(t-s) := by
    grind
  have hn : 6*(t-s)*(t-s)≥0 := by
    have hsquare : (t-s)*(t-s) >= 0 := by
      by_cases hh : t-s >= 0
      · exact Rat.mul_nonneg hh hh
      · have hh2 : 0 <= -(t-s) := by grind
        have hprod := Rat.mul_nonneg hh2 hh2
        grind
    grind
  by_cases hh : (s + (t-s)/(1+6*s))*(1+6*t) - t*(1+6*s) ≥ 0
  · exact hh
  · have hneg : ((s+(t-s)/(1+6*s))*(1+6*t)-t*(1+6*s))*(1+6*s) < 0 := (Rat.mul_neg_iff_of_pos_right hpos).2 (by grind)
    grind

-- If the lower bound is not already stronger, the slack satisfies a quadratic.
theorem slack_quadratic (delta : Rat) (h : delta≥0)
    (hineq : (1/6-delta)*(3+6*delta)≤8*delta) :
    12*delta*delta+20*delta-1≥0 := by grind

theorem slack_rational (delta : Rat) (h : delta≥0)
    (hineq : 12*delta*delta+20*delta-1≥0) : delta≥48/1000 := by
  by_cases hn : delta >= 48/1000
  · exact hn
  · exfalso
    have hp : delta<48/1000 := by grind
    have hsq : delta*delta≤(48/1000:Rat)*(48/1000) := by
      have hprod : (48/1000-delta)*(48/1000+delta)≥0 := Rat.mul_nonneg (by grind) (by grind)
      grind
    grind

#print axioms centered_product_zero
#print axioms trace_overlap_exact
#print axioms min_deficit
#print axioms deficit_chord_scaled
#print axioms concavity_tangent
#print axioms slack_quadratic
#print axioms slack_rational
end MedialCubicLoad115
