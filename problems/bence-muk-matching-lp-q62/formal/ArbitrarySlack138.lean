import Std

namespace A138

/-- The right-justified prefix of a block of length L, with c selected
positions, is dominated by the linear interpolation of its endpoints. -/
theorem rightJustifyScaled (L c t : Nat) (hc : c ≤ L) (ht : t ≤ L) :
    L * (c - (L - t)) ≤ t * c := by
  by_cases h : c ≤ L - t
  · rw [Nat.sub_eq_zero_of_le h, Nat.mul_zero]
    exact Nat.zero_le _
  · let d := L - t
    let u := c - d
    have hd : d + t = L := Nat.sub_add_cancel ht
    have hdc : d ≤ c := by dsimp [d]; omega
    have hu : d + u = c := by dsimp [u]; omega
    have hut : u ≤ t := by omega
    change L * u ≤ t * c
    calc
      L * u = (d + t) * u := by rw [hd]
      _ = d * u + t * u := Nat.add_mul d t u
      _ ≤ d * t + t * u := Nat.add_le_add_right (Nat.mul_le_mul_left d hut) _
      _ = t * (d + u) := by rw [Nat.mul_add, Nat.mul_comm d t]
      _ = t * c := by rw [hu]

def weightedTotal : List (Nat × Nat) → Nat
  | [] => 0
  | (m,c) :: xs => m*c + weightedTotal xs

def weightedRightPrefix (L t : Nat) : List (Nat × Nat) → Nat
  | [] => 0
  | (m,c) :: xs => m * (c - (L-t)) + weightedRightPrefix L t xs

theorem weightedRightScaled (L t : Nat) (xs : List (Nat × Nat))
    (ht : t ≤ L) (hc : ∀ x ∈ xs, x.2 ≤ L) :
    L * weightedRightPrefix L t xs ≤ t * weightedTotal xs := by
  induction xs with
  | nil => simp [weightedRightPrefix, weightedTotal]
  | cons x xs ih =>
    obtain ⟨m,c⟩ := x
    have h1 := rightJustifyScaled L c t (hc (m,c) (by simp)) ht
    have h2 := ih (fun x hx => hc x (by simp [hx]))
    simp only [weightedRightPrefix, weightedTotal, Nat.mul_add]
    have h3 := Nat.mul_le_mul_left m h1
    have hm1 : L * (m * (c - (L-t))) = m * (L * (c - (L-t))) := by
      rw [← Nat.mul_assoc, Nat.mul_comm L m, Nat.mul_assoc]
    have hm2 : t * (m*c) = m * (t*c) := by
      rw [← Nat.mul_assoc, Nat.mul_comm t m, Nat.mul_assoc]
    rw [hm1, hm2]
    exact Nat.add_le_add h3 h2

/-- Endpoint feasibility implies every prefix is feasible for independently
right-justified arguments. This is the integer form of block concavity. -/
theorem rightBlockFeasible (L t s : Nat) (xs : List (Nat × Nat))
    (ht : t ≤ L) (hc : ∀ x ∈ xs, x.2 ≤ L)
    (hend : weightedTotal xs ≤ s + L) :
    weightedRightPrefix L t xs ≤ s + t := by
  by_cases hz : L = 0
  · subst L
    have ht0 : t = 0 := by omega
    subst t
    have hh : weightedRightPrefix 0 0 xs = 0 := by
      induction xs with
      | nil => rfl
      | cons x xs ih =>
        obtain ⟨m,c⟩ := x
        have hc0 : c = 0 := by have := hc (m,c) (by simp); omega
        subst c
        have htail : weightedTotal xs ≤ s + 0 := by simpa [weightedTotal] using hend
        simpa [weightedRightPrefix] using ih (fun x hx => hc x (by simp [hx])) htail
    simp [hh]
  · have hL : 0 < L := Nat.pos_of_ne_zero hz
    have h1 := weightedRightScaled L t xs ht hc
    have h2 := Nat.mul_le_mul_left t hend
    have h3 := Nat.mul_le_mul_right s ht
    have h4 : t * weightedTotal xs ≤ L * (s+t) := by
      calc
        t * weightedTotal xs ≤ t * (s+L) := h2
        _ = t*s + t*L := Nat.mul_add t s L
        _ ≤ L*s + t*L := Nat.add_le_add_right h3 _
        _ = L * (s+t) := by rw [Nat.mul_add, Nat.mul_comm t L]
    exact Nat.le_of_mul_le_mul_left (Nat.le_trans h1 h4) hL

end A138
#print axioms A138.rightJustifyScaled
#print axioms A138.weightedRightScaled
#print axioms A138.rightBlockFeasible
