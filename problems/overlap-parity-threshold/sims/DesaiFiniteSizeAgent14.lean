import Std

/-! Independent finite algebra for the Desai Q17.4 review and the new
second-order sparse-window expansion.  The variables of `bonferroni3`
are the actual factors 0 <= j/k <= 1 in the hypergeometric factorial
moment, with every j/k included twice in its numerator.  This file does
not formalize the permutation model, exponential analysis, or limits. -/
namespace DesaiFiniteSizeAgent14

def pcomp (xs : List Rat) : Rat := (xs.map (fun x => 1-x)).prod

def e2 : List Rat → Rat
  | [] => 0
  | x :: xs => x * xs.sum + e2 xs

def e3 : List Rat → Rat
  | [] => 0
  | x :: xs => x * e2 xs + e3 xs

/-- The first three elementary symmetric sums are nonnegative. -/
theorem sums_nonneg (xs : List Rat) (h : ∀ x ∈ xs, 0 ≤ x) :
    0 ≤ xs.sum ∧ 0 ≤ e2 xs ∧ 0 ≤ e3 xs := by
  induction xs with
  | nil => simp [e2, e3]
  | cons x xs ih =>
    have hx := h x (by simp)
    obtain ⟨hs, h2, h3⟩ := ih (fun y hy => h y (by simp [hy]))
    simp only [List.sum_cons, e2, e3]
    exact ⟨Rat.add_nonneg hx hs,
      Rat.add_nonneg (Rat.mul_nonneg hx hs) h2,
      Rat.add_nonneg (Rat.mul_nonneg hx h2) h3⟩

/-- Exact Bonferroni truncations through third order, with no smallness
assumption on the total sum, including factors equal to 1. -/
theorem bonferroni3 (xs : List Rat) (h : ∀ x ∈ xs, 0 ≤ x ∧ x ≤ 1) :
    0 ≤ pcomp xs ∧ pcomp xs ≤ 1 ∧
    1 - xs.sum ≤ pcomp xs ∧
    pcomp xs ≤ 1 - xs.sum + e2 xs ∧
    1 - xs.sum + e2 xs - e3 xs ≤ pcomp xs := by
  induction xs with
  | nil => simp [pcomp, e2, e3]; decide +kernel
  | cons x xs ih =>
    obtain ⟨hx0, hx1⟩ := h x (by simp)
    have ht : ∀ y ∈ xs, 0 ≤ y ∧ y ≤ 1 := fun y hy => h y (by simp [hy])
    obtain ⟨hp0, hp1, hlo, hup, hlo3⟩ := ih ht
    obtain ⟨hs, h2, h3⟩ := sums_nonneg xs (fun y hy => (ht y hy).1)
    have hy : 0 ≤ 1-x := by grind
    have hpos := Rat.mul_nonneg hy hp0
    have hone := Rat.mul_le_mul_of_nonneg_left hp1 hy
    have hlow := Rat.mul_le_mul_of_nonneg_left hlo hy
    have hupp := Rat.mul_le_mul_of_nonneg_left hup hy
    have hlow3 := Rat.mul_le_mul_of_nonneg_left hlo3 hy
    have hxs := Rat.mul_nonneg hx0 hs
    have hx2 := Rat.mul_nonneg hx0 h2
    have hx3 := Rat.mul_nonneg hx0 h3
    have i1 : (1-x)*(1-xs.sum) = 1-(x+xs.sum)+x*xs.sum := by grind
    have i2 : (1-x)*(1-xs.sum+e2 xs) =
        1-(x+xs.sum)+(x*xs.sum+e2 xs)-x*e2 xs := by grind
    have i3 : (1-x)*(1-xs.sum+e2 xs-e3 xs) =
        1-(x+xs.sum)+(x*xs.sum+e2 xs)-(x*e2 xs+e3 xs)+x*e3 xs := by grind
    change 0 ≤ (1-x)*pcomp xs ∧ (1-x)*pcomp xs ≤ 1 ∧
      1-(x+xs.sum) ≤ (1-x)*pcomp xs ∧
      (1-x)*pcomp xs ≤ 1-(x+xs.sum)+(x*xs.sum+e2 xs) ∧
      1-(x+xs.sum)+(x*xs.sum+e2 xs)-(x*e2 xs+e3 xs) ≤ (1-x)*pcomp xs
    rw [i1] at hlow
    rw [i2] at hupp
    rw [i3] at hlow3
    exact ⟨hpos, by grind, by grind, by grind, by grind⟩

/-- The second elementary symmetric sum can be obtained from the square
of the first sum without any division or analytic assumption. -/
theorem e2_square (xs : List Rat) :
    2 * e2 xs = xs.sum^2 - (xs.map (fun x => x^2)).sum := by
  induction xs with
  | nil => simp [e2]; decide +kernel
  | cons x xs ih =>
    simp only [e2, List.sum_cons, List.map_cons]
    grind

/-- A universal bound on the magnitude of the third-order remainder. -/
theorem e2_e3_bounds (xs : List Rat) (h : ∀ x ∈ xs, 0 ≤ x) :
    2 * e2 xs ≤ xs.sum^2 ∧ 6 * e3 xs ≤ xs.sum^3 := by
  induction xs with
  | nil => simp [e2,e3]; decide +kernel
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht : ∀ y ∈ xs, 0 ≤ y := fun y hy => h y (by simp [hy])
    obtain ⟨hs, _, _⟩ := sums_nonneg xs ht
    obtain ⟨h2,h3⟩ := ih ht
    have hx2 := Rat.mul_nonneg hx hx
    have hx3 := Rat.mul_nonneg hx2 hx
    have hxs := Rat.mul_nonneg hx2 hs
    have hm := Rat.mul_le_mul_of_nonneg_left h2 hx
    have i2 : (x+xs.sum)^2 = x^2+2*x*xs.sum+xs.sum^2 := by grind
    have i3 : (x+xs.sum)^3 = x^3+3*x^2*xs.sum+3*x*xs.sum^2+xs.sum^3 := by grind
    change 2*(x*xs.sum+e2 xs) ≤ (x+xs.sum)^2 ∧
      6*(x*e2 xs+e3 xs) ≤ (x+xs.sum)^3
    rw [i2,i3]
    constructor <;> grind

/-- Exact remainder interval for the second-order hypergeometric numerator
expansion; the upper end is the sum of all unordered pairs. -/
theorem product_second_order (xs : List Rat) (h : ∀ x ∈ xs, 0 ≤ x ∧ x ≤ 1) :
    0 ≤ (1-xs.sum+e2 xs)-pcomp xs ∧
    6*((1-xs.sum+e2 xs)-pcomp xs) ≤ xs.sum^3 := by
  obtain ⟨_,_,_,hu,hl⟩ := bonferroni3 xs h
  have h3 := (e2_e3_bounds xs (fun x hx => (h x hx).1)).2
  constructor <;> grind

/-- Falling-factorial reduction of the second-order coefficient in
(k)_r^2/(n)_r, with n=k^2/mu.  Here A=r(r-1), B=sum(j^2).
The statement is an exact polynomial identity for rational r, mu. -/
theorem factorial_second_order (r mu : Rat) :
    (r*(r-1))^2/2 - r*(r-1)*(2*r-1)/6 + mu*r*(r-1)/2 =
      r*(r-1)*(r-2)*(r-3)/2 + 5*r*(r-1)*(r-2)/3 +
      (1+mu)*r*(r-1)/2 := by grind

/-- Independent coefficient calculation for the exact source's Xi(k,m).
After dividing C by (m-1)(m+2) and clearing m(m+1)(m+2). -/
theorem source_weight (k m : Rat) :
    m*m*(m+1)+2*(k-m)*(k-m-1)*m+2*(k-m)*(m+k)*(m+1) =
    m*m*(m+1)+k*(k-m)*(4*m+2) := by grind

/-- The full denominator-cleared partial-fraction expansion used in the
signed integral, not just its leading k^2 term. -/
theorem full_partial_fraction (k m : Rat) :
    m*m*(m+1)+k*(k-m)*(4*m+2) =
      m*(m+1)*(m+2)+k*k*(m+1)*(m+2)+
      2*k*(k+1)*m*(m+2)-(3*k*k+6*k+2)*m*(m+1) := by grind

/-- The sparse weight for the first nonzero factorial moment is positive
and at least k^2/8 for every k >= 2. -/
theorem weight_two_lower (k : Rat) (hk : 2 ≤ k) :
    k*k/8 ≤ 1/2+5*k*(k-2)/12 := by
  have h := Rat.mul_nonneg (show 0 ≤ k-2 by grind) (show 0 ≤ 7*k-6 by grind)
  have he : 24*(1/2+5*k*(k-2)/12-k*k/8)=(k-2)*(7*k-6) := by grind
  grind

/-- The strict negative upper bound for the log-second derivative of the
limiting maximum profile on its critical interval [3/2,3], once the
variance is bounded by 1/4. -/
theorem profile_curvature (mu v : Rat) (hm : 3/2 ≤ mu) (hm' : mu ≤ 3) (hv : v ≤ 1/4) :
    mu*mu*v-3 ≤ -(3/4) := by
  have hp : 0 ≤ mu := by grind
  have hm2 := Rat.mul_le_mul_of_nonneg_left hm' hp
  have hm3 := Rat.mul_le_mul_of_nonneg_right hm' (show (0:Rat) ≤ 3 by decide)
  have hv' := Rat.mul_le_mul_of_nonneg_left hv (Rat.mul_nonneg hp hp)
  grind

#print axioms bonferroni3
#print axioms e2_square
#print axioms e2_e3_bounds
#print axioms product_second_order
#print axioms factorial_second_order
#print axioms source_weight
#print axioms full_partial_fraction
#print axioms weight_two_lower
#print axioms profile_curvature
end DesaiFiniteSizeAgent14
