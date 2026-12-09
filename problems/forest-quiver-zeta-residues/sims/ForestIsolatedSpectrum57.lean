import Std

namespace ForestIsolatedSpectrum57

/-- The order band is the strict condition B*g*v < t < (B+1)*g*v. -/
def Band (B g t v : Nat) : Prop :=
  B * g * v < t ∧ t < (B + 1) * g * v

/-- A positive integer band cannot contain denominators separated by factor two. -/
theorem band_no_double (B g t v w : Nat) (hB : 1 ≤ B)
    (hv : Band B g t v) (hw : Band B g t w) : ¬ 2*v ≤ w := by
  intro h
  have h1 := Nat.mul_le_mul_left (B*g) h
  have h2 := Nat.mul_le_mul_right (g*v) (show B+1 ≤ 2*B by omega)
  have heq : B*g*(2*v) = (2*B)*(g*v) := by
    simp [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]
  rw [heq] at h1
  have h3 : (B+1)*g*v ≤ B*g*w := by
    simpa [Nat.mul_assoc] using Nat.le_trans h2 h1
  exact Nat.not_lt_of_ge h3 (Nat.lt_trans hw.1 hv.2)

/-- Any two unequal powers of a fixed integer >=2 differ by factor at least two. -/
theorem pow_gap (d k l : Nat) (hd : 2 ≤ d) (hkl : k < l) :
    2*d^k ≤ d^l := by
  have h1 := Nat.mul_le_mul_right (d^k) hd
  have h2 := Nat.pow_le_pow_right (show 0 < d by omega) (show k+1 ≤ l by omega)
  rw [Nat.pow_succ] at h2
  exact Nat.le_trans h1 (by simpa [Nat.mul_comm] using h2)

/-- The same order t yields at most one pure-power denominator in its band. -/
theorem pure_power_band_unique (B g t d k l : Nat)
    (hB : 1 ≤ B) (hd : 2 ≤ d)
    (hk : Band B g t (d^k)) (hl : Band B g t (d^l)) : k = l := by
  rcases Nat.lt_trichotomy k l with h | h | h
  · exact False.elim (band_no_double B g t _ _ hB hk hl (pow_gap d k l hd h))
  · exact h
  · exact False.elim (band_no_double B g t _ _ hB hl hk (pow_gap d l k hd h))

/-- The normalized complement mass is uniquely determined by the order and denominator. -/
theorem complement_unique (M B g t v W W' : Nat)
    (hg : 0 < g) (hv : 0 < v)
    (h : (B*M+W)*(g*v)=M*t) (h' : (B*M+W')*(g*v)=M*t) : W = W' := by
  have h0 : 0 < g*v := Nat.mul_pos hg hv
  have he : (B*M+W)*(g*v) = (B*M+W')*(g*v) := h.trans h'.symm
  have he2 := Nat.eq_of_mul_eq_mul_right h0 he
  omega

/-- Integer numerator of a geometric sum, used to clear the ramified weights. -/
def geom (ell : Nat) : Nat → Nat
  | 0 => 0
  | k+1 => ell^k + geom ell k

theorem geometric_telescope (ell k : Nat) (h : 1 ≤ ell) :
    (ell-1)*geom ell k + 1 = ell^k := by
  induction k with
  | zero => simp [geom]
  | succ k ih =>
    rw [geom, Nat.mul_add, Nat.add_assoc, ih, Nat.pow_succ]
    have he : ell-1+1 = ell := by omega
    calc
      (ell-1)*ell^k + ell^k = (ell-1+1)*ell^k := by simp [Nat.add_mul]
      _ = ell^k*ell := by rw [he, Nat.mul_comm]

/-- Exact tail numerator after clearing the denominator of the geometric weights. -/
theorem effective_exponential (r V E P A : Int)
    (hb : A = r*V)
    (h : r*V*P ≤ A*P - (r+1)*(P-1) + r*(E-1)) :
    (r+1)*(P-1) ≤ r*(E-1) := by
  rw [hb] at h
  omega

/-- For every positive integer divisor the normalized mass ratio strictly between
consecutive integers forces the product g*v to be at least two. -/
theorem nonintegral_band_denominator (B g t v : Nat)
    (h : Band B g t v) : 2 ≤ g*v := by
  by_cases hn : 2 ≤ g*v
  · exact hn
  · have hle : g*v ≤ 1 := by omega
    have hcases : g*v = 0 ∨ g*v = 1 := by omega
    rcases hcases with h0 | h1
    · have hh := h.2
      rw [Nat.mul_assoc, h0, Nat.mul_zero] at hh
      omega
    · have hh1 := h.1
      have hh2 := h.2
      rw [Nat.mul_assoc, h1, Nat.mul_one] at hh1 hh2
      omega

/-- The order-six exceptional witness cannot occur for B>=2. -/
theorem no_order_six (B g v : Nat) (hB : 2 ≤ B) (h : Band B g 6 v) : False := by
  have hd := nonintegral_band_denominator B g 6 v h
  have h1 := h.1
  have h2 := h.2
  rw [Nat.mul_assoc] at h1 h2
  have h3 := Nat.mul_le_mul_left B hd
  have h4 : B ≤ 2 := by omega
  have h5 : B = 2 := by omega
  rw [h5] at h1 h2
  omega

/-- At the unique high quotient vertex, a good neighbour of degree at most
 two and indegree at least one cannot itself have outdegree at least two. -/
theorem high_neighbor_zero (indeg outdeg : Nat)
    (hi : 1 ≤ indeg) (hd : indeg+outdeg ≤ 2) : outdeg ≤ 1 := by omega

/-- Along a quotient branch, zero components are leaves.  If its first
 vertex is zero, the branch consists of that vertex alone. -/
theorem branch_single_zero (xs : List Bool)
    (hfirst : xs.head? = some false)
    (hzero : ∀ i, xs[i]? = some false → i+1 = xs.length) : xs = [false] := by
  cases xs with
  | nil => simp at hfirst
  | cons x rest =>
    have hx : x = false := by simpa using hfirst
    subst x
    have hl := hzero 0 (by simp)
    have he : rest.length = 0 := by simpa using (Nat.succ.inj hl.symm)
    have hr : rest = [] := List.length_eq_zero_iff.mp he
    simp [hr]

/-- One good sink or transit pays the only possible high-degree saving. -/
theorem single_saving_paid (a b g0 g1 : Nat)
    (hab : a ≤ b) (h : 1 ≤ g0+g1) : a ≤ a*g0+b*g1 := by
  by_cases hg : 1 ≤ g0
  · have hh := Nat.mul_le_mul_left a hg
    omega
  · have hg1 : 1 ≤ g1 := by omega
    have hh := Nat.mul_le_mul_left b hg1
    omega

/-- The order band and primitive bound force the witness to be larger
 than every factor of the denominator, so it is absent from that denominator. -/
theorem witness_above_denominator (B g t v ell : Nat)
    (hB : 1 ≤ B) (hg : 1 ≤ g) (ht : t < ell)
    (hband : Band B g t v) : v < ell := by
  have hbg := Nat.mul_pos (show 0<B by omega) (show 0<g by omega)
  have hv := Nat.mul_le_mul_right v (show 1 ≤ B*g by omega)
  have hh := hband.1
  omega

end ForestIsolatedSpectrum57

#print axioms ForestIsolatedSpectrum57.band_no_double
#print axioms ForestIsolatedSpectrum57.pow_gap
#print axioms ForestIsolatedSpectrum57.pure_power_band_unique
#print axioms ForestIsolatedSpectrum57.complement_unique
#print axioms ForestIsolatedSpectrum57.geometric_telescope
#print axioms ForestIsolatedSpectrum57.effective_exponential
#print axioms ForestIsolatedSpectrum57.nonintegral_band_denominator
#print axioms ForestIsolatedSpectrum57.no_order_six
#print axioms ForestIsolatedSpectrum57.high_neighbor_zero
#print axioms ForestIsolatedSpectrum57.branch_single_zero
#print axioms ForestIsolatedSpectrum57.single_saving_paid
#print axioms ForestIsolatedSpectrum57.witness_above_denominator
