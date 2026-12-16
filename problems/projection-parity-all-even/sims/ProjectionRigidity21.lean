import Std

/-! Bookkeeping for variable ray-layer rigidity and generic odd plane counts.
The real geometry and algebraic independence argument are handwritten. -/
namespace ProjectionRigidity21

/-- Coefficients of a Laurent polynomial supported on 1, X, Y. -/
def coeff (a b c : Rat) (i j : Int) : Rat :=
  if i = 0 ∧ j = 0 then a else
  if i = 1 ∧ j = 0 then b else
  if i = 0 ∧ j = 1 then c else 0

/-- If two affine-normalized polynomials are related by a signed monomial X,
    they must be exactly X and 1, and the sign must be positive. -/
theorem shift_x (a b c d e f s : Rat)
    (hp : a+b+c = 1) (hq : d+e+f = 1) (hs : s = 1 ∨ s = -1)
    (h : ∀ i j : Int, coeff a b c i j = s * coeff d e f (i-1) j) :
    a = 0 ∧ b = 1 ∧ c = 0 ∧ d = 1 ∧ e = 0 ∧ f = 0 ∧ s = 1 := by
  have h00 := h 0 0
  have h10 := h 1 0
  have h01 := h 0 1
  have h20 := h 2 0
  have h11 := h 1 1
  simp [coeff] at h00 h10 h01 h20 h11
  rcases hs with hs | hs <;> subst s <;> (try simp at *) <;> grind

/-- The analogous signed monomial Y case. -/
theorem shift_y (a b c d e f s : Rat)
    (hp : a+b+c = 1) (hq : d+e+f = 1) (hs : s = 1 ∨ s = -1)
    (h : ∀ i j : Int, coeff a b c i j = s * coeff d e f i (j-1)) :
    a = 0 ∧ b = 0 ∧ c = 1 ∧ d = 1 ∧ e = 0 ∧ f = 0 ∧ s = 1 := by
  have h00 := h 0 0
  have h10 := h 1 0
  have h01 := h 0 1
  have h02 := h 0 2
  have h11 := h 1 1
  simp [coeff] at h00 h10 h01 h02 h11
  rcases hs with hs | hs <;> subst s <;> (try simp at *) <;> grind

/-- Three hit vertices change an even projection count to an odd count. -/
theorem three_hits (paired base total : Nat) (he : base % 2 = 0)
    (h : total + 3 = 2*paired + base) : total % 2 = 1 := by omega

/-- A nonempty set of paired reciprocal magnitudes has even size, at least two;
    adding one unpaired height gives at least five heights. -/
theorem five_layers (pairs layers : Nat) (hp : 0 < pairs)
    (he : pairs % 2 = 0) (hl : layers = 1 + 2*pairs) : 5 ≤ layers := by omega

theorem forty_points (layers rays points : Nat)
    (hl : 5 ≤ layers) (hr : 8 ≤ rays) (hp : points = layers*rays) : 40 ≤ points := by
  rw [hp]
  exact Nat.mul_le_mul hl hr

/-- Parity of signed pairs: paired-paired choices contribute an even term;
    one unpaired/paired choice on exactly one side would give odd parity. -/
theorem reciprocal_matching (both left right : Nat)
    (hl : left ≤ 1) (hr : right ≤ 1)
    (he : (2*both + left + right) % 2 = 0) : left = right := by omega

#print axioms shift_x
#print axioms shift_y
#print axioms three_hits
#print axioms five_layers
#print axioms forty_points
#print axioms reciprocal_matching
end ProjectionRigidity21
