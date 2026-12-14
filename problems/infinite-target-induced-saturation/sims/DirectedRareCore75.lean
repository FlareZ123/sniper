import Std

/-- The first `r` chain positions are reserved for the finitely many edited
component copies; the original chain is shifted forward by `r`. -/
def chainShift (r : Nat) : Fin r ⊕ Nat → Nat
  | .inl i => i.val
  | .inr n => r + n

theorem chainShift_injective (r : Nat) : Function.Injective (chainShift r) := by
  intro a b h
  cases a with
  | inl i =>
    cases b with
    | inl j =>
      simp [chainShift] at h
      exact congrArg Sum.inl (Fin.ext h)
    | inr n =>
      simp [chainShift] at h
      have := i.isLt
      omega
  | inr n =>
    cases b with
    | inl j =>
      simp [chainShift] at h
      have := j.isLt
      omega
    | inr m =>
      simp [chainShift] at h
      exact congrArg Sum.inr h

theorem chainShift_reserved_prefix (r : Nat) (i : Fin r) :
    chainShift r (.inl i) < r := by
  simp [chainShift]

theorem chainShift_displaced_tail (r n : Nat) :
    r ≤ chainShift r (.inr n) := by
  simp [chainShift]

#print axioms chainShift_injective
#print axioms chainShift_reserved_prefix
#print axioms chainShift_displaced_tail
