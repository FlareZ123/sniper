import Std

/-! Abstract ordered-ring core of the Mittag-Leffler least-modulus argument
and the fractional-parameter monotonicity comparison.  The analytic hypotheses
(e.g. convergence, the gamma signs, complex power norm, beta integral,
and differentiability) are supplied in the manuscript, not asserted as
axioms or formalized as part of this file. -/
namespace MLSign62
open Std Lean.Grind

section Ordered
variable {R : Type u} [CommRing R] [LE R] [LT R]
  [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R]

def partialSum (f : Nat → R) : Nat → R
  | 0 => 0
  | n+1 => partialSum f n + f n

/-- The order-theoretic definition of convergence of the partial sums. -/
def HasSum (f : Nat → R) (s : R) : Prop :=
  ∀ ε : R, 0 < ε → ∃ N : Nat, ∀ n : Nat, N ≤ n →
    s - ε < partialSum f n ∧ partialSum f n < s + ε

theorem prefix_nonneg (f : Nat → R) (h : ∀ i, 0 ≤ f i) (n : Nat) :
    0 ≤ partialSum f n := by
  induction n with
  | zero => simp [partialSum]
  | succ n ih =>
    have hn := h n
    simp only [partialSum]
    grind

theorem prefix_ge_first (f : Nat → R) (h : ∀ i, 0 ≤ f i)
    (n : Nat) (hn : 0 < n) : f 0 ≤ partialSum f n := by
  induction n with
  | zero => omega
  | succ n ih =>
    cases n with
    | zero => simp only [partialSum, AddCommMonoid.zero_add]; exact le_refl _
    | succ k =>
      have hp := ih (by omega)
      have hf := h (k+1)
      simp only [partialSum] at *
      grind

theorem sum_ge_first (f : Nat → R) (s : R) (h : ∀ i, 0 ≤ f i)
    (hs : HasSum f s) : f 0 ≤ s := by
  apply Classical.byContradiction
  intro hc
  have hlt : s < f 0 := by grind
  have he : 0 < f 0 - s := by grind
  obtain ⟨N, hN⟩ := hs (f 0 - s) he
  have hupper := (hN (N+1) (by omega)).2
  have hlower := prefix_ge_first f h (N+1) (by omega)
  grind

/-- An abstract complex number with real part x, imaginary part y and radius r
    obeys the equality case of the real-part bound. -/
theorem radius_realpart (x y r : R) (hr : 0 ≤ r)
    (hnorm : x*x+y*y = r*r) : x ≤ r ∧ (x = r → y = 0) := by
  have hy2 : 0 ≤ y*y := by
    rcases (show 0 ≤ y ∨ y < 0 by grind) with h | h
    · exact OrderedRing.mul_nonneg h h
    · have hp : 0 < -y := by grind
      have hm := OrderedRing.mul_pos hp hp
      grind
  constructor
  · apply Classical.byContradiction
    intro h
    have hx : r < x := by grind
    have hd : 0 < x-r := by grind
    have hs : 0 < x+r := by grind
    have hm := OrderedRing.mul_pos hd hs
    grind
  · intro h
    subst x
    have hy : y*y = 0 := by grind
    apply Classical.byContradiction
    intro hne
    rcases (show 0 < y ∨ y < 0 by grind) with hp | hn
    · have hm := OrderedRing.mul_pos hp hp
      grind
    · have hp : 0 < -y := by grind
      have hm := OrderedRing.mul_pos hp hp
      grind

/-- The complete order-theoretic least-radius deduction: for a zero, its
    nonnegative termwise deficits sum to H(r)-a, with first deficit
    b*(r-x).  H is strictly increasing on nonnegative arguments and
    H(R0)=a.  At the nearest radius the imaginary part vanishes. -/
theorem least_radius (H : R → R) (d : Nat → R)
    (a b R0 x y r : R) (hb : 0 < b) (hr : 0 ≤ r)
    (hH : ∀ u v, 0 ≤ u → u < v → H u < H v)
    (hRoot : H R0 = a) (hnorm : x*x+y*y = r*r)
    (hDef : ∀ i, 0 ≤ d i) (hFirst : d 0 = b*(r-x))
    (hSum : HasSum d (H r-a)) :
    R0 ≤ r ∧ (r = R0 → x = R0 ∧ y = 0) := by
  have hle := sum_ge_first d (H r-a) hDef hSum
  have hnon := hDef 0
  have hax := radius_realpart x y r hr hnorm
  constructor
  · apply Classical.byContradiction
    intro hbad
    have hlt : r < R0 := by grind
    have hmon := hH r R0 hr hlt
    grind
  · intro heq
    have hd0 : d 0 = 0 := by grind
    have hx : x = r := by
      apply Classical.byContradiction
      intro hneq
      have hgap : 0 < r-x := by grind
      have hp := OrderedRing.mul_pos hb hgap
      grind
    exact ⟨by grind, hax.2 hx⟩

/-- Sign of the rescaled fractional-integral derivative.  The two cases
    correspond to t before/at the first zero of the positive-parameter
    function H, or after it and before/at the first critical point of g.
    D=tH'(t), V=g'(t), and p=t^beta1. -/
theorem fractional_integrand_negative
    (beta1 beta2 H D G V t p : R)
    (hb : beta1 < beta2) (hb2 : beta2 < 0) (ht : 0 < t) (hp : 0 < p)
    (hg : G = p*H) (hv : t*V = p*(beta1*H+D))
    (hc : (0 ≤ H ∧ D < 0) ∨ (H < 0 ∧ V ≤ 0)) :
    (beta2-beta1)*G+t*V < 0 := by
  rcases hc with ⟨hH,hD⟩ | ⟨hH,hV⟩
  · have hm : 0 ≤ (-beta2)*H := OrderedRing.mul_nonneg (by grind) hH
    have hi : beta2*H+D < 0 := by grind
    have hprod : p*(beta2*H+D) < 0 := by
      have h := OrderedRing.mul_lt_mul_of_pos_left hi hp
      simpa [Semiring.mul_zero] using h
    have heq : (beta2-beta1)*G+t*V = p*(beta2*H+D) := by
      rw [hg,hv]
      grind
    rw [heq]
    exact hprod
  · have hG : G < 0 := by
      have hprod := OrderedRing.mul_pos hp (show 0 < -H by grind)
      grind
    have hh : 0 < beta2-beta1 := by grind
    have hprod := OrderedRing.mul_pos hh (show 0 < -G by grind)
    have htv : 0 ≤ t*(-V) := OrderedRing.mul_nonneg (by grind) (by grind)
    grind

end Ordered

#print axioms prefix_nonneg
#print axioms prefix_ge_first
#print axioms sum_ge_first
#print axioms radius_realpart
#print axioms least_radius
#print axioms fractional_integrand_negative
end MLSign62
