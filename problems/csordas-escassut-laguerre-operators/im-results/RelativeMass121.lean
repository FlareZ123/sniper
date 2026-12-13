import Std

/-! Exact rational estimates for the relative regularized-mass stopping rule.
The analytic normalization, compactness, heat operator and root-count argument
are in the associated manuscript. All list statements are arbitrary length. -/
namespace RelativeMass121

/-- Regularized contribution with x=(Y*s/r)^2, s an unregularized slope. -/
def w (x : Rat) : Rat := x / (1 + x)

theorem weight_mul (x : Rat) (hx : 0 ≤ x) : w x * (1+x) = x := by
  have hd : 1+x ≠ 0 := by grind
  unfold w
  rw [Rat.div_def, Rat.mul_assoc, Rat.inv_mul_cancel (1+x) hd, Rat.mul_one]

theorem weight_nonnegative (x : Rat) (hx : 0 ≤ x) : 0 ≤ w x := by
  have hd : 0 < 1+x := by grind
  unfold w
  rw [Rat.div_def]
  exact Rat.mul_nonneg hx (Rat.le_of_lt (Rat.inv_pos.mpr hd))

theorem weight_comparison (x e : Rat) (hx : 0 ≤ x) (hxe : x ≤ e) :
    w x ≤ x ∧ x ≤ (1+e)*w x := by
  have hn := weight_nonnegative x hx
  have he := weight_mul x hx
  have h1 := Rat.mul_nonneg hn hx
  have h2 := Rat.mul_nonneg hn (show 0 ≤ e-x by grind)
  grind

/-- Unregularized mass is trapped between the regularized mass and its
    (1+epsilon) multiple, even for arbitrarily large finite heads/tails. -/
theorem sum_comparison (xs : List Rat) (e : Rat)
    (h : ∀ x ∈ xs, 0 ≤ x ∧ x ≤ e) :
    (xs.map w).sum ≤ xs.sum ∧ xs.sum ≤ (1+e)*(xs.map w).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht : ∀ y ∈ xs, 0 ≤ y ∧ y ≤ e := by
      intro y hy
      exact h y (by simp [hy])
    have hc := weight_comparison x e hx.1 hx.2
    have hs := ih ht
    simp only [List.map_cons, List.sum_cons]
    grind

/-- Cleared-denominator affine normalization identity at iY. The term
    -2*ell*x from the squared modulus is exactly cancelled by the anchor. -/
theorem anchored_numerator (x y ell Y : Rat) :
    ((x-ell)*(x-ell)+y*y)-(Y*Y+ell*ell)+2*ell*x =
      x*x+y*y-Y*Y := by grind

/-- A relative-mass stop controls the excess over a nondecreasing
    Gaussian baseline, without any bound on the number of exceptions. -/
theorem relative_stop (head tail base cap : Rat)
    (hh : 0 ≤ head) (hb : base ≤ tail) (hc : head+tail ≤ base+cap) :
    0 ≤ head+(tail-base) ∧ head+(tail-base) ≤ cap ∧
      head ≤ cap ∧ tail ≤ base+cap := by grind

theorem relative_endpoint (head tail base cap : Rat)
    (h : head+tail = base+cap) : head+(tail-base) = cap := by grind

/-- The new threshold k-1/2 is degree-safe and forces a nontrivial
    multiplicity drop at a terminal zero-Gaussian finite product. -/
theorem degree_safe (k j : Nat) (h : (j : Rat) ≤ (k : Rat)-1/2) : j < k := by
  by_cases hn : j < k
  · exact hn
  · have hj : k ≤ j := by omega
    have hr := Rat.natCast_le_natCast.mpr hj
    grind

theorem count_forced (k d : Nat) (h : (k : Rat)-1/2 ≤ (d : Rat)) : k ≤ d := by
  by_cases hn : k ≤ d
  · exact hn
  · have hd : d+1 ≤ k := by omega
    have hr := Rat.natCast_le_natCast.mpr hd
    grind

/-- Clear-denominator version of the compensating exponential's
    single-root shift bound |ell|/(Y^2+ell^2) <= 1/(2Y). -/
theorem single_shift (ell Y : Rat) : 2*Y*ell ≤ Y*Y+ell*ell := by
  have h : 0 ≤ (Y-ell)*(Y-ell) := by
    by_cases hn : 0 ≤ Y-ell
    · exact Rat.mul_nonneg hn hn
    · have hp : 0 ≤ ell-Y := by grind
      have hm := Rat.mul_nonneg hp hp
      grind
  grind

theorem opposite_shift (ell Y : Rat) : -2*Y*ell ≤ Y*Y+ell*ell := by
  have h := single_shift (-ell) Y
  grind

end RelativeMass121

#print axioms RelativeMass121.weight_mul
#print axioms RelativeMass121.weight_nonnegative
#print axioms RelativeMass121.weight_comparison
#print axioms RelativeMass121.sum_comparison
#print axioms RelativeMass121.anchored_numerator
#print axioms RelativeMass121.relative_stop
#print axioms RelativeMass121.relative_endpoint
#print axioms RelativeMass121.degree_safe
#print axioms RelativeMass121.count_forced
#print axioms RelativeMass121.single_shift
#print axioms RelativeMass121.opposite_shift
