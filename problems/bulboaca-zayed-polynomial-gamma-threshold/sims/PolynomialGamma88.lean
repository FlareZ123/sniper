import Std

/-! Exact algebraic core for Bulboacă–Zayed's polynomial-Gamma problem.
`Rat` is used for symbolic algebra, with no numerical special-function assumptions.
The manuscript lifts the displayed algebraic identities to the real numbers and
uses classical digamma calculus. -/
namespace PolynomialGamma88

-- The endpoint polynomial bound, uniformly in the degree.
theorem base_aux (x : Rat) (hx : 0 ≤ x) (n : Nat) :
    0 ≤ ((n : Rat)+1)*x^(n+2)-((n : Rat)+2)*x^(n+1)+1 := by
  induction n with
  | zero =>
    have h : 0 ≤ (x-1)^2 := by
      rcases (Rat.le_total : (1 : Rat) ≤ x ∨ x ≤ 1) with h | h
      · exact Rat.pow_nonneg (by grind)
      · have hh : 0 ≤ 1-x := by grind
        have hp := Rat.mul_nonneg hh hh
        grind
    grind [Rat.pow_succ]
  | succ n ih =>
    have h : 0 ≤ (x-1)*(x-1) := by
      rcases (Rat.le_total : (1 : Rat) ≤ x ∨ x ≤ 1) with h | h
      · exact Rat.mul_nonneg (by grind) (by grind)
      · have hh : 0 ≤ 1-x := by grind
        have hp := Rat.mul_nonneg hh hh
        grind
    have hp : 0 ≤ x^(n+1) := Rat.pow_nonneg hx
    have hn : 0 ≤ (n : Rat)+2 := by grind
    have hprod := Rat.mul_nonneg (Rat.mul_nonneg hn hp) h
    simp only [Rat.pow_succ] at *
    grind

-- Sharp degree-only bound for the monic constant-one base.
theorem base_bound (x : Rat) (hx : 0 ≤ x) (n : Nat) :
    ((n : Rat)+2)*x^(n+1) ≤ ((n : Rat)+1)*(x^(n+2)+1) := by
  have h := base_aux x hx n
  have hn : 0 ≤ (n : Rat) := Rat.natCast_nonneg
  grind

-- A list of extra monomials, coefficient followed by degree.
abbrev Terms := List (Rat × Nat)
def eval (x : Rat) (ts : Terms) : Rat :=
  (ts.map (fun p => p.1*x^p.2)).sum

def deriv (x : Rat) (ts : Terms) : Rat :=
  (ts.map (fun p => p.1*(p.2 : Rat)*x^(p.2-1))).sum

theorem term_bound (x c : Rat) (k n : Nat) (hx : 1 ≤ x) (hc : 0 ≤ c)
    (hk : k ≤ n+1) : c*(k : Rat)*x^(k-1) ≤ ((n : Rat)+1)*c*x^k := by
  cases k with
  | zero =>
    have hn : 0 ≤ (n : Rat) := Rat.natCast_nonneg
    have hp := Rat.mul_nonneg (show 0 ≤ (n : Rat)+1 by grind) hc
    grind
  | succ k =>
    have hk' : (k : Rat)+1 ≤ (n : Rat)+1 := by
      have hh := Rat.natCast_le_natCast.mpr hk
      grind
    have hx0 : 0 ≤ x := by grind
    have hpow : 0 ≤ x^k := Rat.pow_nonneg hx0
    have hcoef := Rat.mul_nonneg hc hpow
    have hdiff := Rat.mul_nonneg (show 0 ≤ (n : Rat)+1-((k : Rat)+1) by grind) hcoef
    have hnext := Rat.mul_nonneg (show 0 ≤ x-1 by grind) (Rat.mul_nonneg (show 0 ≤ (n : Rat)+1 by grind) hcoef)
    simp only [Nat.succ_sub_one, Rat.pow_succ]
    grind

theorem extra_bound (x : Rat) (n : Nat) (ts : Terms) (hx : 1 ≤ x)
    (ht : ∀ p ∈ ts, 0 ≤ p.1 ∧ p.2 ≤ n+1) :
    deriv x ts ≤ ((n : Rat)+1)*eval x ts := by
  induction ts with
  | nil => simp [eval, deriv]
  | cons p ts ih =>
    have hp := ht p (by simp)
    have h1 := term_bound x p.1 p.2 n hx hp.1 hp.2
    have h2 := ih (fun q hq => ht q (by simp [hq]))
    simp only [deriv, eval, List.map_cons, List.sum_cons] at *
    grind

def poly (x : Rat) (n : Nat) (ts : Terms) : Rat := x^(n+2)+1+eval x ts

def polyDeriv (x : Rat) (n : Nat) (ts : Terms) : Rat := ((n : Rat)+2)*x^(n+1)+deriv x ts

theorem uniform_bound (x : Rat) (n : Nat) (ts : Terms) (hx : 1 ≤ x)
    (ht : ∀ p ∈ ts, 0 ≤ p.1 ∧ p.2 ≤ n+1) :
    polyDeriv x n ts ≤ ((n : Rat)+1)*poly x n ts := by
  have h1 := base_bound x (show 0 ≤ x by grind) n
  have h2 := extra_bound x n ts hx ht
  unfold poly polyDeriv
  grind

-- Positivity of the actual polynomial evaluation, including arbitrary lists
-- of intermediate coefficients.
theorem eval_nonneg (x : Rat) (ts : Terms) (hx : 0 ≤ x)
    (ht : ∀ p ∈ ts, 0 ≤ p.1) : 0 ≤ eval x ts := by
  induction ts with
  | nil => simp [eval]
  | cons p ts ih =>
    have hp := Rat.mul_nonneg (ht p (by simp)) (Rat.pow_nonneg (n := p.2) hx)
    have h2 := ih (fun q hq => ht q (by simp [hq]))
    simp only [eval, List.map_cons, List.sum_cons] at *
    exact Rat.add_nonneg hp h2

theorem poly_positive (x : Rat) (n : Nat) (ts : Terms) (hx : 1 ≤ x)
    (ht : ∀ p ∈ ts, 0 ≤ p.1 ∧ p.2 ≤ n+1) : 0 < poly x n ts := by
  have hx0 : 0 ≤ x := by grind
  have h := eval_nonneg x ts hx0 (fun p hp => (ht p hp).1)
  have hpow : 0 ≤ x^(n+2) := Rat.pow_nonneg hx0
  unfold poly
  grind

theorem one_pow88 (n : Nat) : (1 : Rat)^n = 1 := by
  induction n with
  | zero => rfl
  | succ n ih => rw [Rat.pow_succ, ih]; grind

-- At x=1 every intermediate exponent is at least 1, so the
-- degree>=3 lower endpoint of the coefficient-specific spectrum is strict.
theorem extra_endpoint_lower (ts : Terms)
    (ht : ∀ p ∈ ts, 0 ≤ p.1 ∧ 1 ≤ p.2) : eval 1 ts ≤ deriv 1 ts := by
  induction ts with
  | nil => simp [eval, deriv]
  | cons p ts ih =>
    have hp := ht p (by simp)
    have hk : (1 : Rat) ≤ (p.2 : Rat) := Rat.natCast_le_natCast.mpr hp.2
    have h1 := Rat.mul_nonneg hp.1 (show 0 ≤ (p.2 : Rat)-1 by grind)
    have h2 := ih (fun q hq => ht q (by simp [hq]))
    simp [eval, deriv, one_pow88] at *
    grind

theorem endpoint_lower_strict (n : Nat) (ts : Terms) (hn : 1 ≤ n)
    (ht : ∀ p ∈ ts, 0 ≤ p.1 ∧ 1 ≤ p.2) : poly 1 n ts < polyDeriv 1 n ts := by
  have h := extra_endpoint_lower ts ht
  have hn' : (1 : Rat) ≤ (n : Rat) := Rat.natCast_le_natCast.mpr hn
  simp [poly, polyDeriv, one_pow88]
  grind

theorem endpoint_upper_strict (n : Nat) (ts : Terms) (hn : 1 ≤ n)
    (ht : ∀ p ∈ ts, 0 ≤ p.1 ∧ p.2 ≤ n+1) :
    polyDeriv 1 n ts < ((n : Rat)+1)*poly 1 n ts := by
  have h := extra_bound 1 n ts (by decide) ht
  have hn' : (1 : Rat) ≤ (n : Rat) := Rat.natCast_le_natCast.mpr hn
  simp [poly, polyDeriv, one_pow88]
  grind

-- Degree one has its separate optimal bound 1/2.
theorem degree_one_bound (x : Rat) (hx : 1 ≤ x) : (2 : Rat) ≤ x+1 := by grind

-- Sharpness via the single middle term A*x^(m-1).
-- For any b < n+1 choose A satisfying the last hypothesis.
theorem sharpness (n : Nat) (b A : Rat)
    (_hA : 0 ≤ A) (_hgap : b < (n : Rat)+1)
    (hlarge : 2*b-((n : Rat)+2) < ((n : Rat)+1-b)*A) :
    b*(2+A) < (n : Rat)+2+((n : Rat)+1)*A := by grind

-- Strictly positive real-coefficient quadratic counterexample; all identities
-- hold over any ordered field, verified here over Rat.
def badPoly (t x : Rat) : Rat := (x-1)*(x-1)+t*t*x

def badDeriv (t x : Rat) : Rat := 2*(x-1)+t*t

theorem bad_positive (t x : Rat) (ht : 0 < t) (hx : 1 ≤ x) : 0 < badPoly t x := by
  have h1 := Rat.mul_pos ht ht
  have h2 := Rat.mul_pos h1 (show 0 < x by grind)
  have h3 := Rat.mul_nonneg (show 0 ≤ x-1 by grind) (show 0 ≤ x-1 by grind)
  unfold badPoly
  grind

theorem bad_exact_logderiv (t : Rat) : t*badDeriv t (1+t) = badPoly t (1+t) := by
  unfold badDeriv badPoly
  grind

theorem bad_coeff_form (t x : Rat) : badPoly t x = x*x+(t*t-2)*x+1 := by
  unfold badPoly
  grind

-- The variance upper bound (m-1)^2/4 for logarithmic curvature.
theorem variance_bound (m mu nu : Rat) (hnu : nu ≤ m*mu) :
    4*(nu-mu*mu-mu) ≤ (m-1)*(m-1) := by
  have h : 0 ≤ (2*mu-(m-1))*(2*mu-(m-1)) := by
    rcases (Rat.le_total : (0 : Rat) ≤ 2*mu-(m-1) ∨ 2*mu-(m-1) ≤ 0) with hp | hn
    · exact Rat.mul_nonneg hp hp
    · have hp : 0 ≤ (m-1)-2*mu := by grind
      have h := Rat.mul_nonneg hp hp
      grind
  grind

-- For x^m+1, the endpoint slope m(m-2)/4 beats the trigamma
-- upper bound 2*zeta(2) - (1+1/4+1/9) < 2 when m >= 4.
theorem slope_gap (m z : Rat) (hm : 4 ≤ m) (hz : z < 5/3) :
    4*(2*z-(1+1/4+1/9)) < m*(m-2) := by
  have h := Rat.mul_nonneg (show 0 ≤ m-4 by grind) (show 0 ≤ m+2 by grind)
  grind

#print axioms base_aux
#print axioms uniform_bound
#print axioms poly_positive
#print axioms endpoint_lower_strict
#print axioms endpoint_upper_strict
#print axioms degree_one_bound
#print axioms sharpness
#print axioms bad_positive
#print axioms bad_exact_logderiv
#print axioms bad_coeff_form
#print axioms variance_bound
#print axioms slope_gap
end PolynomialGamma88
