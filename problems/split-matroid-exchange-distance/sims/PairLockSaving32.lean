import Lean

namespace PairLockSaving32

/-- A list of pairs of membership bits at the same row indices. -/
def leftCount : List (Bool × Bool) → Nat
  | [] => 0
  | (a, _) :: t => (if a then 1 else 0) + leftCount t

def rightCount : List (Bool × Bool) → Nat
  | [] => 0
  | (_, b) :: t => (if b then 1 else 0) + rightCount t

def bothCount : List (Bool × Bool) → Nat
  | [] => 0
  | (a, b) :: t => (if a && b then 1 else 0) + bothCount t

/-- Inclusion-exclusion, without any permutation of row indices. -/
theorem incidence_bound (l : List (Bool × Bool)) :
    leftCount l + rightCount l ≤ l.length + bothCount l := by
  induction l with
  | nil => simp [leftCount, rightCount, bothCount]
  | cons h t ih =>
    rcases h with ⟨a,b⟩
    cases a <;> cases b <;>
      simp [leftCount, rightCount, bothCount] <;> omega

/-- Exact inclusion-exclusion if every row contains at least one of the labels. -/
theorem coverage_eq (l : List (Bool × Bool))
    (h : ∀ z ∈ l, z.1 = true ∨ z.2 = true) :
    leftCount l + rightCount l = l.length + bothCount l := by
  induction l with
  | nil => simp [leftCount, rightCount, bothCount]
  | cons z t ih =>
    have ht : ∀ w ∈ t, w.1 = true ∨ w.2 = true := by
      intro w hw
      exact h w (by simp [hw])
    have hz := h z (by simp)
    have htail := ih ht
    rcases z with ⟨a,b⟩
    cases a <;> cases b <;>
      simp [leftCount, rightCount, bothCount] at * <;> omega

/-- The selected a-row contributes at least one joint occurrence. -/
theorem has_joint (l : List (Bool × Bool))
    (h : (true,true) ∈ l) : 1 ≤ bothCount l := by
  induction l with
  | nil => simp at h
  | cons z t ih =>
    rcases z with ⟨a,b⟩
    cases a <;> cases b
    · simp [bothCount] at h ⊢
      exact ih h
    · simp [bothCount] at h ⊢
      exact ih h
    · simp [bothCount] at h ⊢
      exact ih h
    · simp [bothCount]

/-- The exceptional source covers the pair {b,c} and has a joint occurrence.
Increasing the b-multiplicity by one, keeping c fixed, forces excess two. -/
theorem transferred_dense (l : List (Bool × Bool)) (b c : Nat)
    (hcover : ∀ z ∈ l, z.1 = true ∨ z.2 = true)
    (hjoint : (true,true) ∈ l)
    (hb : b = leftCount l + 1) (hc : c = rightCount l) :
    l.length + 2 ≤ b + c := by
  have h := coverage_eq l hcover
  have h' := has_joint l hjoint
  omega

/-- b and c are distinct actual labels, each membership list compares two
compatible tuples at the original indices. Their agreements add. -/
theorem four_agreements (lb lc : List (Bool × Bool)) (n : Nat)
    (hbl : lb.length = n) (hcl : lc.length = n)
    (hb : leftCount lb = rightCount lb)
    (hc : leftCount lc = rightCount lc)
    (hdense : n + 2 ≤ leftCount lb + leftCount lc) :
    4 ≤ bothCount lb + bothCount lc := by
  have b := incidence_bound lb
  have c := incidence_bound lc
  omega

/-- Balance cost can exceed three by e+f; each exceptional side has an
extra unit of internal saving. The formulation avoids Nat subtraction
inside the side bounds. -/
theorem sharp_gluing_budget (s t e f balance ds dt : Nat)
    (hs : 1 ≤ s) (ht : 1 ≤ t)
    (hbal : balance ≤ 3+e+f)
    (hds : ds+3+e ≤ 3*s) (hdt : dt+3+f ≤ 3*t) :
    balance+ds+dt ≤ 3*(s+t-1) := by omega

#print axioms incidence_bound
#print axioms coverage_eq
#print axioms has_joint
#print axioms transferred_dense
#print axioms four_agreements
#print axioms sharp_gluing_budget

end PairLockSaving32
