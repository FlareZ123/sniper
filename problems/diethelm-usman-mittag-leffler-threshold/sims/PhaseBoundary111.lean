import Std
open Lean.Grind Std
set_option warningAsError true

namespace PhaseBoundary111

variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

-- The real-variable proof supplies x = u^alpha, r = u0^alpha,
-- and a = -b*r. Here we verify the density sign-change multiplier.
theorem sign_change_low (a b u u0 x r : R) (hb : b < 0)
    (hr : a + b*r = 0) (hu : u < u0) (hx : x < r) :
    0 < (u0-u)*(a+b*x) := by
  have h1 : 0 < u0-u := by grind
  have h2 : 0 < r-x := by grind
  have h3 : 0 < -b := by grind
  have h4 : 0 < (-b)*(r-x) := OrderedRing.mul_pos h3 h2
  have he : a+b*x = (-b)*(r-x) := by grind
  rw [he]
  exact OrderedRing.mul_pos h1 h4

theorem sign_change_high (a b u u0 x r : R) (hb : b < 0)
    (hr : a+b*r = 0) (hu : u0 < u) (hx : r < x) :
    0 < (u0-u)*(a+b*x) := by
  have h1 : 0 < u-u0 := by grind
  have h2 : 0 < x-r := by grind
  have h3 : 0 < -b := by grind
  have h4 : 0 < (-b)*(x-r) := OrderedRing.mul_pos h3 h2
  have he : (u0-u)*(a+b*x) = (u-u0)*((-b)*(x-r)) := by grind
  rw [he]
  exact OrderedRing.mul_pos h1 h4

def forced (c f0 f1 f2 : R) : R := f2 - 2*c*f1 + f0

def forcedDeriv (c f1 f2 f3 : R) : R := f3 - 2*c*f2 + f1

-- At a zero with F'=F''=0, the forcing is zero and its
-- derivative is exactly F'''. A strict signed moment excludes order >=4.
theorem no_order_four (c u0 f0 f1 f2 f3 : R)
    (h : 0 < forcedDeriv c f1 f2 f3 + u0*forced c f0 f1 f2)
    (h0 : f0 = 0) (h1 : f1 = 0) (h2 : f2 = 0) : 0 < f3 := by
  simp only [forcedDeriv, forced, h0, h1, h2] at h
  grind

theorem no_order_four_reverse (c u0 f0 f1 f2 f3 : R)
    (h : forcedDeriv c f1 f2 f3 + u0*forced c f0 f1 f2 < 0)
    (h0 : f0 = 0) (h1 : f1 = 0) (h2 : f2 = 0) : f3 < 0 := by
  simp only [forcedDeriv, forced, h0, h1, h2] at h
  grind

-- At a nonnegative analytic zero: f1=0, f2>=0, and f2=0 implies f3=0.
-- The signed forcing condition then gives exact positive curvature.
theorem boundary_double (c u0 f0 f1 f2 f3 : R)
    (h : 0 < forcedDeriv c f1 f2 f3 + u0*forced c f0 f1 f2)
    (h0 : f0 = 0) (h1 : f1 = 0) (h2 : 0 ≤ f2) (h3 : f2 = 0 → f3 = 0) :
    0 < f2 := by
  by_cases hz : f2 = 0
  · have hp := no_order_four c u0 f0 f1 f2 f3 h h0 h1 hz
    have := h3 hz
    grind
  · grind

theorem positive_forcing_curvature (c f0 f1 f2 : R)
    (h : 0 < forced c f0 f1 f2) (h0 : f0 = 0) (h1 : f1 = 0) : 0 < f2 := by
  simp only [forced, h0, h1] at h
  grind

-- Exact rational comparisons in the independently reviewed beta=2 tail.
theorem lower_cut_constant : (4232 : Nat) < 4*1155 := by decide

theorem exp_partial_sum : (20 : Nat)*4480 < 89641 := by decide

theorem power_cut : (8 : Nat)^3 * 4^5 < 15^5 := by decide

theorem sqrt_cut : (2 : Nat) * 16^2 < 23^2 := by decide

theorem tail_power_cut : (22 : Nat)^2 < 8^3 := by decide

-- Convex combinations used by Bernstein control-point evaluation.
theorem convex_step (x y t : R) (hx : 0 < x) (hy : 0 < y)
    (ht0 : 0 ≤ t) (ht1 : t ≤ 1) : 0 < (1-t)*x + t*y := by
  have hnon : 0 ≤ 1-t := by grind
  by_cases hz : t = 0
  · rw [hz]; grind
  · have hpos : 0 < t := by grind
    have hxy := OrderedRing.mul_pos hpos hy
    have hxx := OrderedRing.mul_nonneg hnon (show 0 ≤ x from by grind)
    grind

-- All entries of a de Casteljau level remain strictly positive.
def level (t : R) : List R → List R
  | x :: y :: xs => ((1-t)*x + t*y) :: level t (y :: xs)
  | _ => []

theorem positive_level (t : R) (ht0 : 0 ≤ t) (ht1 : t ≤ 1)
    (xs : List R) (h : ∀ x ∈ xs, 0 < x) : ∀ x ∈ level t xs, 0 < x := by
  induction xs with
  | nil => simp [level]
  | cons a xs ih =>
    cases xs with
    | nil => simp [level]
    | cons b ys =>
      intro x hx
      simp only [level, List.mem_cons] at hx
      rcases hx with rfl | hx
      · exact convex_step a b t (h a (by simp)) (h b (by simp)) ht0 ht1
      · exact ih (fun z hz => h z (by simp [hz])) x hx

def levels (t : R) : Nat → List R → List R
  | 0, xs => xs
  | n+1, xs => levels t n (level t xs)

theorem positive_levels (t : R) (ht0 : 0 ≤ t) (ht1 : t ≤ 1)
    (n : Nat) (xs : List R) (h : ∀ x ∈ xs, 0 < x) :
    ∀ x ∈ levels t n xs, 0 < x := by
  induction n generalizing xs with
  | zero => exact h
  | succ n ih => exact ih (level t xs) (positive_level t ht0 ht1 xs h)

-- Rational inequalities in the a=7/5 uniform positive-tail proof.
theorem phase_tail_small_power : (16 : Nat)^5 < 8^7 := by decide
theorem phase_tail_xcut : (12 : Nat)^7 < 34^5 := by decide
theorem phase_tail_big_power : (12 : Nat)^4 < 8^5 := by decide
theorem phase_tail_positive : (28611 : Nat) < 12*2450 := by decide
theorem phase_tail_negative : (9319 : Nat) < 2*6048 := by decide
theorem phase_tail_exp : (24 : Nat)*8 < 20^2 := by decide

#print axioms sign_change_low
#print axioms sign_change_high
#print axioms no_order_four
#print axioms no_order_four_reverse
#print axioms boundary_double
#print axioms positive_forcing_curvature
#print axioms lower_cut_constant
#print axioms exp_partial_sum
#print axioms power_cut
#print axioms sqrt_cut
#print axioms tail_power_cut
#print axioms convex_step
#print axioms positive_level
#print axioms positive_levels
#print axioms phase_tail_small_power
#print axioms phase_tail_xcut
#print axioms phase_tail_big_power
#print axioms phase_tail_positive
#print axioms phase_tail_negative
#print axioms phase_tail_exp
end PhaseBoundary111
