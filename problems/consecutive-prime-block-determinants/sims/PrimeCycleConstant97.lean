import Std.Tactic

namespace PrimeCycleConstant97

def cap (a b : Nat) : Nat := 257 * 4^a * 6^b

theorem cap_pos (a b : Nat) : 0 < cap a b := by
  exact Nat.mul_pos (Nat.mul_pos (by decide) (Nat.pow_pos (by decide : 0 < 4)))
    (Nat.pow_pos (by decide : 0 < 6))

private theorem sum_bound_aux (b : Nat) (hb : 0 < b) :
    ∀ xs : List Nat, (∀ x ∈ xs, x + 1 ≤ b) → xs.sum ≤ xs.length * (b - 1) := by
  intro xs
  induction xs with
  | nil => intro h; simp
  | cons x xs ih =>
      intro h
      have hx : x + 1 ≤ b := h x (by simp)
      have ht : ∀ y ∈ xs, y + 1 ≤ b := by
        intro y hy
        exact h y (by simp [hy])
      have htail := ih ht
      have hx' : x ≤ b - 1 := by omega
      simp only [List.sum_cons, List.length_cons]
      calc
        x + xs.sum ≤ (b - 1) + xs.length * (b - 1) := Nat.add_le_add hx' htail
        _ = (xs.length + 1) * (b - 1) := by rw [Nat.add_mul]; simp; ac_rfl

theorem cut_sum_bound (g b : Nat) (hg : g ≤ 3) (hb : 0 < b)
    (xs : List Nat) (hlen : xs.length = g + 1)
    (hxs : ∀ x ∈ xs, x + 1 ≤ b) :
    g + xs.sum + 1 ≤ 4 * b := by
  have hsum := sum_bound_aux b hb xs hxs
  rw [hlen] at hsum
  calc
    g + xs.sum + 1 ≤ g + (g + 1) * (b - 1) + 1 := by omega
    _ = (g + 1) * ((b - 1) + 1) := by rw [Nat.mul_add]; simp; omega
    _ = (g + 1) * b := by rw [Nat.sub_add_cancel (by omega)]
    _ ≤ 4 * b := Nat.mul_le_mul_right b (by omega)

theorem cut_sum_bound6 (g b : Nat) (hg : g ≤ 5) (hb : 0 < b)
    (xs : List Nat) (hlen : xs.length = g + 1)
    (hxs : ∀ x ∈ xs, x + 1 ≤ b) :
    g + xs.sum + 1 ≤ 6 * b := by
  have hsum := sum_bound_aux b hb xs hxs
  rw [hlen] at hsum
  calc
    g + xs.sum + 1 ≤ g + (g + 1) * (b - 1) + 1 := by omega
    _ = (g + 1) * ((b - 1) + 1) := by rw [Nat.mul_add]; simp; omega
    _ = (g + 1) * b := by rw [Nat.sub_add_cancel (by omega)]
    _ ≤ 6 * b := Nat.mul_le_mul_right b (by omega)

inductive SegmentEvidence : Nat → Nat → Nat → Type
| base (a b n d : Nat) (hd : d < 128) (hn : n ≤ 2 * (d + 1)) : SegmentEvidence a b n
| cutA (a b n g : Nat) (xs : List Nat) (ha : 0 < a) (hg : g ≤ 3)
    (hlen : xs.length = g + 1) (hn : n = g + xs.sum)
    (subs : ∀ x ∈ xs, SegmentEvidence (a - 1) b x) : SegmentEvidence a b n
| cutB (a b n g : Nat) (xs : List Nat) (hb : 0 < b) (hg : g ≤ 5)
    (hlen : xs.length = g + 1) (hn : n = g + xs.sum)
    (subs : ∀ x ∈ xs, SegmentEvidence a (b - 1) x) : SegmentEvidence a b n

theorem segment_bound : ∀ a b n, SegmentEvidence a b n → n + 1 ≤ cap a b := by
  intro a b n h
  induction h with
  | base a b n d hd hn =>
      have hn' : n + 1 ≤ 2 * (d + 1) + 1 := by omega
      have hd' : 2 * (d + 1) + 1 ≤ 257 := by omega
      have h4 : 1 ≤ 4 ^ a := Nat.one_le_pow _ _ (by decide)
      have h6 : 1 ≤ 6 ^ b := Nat.one_le_pow _ _ (by decide)
      have hcap : 257 ≤ cap a b := by
        dsimp [cap]
        calc
          257 = 257 * 1 * 1 := by omega
          _ ≤ 257 * 4 ^ a * 6 ^ b := Nat.mul_le_mul (Nat.mul_le_mul_left 257 (by omega)) h6
      exact Nat.le_trans (Nat.le_trans hn' hd') hcap
  | cutA a b n g xs ha hg hlen hn subs ih =>
      have bpos : 0 < cap (a - 1) b := cap_pos _ _
      have hxs : ∀ x ∈ xs, x + 1 ≤ cap (a - 1) b := by
        intro x hx
        exact ih x hx
      have hcut := cut_sum_bound g (cap (a - 1) b) hg bpos xs hlen hxs
      have hpow : a = a - 1 + 1 := by omega
      have hcap : 4 * cap (a - 1) b = cap a b := by
        dsimp [cap]
        calc
          4 * (257 * 4 ^ (a - 1) * 6 ^ b) = 257 * (4 ^ (a - 1) * 4) * 6 ^ b := by ac_rfl
          _ = 257 * 4 ^ a * 6 ^ b := by
            rw [hpow, Nat.pow_succ]
            have hsub : a - 1 + 1 - 1 = a - 1 := by omega
            rw [hsub]
      calc
        n + 1 = g + xs.sum + 1 := by rw [hn]
        _ ≤ 4 * cap (a - 1) b := hcut
        _ = cap a b := hcap
  | cutB a b n g xs hb hg hlen hn subs ih =>
      have bpos : 0 < cap a (b - 1) := cap_pos _ _
      have hxs : ∀ x ∈ xs, x + 1 ≤ cap a (b - 1) := by
        intro x hx
        exact ih x hx
      have hcut := cut_sum_bound6 g (cap a (b - 1)) hg bpos xs hlen hxs
      have hpow : b = b - 1 + 1 := by omega
      have hcap : 6 * cap a (b - 1) = cap a b := by
        dsimp [cap]
        calc
          6 * (257 * 4 ^ a * 6 ^ (b - 1)) = 257 * 4 ^ a * (6 ^ (b - 1) * 6) := by ac_rfl
          _ = 257 * 4 ^ a * 6 ^ b := by
            rw [hpow, Nat.pow_succ]
            have hsub : b - 1 + 1 - 1 = b - 1 := by omega
            rw [hsub]
      calc
        n + 1 = g + xs.sum + 1 := by rw [hn]
        _ ≤ 6 * cap a (b - 1) := hcut
        _ = cap a b := hcap

theorem segment_cap_six_groups (a b n : Nat) (h : SegmentEvidence a b n)
    (ha : a ≤ 6) (hb : b ≤ 6) :
    n + 1 ≤ 257 * 4^6 * 6^6 := by
  have h0 := segment_bound a b n h
  unfold cap at h0
  calc
    n + 1 ≤ 257 * 4^a * 6^b := h0
    _ ≤ 257 * 4^6 * 6^6 := by
      have h4 : 4^a ≤ 4^6 := Nat.pow_le_pow_right (by decide) ha
      have h6 : 6^b ≤ 6^6 := Nat.pow_le_pow_right (by decide) hb
      calc
        257 * 4^a * 6^b ≤ 257 * 4^6 * 6^b := Nat.mul_le_mul_right (6^b) (Nat.mul_le_mul_left 257 h4)
        _ ≤ 257 * 4^6 * 6^6 := Nat.mul_le_mul_left (257 * 4^6) h6

theorem cycle_cap : 6 * 257 * 4^6 * 6^6 = 294680788992 := by decide

end PrimeCycleConstant97
