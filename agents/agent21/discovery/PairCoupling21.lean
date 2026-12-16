import Std

/-- Four nonnegative integer masses coupling the two endpoint-slot marginals.

For a common denominator D, betaE+betaF <= D and alphaF <= betaF.
The E endpoint uses b with mass betaE and c otherwise (alphaE=0).
The F endpoint uses a,b,c with masses alphaF,betaF-alphaF,D-betaF.
The forbidden joint cells (E=b,F=a) and (E=b,F=b) have zero mass.
-/
def wBC (betaE : Nat) := betaE
def wCA (alphaF : Nat) := alphaF
def wCB (betaF alphaF : Nat) := betaF - alphaF
def wCC (D betaE betaF : Nat) := D - betaE - betaF

theorem pair_slot_coupling
    (D betaE betaF alphaF : Nat)
    (hAlpha : alphaF <= betaF)
    (hBeta : betaE + betaF <= D) :
    wBC betaE = betaE ∧
    wCA alphaF + wCB betaF alphaF + wCC D betaE betaF = D - betaE ∧
    wCA alphaF = alphaF ∧
    wCB betaF alphaF = betaF - alphaF ∧
    wBC betaE + wCC D betaE betaF = D - betaF ∧
    wBC betaE + wCA alphaF + wCB betaF alphaF + wCC D betaE betaF = D := by
  simp [wBC, wCA, wCB, wCC]
  omega

/-- Positive cells and their two witness slots, with a=0, b=1, c=2.
The slots are distinct, no later than E's selected slot, and neither equals
F's endpoint slot. -/
theorem pair_witness_slot_cells :
    (0 <= 1 ∧ 1 <= 1 ∧ 0 ≠ 1 ∧ 0 ≠ 2 ∧ 1 ≠ 2) ∧
    (1 <= 2 ∧ 2 <= 2 ∧ 1 ≠ 2 ∧ 1 ≠ 0 ∧ 2 ≠ 0) ∧
    (0 <= 2 ∧ 2 <= 2 ∧ 0 ≠ 2 ∧ 0 ≠ 1 ∧ 2 ≠ 1) ∧
    (0 <= 2 ∧ 1 <= 2 ∧ 0 ≠ 1 ∧ 0 ≠ 2 ∧ 1 ≠ 2) := by
  omega

#print axioms pair_slot_coupling
#print axioms pair_witness_slot_cells
