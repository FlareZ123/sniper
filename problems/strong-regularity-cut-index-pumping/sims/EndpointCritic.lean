import Std

/-! Rational core of the signed regular-graph construction. The manuscript
    supplies the real/graphon and spectral bridges; no imported axioms. -/
namespace EndpointCritic

theorem rotation_bounds (q : Rat) (hq : 3/5 ≤ q) (hq' : q ≤ 31/50) :
    1/25 ≤ 5-8*q ∧ 5-8*q ≤ 1/5 := by grind

/-- The first crossing of 1 in an arithmetic progression is within one step. -/
theorem first_cross (n : Nat) (f delta : Rat) (hf : f < 1)
    (_hd : 0 < delta) (hn : 1 ≤ f+(n:Rat)*delta) :
    ∃ j : Nat, j ≤ n ∧ 1 ≤ f+(j:Rat)*delta ∧ f+(j:Rat)*delta < 1+delta := by
  induction n with
  | zero => simp at hn; grind
  | succ n ih =>
    by_cases h : 1 ≤ f+(n:Rat)*delta
    · obtain ⟨j,hj,h1,h2⟩ := ih h
      exact ⟨j, by omega, h1, h2⟩
    · refine ⟨n+1, by omega, hn, ?_⟩
      simp [Rat.natCast_add]
      grind

/-- At most 25 rotations by 5-8q suffice, so at most 100 signed pairs
    per label are needed, uniformly even at the feasibility endpoint. -/
theorem bounded_rotation (q f : Rat) (hq : 3/5 ≤ q) (hq' : q ≤ 31/50)
    (hf0 : 0 ≤ f) (hf1 : f < 1) :
    ∃ j : Nat, j ≤ 25 ∧ 0 ≤ f+(j:Rat)*(5-8*q)-1 ∧
      f+(j:Rat)*(5-8*q)-1 < 1/5 := by
  obtain ⟨hlo,hhi⟩ := rotation_bounds q hq hq'
  have hd : 0 < 5-8*q := by grind
  have hn : 1 ≤ f+(25:Rat)*(5-8*q) := by grind
  obtain ⟨j,hj,h1,h2⟩ := first_cross 25 f (5-8*q) hf1 hd (by simpa using hn)
  exact ⟨j,hj,by grind,by grind⟩

theorem rotated_fraction (q d z j f : Rat) (h : q*d=z+f) :
    q*(d-8*j) = (z-5*j+1) + (f+j*(5-8*q)-1) := by grind

/-- The two-by-two edge kernel and its complementary version have equal
    absolute witness discrepancy, with row/column and centered coefficients. -/
theorem centered_expansion (q t x y : Rat) :
    x*y+t*(1-x)*(1-y) = q*q+t*(1-q)*(1-q)+
      (q-t*(1-q))*((x-q)+(y-q))+(1+t)*(x-q)*(y-q) := by grind

theorem witness_and_coeff (e q eta mu t : Rat)
    (he : 3/5 ≤ e) (hq : e < q) (hq' : q ≤ 31/50)
    (heta : 0 < eta) (hm : mu=1-e-eta) (hfit : q*q ≤ mu)
    (ht : t*(1-q)*(1-q)=mu-q*q) :
    0 ≤ t ∧ t ≤ 1 ∧ e < 1-mu ∧ 0 < q-t*(1-q) ∧ q-t*(1-q) ≤ q := by
  have hpos : 0 < 1-q := by grind
  have hsq := Rat.mul_pos hpos hpos
  have h0 := Rat.le_of_mul_le_mul_right (show (0:Rat)*((1-q)*(1-q)) ≤ t*((1-q)*(1-q)) by grind) hsq
  have hz : 0 ≤ q-1/2 := by grind
  have hsq2 := Rat.mul_nonneg hz hz
  have h1 := Rat.le_of_mul_le_mul_right (show t*((1-q)*(1-q)) ≤ 1*((1-q)*(1-q)) by grind) hsq
  have h2 := Rat.mul_nonneg h0 (show 0 ≤ 1-q by grind)
  have ha : (q-t*(1-q))*(1-q)=q-mu := by grind
  have ha0 := Rat.lt_of_mul_lt_mul_right (show (0:Rat)*(1-q) < (q-t*(1-q))*(1-q) by grind) (show 0 ≤ 1-q by grind)
  grind

/-- Opposite-signed paired edges use the same coordinate, so both row
    residuals cancel identically, not merely in expectation. -/
theorem paired_cancel (a x q : Rat) : a*(x-q)-a*(x-q)=0 := by grind

/-- The residual of the diagonal correction cancels the last row defect.
    Here s = S-floor(Dq) is 0 or 1, and f is the fractional part of Dq. -/
theorem row_cancel (a f s low : Rat) (h : low=1-s) :
    a*(s-f)+a*(low-(1-f))=0 := by grind

theorem diagonal_feasible (a f h : Rat) (ha : 0 ≤ a) (ha' : a ≤ 31/50)
    (_hf : 0 ≤ f) (hf' : f ≤ 1/5) (hh : h*(1-f)=a) :
    0 ≤ h ∧ h ≤ 1 := by
  have hp : 0 < 1-f := by grind
  have h0 := Rat.le_of_mul_le_mul_right (show (0:Rat)*(1-f) ≤ h*(1-f) by grind) hp
  have h1 := Rat.le_of_mul_le_mul_right (show h*(1-f) ≤ 1*(1-f) by grind) hp
  grind

theorem diagonal_mean (a l h : Rat) (hh : h*l=a) : h*l*l=a*l := by grind
theorem diagonal_centered (a l h x y : Rat) (hh : h*l=a) :
    h*x*y = a*l+a*((x-l)+(y-l))+h*(x-l)*(y-l) := by grind

/-- Exact covariance equation for exchangeable Bernoulli coordinates with
    random total count; normalized Gram eigenvalues are derived in prose. -/
theorem covariance_spectrum (D v c : Rat) (h : v=1+(D-1)*c) :
    (D-1)*(1-c)=D-v := by grind

theorem covariance_bound (D v c : Rat) (hD : 1 < D) (hv0 : 0 ≤ v) (hv1 : v ≤ 1)
    (h : v=1+(D-1)*c) : 0 ≤ 1-c ∧ (D-1)*(1-c) ≤ D := by
  have hp : 0 < D-1 := by grind
  have h0 := Rat.le_of_mul_le_mul_right (show (0:Rat)*(D-1) ≤ (1-c)*(D-1) by grind) hp
  grind

theorem incidence_bound (d r D : Rat) (h : D=d-2*r) (_hr : 0 ≤ r) (hr' : r ≤ 100)
    (hD : 2 ≤ D) : D*D + 4*r*(D-1) ≤ (d+202)*(D-1) := by
  have hp := Rat.mul_nonneg (show 0 ≤ 100-r by grind) (show 0 ≤ D-1 by grind)
  have heq : (d+202)*(D-1) - (D*D+4*r*(D-1)) = 2*((100-r)*(D-1)) + (D-2) := by grind
  grind

#print axioms rotation_bounds
#print axioms first_cross
#print axioms bounded_rotation
#print axioms rotated_fraction
#print axioms centered_expansion
#print axioms witness_and_coeff
#print axioms paired_cancel
#print axioms row_cancel
#print axioms diagonal_feasible
#print axioms diagonal_mean
#print axioms diagonal_centered
#print axioms covariance_spectrum
#print axioms covariance_bound
#print axioms incidence_bound
end EndpointCritic
