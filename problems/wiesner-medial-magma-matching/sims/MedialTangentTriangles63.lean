import Std
namespace MedialTangentTriangles63

variable {S : Type} (op : S → S → S)
def Medial : Prop := ∀ a b c d, op (op a b) (op c d) = op (op a c) (op b d)

theorem triangle_witness (hm : Medial op) (a b c z w t : S)
    (hz : op a b=z) (hw : op a c=w) (ht : op b c=t) :
    op (op a a) t=op z w := by
  simpa only [hz,hw,ht] using hm a a b c

-- A color whose multiplicity exceeds the global histogram overlap
-- can have only one row owner.
theorem unique_heavy_owner [DecidableEq S]
    (count : S → S → Nat) (R : Nat)
    (cap : ∀ d d' e, d ≠ d' → min (count d e) (count d' e) ≤ R)
    (d d' e : S) (h : R < count d e) (h' : R < count d' e) : d=d' := by
  by_cases hd : d=d'
  · exact hd
  · have hh := cap d d' e hd
    omega

-- In particular, two good contexts with the same label pair have
-- the same diagonal even though diagonals were not assumed constant.
theorem pair_context_owner [DecidableEq S]
    (count : S → S → Nat) (R : Nat)
    (cap : ∀ d d' e, d ≠ d' → min (count d e) (count d' e) ≤ R)
    (a a' z w : S)
    (h : R < count (op a a) (op z w))
    (h' : R < count (op a' a') (op z w)) :
    op a a=op a' a' :=
  unique_heavy_owner count R cap _ _ _ h h'

-- If every multiplicity except possibly the first is at most R,
-- the column sum is at most first + (#remaining)*R.
def ss : List Nat → Nat
  | [] => 0
  | x::xs => x + ss xs

theorem capped_sum (xs : List Nat) (R : Nat)
    (h : ∀ x ∈ xs, x ≤ R) : ss xs ≤ xs.length*R := by
  induction xs with
  | nil => simp [ss]
  | cons x xs ih =>
    have hx := h x (by simp)
    have hxs : ∀ y ∈ xs, y ≤ R := by
      intro y hy
      exact h y (by simp [hy])
    have hh := ih hxs
    simp only [ss, List.length_cons, Nat.add_mul, Nat.one_mul]
    omega

theorem one_exception_sum (xs : List Nat) (first m R : Nat)
    (hf : first ≤ m) (h : ∀ x ∈ xs, x ≤ R) :
    first+ss xs ≤ m+xs.length*R := by
  have hh := capped_sum xs R h
  omega

#print axioms triangle_witness
#print axioms unique_heavy_owner
#print axioms pair_context_owner
#print axioms capped_sum
#print axioms one_exception_sum
end MedialTangentTriangles63
