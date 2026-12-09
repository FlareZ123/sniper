import Std

namespace CapCover3

-- Scalar threshold inequalities used to sandwich the nonlinear envelope
-- by killed transfer. Analytic expectation is separate from these finite
-- nonnegative integer inequalities (scaling gives rational versions).
theorem lowerClip (g d x : Nat) (hd : d ≤ g) (hx : x ≤ d) :
    min g x = x := by omega

theorem upperClip (g d x : Nat) :
    min g x - d ≤ if g ≤ d then 0 else x - d := by
  split <;> omega

theorem positiveClip (g x : Nat) : 0 < min g x ↔ 0 < g ∧ 0 < x := by omega

-- A marker time decreases by the time shift before the first hit. If
-- initial and shifted marker times agree modulo the tower height, a
-- strictly smaller positive shift is impossible.
theorem towerResidue (H i r s : Nat) (hi : 0 < i) (hH : i < H)
    (hr : r = s + i) (hm : r % H = s % H) : False := by
  have hpos : 0 < H := by omega
  have ha := Nat.mod_add_div r H
  have hb := Nat.mod_add_div s H
  have hs : s / H ≤ r / H := Nat.div_le_div_right (by omega)
  have he : i = H * (r / H - s / H) := by
    rw [Nat.mul_sub_left_distrib]
    omega
  have hz : 0 < r / H - s / H := by
    by_cases hzero : r / H - s / H = 0
    · simp [hzero] at he
      omega
    · omega
  have hle : H ≤ H * (r / H - s / H) := by
    simpa using Nat.mul_le_mul_left H (show 1 ≤ r / H - s / H by omega)
  omega

-- Explicit 16-word (out of 32) survivor language attaining saturation
-- for the first time at height 2. Words are encoded as five-bit Nats.
def A2 : List Nat := [1,3,4,5,8,10,11,12,13,14,15,24,25,26,27,30]
def allowed2 (x : Nat) : Bool := A2.contains x

theorem halfCount : A2.length = 16 := by decide

theorem noRepeatedWord : A2.Nodup := by decide

-- Every possible seven-bit word has three successive five-bit windows.
theorem noTriple : ∀ w : Fin 128,
    ¬ (allowed2 (w.val / 4) = true ∧
       allowed2 ((w.val / 2) % 32) = true ∧
       allowed2 (w.val % 32) = true) := by decide

-- 000011 supplies the two successive allowed windows 00001, 00011.
theorem hasPair : allowed2 (3 / 2) = true ∧ allowed2 (3 % 32) = true := by decide

-- For all depths k≥3 put q=2^(k-2). The special low word is q-1,
-- while allowed high words are 2*q,...,4*q-2. Its successor must be
-- another low word, not the special one; hence it is terminal.
def allowedGeneral (q x : Nat) : Prop := x = q-1 ∨ (2*q ≤ x ∧ x+1 < 4*q)

theorem specialTerminal (q b : Nat) (hq : 2 ≤ q) (hb : b ≤ 1) :
    ¬ allowedGeneral q (2*(q-1)+b) := by
  unfold allowedGeneral
  omega

-- No wraparound on the special low word, with the full alphabet 4*q.
theorem specialTerminalModulo (q b : Nat) (hq : 2 ≤ q) (hb : b ≤ 1) :
    ¬ allowedGeneral q ((2*(q-1)+b) % (4*q)) := by
  have hl : 2*(q-1)+b < 4*q := by omega
  rw [Nat.mod_eq_of_lt hl]
  exact specialTerminal q b hq hb

#print axioms lowerClip
#print axioms upperClip
#print axioms positiveClip
#print axioms towerResidue
#print axioms halfCount
#print axioms noRepeatedWord
#print axioms noTriple
#print axioms hasPair
#print axioms specialTerminal
#print axioms specialTerminalModulo
end CapCover3
