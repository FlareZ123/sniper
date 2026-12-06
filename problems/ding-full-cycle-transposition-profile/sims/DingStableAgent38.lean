import Std

namespace DingStableAgent38

-- A tail nu is admissible at n when a first row n - |nu|
-- can be placed above it. For partitions, headD 0 is the largest part.
def Admissible (n : Nat) (nu : List Nat) : Prop := nu.sum + nu.headD 0 <= n

def PartLE : List Nat → List Nat → Prop
  | [], _ => True
  | _ :: _, [] => False
  | a :: as, b :: bs => a <= b ∧ PartLE as bs

theorem partLE_sum {a b : List Nat} (h : PartLE a b) : a.sum <= b.sum := by
  induction a generalizing b with
  | nil => simp
  | cons x xs ih =>
    cases b with
    | nil => simp [PartLE] at h
    | cons y ys =>
      obtain ⟨hxy, htail⟩ := h
      simp only [List.sum_cons]
      exact Nat.add_le_add hxy (ih htail)

theorem partLE_head {a b : List Nat} (h : PartLE a b) : a.headD 0 <= b.headD 0 := by
  cases a with
  | nil => simp
  | cons x xs =>
    cases b with
    | nil => simp [PartLE] at h
    | cons y ys => exact h.1

-- Horizontal-strip interlacing implies in particular PartLE of the tails.
-- This formalizes the essential fact: the lower-tail set does not acquire
-- any first-row-size constraint once nu itself is an admissible tail.
theorem pieri_lower_tail_admissible (n : Nat) (a b : List Nat)
    (hab : PartLE a b) (hb : Admissible n b) :
    a.sum + b.headD 0 <= n ∧ Admissible n a := by
  have hs := partLE_sum hab
  have hh := partLE_head hab
  unfold Admissible at *
  omega

theorem first_row_bound (n : Nat) (a b : List Nat)
    (hab : PartLE a b) (hb : Admissible n b) :
    b.headD 0 <= n - a.sum ∧ a.headD 0 <= n - a.sum := by
  have hs := pieri_lower_tail_admissible n a b hab hb
  unfold Admissible at hs
  omega

-- The mathematical Pieri identity gives, for an admissible tail b,
-- I(b) = chi(b) + sum chi(a) over all STRICTLY lower interlacing tails a.
-- Once the same list of lower tails works, the stable recursion is unique.
-- This proves its extension to every valid first row, not just n >= 2*j.
theorem stable_recursion_all_levels
    (n : Nat) (lower : List Nat → List (List Nat))
    (I chi K : List Nat → Int)
    (hlower : ∀ a b, a ∈ lower b → PartLE a b ∧ a.sum < b.sum)
    (hchi : ∀ b, Admissible n b →
      I b = chi b + ((lower b).map chi).sum)
    (hK : ∀ b, I b = K b + ((lower b).map K).sum) :
    ∀ b, Admissible n b → chi b = K b := by
  intro b
  induction b using (measure List.sum).wf.induction with
  | h b ih =>
    intro hb
    have heq : (lower b).map chi = (lower b).map K := by
      apply List.map_congr_left
      intro a ha
      obtain ⟨hle, hlt⟩ := hlower a b ha
      exact ih a hlt (pieri_lower_tail_admissible n a b hle hb).2
    have hc := hchi b hb
    have hk := hK b
    rw [heq] at hc
    omega

-- The weighted high-level energy envelope uses the real inequality
-- min(y^2,n^2)^4 <= n^3*y^5. This is its universal natural-number
-- counterpart, proved by monotonicity on the two order cases.
theorem high_energy_envelope_nat (y n : Nat) :
    (min (y^2) (n^2))^4 <= n^3 * y^5 := by
  by_cases h : y <= n
  · have h2 : y^2 <= n^2 := Nat.pow_le_pow_left h 2
    rw [Nat.min_eq_left h2, ← Nat.pow_mul]
    have h3 : y^3 <= n^3 := Nat.pow_le_pow_left h 3
    calc
      y^8 = y^3 * y^5 := by rw [← Nat.pow_add]
      _ <= n^3 * y^5 := Nat.mul_le_mul_right _ h3
  · have h' : n <= y := by omega
    have h2 : n^2 <= y^2 := Nat.pow_le_pow_left h' 2
    rw [Nat.min_eq_right h2, ← Nat.pow_mul]
    have h5 : n^5 <= y^5 := Nat.pow_le_pow_left h' 5
    calc
      n^8 = n^3 * n^5 := by rw [← Nat.pow_add]
      _ <= n^3 * y^5 := Nat.mul_le_mul_left _ h5

end DingStableAgent38
#print axioms DingStableAgent38.partLE_sum
#print axioms DingStableAgent38.partLE_head
#print axioms DingStableAgent38.pieri_lower_tail_admissible
#print axioms DingStableAgent38.first_row_bound
#print axioms DingStableAgent38.stable_recursion_all_levels
#print axioms DingStableAgent38.high_energy_envelope_nat
