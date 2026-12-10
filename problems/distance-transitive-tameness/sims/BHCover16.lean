import Std

namespace BHCover16
abbrev F := Fin 3

-- Index 3,5,6,7,8,9 among the ten oriented directions.
def zeroRows (a b c d e f : F) : Prop :=
  2*c + 2*e + 2*f = 0 ∧
  2*a + b + 2*e + 2*f = 0 ∧
  2*a + 2*c + d + 2*f = 0 ∧
  2*a + b + 2*c + d + 2*e = 0

def normalForm (a b c d e f : F) : Prop :=
  c = a-b ∧ d = -b ∧ e = a+b ∧ f = a

instance (a b c d e f : F) : Decidable (zeroRows a b c d e f) :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _ ∧ _))
instance (a b c d e f : F) : Decidable (normalForm a b c d e f) :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _ ∧ _))

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem voltage_normal_form : ∀ a b c d e f : F,
    zeroRows a b c d e f ↔ normalForm a b c d e f := by decide

def distinct3 (a b c : F) : Prop := a ≠ b ∧ a ≠ c ∧ b ≠ c
instance (a b c : F) : Decidable (distinct3 a b c) := inferInstanceAs (Decidable (_ ∧ _ ∧ _))

-- Endpoint 1 has the sums b-a, -a-b, -a.
-- Endpoint 14 has the sums a, -a, -b-(-b)=0.
theorem two_nonzero_parameters : ∀ a b : F,
    (distinct3 (b-a) (-a-b) (-a) ∧ distinct3 a (-a) 0) ↔ (a ≠ 0 ∧ b ≠ 0) := by decide

theorem double_cover_parity_impossible (m : Nat) (h : 5*m = 4*(81-m)) (hm : m ≤ 81) :
    m = 36 ∧ m ≠ 20 := by omega

theorem six_cover_stabilizer_impossible (n : Nat) (h1 : n ∣ 2880) (h2 : 100 ∣ n) : False := by
  have h := Nat.dvd_trans h2 h1
  exact (by decide : ¬ (100 ∣ 2880)) h

-- For the translation group argument: H_x has order divisible by 360;
-- deck-free implies the full group order divides 233280, impossible.
theorem trivial_deck_impossible (n : Nat) (h1 : 360 ∣ n) (h2 : 243*n ∣ 233280) : False := by
  obtain ⟨k,hk⟩ := h1
  have h : 87480 ∣ 243*n := by
    refine ⟨k, ?_⟩
    rw [hk]; omega
  exact (by decide : ¬ (87480 ∣ 233280)) (Nat.dvd_trans h h2)

#print axioms voltage_normal_form
#print axioms two_nonzero_parameters
#print axioms double_cover_parity_impossible
#print axioms six_cover_stabilizer_impossible
#print axioms trivial_deck_impossible
end BHCover16
