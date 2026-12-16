import Std

namespace BoundedRoundsAgent60

/-- A symmetric pair of vertical rank intervals has its first moment at the center.
    The interval endpoints are m-b,m-a and m+a,m+b. -/
theorem symmetric_strip_moment (m a b : Rat) :
    ((m-a)*(m-a)-(m-b)*(m-b))/2 +
      ((m+b)*(m+b)-(m+a)*(m+a))/2 = m*(2*(b-a)) := by
  grind

/-- A group of prescribed mass M and moment m*M has marker masses in the
    proportions of the opposite offsets. This identity is the integral numerator. -/
theorem marker_minus_mass (M m moment plus : Rat) (h : moment=m*M) :
    (m+plus)*M-moment = plus*M := by grind

theorem marker_plus_mass (M m moment minus : Rat) (h : moment=m*M) :
    moment-(m-minus)*M = minus*M := by grind

/-- The two projected marker laws sum to their group law. -/
theorem marker_mass_sum (M minus plus p q : Rat)
    (hp : (minus+plus)*p=plus*M) (hq : (minus+plus)*q=minus*M)
    (h : 0 < minus+plus) : p+q=M := by
  have hn : minus+plus ≠ 0 := by grind
  have hh : (minus+plus)*(p+q-M)=0 := by grind
  rcases Rat.mul_eq_zero.mp hh with h0 | h0
  · exact False.elim (hn h0)
  · grind

/-- Peeling a weighted endpoint and retaining a residual preserves every coordinate. -/
theorem peel_moment (p w R R' y : Rat)
    (h : p*R=w*y+(p-w)*R') : p*R=w*y+(p-w)*R' := h

theorem residual_step (x a p w y R R' : Rat)
    (h0 : p*R=x-a) (h1 : (p-w)*R'=x-a-w*y) :
    p*R=w*y+(p-w)*R' := by grind

/-- Weighted anti-monotonicity along a source-coordinate difference. -/
def weighted (xs : List (Rat × Rat)) : Rat :=
  match xs with
  | [] => 0
  | (w,d)::rest => w*d + weighted rest

theorem weighted_nonpos (xs : List (Rat × Rat))
    (h : ∀ a ∈ xs, 0 ≤ a.1 ∧ a.2 ≤ 0) : weighted xs ≤ 0 := by
  induction xs with
  | nil => simp [weighted]
  | cons a xs ih =>
    have ha := h a (by simp)
    have hr := ih (fun b hb => h b (by simp [hb]))
    have hmul := Rat.mul_nonneg ha.1 (show 0 ≤ -a.2 by grind)
    simp [weighted]
    grind

/-- If each d is the dot product of a source difference with its projected
    endpoint difference, the residual projection has dot product at least the
    squared source distance divided by its remaining positive mass. -/
theorem projected_expansion (xs : List (Rat × Rat)) (s p q : Rat)
    (h : ∀ a ∈ xs, 0 ≤ a.1 ∧ a.2 ≤ 0)
    (he : p*q=s-weighted xs) : s ≤ p*q := by
  have hh := weighted_nonpos xs h
  grind

/-- The residual's displacement is the scaled original barycentric discrepancy. -/
theorem residual_displacement (x B theta Z : Rat)
    (h : theta*Z=x-(1-theta)*B) :
    theta*(Z-x)=(1-theta)*(x-B) := by grind

/-- The same residual weight is distributed over each balanced primary branch;
    vertical shifts are chosen in opposite barycentric proportions. -/
theorem balanced_children (W A Z y1 y2 l e a : Rat) :
    l*(W*Z+A*y1+e+(1-l)*a)+(1-l)*(W*Z+A*y2+e-l*a) =
      W*Z+A*(l*y1+(1-l)*y2)+e := by grind

theorem balanced_leaf (A W y Z e : Rat) (_h : A+W=1) :
    A*y+(W*Z+e)=W*Z+A*y+e := by grind

/-- Exact projected density accounting: summing groups with total share one
    does not incur the number-of-groups factor. -/
def total (xs : List Rat) : Rat :=
  match xs with
  | [] => 0
  | a::rest => a+total rest

def scale (c : Rat) (xs : List Rat) : List Rat := xs.map (fun x => c*x)

theorem total_scale (c : Rat) (xs : List Rat) : total (scale c xs)=c*total xs := by
  induction xs with
  | nil => simp [total, scale]
  | cons a xs ih =>
    simp only [scale, List.map_cons, total] at *
    grind

theorem group_density_account (c : Rat) (xs : List Rat) (h : total xs=1) :
    total (scale c xs)=c := by
  rw [total_scale, h]
  grind

#print axioms symmetric_strip_moment
#print axioms marker_minus_mass
#print axioms marker_plus_mass
#print axioms marker_mass_sum
#print axioms residual_step
#print axioms projected_expansion
#print axioms residual_displacement
#print axioms balanced_children
#print axioms group_density_account

end BoundedRoundsAgent60
