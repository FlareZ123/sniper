import Std

/-! Agent 71, algebraic MIQP Q10.6. Scalar cores over exact rationals;
    geometry of numbers, real polyhedra, number fields and uniform encoding
    are mathematical dependencies, not formalized by these declarations. -/
namespace MIQPReview71

-- The two-sided slope test used to annihilate the whole kernel.
theorem kernel_slope_zero (e b : Rat) (he : 0 < e)
    (hp : 0 <= e*b) (hm : 0 <= -(e*b)) : b = 0 := by
  have hz : e*b = 0 := by grind
  apply Classical.byContradiction
  intro hb
  have hne : e != 0 := by grind
  grind

-- Endpoint concavity identity; no assumption on linear/constant terms.
theorem concavity_identity (a b l c d e : Rat) :
  c*((1-l)*a+l*b)*((1-l)*a+l*b) + d*((1-l)*a+l*b)+e -
      ((1-l)*(c*a*a+d*a+e)+l*(c*b*b+d*b+e)) =
    (-c)*l*(1-l)*(a-b)*(a-b) := by grind

-- Concavity on a real segment, rational scalar version.
theorem concavity (a b l c d e : Rat) (hc : c <= 0)
    (hl : 0 <= l) (hu : l <= 1) :
    (1-l)*(c*a*a+d*a+e)+l*(c*b*b+d*b+e) <=
      c*((1-l)*a+l*b)*((1-l)*a+l*b)+d*((1-l)*a+l*b)+e := by
  have hcl : 0 <= -c := by grind
  have h1 : 0 <= 1-l := by grind
  have h2 := Rat.mul_nonneg (Rat.mul_nonneg hcl hl) h1
  have hs : 0 <= (a-b)*(a-b) := by
    rcases (Rat.le_total (a := 0) (b := a-b)) with h | h
    · exact Rat.mul_nonneg h h
    · have h' : 0 <= -(a-b) := by grind
      have hh := Rat.mul_nonneg h' h'
      grind
  have h3 := Rat.mul_nonneg h2 hs
  have heq := concavity_identity a b l c d e
  have ha : (-c)*l*(1-l)*(a-b)*(a-b) = ((-c)*l*(1-l))*((a-b)*(a-b)) := by grind
  grind

-- If the midpoint has a value <= threshold, at least one endpoint does too.
theorem endpoint_exists (A B M l : Rat) (hl : 0 <= l) (hu : l <= 1)
    (h : (1-l)*A+l*B <= M) : A <= M ∨ B <= M := by
  apply Classical.byContradiction
  intro hn
  have hA : M < A := by grind
  have hB : M < B := by grind
  have h1 : 0 <= 1-l := by grind
  have hd : 0 < (if A <= B then A else B) - M := by
    split <;> grind
  let x := if A <= B then A else B
  have hxA : x <= A := by dsimp [x]; split <;> grind
  have hxB : x <= B := by dsimp [x]; split <;> grind
  have hxa := Rat.mul_le_mul_of_nonneg_left hxA h1
  have hxb := Rat.mul_le_mul_of_nonneg_left hxB hl
  have heq : (1-l)*x+l*x = x := by grind
  have hxm : M < x := by dsimp [x]; grind
  grind

-- First-gap estimates: the large penalty dominates the small objective change.
theorem first_gap_dominates (alpha beta R g C S lam sumSmall : Rat)
    (hAlpha : R*beta <= alpha) (hR : C*S <= R*g)
    (hSmall : 1+sumSmall <= S*beta)
    (hg : 0 <= g) (hC : 0 <= C) (hbeta : 0 <= beta) (hlam : 0 <= lam) :
    lam*C*(1+sumSmall) <= lam*alpha*g := by
  have h1 := Rat.mul_le_mul_of_nonneg_left hSmall hC
  have h2 := Rat.mul_le_mul_of_nonneg_right hR hbeta
  have h3 := Rat.mul_le_mul_of_nonneg_right hAlpha hg
  have e1 : C*(S*beta) = C*S*beta := by grind
  have e2 : R*g*beta = R*beta*g := by grind
  have h4 : C*(1+sumSmall) <= alpha*g := by grind
  have h5 := Rat.mul_le_mul_of_nonneg_left h4 hlam
  grind

-- Penalty removal preserves weak or strict feasibility.
theorem penalty_removal (oldSmall newSmall oldBig lam a g C smallMass : Rat)
    (hpen : lam*a*g <= oldBig)
    (hchange : newSmall-oldSmall <= lam*C*smallMass)
    (hdom : lam*C*smallMass <= lam*a*g) :
    newSmall <= oldSmall+oldBig := by grind

theorem strict_penalty_removal (oldSmall newSmall oldBig lam a g C smallMass : Rat)
    (hpen : lam*a*g <= oldBig)
    (hchange : newSmall-oldSmall <= lam*C*smallMass)
    (hdom : lam*C*smallMass <= lam*a*g)
    (hfeas : oldSmall+oldBig < 0) : newSmall < 0 := by
  have h := penalty_removal oldSmall newSmall oldBig lam a g C smallMass hpen hchange hdom
  grind

-- A no-gap sequence has a uniform geometric bound.
def NoGap (R prev : Nat) : List Nat -> Prop
  | [] => True
  | x :: xs => x <= R*prev ∧ NoGap R x xs

theorem noGap_bound (R prev : Nat) (xs : List Nat) (hR : 1 <= R)
    (h : NoGap R prev xs) : ∀ x ∈ xs, x <= prev * R ^ xs.length := by
  induction xs generalizing prev with
  | nil => simp
  | cons a xs ih =>
    simp only [NoGap] at h
    intro x hx
    rcases List.mem_cons.mp hx with hx | hx
    · subst x
      have hp : 1 <= R ^ xs.length := Nat.one_le_pow _ _ hR
      have hh := Nat.mul_le_mul_left (R*prev) hp
      simp only [List.length_cons, Nat.pow_succ]
      calc
        a <= R*prev := h.1
        _ <= (R*prev)*(R^xs.length) := by simpa using hh
        _ = prev*(R^xs.length*R) := by ac_rfl
    · have htail := ih a h.2 x hx
      have hh := Nat.mul_le_mul_right (R^xs.length) h.1
      simp only [List.length_cons, Nat.pow_succ]
      calc
        x <= a*R^xs.length := htail
        _ <= (R*prev)*R^xs.length := hh
        _ = prev*(R^xs.length*R) := by ac_rfl

-- Scalar stationary-face equality: the derivative difference is twice the
-- curvature along the chord; both directional derivatives vanish.
theorem stationary_face_constant (d0 d1 curvature diff : Rat)
    (hd0 : d0 = 0) (hd1 : d1 = 0)
    (hgrad : d1 = d0+2*curvature) (hquad : diff = d0+curvature) : diff = 0 := by grind

-- Uniform residual size: for u >= 1, gamma*u^2 <= 2 B u+B implies gamma*u <= 3B.
theorem residual_bound (u gamma B : Rat) (hu : 1 <= u) (hB : 0 <= B)
    (h : gamma*u*u <= 2*B*u+B) : gamma*u <= 3*B := by
  have hBu := Rat.mul_le_mul_of_nonneg_left hu hB
  have h0 : B <= B*u := by simpa using hBu
  have h1 : gamma*u*u <= (3*B)*u := by grind
  apply Classical.byContradiction
  intro hn
  have hlt : 3*B < gamma*u := by grind
  have hpos : 0 < u := by grind
  have h2 := Rat.mul_lt_mul_of_pos_right hlt hpos
  grind

end MIQPReview71
#print axioms MIQPReview71.kernel_slope_zero
#print axioms MIQPReview71.concavity_identity
#print axioms MIQPReview71.concavity
#print axioms MIQPReview71.endpoint_exists
#print axioms MIQPReview71.first_gap_dominates
#print axioms MIQPReview71.penalty_removal
#print axioms MIQPReview71.strict_penalty_removal
#print axioms MIQPReview71.noGap_bound
#print axioms MIQPReview71.stationary_face_constant
#print axioms MIQPReview71.residual_bound
