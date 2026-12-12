import Std

namespace Agent4ZeroRun

abbrev Coeff (A : Type) := Nat → A

def DegreeLE {A : Type} [OfNat A 0] (f : Coeff A) (n : Nat) : Prop :=
  ∀ j, n < j → f j = 0

def Agree {A : Type} (f g : Coeff A) (n : Nat) : Prop :=
  ∀ j, j ≤ n → f j = g j

/-- A reversed diagonal on the exact degree-k truncation. -/
def revDiag {A : Type} [OfNat A 0] [Mul A]
    (gamma : Coeff A) (k : Nat) (f : Coeff A) : Coeff A :=
  fun j => if j ≤ k then gamma (k-j) * f j else 0

/-- Every length-n jet has a P-realization of degree at most k. -/
def JetAll {A : Type} [OfNat A 0] (P : Coeff A → Prop) (n k : Nat) : Prop :=
  ∀ h : Coeff A, DegreeLE h n →
    ∃ f : Coeff A, DegreeLE f k ∧ P f ∧ Agree f h n

theorem rev_degree {A : Type} [OfNat A 0] [Mul A]
    (zero_mul : ∀ x : A, (0 : A) * x = 0)
    (gamma : Coeff A) (h0 : gamma 0 = 0) (k : Nat) (hk : 0 < k)
    (f : Coeff A) : DegreeLE (revDiag gamma k f) (k-1) := by
  intro j hj
  by_cases hjk : j ≤ k
  · have hj_eq : j = k := by omega
    subst j
    simp [revDiag, h0, zero_mul]
  · simp [revDiag, hjk]

/-- One leading-coefficient deletion lowers the degree budget for ALL jets. -/
theorem jet_step {A : Type} [OfNat A 0] [Mul A]
    (zero_mul : ∀ x : A, (0 : A) * x = 0)
    (surj_mul : ∀ a : A, a ≠ 0 → ∀ b : A, ∃ c : A, a*c=b)
    (P : Coeff A → Prop) (gamma : Coeff A) (h0 : gamma 0 = 0)
    (n k : Nat) (hk : n < k)
    (hnz : ∀ j, 0 < j → j ≤ k → gamma j ≠ 0)
    (pres : ∀ f : Coeff A, DegreeLE f k → P f → P (revDiag gamma k f))
    (jets : JetAll P n k) : JetAll P n (k-1) := by
  classical
  intro h hh
  have hex : ∀ j, j ≤ n → ∃ c : A, gamma (k-j)*c = h j := by
    intro j hj
    exact surj_mul _ (hnz _ (by omega) (by omega)) _
  let pre : Coeff A := fun j => if hj : j ≤ n then Classical.choose (hex j hj) else 0
  have hpredeg : DegreeLE pre n := by
    intro j hj
    simp [pre, Nat.not_le.mpr hj]
  have hpre : ∀ j, j ≤ n → gamma (k-j)*pre j = h j := by
    intro j hj
    simpa [pre, hj] using Classical.choose_spec (hex j hj)
  obtain ⟨f, hfdeg, hP, hagree⟩ := jets pre hpredeg
  refine ⟨revDiag gamma k f, rev_degree zero_mul gamma h0 k (by omega) f,
    pres f hfdeg hP, ?_⟩
  intro j hj
  have hjk : j ≤ k := by omega
  simp [revDiag, hjk, hagree j hj, hpre j hj]

/-- Repeat the preceding argument without assuming the deleted operator is a unit. -/
theorem jet_descent {A : Type} [OfNat A 0] [Mul A]
    (zero_mul : ∀ x : A, (0 : A) * x = 0)
    (surj_mul : ∀ a : A, a ≠ 0 → ∀ b : A, ∃ c : A, a*c=b)
    (P : Coeff A → Prop) (gamma : Coeff A) (h0 : gamma 0 = 0)
    (n t : Nat)
    (hnz : ∀ j, 0 < j → j ≤ n+t → gamma j ≠ 0)
    (pres : ∀ k, n < k → k ≤ n+t → ∀ f : Coeff A,
        DegreeLE f k → P f → P (revDiag gamma k f))
    (jets : JetAll P n (n+t)) : JetAll P n n := by
  induction t with
  | zero => simpa using jets
  | succ t ih =>
    have step := jet_step zero_mul surj_mul P gamma h0 n (n+(t+1)) (by omega)
      hnz (pres _ (by omega) (by omega)) jets
    have step' : JetAll P n (n+t) := by
      have heq : n+(t+1)-1=n+t := by omega
      rwa [heq] at step
    exact ih (fun j hj hj' => hnz j hj (by omega))
      (fun k hk hk' f hf hp => pres k hk (by omega) f hf hp) step'

/-- A finite jet at its own degree bound determines the entire coefficient function. -/
theorem jet_exact {A : Type} [OfNat A 0]
    (P : Coeff A → Prop) (n : Nat) (jets : JetAll P n n) :
    ∀ h : Coeff A, DegreeLE h n → P h := by
  intro h hh
  obtain ⟨f, hf, hp, ha⟩ := jets h hh
  have heq : f = h := by
    funext j
    by_cases hj : j ≤ n
    · exact ha j hj
    · have hlt : n < j := Nat.lt_of_not_ge hj
      rw [hf j hlt, hh j hlt]
  simpa [heq] using hp

/-- The complete abstract structural obstruction. The field-specific hypotheses
    are zero multiplication, surjectivity of nonzero multiplication, actual
    splitting preservation of each reversed segment, and split-jet realization. -/
theorem reverse_zero_forces_universal {A : Type} [OfNat A 0] [Mul A]
    (zero_mul : ∀ x : A, (0 : A) * x = 0)
    (surj_mul : ∀ a : A, a ≠ 0 → ∀ b : A, ∃ c : A, a*c=b)
    (P : Coeff A → Prop) (gamma : Coeff A) (h0 : gamma 0 = 0)
    (n t : Nat)
    (hnz : ∀ j, 0 < j → j ≤ n+t → gamma j ≠ 0)
    (pres : ∀ k, n < k → k ≤ n+t → ∀ f : Coeff A,
        DegreeLE f k → P f → P (revDiag gamma k f))
    (jets : JetAll P n (n+t)) : ∀ h : Coeff A, DegreeLE h n → P h :=
  jet_exact P n (jet_descent zero_mul surj_mul P gamma h0 n t hnz pres jets)

#print axioms rev_degree
#print axioms jet_step
#print axioms jet_descent
#print axioms jet_exact
#print axioms reverse_zero_forces_universal

end Agent4ZeroRun
