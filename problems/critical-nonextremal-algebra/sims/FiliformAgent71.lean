import Std

/-! Symbolic all-dimension multiplication-table core for Agent 71's
filiform critical/non-extremal companion. Index 0 is a zero sentinel,
1,...,n-1 are the powers of a, and n is b. Indices > n are treated as zero.
No external Mathlib or native-decide axioms are required. The field-vector
space extension and classification proof are in the companion manuscript. -/
namespace FiliformAgent71

def pp (n i j : Nat) : Prop := 0 < i ∧ 0 < j ∧ i+j < n
instance (n i j : Nat) : Decidable (pp n i j) := by unfold pp; infer_instance

def out (n i j : Nat) : Nat :=
  if pp n i j then i+j
  else if (i=1 ∧ j=n) ∨ (i=n ∧ j=n) then n-1
  else 0

def weight (n : Nat) (lam nu : Int) (i j : Nat) : Int :=
  if pp n i j then 1
  else if i=1 ∧ j=n then lam
  else if i=n ∧ j=n then nu
  else 0

set_option maxHeartbeats 3000000 in
theorem out_assoc (n i j k : Nat) (hn : 4 ≤ n) :
    out n (out n i j) k = out n i (out n j k) := by
  simp only [out, pp]
  repeat' first | omega | split
  all_goals omega

set_option maxHeartbeats 3000000 in
theorem weight_assoc (n i j k : Nat) (lam nu : Int) (hn : 4 ≤ n) :
    weight n lam nu i j * weight n lam nu (out n i j) k =
      weight n lam nu j k * weight n lam nu i (out n j k) := by
  simp only [weight, out, pp]
  repeat' first | omega | split
  all_goals simp_all <;> omega

def tripleOK (n i j k : Nat) : Prop := 0 < i ∧ 0 < j ∧ 0 < k ∧ i+j+k < n
instance (n i j k : Nat) : Decidable (tripleOK n i j k) := by unfold tripleOK; infer_instance

set_option maxHeartbeats 3000000 in
theorem triple_out (n i j k : Nat) (hn : 4 ≤ n) :
    out n (out n i j) k = if tripleOK n i j k then i+j+k else 0 := by
  simp only [out, pp, tripleOK]
  repeat' first | omega | split
  all_goals omega

set_option maxHeartbeats 3000000 in
theorem triple_weight (n i j k : Nat) (lam nu : Int) (hn : 4 ≤ n) :
    weight n lam nu i j * weight n lam nu (out n i j) k =
      if tripleOK n i j k then 1 else 0 := by
  simp only [weight, out, pp, tripleOK]
  repeat' first | omega | split
  all_goals simp_all <;> omega

theorem mixed_commutator (n : Nat) (lam nu : Int) (hn : 4 ≤ n) :
    out n 1 n = n-1 ∧ weight n lam nu 1 n = lam ∧
    out n n 1 = 0 ∧ weight n lam nu n 1 = 0 := by
  simp only [out, weight, pp]
  repeat' first | omega | split
  all_goals simp_all <;> omega

theorem determinant_scalar (a b c d lam : Int) :
    (a*b + lam*a*d) - (b*a + lam*c*b) = lam*(a*d-b*c) := by
  grind

#print axioms triple_out
#print axioms triple_weight
#print axioms mixed_commutator
#print axioms determinant_scalar
#print axioms out_assoc
#print axioms weight_assoc
end FiliformAgent71
