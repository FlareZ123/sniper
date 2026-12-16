import Std

/- Arithmetic kernel for the mixed-radix shadow construction.
   The combinatorial identification of projections with prefixes and
   the real-analytic part of the proof remain in the manuscript. -/

def projectionCount (L b P : Nat) : Nat :=
  (L / (b * P)) * P + min P (L % (b * P))

theorem projection_step (L b P : Nat) (hb : 0 < b) (hP : 0 < P) :
    L ≤ projectionCount L b P * b ∧
    projectionCount L b P * b ≤ L + (b - 1) * P := by
  let v := L % (b * P)
  let c := L / (b * P)
  have hv : v < b * P := Nat.mod_lt _ (Nat.mul_pos hb hP)
  have hL : b * (c * P) + v = L := by
    calc
      b * (c * P) + v = (b * P) * c + v := by ac_rfl
      _ = L := Nat.div_add_mod _ _
  have hmul (x : Nat) : b * x = x + (b - 1) * x := by
    have h : b = (b - 1) + 1 := by omega
    calc
      b * x = ((b - 1) + 1) * x := congrArg (· * x) h
      _ = x + (b - 1) * x := by simp [Nat.add_mul, Nat.add_comm]
  have hlow : v ≤ b * min P v := by
    by_cases h : v ≤ P
    · rw [Nat.min_eq_right h, hmul]
      omega
    · rw [Nat.min_eq_left (by omega : P ≤ v)]
      omega
  have hhigh : b * min P v ≤ v + (b - 1) * P := by
    by_cases h : v ≤ P
    · rw [Nat.min_eq_right h, hmul]
      exact Nat.add_le_add_left (Nat.mul_le_mul_left (b - 1) h) v
    · rw [Nat.min_eq_left (by omega : P ≤ v), hmul]
      omega
  have heq : projectionCount L b P * b = b * (c * P) + b * min P v := by
    unfold projectionCount
    rw [Nat.add_mul]
    change (c * P) * b + min P v * b = _
    ac_rfl
  omega

theorem projection_compose (L p v A b E P P' : Nat)
    (hP : P = A * P')
    (hprev : L ≤ p * A ∧ p * A ≤ L + E)
    (hnext : p ≤ v * b ∧ v * b ≤ p + (b - 1) * P') :
    L ≤ v * (A * b) ∧ v * (A * b) ≤ L + E + (b - 1) * P := by
  have hlow := Nat.mul_le_mul_right A hnext.1
  have hhigh := Nat.mul_le_mul_right A hnext.2
  have hv : v * (A * b) = (v * b) * A := by ac_rfl
  have he : (p + (b - 1) * P') * A = p * A + (b - 1) * P := by
    rw [Nat.add_mul, hP]
    ac_rfl
  rw [hv]
  rw [he] at hhigh
  omega

theorem projection_telescoping (q b P : Nat) (hq : q ≤ b) :
    q * ((b - 1) * P) ≤ b * (b * P - P) := by
  have he : b * P - P = (b - 1) * P := by
    rw [Nat.sub_mul, Nat.one_mul]
  rw [he]
  exact Nat.mul_le_mul_right _ hq

theorem radix_pair_bound (b c : Nat) (hb : b = 2 ∨ b = 3)
    (hc : c = 2 ∨ c = 3) (k : Nat) (hk : k ≤ b*c) :
    3 * (c * (b * min 1 (k % b) - k % b) +
         b * (c * min b k - k)) ≤ b*c*(b*c-1) := by
  rcases hb with rfl | rfl <;> rcases hc with rfl | rfl
  all_goals omega

#print axioms projection_step
#print axioms projection_compose
#print axioms projection_telescoping
#print axioms radix_pair_bound
