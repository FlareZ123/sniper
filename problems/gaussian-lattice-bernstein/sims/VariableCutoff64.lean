import Std

namespace VariableCutoff64

-- The compact-cluster charge: min(m,kappa)^d <= m*kappa^(d-1).
theorem compact_charge (m kappa k : Nat) :
    min m kappa ^ (k+1) <= m * kappa^k := by
  rw [Nat.pow_succ]
  calc
    min m kappa ^ k * min m kappa <= kappa^k * m :=
      Nat.mul_le_mul (Nat.pow_le_pow_left (Nat.min_le_right ..) k) (Nat.min_le_left ..)
    _ = m*kappa^k := Nat.mul_comm ..

-- A Lipschitz tent is large near any node whose distance is below its cutoff.
theorem tent_near (D C L dist : Nat) (hD : C+1 <= D)
    (h : dist <= C*L) : L <= D*L-dist := by
  have hh : (C+1)*L <= D*L := Nat.mul_le_mul_right L hD
  rw [Nat.add_mul, Nat.one_mul] at hh
  omega

-- Small tents give a certified far-distance threshold.
theorem tent_far (D L dist : Nat) (hL : 1 <= L) (hD : 4 <= D)
    (h : D*L-dist <= 4) : (D-4)*L <= dist := by
  have h1 : D*L <= dist+4 := by omega
  have h2 : (D-4)*L+4*L = D*L := by
    rw [<- Nat.add_mul]
    have he : D-4+4 = D := by omega
    rw [he]
  have h3 : 4 <= 4*L := by simpa using Nat.mul_le_mul_left 4 hL
  omega

-- The relative frequency cutoff follows from the near case.
theorem freq_near (C L R eta : Nat) (hL : L <= R) (h : C*R <= eta) : C*L <= eta :=
  Nat.le_trans (Nat.mul_le_mul_left C hL) h

-- Elementary factor for the high-frequency square threshold.
theorem square_add (a b : Nat) : a^2 <= a^2+b^2 := by omega

-- Counted union may be charged by all individual volumes, without disjointness.
theorem max_le_sum (xs : List Nat) (x : Nat) (hx : x ∈ xs) : x <= xs.sum := by
  induction xs with
  | nil => simp at hx
  | cons y ys ih =>
    rcases List.mem_cons.mp hx with h | h
    · subst y
      simp
    · simp [List.sum_cons]
      have hy := ih h
      omega

#print axioms compact_charge
#print axioms tent_near
#print axioms tent_far
#print axioms freq_near
#print axioms square_add
#print axioms max_le_sum
end VariableCutoff64
