import Lean
open Lean.Grind

namespace CenterBalance10

/-- The two independently center-scaled adjoint identities imply balancing
of an opposite-unit class. The target quotient has no 2-torsion. -/
theorem oppositeBalance {V : Type} [IntModule V]
    (L R : V → V) (P H : V)
    (hadd : ∀ a b, R (a+b) = R a + R b)
    (h2 : ∀ a b : V, a+a=b+b → a=b)
    (hH : H=P+P) (hscaled : L P + L P = R H) : L P = R P := by
  apply h2
  rw [hscaled, hH, hadd]

/-- The path-class balancing equation has no division by the matrix size
or by a center-extension degree. -/
theorem pathBalance {V : Type} [IntModule V]
    (L R : V → V) (P H : V)
    (hH : H=P) (hscaled : -(L P) + R H = 0) : L P = R P := by
  rw [hH] at hscaled
  grind

/-- If the left and right center actions commute with additive operations,
balanced generators remain balanced under subtraction and additive sums. -/
theorem balanceSub {V : Type} [IntModule V]
    (L R : V → V) (a b : V)
    (hL : ∀ x y, L (x-y)=L x-L y)
    (hR : ∀ x y, R (x-y)=R x-R y)
    (ha : L a=R a) (hb : L b=R b) : L (a-b)=R (a-b) := by
  rw [hL, hR, ha, hb]

/-- The diagonal decomposition's halving step is compatible with
balancing whenever the actions are additive and there is no 2-torsion. -/
theorem balanceHalf {V : Type} [IntModule V]
    (L R : V → V) (v w : V)
    (hL : ∀ a b, L (a+b)=L a+L b)
    (hR : ∀ a b, R (a+b)=R a+R b)
    (h2 : ∀ a b : V, a+a=b+b → a=b)
    (hw : v+v=w) (hb : L w=R w) : L v=R v := by
  apply h2
  rw [← hL, ← hR, hw, hb]

/-- A nonzero scalar times a nonzero trace functional cannot be identically
zero. This is the exact nonvanishing implication in trace transfer. -/
theorem traceRestrictionNonzero {K V : Type} [Field K]
    (f : V → K) (m : K) (v : V) (hm : m≠0) (hv : f v≠0) :
    m*f v≠0 := by
  grind

/-- If the target degree has a prime-power divisor larger than the fixed
source degree times its maximum possible compositum degree, the module
multiplicity cannot be coprime to p. This uses only exact divisibility. -/
theorem multiplicityNotCoprime (p h b d D m : Nat)
    (hb : 0<b) (hd : 0<d) (hdD : d≤D)
    (hlarge : b*D < p^h) (hdiv : p^h ∣ b*d*m) :
    ¬ Nat.Coprime p m := by
  intro hcop
  have hh : Nat.Coprime (p^h) m := Nat.Coprime.pow_left h hcop
  have hbd : p^h ∣ b*d := Nat.Coprime.dvd_of_dvd_mul_right hh hdiv
  have hpos : 0<b*d := Nat.mul_pos hb hd
  have hle : p^h ≤ b*d := Nat.le_of_dvd hpos hbd
  have hbound : b*d ≤ b*D := Nat.mul_le_mul_left b hdD
  omega

/-- At a maximal p-height stage, neither the compositum degree nor the
multiplicity can contain an extra factor p. -/
theorem boundedHeightFactors (p e b d m : Nat)
    (hb : p^e ∣ b) (hmax : ¬ p^(e+1) ∣ b*d*m) :
    ¬ p∣d ∧ ¬ p∣m := by
  constructor
  · intro hd
    obtain ⟨a, ha⟩ := hb
    obtain ⟨c, hc⟩ := hd
    apply hmax
    refine ⟨a*c*m, ?_⟩
    rw [ha, hc, Nat.pow_succ]
    ac_rfl
  · intro hm
    obtain ⟨a, ha⟩ := hb
    obtain ⟨c, hc⟩ := hm
    apply hmax
    refine ⟨a*d*c, ?_⟩
    rw [ha, hc, Nat.pow_succ]
    ac_rfl

#print axioms oppositeBalance
#print axioms pathBalance
#print axioms balanceSub
#print axioms balanceHalf
#print axioms traceRestrictionNonzero
#print axioms multiplicityNotCoprime
#print axioms boundedHeightFactors

end CenterBalance10
