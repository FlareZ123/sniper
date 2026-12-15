import Std

namespace Envelope119

abbrev Terms := List (Rat × Nat)

def mass (x : Rat) (ts : Terms) : Rat := (ts.map fun p => p.1*x^p.2).sum
def moment (x : Rat) (ts : Terms) : Rat := (ts.map fun p => (p.2 : Rat)*p.1*x^p.2).sum

theorem mass_nonneg (x : Rat) (ts : Terms) (hx : 0 ≤ x)
    (h : ∀ p ∈ ts, 0 ≤ p.1) : 0 ≤ mass x ts := by
  induction ts with
  | nil => simp [mass]
  | cons p ts ih =>
    have hp := Rat.mul_nonneg (h p (by simp)) (Rat.pow_nonneg (n := p.2) hx)
    have htail := ih (fun q hq => h q (by simp [hq]))
    simp only [mass, List.map_cons, List.sum_cons] at *
    exact Rat.add_nonneg hp htail

-- All intermediate exponents lie in [1,m-1]; no fixed finite degree.
theorem moment_sandwich (x : Rat) (m : Nat) (ts : Terms) (hx : 0 ≤ x)
    (h : ∀ p ∈ ts, 0 ≤ p.1 ∧ 1 ≤ p.2 ∧ p.2 < m) :
    mass x ts ≤ moment x ts ∧ moment x ts ≤ ((m : Rat)-1)*mass x ts := by
  induction ts with
  | nil => simp [mass, moment]
  | cons p ts ih =>
    have hp := h p (by simp)
    have h0 := Rat.mul_nonneg hp.1 (Rat.pow_nonneg (n := p.2) hx)
    have h1 : (1 : Rat) ≤ (p.2 : Rat) := Rat.natCast_le_natCast.mpr hp.2.1
    have h2 : (p.2 : Rat) + 1 ≤ (m : Rat) := by
      have hh := Rat.natCast_le_natCast.mpr (Nat.succ_le_of_lt hp.2.2)
      grind
    have lo := Rat.mul_nonneg (show 0 ≤ (p.2 : Rat)-1 by grind) h0
    have hi := Rat.mul_nonneg (show 0 ≤ (m : Rat)-1-(p.2 : Rat) by grind) h0
    have ht := ih (fun q hq => h q (by simp [hq]))
    simp only [mass, moment, List.map_cons, List.sum_cons] at *
    constructor <;> grind

-- Exact pointwise extremal envelope, expressed without divisions.
-- z is x^m; a and b are the intermediate mass and its exponent moment.
-- If z <= m-1 the top intermediate exponent gives the supremum;
-- otherwise the monic-plus-constant polynomial attains it.
theorem scaled_envelope (m z a b : Rat) (hm : 2 ≤ m) (hz : 1 ≤ z)
    (ha : 0 ≤ a) (hlo : a ≤ b) (hhi : b ≤ (m-1)*a) :
    1+z+a ≤ m*z+b ∧
    (z ≤ m-1 → m*z+b ≤ (m-1)*(1+z+a)) ∧
    (m-1 ≤ z → (m*z+b)*(1+z) ≤ m*z*(1+z+a)) := by
  have p := Rat.mul_nonneg (show 0 ≤ m-2 by grind) (show 0 ≤ z by grind)
  constructor
  · grind
  constructor
  · intro h
    grind
  · intro h
    have hb := Rat.mul_nonneg (show 0 ≤ (m-1)*a-b by grind) (show 0 ≤ 1+z by grind)
    have hc := Rat.mul_nonneg (show 0 ≤ z-(m-1) by grind) ha
    grind

-- Coefficient-independent tail gate: the scaled logarithmic slope is <= m.
theorem scaled_degree_bound (m z a b : Rat) (hm : 1 ≤ m) (_hz : 0 ≤ z)
    (ha : 0 ≤ a) (hb : b ≤ (m-1)*a) : m*z+b < m*(1+z+a) := by
  grind

-- Exact gap from the limiting pure highest intermediate slope.
theorem top_gap (m z a : Rat) :
    (m-1)*(1+z+a)-(m*z+(m-1)*a) = m-1-z := by grind

-- Two-term low-degree mixture, used in the asymptotic lower-bound construction.
-- k = x^m, a = A*x. The scaled slope tends to 1 from above before transition.
theorem linear_mixture_gap (m z a : Rat) :
    m*z+a-(1+z+a) = (m-1)*z-1 := by grind

theorem linear_mixture_upper (m z a eps : Rat) (_hm : 2 ≤ m) (hz : 0 ≤ z)
    (_ha : 0 ≤ a) (he : 0 ≤ eps) (hsmall : (m-1)*z ≤ eps*a) :
    m*z+a ≤ (1+eps)*(1+z+a) := by
  have h1 := Rat.mul_nonneg he hz
  grind

theorem linear_mixture_lower (m z a eps : Rat) (_hm : 2 ≤ m) (_hz : 0 ≤ z)
    (ha : 0 ≤ a) (he : 0 ≤ eps) (hsmall : m*(1+a) ≤ eps*z) :
    (m-eps)*(1+z+a) ≤ m*z+a := by
  have h1 := Rat.mul_nonneg he ha
  grind

#print axioms mass_nonneg
#print axioms moment_sandwich
#print axioms scaled_envelope
#print axioms scaled_degree_bound
#print axioms top_gap
#print axioms linear_mixture_gap
#print axioms linear_mixture_upper
#print axioms linear_mixture_lower
end Envelope119
