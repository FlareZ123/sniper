import Std

namespace SpinFrontier74

def bitsValue : List Bool → Nat
  | [] => 0
  | b :: bs => (if b then 1 else 0) + 2 * bitsValue bs

theorem bitsValue_inj {a b : List Bool} (hl : a.length = b.length)
    (hv : bitsValue a = bitsValue b) : a = b := by
  induction a generalizing b with
  | nil => cases b <;> simp_all
  | cons x xs ih =>
    cases b with
    | nil => simp at hl
    | cons y ys =>
      have ht : xs.length = ys.length := by simpa using hl
      cases x <;> cases y <;> simp [bitsValue] at hv ⊢
      · exact ih ht (by omega)
      · omega
      · omega
      · exact ih ht (by omega)

theorem bitsValue_bound (a : List Bool) : bitsValue a < 2 ^ a.length := by
  induction a with
  | nil => decide
  | cons x xs ih =>
    rw [List.length_cons, Nat.pow_succ]
    cases x <;> simp [bitsValue] <;> omega

theorem odd_overlap {D i j h : Nat}
    (hD : 1 ≤ D) (hs : i + j = D - 1 + 2 * h)
    (hn : D ≤ i + j) : i + j - D + 1 = 2 * h := by omega

theorem radical_threshold {n h u : Nat} (hn : n + 1 = 2*h)
    (hu : u ≤ n) : u + (n-u)/2 ≥ h ↔ 0 < u := by omega

theorem layer_repeat {D j : Nat} (hD : 2 ≤ D) :
    (D+j ≥ D-1 ∧ (D+j)%2 = (D-1)%2) ↔
    (D-2+j ≥ D-1 ∧ (D-2+j)%2 = (D-1)%2) := by omega

theorem second_count {D o : Nat} (hD : 2 ≤ D) (ho : 2 ≤ o) :
    (D+o-(D+1))-((D+1)-D) = o-2 := by omega

theorem even_formula {D f : Nat} (hD : 2 ≤ D) (hf : 1 ≤ f) :
    D + 2 * (2^D-1)^f - (D+2) = 2 * (2^D-1)^f - 2 := by omega

theorem odd_formula (D q f : Nat) :
    D + q^D + (2^D-2)^f - (D+2) = q^D + (2^D-2)^f - 2 := by omega

end SpinFrontier74
#print axioms SpinFrontier74.bitsValue_inj
#print axioms SpinFrontier74.bitsValue_bound
#print axioms SpinFrontier74.odd_overlap
#print axioms SpinFrontier74.radical_threshold
#print axioms SpinFrontier74.layer_repeat
#print axioms SpinFrontier74.second_count
#print axioms SpinFrontier74.even_formula
#print axioms SpinFrontier74.odd_formula
