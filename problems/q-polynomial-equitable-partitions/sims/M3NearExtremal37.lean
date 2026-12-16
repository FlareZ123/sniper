import Std

/-! Arithmetic and residue-partition cores of the five-primary M3 closure.
The Fourier/Ramanujan and graph-to-grade bridges are proved in the manuscript. -/
namespace M3NearExtremal37

theorem terminalDigits (k a b : Int) (hk : 7 <= k)
    (ha : -16 <= a ∧ a <= 16) (hb : -16 <= b ∧ b <= 16)
    (heq : 15*k = (k-1)*b+a) (hdiff : a ≠ b) :
    b = 16 ∧ a = 16-k := by
  have hb' : 15 <= b := by
    by_cases h : 15 <= b
    · exact h
    · have H := Int.mul_le_mul_of_nonneg_left (show b <= 14 by omega)
        (show 0 <= k-1 by omega)
      rw [Int.sub_mul] at H heq
      omega
  have hc : b = 15 ∨ b = 16 := by omega
  rcases hc with h | h <;> subst b <;> rw [Int.sub_mul] at heq <;> omega

theorem boundedMultiple (m b : Int) (hm : m = 3 ∨ m = 5)
    (hb : -8 <= b ∧ b <= 8) (hdvd : m ∣ b) : -6 <= b ∧ b <= 6 := by
  rcases hm with hm | hm <;> subst m
  all_goals
    rw [Int.dvd_iff_emod_eq_zero] at hdvd
    omega

theorem digitDifference (m a b : Int) (hm : m = 3 ∨ m = 5)
    (ha : -8 <= a ∧ a <= 8) (hb : -8 <= b ∧ b <= 8)
    (hdvd : m ∣ b) : -14 <= a-b ∧ a-b <= 14 := by
  have H := boundedMultiple m b hm hb hdvd
  omega

-- dU/dW: D is outside the common EABC class; fU/fW: F occurs
-- on the respective three-anchor slab; lU/lW: F joins EABC.
-- At a slab with F, the word bound at the lifted unit coordinate
-- gives fU => lU and fW => lW.
def good (dU dW fU lW : Bool) : Bool :=
  (dU || !dW) && (!fU || lW)

def cross (dU dW fU fW lU lW : Bool) : Bool :=
  (!dU && dW && !fU && fW && !lU && lW) ||
  (dU && !dW && fU && !fW && lU && !lW)

theorem partitionDichotomy :
    ∀ dU dW fU fW lU lW : Bool,
    (fU = true → lU = true) → (fW = true → lW = true) →
    (good dU dW fU lW = true ∨ good dW dU fW lU = true ∨
      cross dU dW fU fW lU lW = true) := by decide

-- A DF pair can match only a low-low or low-D pair.  This forces F low.
def pairEq (a b c d : Nat) : Prop :=
  (a = c ∧ b = d) ∨ (a = d ∧ b = c)

theorem gradeSixLow (l d f c e : Nat)
    (hc : c = l ∨ c = d) (he : e = l ∨ e = d)
    (hlow : c = l ∨ e = l) (hpair : pairEq d f c e) : f = l := by
  unfold pairEq at hpair
  rcases hpair with ⟨hd,hf⟩ | ⟨hd,hf⟩ <;> omega

#print axioms terminalDigits
#print axioms boundedMultiple
#print axioms digitDifference
#print axioms partitionDichotomy
#print axioms gradeSixLow
end M3NearExtremal37
