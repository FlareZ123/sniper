import Std

namespace ThreeStackMonotonicity9

/-- A one-stack continuation that empties the current stack. push models any
    future transfer into stack three; pop records the next output. -/
inductive Drain : List Nat → List Nat → Prop where
  | done : Drain [] []
  | push {x : Nat} {s pops : List Nat} :
      Drain (x :: s) pops → Drain s pops
  | pop {x : Nat} {s pops : List Nat} :
      Drain s pops → Drain (x :: s) (x :: pops)

/-- Entries already in the stack must occur in the future pop sequence in
    their existing top-to-bottom order. New pushes may be interleaved. -/
theorem lifo_stack_sublist_pops {s pops : List Nat}
    (h : Drain s pops) : s.Sublist pops := by
  induction h with
  | done => exact List.Sublist.slnil
  | @push x s pops h ih =>
      exact List.Sublist.trans (List.Sublist.cons x (List.Sublist.refl s)) ih
  | @pop x s pops h ih =>
      exact List.Sublist.cons_cons x ih

/-- A stack that can be completely drained into a strictly increasing output
    stream is itself strictly increasing from top to bottom. -/
theorem successful_stack_order {s pops : List Nat}
    (h : Drain s pops)
    (hout : pops.Pairwise (· < ·)) : s.Pairwise (· < ·) := by
  exact List.Pairwise.sublist (lifo_stack_sublist_pops h) hout

/-- Therefore a new transfer onto a nonempty third stack must be smaller
    than its current top. In the C++ bottom-to-top vector representation,
    this is exactly v < c.back(). -/
theorem transfer_must_be_below_top {v top : Nat} {rest pops : List Nat}
    (h : Drain (v :: top :: rest) pops)
    (hout : pops.Pairwise (· < ·)) : v < top := by
  have hs := successful_stack_order h hout
  exact (List.pairwise_cons.mp hs).1 top (by simp)

/-- If the next output is followed in the third stack by a transferred
    second-stack suffix and then the old third stack, strict stack order
    forces the suffix itself to be increasing and every boundary to be
    increasing. This is the order condition checked by the second prune. -/
theorem buried_second_stack_suffix_order {r : Nat} {suffix oldThird : List Nat}
    (h : ((r :: suffix) ++ oldThird).Pairwise (· < ·)) :
    suffix.Pairwise (· < ·) ∧
      (∀ x, x ∈ suffix → r < x) ∧
      (∀ y, y ∈ oldThird → r < y) ∧
      (∀ x, x ∈ suffix → ∀ y, y ∈ oldThird → x < y) := by
  have hsplit := List.pairwise_append.mp h
  have hleft := hsplit.1
  have hcross := hsplit.2.2
  have hleft' := List.pairwise_cons.mp hleft
  refine ⟨hleft.tail, hleft'.1, ?_, ?_⟩
  · intro y hy
    exact hcross r (by simp) y hy
  · intro x hx y hy
    exact hcross x (by simp [hx]) y hy

/-- Applied to the third-stack configuration forced when the next output is
    buried in stack two, a successful drain yields the exact suffix test. -/
theorem buried_output_forces_suffix_order {r : Nat} {suffix oldThird pops : List Nat}
    (h : Drain ((r :: suffix) ++ oldThird) pops)
    (hout : pops.Pairwise (· < ·)) :
    suffix.Pairwise (· < ·) ∧
      (∀ x, x ∈ suffix → r < x) ∧
      (∀ y, y ∈ oldThird → r < y) ∧
      (∀ x, x ∈ suffix → ∀ y, y ∈ oldThird → x < y) := by
  exact buried_second_stack_suffix_order (successful_stack_order h hout)

#print axioms lifo_stack_sublist_pops
#print axioms successful_stack_order
#print axioms transfer_must_be_below_top
#print axioms buried_second_stack_suffix_order
#print axioms buried_output_forces_suffix_order

end ThreeStackMonotonicity9
