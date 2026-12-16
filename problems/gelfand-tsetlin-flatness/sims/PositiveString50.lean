import Std

namespace PositiveString50

-- A surviving top-degree Vandermonde term is indexed by a permutation pi.
-- The exponents in the paired column are the complement of a'.
def Compatible (d s : Nat) (a a' : Fin s → Nat) (pi : Fin s → Fin s) : Prop :=
  ∀ j, a j + (d - (j.val + 1) - a' j) + (pi j).val = d - 1

theorem diagonal_unique {d s : Nat} (hs : s ≤ d)
    (a : Fin s → Nat) (ha : ∀ j, a j ≤ d - (j.val + 1))
    (pi : Fin s → Fin s) (h : Compatible d s a a pi) :
    ∀ j, pi j = j := by
  intro j
  apply Fin.ext
  have hj := j.isLt
  have hb := ha j
  have hm := h j
  omega

theorem diagonal_exists {d s : Nat} (hs : s ≤ d)
    (a : Fin s → Nat) (ha : ∀ j, a j ≤ d - (j.val + 1)) :
    Compatible d s a a id := by
  intro j
  have hj := j.isLt
  have hb := ha j
  simp only [id_eq]
  omega

-- At the first strictly larger lexicographic row coordinate, pi would
-- repeat an already used value. This proves upper triangularity.
theorem no_larger_lex_row {d s : Nat} (hs : s ≤ d)
    (a a' : Fin s → Nat) (hb : ∀ j, a' j ≤ d - (j.val + 1))
    (pi : Fin s → Fin s) (hp : Function.Injective pi)
    (h : Compatible d s a a' pi) (j : Fin s)
    (heq : ∀ k : Fin s, k.val < j.val → a k = a' k)
    (hgt : a' j < a j) : False := by
  have hj := j.isLt
  have hm := h j
  have hjb := hb j
  have hlt : (pi j).val < j.val := by omega
  let k := pi j
  have hk : k.val < j.val := hlt
  have hka := heq k hk
  have hkb := hb k
  have hkm := h k
  have hkl := k.isLt
  have he : pi k = k := by
    apply Fin.ext
    omega
  have hk' : pi k = pi j := he
  have hjk : k = j := hp hk'
  have hv : k.val = j.val := congrArg Fin.val hjk
  omega

-- If a total degree exceeds s(d-1), at least one exponent must be >=d.
theorem bounded_sum (d : Nat) (xs : List Nat)
    (h : ∀ x ∈ xs, x < d) : xs.sum ≤ xs.length * (d - 1) := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx : x < d := h x (by simp)
    have ht : ∀ y ∈ xs, y < d := by
      intro y hy
      exact h y (by simp [hy])
    have hi := ih ht
    simp only [List.sum_cons, List.length_cons, Nat.succ_mul]
    omega

theorem above_cap_has_large_exponent (d : Nat) (xs : List Nat)
    (h : xs.length * (d - 1) < xs.sum) : ∃ x ∈ xs, d ≤ x := by
  apply Classical.byContradiction
  intro hn
  have hb : ∀ x ∈ xs, x < d := by
    intro x hx
    by_cases hh : x < d
    · exact hh
    · exact False.elim (hn ⟨x, hx, by omega⟩)
  have hle := bounded_sum d xs hb
  omega

-- The total cap of a length-s string equals the tensor degree cap minus
-- the Vandermonde degree. State it via the recursive triangular number.
def tri : Nat → Nat
  | 0 => 0
  | n+1 => tri n + n

def boxCap (d : Nat) : Nat → Nat
  | 0 => 0
  | n+1 => boxCap d n + (d - (n+1))

theorem box_cap_identity (d s : Nat) (hs : s ≤ d) :
    boxCap d s + tri s = s * (d - 1) := by
  induction s with
  | zero => simp [boxCap, tri]
  | succ s ih =>
    have hsd : s ≤ d := by omega
    have hi := ih hsd
    simp only [boxCap, tri, Nat.succ_mul]
    omega

end PositiveString50

#print axioms PositiveString50.diagonal_unique
#print axioms PositiveString50.diagonal_exists
#print axioms PositiveString50.no_larger_lex_row
#print axioms PositiveString50.bounded_sum
#print axioms PositiveString50.above_cap_has_large_exponent
#print axioms PositiveString50.box_cap_identity
