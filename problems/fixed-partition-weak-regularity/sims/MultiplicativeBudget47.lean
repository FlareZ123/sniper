import Std

namespace MultiplicativeBudget47

-- All binary strings of a given length, with their literal multiplicities.
def words : Nat → List (List Bool)
  | 0 => [[]]
  | n+1 => (words n).map (false :: ·) ++ (words n).map (true :: ·)

-- The enumeration really represents the whole uniform binary cube exactly once.
theorem words_length (n : Nat) : (words n).length = 2^n := by
  induction n with
  | zero => decide
  | succ n ih => simp [words, ih, Nat.pow_succ, Nat.mul_two]

theorem words_mem (n : Nat) (w : List Bool) : w ∈ words n ↔ w.length = n := by
  induction n generalizing w with
  | zero => simp [words]
  | succ n ih =>
    cases w with
    | nil => simp [words, List.mem_map]
    | cons a w => cases a <;> simp [words, List.mem_map, ih]

theorem words_nodup (n : Nat) : (words n).Nodup := by
  induction n with
  | zero => simp [words]
  | succ n ih =>
    rw [words, List.nodup_append]
    refine ⟨?_, ?_, ?_⟩
    · change List.Pairwise (· ≠ ·) _
      rw [List.pairwise_map]
      exact ih.imp (fun h eq => h (List.cons.inj eq).2)
    · change List.Pairwise (· ≠ ·) _
      rw [List.pairwise_map]
      exact ih.imp (fun h eq => h (List.cons.inj eq).2)
    · intro a ha b hb
      obtain ⟨u, _, rfl⟩ := List.mem_map.mp ha
      obtain ⟨v, _, rfl⟩ := List.mem_map.mp hb
      simp

def matchCount : List Bool → List Bool → Nat
  | a::as, b::bs => (if a == b then 1 else 0) + matchCount as bs
  | _, _ => 0

def totalWeight (c : List Bool) (ws : List (List Bool)) : Nat :=
  (ws.map fun w => 2 ^ matchCount c w).sum

private theorem sum_scale (a : Nat) (xs : List Nat) :
    (xs.map (a * ·)).sum = a * xs.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih, Nat.mul_add]

private theorem mapped_weight (a b : Bool) (c : List Bool) (ws : List (List Bool)) :
    totalWeight (a::c) (ws.map (b :: ·)) =
      (if a == b then 2 else 1) * totalWeight c ws := by
  unfold totalWeight
  rw [List.map_map]
  have he : (fun w : List Bool => 2 ^ matchCount (a::c) (b::w)) =
      (fun w => (if a == b then 2 else 1) * 2 ^ matchCount c w) := by
    funext w
    simp only [matchCount, Nat.pow_add]
    cases a <;> cases b <;> simp
  change (List.map (fun w => 2 ^ matchCount (a::c) (b::w)) ws).sum = _
  rw [he]
  rw [← sum_scale]
  rw [List.map_map]
  rfl

-- Universal exact generating function; no fixed dimension or enumeration bound.
theorem weight_sum (c : List Bool) : totalWeight c (words c.length) = 3 ^ c.length := by
  induction c with
  | nil => decide
  | cons a c ih =>
    simp only [List.length_cons, words]
    unfold totalWeight at ⊢
    rw [List.map_append, List.sum_append]
    change totalWeight (a::c) ((words c.length).map (false :: ·)) +
      totalWeight (a::c) ((words c.length).map (true :: ·)) = _
    rw [mapped_weight, mapped_weight, ih]
    cases a <;> simp [Nat.pow_succ, Nat.mul_comm, Nat.add_comm] <;> omega

-- A threshold counts at most total weight divided by the threshold weight.
theorem threshold_bound (ws : List (List Bool)) (c : List Bool) (t : Nat) :
    ((ws.filter fun w => decide (t ≤ matchCount c w)).length) * 2^t ≤ totalWeight c ws := by
  induction ws with
  | nil => simp [totalWeight]
  | cons w ws ih =>
    by_cases hw : t ≤ matchCount c w
    · have hp : 2^t ≤ 2^matchCount c w := Nat.pow_le_pow_right (by decide) hw
      simp [hw, totalWeight, Nat.succ_mul] at *
      omega
    · simp [hw, totalWeight] at *
      exact Nat.le_trans ih (Nat.le_add_left _ _)

-- With k=8h and at most k/4 mismatches, the Hamming-ball fraction is ≤2^(-h).
theorem hamming_ball_bound (c : List Bool) (h : Nat) (hc : c.length = 8*h) :
    ((words c.length).filter fun w => decide (6*h ≤ matchCount c w)).length * 2^h ≤ 2^(8*h) := by
  let B := ((words c.length).filter fun w => decide (6*h ≤ matchCount c w)).length
  have hw : B * 2^(6*h) ≤ 3^(8*h) := by
    calc
      B * 2^(6*h) ≤ totalWeight c (words c.length) := threshold_bound _ _ _
      _ = 3^(8*h) := by rw [weight_sum, hc]
  have hp : 3^(8*h) ≤ 2^(13*h) := by
    rw [Nat.pow_mul, Nat.pow_mul]
    exact Nat.pow_le_pow_left (by decide : 3^8 ≤ 2^13) h
  have hB : B ≤ 2^(7*h) := by
    apply Nat.le_of_mul_le_mul_right (c := 2^(6*h)) _ (Nat.two_pow_pos _)
    rw [← Nat.pow_add, show 7*h+6*h = 13*h by omega]
    exact Nat.le_trans hw hp
  calc
    B*2^h ≤ 2^(7*h)*2^h := Nat.mul_le_mul_right _ hB
    _ = 2^(8*h) := by rw [← Nat.pow_add, show 7*h+h=8*h by omega]

-- Impurity and rounding constants used uniformly for all budgets.
theorem impurity (c L b tau eta D : Rat)
    (hc : 0 < c) (hb : L*b ≤ c/64) (ht : tau ≤ c/64)
    (he : 2*L*eta ≤ c/64) (hd : c*D ≤ L*b+tau+2*L*eta) : D ≤ 3/64 := by
  apply Rat.le_of_mul_le_mul_left _ hc
  have H : c*D ≤ c/64+c/64+c/64 := by grind
  have eq : c/64+c/64+c/64 = c*(3/64) := by
    simp only [Rat.div_def]; rw [← Rat.mul_add, ← Rat.mul_add]
    congr 1
    grind
  exact eq ▸ H

-- Two-terminal polarization of the symmetric residual on disjoint supports.
theorem disjoint_cut (a b union cross rho : Rat)
    (h : union = a+b+2*cross) (ha : -rho ≤ a ∧ a ≤ rho)
    (hb : -rho ≤ b ∧ b ≤ rho) (hu : -rho ≤ union ∧ union ≤ rho) :
    -3*rho/2 ≤ cross ∧ cross ≤ 3*rho/2 := by grind

theorem rounding_survives (rho eta weighted actual : Rat)
    (hr : 0 < rho) (he : eta ≤ rho/8) (hw : weighted ≥ rho)
    (ha : actual ≥ weighted-2*eta) : actual/2 > rho/4 := by grind

#print axioms words_length
#print axioms words_mem
#print axioms words_nodup
#print axioms weight_sum
#print axioms threshold_bound
#print axioms hamming_ball_bound
#print axioms impurity
#print axioms disjoint_cut
#print axioms rounding_survives
end MultiplicativeBudget47
