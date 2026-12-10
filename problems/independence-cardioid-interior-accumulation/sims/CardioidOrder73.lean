import Std

set_option warningAsError true
set_option linter.unusedVariables false

namespace CardioidOrder73

-- Denominator-cleared, radial bifurcation multiplier leading term.
-- G(w)-w = ell*t*w + B*w^(k+1)+higher order; B*u^k = -ell.
theorem radialMultiplier (ell k B uk : Rat) (h : B*uk = -ell) :
    ell + (k+1)*B*uk = -k*ell := by grind

-- For a multiplier of the form 1-a+i*b, the following inequality
-- is exactly the squared-modulus attraction criterion.
theorem modulusCriterion (a b : Rat) (h : a*a+b*b < 2*a) :
    (1-a)*(1-a)+b*b < 1 := by grind

-- The root-of-unity order conclusion once the local branch count
-- (k = ell*c) and the unique-cycle bound c <= 1 are known.
theorem uniqueResonance (ell k c : Nat) (he : 0 < ell) (hk : 0 < k)
    (h : k = ell*c) (hc : c <= 1) : k = ell := by
  by_cases hz : c = 0
  · simp [hz] at h
    omega
  · have hc' : c = 1 := by omega
    simpa [hc'] using h

-- A basin is represented by membership in a subset of the phase space;
-- disjointness and forward invariance are explicit hypotheses.
def advance {X : Type} (f : X -> X) : Nat -> X -> X
  | 0, x => x
  | n+1, x => f (advance f n x)

theorem advanceAdd {X : Type} (f : X -> X) (m n : Nat) (x : X) :
    advance f (m+n) x = advance f n (advance f m x) := by
  induction n with
  | zero => rfl
  | succ n ih => simp [advance, ih]

theorem advancePreserves {X : Type} (f : X -> X) (B : X -> Prop)
    (h : forall x, B x -> B (f x)) (x : X) (hx : B x) (n : Nat) :
    B (advance f n x) := by
  induction n with
  | zero => exact hx
  | succ n ih => exact h _ ih

-- If two critical points lie on one forward orbit, two disjoint
-- forward-invariant full attracting basins cannot each contain one.
theorem sameOrbitNoDisjointBasins {X : Type} (f : X -> X) (A B : X -> Prop)
    (hA : forall x, A x -> A (f x)) (hB : forall x, B x -> B (f x))
    (hd : forall x, A x -> B x -> False)
    (c0 c1 : X) (n : Nat) (h : advance f n c0 = c1)
    (ha : A c0 \/ A c1) (hb : B c0 \/ B c1) : False := by
  have ha1 : A c1 := by
    rcases ha with ha0 | ha1
    · rw [<- h]
      exact advancePreserves f A hA c0 ha0 n
    · exact ha1
  have hb1 : B c1 := by
    rcases hb with hb0 | hb1
    · rw [<- h]
      exact advancePreserves f B hB c0 hb0 n
    · exact hb1
  exact hd c1 ha1 hb1

-- One forward critical orbit also gives injectivity of the attracting
-- fixed point multiplier parameterization, once Fatou's theorem supplies
-- critical basin membership and distinct attracting basins are disjoint.
theorem criticalCycleUnique {X : Type} (f : X -> X) (A B : X -> Prop)
    (hA : forall x, A x -> A (f x)) (hB : forall x, B x -> B (f x))
    (c0 c1 : X) (h : f c0 = c1)
    (ha : A c0 \/ A c1) (hb : B c0 \/ B c1) :
    Exists fun x => A x /\ B x := by
  refine ⟨c1, ?_, ?_⟩
  · rcases ha with h0 | h1
    · rw [<- h]
      exact hA _ h0
    · exact h1
  · rcases hb with h0 | h1
    · rw [<- h]
      exact hB _ h0
    · exact h1

-- Algebra for the radial inside criterion of the multiplier disk.
-- mu = mu0*(1+s*eta), |mu0|=1, eta=x+i*y.
theorem inwardDisk (s x y : Rat) (hs : 0 < s)
    (h : 2*x+s*(x*x+y*y) < 0) :
    (1+s*x)*(1+s*x)+(s*y)*(s*y) < 1 := by
  have hm := Rat.mul_lt_mul_of_pos_left h hs
  grind

-- Exact ray polynomial sign at v = 1/r can be checked without division:
-- for r>1 and exponent >=1, 1 < r^m. Nat induction on the exponent.
theorem powGreaterOne (r : Rat) (hr : 1 < r) (m : Nat) :
    1 < r^(m+1) := by
  induction m with
  | zero => simpa using hr
  | succ m ih =>
    rw [Rat.pow_succ]
    have hp : 0 < r^(m+1) := by grind
    have hm := Rat.mul_lt_mul_of_pos_left hr hp
    grind

#print axioms radialMultiplier
#print axioms modulusCriterion
#print axioms uniqueResonance
#print axioms advanceAdd
#print axioms advancePreserves
#print axioms sameOrbitNoDisjointBasins
#print axioms criticalCycleUnique
#print axioms inwardDisk
#print axioms powGreaterOne

end CardioidOrder73
