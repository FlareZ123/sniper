import Std

/-!
# Exact finite arithmetic in the orientation-gap nonvanishing proof

The unbounded arithmetic theorem reduces all natural-number parameters obeying
the stated Mann-reduction hypotheses to one of four explicit tuples.  The
bounded check is kernel-reduced with `decide`, not `native_decide`; bounds are
proved from the original divisibility and inequalities.

Mann's theorem, the reduction from the six-term relation to n dividing 60,
and identification of the relevant root of unity are external obligations.
No claim of a complete formal orientation-persistence theorem is made.
-/

namespace CroftMannExceptions34

set_option maxRecDepth 100000
set_option maxHeartbeats 0

def Eligible (n j K : Nat) : Prop :=
  n ∣ 60 ∧ 2*K-1 ≤ n ∧ 5 ≤ K ∧ K%2=1 ∧
    1 ≤ K*j-n ∧ K*j-n < j ∧ Nat.gcd n j=1

instance (n j K : Nat) : Decidable (Eligible n j K) := by
  unfold Eligible
  infer_instance

def Exceptional (n j K h : Nat) : Prop :=
  (n=20 ∧ j=3 ∧ K=7 ∧ h=1) ∨
  (n=30 ∧ j=7 ∧ K=5 ∧ h=5) ∨
  (n=60 ∧ j=7 ∧ K=9 ∧ h=3) ∨
  (n=60 ∧ j=13 ∧ K=5 ∧ h=5)

instance (n j K h : Nat) : Decidable (Exceptional n j K h) := by
  unfold Exceptional
  infer_instance

/-- The actual finite search, over all 61*16*31 parameter triples. -/
theorem bounded_exception_certificate :
    ∀ n : Fin 61, ∀ j : Fin 16, ∀ K : Fin 31,
      Eligible n.val j.val K.val → Exceptional n.val j.val K.val (K.val*j.val-n.val) := by
  decide

/-- The bounds are deductions, not extra bounded-search assumptions. -/
theorem eligible_bounds (n j K : Nat) (h : Eligible n j K) :
    n < 61 ∧ j < 16 ∧ K < 31 := by
  obtain ⟨hdiv,hn,hK,_,hpos,hsmall,_⟩ := h
  have hn60 : n ≤ 60 := Nat.le_of_dvd (by decide) hdiv
  have hprod : 5*j ≤ K*j := Nat.mul_le_mul_right j hK
  omega

/-- Every admissible unbounded tuple is exactly one of the four rows. -/
theorem complete_exception_classification (n j K : Nat) (h : Eligible n j K) :
    Exceptional n j K (K*j-n) := by
  obtain ⟨hn,hj,hK⟩ := eligible_bounds n j K h
  exact bounded_exception_certificate ⟨n,hn⟩ ⟨j,hj⟩ ⟨K,hK⟩ h

/-- Expanded statement with the independent h parameter in the manuscript. -/
theorem complete_four_tuple_classification (n j K h : Nat)
    (hdiv : n ∣ 60) (hn : 2*K-1 ≤ n) (hK : 5 ≤ K) (hodd : K%2=1)
    (hh : h=K*j-n) (hpositive : 1 ≤ h) (hsmall : h < j)
    (hcoprime : Nat.gcd n j=1) : Exceptional n j K h := by
  subst h
  exact complete_exception_classification n j K
    ⟨hdiv,hn,hK,hodd,hpositive,hsmall,hcoprime⟩

/-- The listed rows genuinely meet all hypotheses; the certificate is exact. -/
theorem four_rows_eligible :
    Eligible 20 3 7 ∧ Eligible 30 7 5 ∧ Eligible 60 7 9 ∧ Eligible 60 13 5 := by
  decide

end CroftMannExceptions34

#print axioms CroftMannExceptions34.bounded_exception_certificate
#print axioms CroftMannExceptions34.eligible_bounds
#print axioms CroftMannExceptions34.complete_exception_classification
#print axioms CroftMannExceptions34.complete_four_tuple_classification
#print axioms CroftMannExceptions34.four_rows_eligible
#check CroftMannExceptions34.complete_four_tuple_classification
