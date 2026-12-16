import Std

namespace DefectTrace60

-- The numerator of the conjugate-pair contribution to -Im(f'/f)/(2y).
theorem pair_sign (d y v : Rat) (h : v*v < d*d+y*y) :
    0 < d*d+y*y-v*v := by grind

-- Each edge of a backward Jensen-disk trace spends squared height.
def energy (xs : List Rat) : Rat := (xs.map (fun x => x*x)).sum

inductive Trace : Rat → List Rat → Rat → Prop where
  | nil (h : Rat) : Trace h [] h
  | cons {h b k dx : Rat} {xs : List Rat}
      (step : dx*dx+b*b ≤ h*h) (tail : Trace b xs k) :
      Trace h (dx::xs) k

theorem trace_energy {h k : Rat} {xs : List Rat}
    (tr : Trace h xs k) : energy xs + k*k ≤ h*h := by
  induction tr with
  | nil => simp [energy]; grind
  | cons step tail ih => simp [energy] at *; grind

theorem sq_nonneg (x : Rat) : 0 ≤ x*x := by
  by_cases hx : 0 ≤ x
  · exact Rat.mul_nonneg hx hx
  · have hh : 0 ≤ -x := by grind
    have hp := Rat.mul_nonneg hh hh
    grind

theorem cauchy_step (n x s e : Rat) (hn : 0 < n)
    (ih : s*s ≤ n*e) : (x+s)*(x+s) ≤ (n+1)*(x*x+e) := by
  have hs := sq_nonneg (n*x-s)
  have hp : 0 ≤ (n+1)*(n*e-s*s) := Rat.mul_nonneg (by grind) (by grind)
  have hh : n*((x+s)*(x+s)) ≤ n*((n+1)*(x*x+e)) := by grind
  exact Rat.le_of_mul_le_mul_left hh hn

theorem finite_cauchy (xs : List Rat) :
    xs.sum * xs.sum ≤ (xs.length : Rat) * energy xs := by
  induction xs with
  | nil => simp [energy]
  | cons x xs ih =>
    cases xs with
    | nil => simp [energy]; grind
    | cons a as =>
      have hn : 0 < (((a::as).length : Nat) : Rat) := by simp; grind
      have hh := cauchy_step ((a::as).length : Rat) x (a::as).sum (energy (a::as)) hn ih
      simp only [List.sum_cons, List.length_cons, Rat.natCast_add, energy, List.map_cons] at hh ⊢
      exact hh

theorem trace_displacement {h k : Rat} {xs : List Rat}
    (tr : Trace h xs k) :
    xs.sum*xs.sum ≤ (xs.length : Rat)*(h*h-k*k) := by
  have he := trace_energy tr
  have hc := finite_cauchy xs
  have hl : 0 ≤ (xs.length : Rat) := by grind
  have hp := Rat.mul_nonneg hl (show 0 ≤ h*h-k*k-energy xs by grind)
  grind

-- A trace over n edges stays in the original disk height budget times sqrt(n).
theorem trace_initial_height_bound {h k : Rat} {xs : List Rat}
    (tr : Trace h xs k) : xs.sum*xs.sum ≤ (xs.length : Rat)*(h*h) := by
  have hb := trace_displacement tr
  have hp : 0 ≤ k*k := sq_nonneg _
  have hl : 0 ≤ (xs.length : Rat) := by grind
  have hm := Rat.mul_nonneg hl hp
  grind

#print axioms pair_sign
#print axioms trace_energy
#print axioms finite_cauchy
#print axioms trace_displacement
#print axioms trace_initial_height_bound

end DefectTrace60
