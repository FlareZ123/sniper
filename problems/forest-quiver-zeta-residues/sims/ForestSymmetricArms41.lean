import Std

namespace ForestSymmetricArms41

/-- The outgoing-arm mass budget forces the arm index below an integer
    valuation level.  No division or approximation is used. -/
theorem arm_index_separation (M m L B S D u : Nat)
    (hm : u + 1 <= m) (hbudget : m * B < M)
    (hS : S <= L * B) (hDS : D + S = L * M)
    (hD : D <= u * M) : L <= u := by
  apply Nat.le_of_not_gt
  intro hn
  have hL : u + 1 <= L := by omega
  have hBM : B < M := by
    have hb : B <= m * B := by
      calc
        B = 1 * B := by simp
        _ <= m * B := Nat.mul_le_mul_right B (by omega)
    omega
  have hlt : (u + 1) * B < M :=
    Nat.lt_of_le_of_lt (Nat.mul_le_mul_right B hm) hbudget
  have hsplit : M - B + B = M := Nat.sub_add_cancel (by omega)
  have h1 : (u + 1) * (M - B) + (u + 1) * B = (u + 1) * M := by
    rw [<- Nat.mul_add, hsplit]
  have h2 : (u + 1) * M = u * M + M := by rw [Nat.add_mul, Nat.one_mul]
  have h3 : u * M < (u + 1) * (M - B) := by omega
  have h4 : (u + 1) * (M - B) <= L * (M - B) := Nat.mul_le_mul_right _ hL
  have h5 : L * (M - B) + L * B = L * M := by rw [<- Nat.mul_add, hsplit]
  omega

/-- In particular, a nonzero arm sum cannot have integer level uM. -/
theorem no_integer_arm_tie (M m L B S D u : Nat)
    (hm : u + 1 <= m) (hbudget : m * B < M)
    (hS : S <= L * B) (hDS : D + S = L * M)
    (hpos : 0 < S) : D ≠ u * M := by
  intro heq
  have hL := arm_index_separation M m L B S D u hm hbudget hS hDS (by omega)
  have h := Nat.mul_le_mul_right M hL
  omega

/-- Any tie below the integer level has exactly the indicated rank index
    and exact sum of suffix masses. -/
theorem exact_fractional_arm_tie (M L S D v t : Nat)
    (hS0 : 0 < S) (hSM : S < M)
    (ht0 : 0 < t) (htM : t < M)
    (h1 : D + S = L * M) (h2 : D + t = v * M) : L = v /\ S = t := by
  have hLv : L <= v := by
    apply Nat.le_of_not_gt
    intro hn
    have hh : v + 1 <= L := by omega
    have h := Nat.mul_le_mul_right M hh
    rw [Nat.add_mul, Nat.one_mul] at h
    omega
  have hvL : v <= L := by
    apply Nat.le_of_not_gt
    intro hn
    have hh : L + 1 <= v := by omega
    have h := Nat.mul_le_mul_right M hh
    rw [Nat.add_mul, Nat.one_mul] at h
    omega
  have heq : L = v := by omega
  subst v
  exact ⟨rfl, by omega⟩

/-- Exponents from a one-arm correction are beyond half the total mass. -/
theorem arm_exponent_half (M m B bi : Nat)
    (hm : 2 <= m) (hbudget : m * B < M) (hbi : bi <= B) :
    M < 2 * (M - bi) := by
  have h := Nat.mul_le_mul_right B hm
  have hB : 2 * B < M := by omega
  have hbiM : bi <= M := by omega
  have hs := Nat.sub_add_cancel hbiM
  omega

#print axioms arm_index_separation
#print axioms no_integer_arm_tie
#print axioms exact_fractional_arm_tie
#print axioms arm_exponent_half
end ForestSymmetricArms41
