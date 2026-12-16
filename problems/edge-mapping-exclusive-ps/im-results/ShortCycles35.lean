import Std

/-! Abstract group-overlap consequences of the forced paired-cycle images.
The host-to-cycle reduction is proved in agent35-short-cycle-deficit.md. -/
namespace ShortCycles35
variable {V : Type}

-- If two nonresidual leaves hit a common target, they are in the same
-- five-group; therefore two incompatible images force a residual leaf.
theorem commonImageForcesResidual (R : V → Prop) (F G : V → V → Prop)
    (p q h : V) (hpq : p ≠ q)
    (same : ∀ x y, ¬ R x → F x y → G x y)
    (trans : ∀ x y z, G x z → G y z → G x y)
    (clique : ∀ x y, x ≠ y → G x y → F x y ∨ F y x)
    (ph : F p h) (qh : F q h) (npq : ¬ F p q) (nqp : ¬ F q p) :
    ¬ (¬ R p ∧ ¬ R q) := by
  intro ⟨np,nq⟩
  rcases clique p q hpq (trans p q h (same p h np ph) (same q h nq qh)) with h | h
  · exact npq h
  · exact nqp h

-- A residual clique at the common image would contradict an incoming hole:
-- the forced cycle images avoid the centre and the reverse centre image
-- avoids both predecessors. Thus if the centre is residual, neither
-- predecessor is residual, contrary to the common-image obstruction.
theorem cliqueHoleGood (R : V → Prop) (F G : V → V → Prop)
    (p q h v : V) (hpq : p ≠ q) (hvp : v ≠ p) (hvq : v ≠ q)
    (same : ∀ x y, ¬ R x → F x y → G x y)
    (trans : ∀ x y z, G x z → G y z → G x y)
    (clique : ∀ x y, x ≠ y → G x y → F x y ∨ F y x)
    (rclique : ∀ x y, x ≠ y → R x → R y → F x y ∨ F y x)
    (ph : F p h) (qh : F q h) (npq : ¬ F p q) (nqp : ¬ F q p)
    (nvp : ¬ F v p) (npv : ¬ F p v) (nvq : ¬ F v q) (nqv : ¬ F q v) : ¬ R v := by
  intro rv
  have np : ¬ R p := by
    intro rp
    rcases rclique v p hvp rv rp with h | h
    · exact nvp h
    · exact npv h
  have nq : ¬ R q := by
    intro rq
    rcases rclique v q hvq rv rq with h | h
    · exact nvq h
    · exact nqv h
  exact commonImageForcesResidual R F G p q h hpq same trans clique ph qh npq nqp ⟨np,nq⟩

-- A leaf outside an existing five-group cannot be nonresidual if its
-- image intersects that group.
theorem intersectionForcesResidual (R : V → Prop) (F G : V → V → Prop)
    (p v h : V)
    (same : ∀ x y, ¬ R x → F x y → G x y)
    (trans : ∀ x y z, G x z → G y z → G x y)
    (ph : F p h) (vh : G v h) (npv : ¬ G p v) : ¬ ¬ R p := by
  intro np
  exact npv (trans p v h (same p h np ph) vh)

-- Sparse four-unit budget with all odd saturated vertices heavy.
theorem heavyBudget (B D S E U : Nat)
    (hO : 6 ≤ D + S) (hU : 8 ≤ U)
    (htag : 4*S + 2*E + U + 4*B ≤ 32) : B ≤ D ∧ E + 2*B ≤ 2*D := by
  omega

-- Mixed pathless q8 branch, with two mutual holes, requires both unit
-- sites odd and light if there are six good saturated residual leaves.
theorem pathlessMixedImpossible (D S U T : Nat)
    (hD : D ≤ 2) (hO : 6 ≤ D+S) (hU : 4 ≤ U)
    (hOddUnit : 2*D + 4 ≤ U) (hT : 12 + 2*S ≤ T)
    (hBudget : U+T ≤ 24) : False := by omega

end ShortCycles35
#print axioms ShortCycles35.commonImageForcesResidual
#print axioms ShortCycles35.cliqueHoleGood
#print axioms ShortCycles35.intersectionForcesResidual
#print axioms ShortCycles35.heavyBudget
#print axioms ShortCycles35.pathlessMixedImpossible
