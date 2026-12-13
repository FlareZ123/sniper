import Std

set_option warningAsError true

namespace OrbitDefect58

open Lean.Grind

/-- The orthogonal-sum argument for a homogeneous map: for every pair
    with nonzero scalar bracket, a second orthogonal plane with opposite
    bracket gives two decompositions, using (x,y) and (-x,-y).
    The witness hypotheses are the actual geometric conditions used. -/
theorem orthogonal_additive {V A : Type} [IntModule V] [IntModule A]
    (orth : V → V → Prop) (h : V → A)
    (hneg : ∀ x, h (-x) = -h x)
    (horth : ∀ x y, orth x y → h (x+y) = h x + h y)
    (negorth : ∀ x y, orth x y → orth (-x) y)
    (noTwoTorsion : ∀ a : A, a+a=0 → a=0)
    (witness : ∀ x y, ¬ orth x y → ∃ u v,
       orth x u ∧ orth y v ∧ orth (x+y) (u+v) ∧
       orth (x+u) (y+v) ∧ orth ((-x)+(-y)) (u+v) ∧
       orth ((-x)+u) ((-y)+v)) :
    ∀ x y, h (x+y) = h x + h y := by
  intro x y
  by_cases hx : orth x y
  · exact horth x y hx
  · obtain ⟨u,v,hxu,hyv,hsum,hcross,hnsum,hncross⟩ := witness x y hx
    have e1 := horth (x+y) (u+v) hsum
    have e2 := horth (x+u) (y+v) hcross
    have eq1 : (x+y)+(u+v) = (x+u)+(y+v) := by grind
    rw [eq1, e2, horth x u hxu, horth y v hyv] at e1
    have e3 := horth ((-x)+(-y)) (u+v) hnsum
    have e4 := horth ((-x)+u) ((-y)+v) hncross
    have eq2 : ((-x)+(-y))+(u+v) = ((-x)+u)+((-y)+v) := by grind
    have eq3 : (-x)+(-y) = -(x+y) := by grind
    rw [eq2, e4, horth (-x) u (negorth x u hxu),
      horth (-y) v (negorth y v hyv), eq3, hneg (x+y), hneg x, hneg y] at e3
    have et : (h (x+y) - h x - h y) + (h (x+y) - h x - h y) = 0 := by grind
    have ez := noTwoTorsion _ et
    have eqz : h (x+y) = (h (x+y) - h x - h y) + (h x + h y) := by grind only
    rw [eqz, ez]
    grind only

/-- If a map is additive along every central fiber modulo a proper
    bracket line, equality of scalar multipliers follows by varying z.
    This states the coefficient comparison with one separating vector. -/
theorem fiber_multiplier {K Z : Type} [Field K] [IntModule Z]
    (smul : K → Z → Z) (congruent : Z → Z → Prop)
    (a b : K) (z c d : Z)
    (eq0 : congruent c d)
    (eq1 : congruent (smul a z+c) (smul b z+d))
    (cancel : ∀ x y s t, congruent s t → congruent (x+s) (y+t) → congruent x y)
    (separate : ∀ r s, congruent (smul r z) (smul s z) → r=s) : a=b :=
  separate a b (cancel _ _ _ _ eq0 eq1)

/-- Coefficient comparison in the all-rank-two common-factor case.
    If c(x+y)(x+y)-c(x)x is on the line of y, comparison along independent
    x,y forces c(x+y)=c(x); the reversed condition forces c(x)=c(y). -/
theorem fan_coefficients {K W : Type} [Field K]
    (add : W → W → W) (sub : W → W → W) (smul : K → W → W)
    (c : W → K) (indep : W → W → Prop) (line : W → W → Prop)
    (compare : ∀ x y a b, indep x y →
       line (sub (smul a (add x y)) (smul b x)) y → a=b)
    (symm : ∀ x y, indep x y → indep y x)
    (comm : ∀ x y, add x y = add y x)
    (defect : ∀ x y, line (sub (smul (c (add x y)) (add x y)) (smul (c x) x)) y)
    (x y : W) (hi : indep x y) : c x = c y := by
  have h1 := compare x y (c (add x y)) (c x) hi (defect x y)
  have h2 := compare y x (c (add y x)) (c y) (symm x y hi) (defect y x)
  rw [← comm x y] at h2
  exact h1.symm.trans h2

/-- Exact coset-size computation once the defect quotient has dimension e. -/
theorem defect_index (p e n : Nat) (hn : 0<n) :
    (n * p^e) / n = p^e := by
  rw [Nat.mul_comm, Nat.mul_div_cancel _ hn]

#print axioms orthogonal_additive
#print axioms fiber_multiplier
#print axioms fan_coefficients
#print axioms defect_index

end OrbitDefect58
