import Std
namespace DisjointHits26
def back (q r a : Nat) : Nat := if a ≤ r then r-a else q+r-a
def good (q b : Nat) : Prop := 0 < b ∧ b < q ∧ b ≠ 1 ∧ b ≠ 2 ∧ b ≠ 4
theorem support_cover (q r : Nat) (hq : 7 ≤ q) (hr : r < q) :
    ∃ a, (a=1 ∨ a=2 ∨ a=4) ∧ good q (back q r a) := by
  by_cases h1 : good q (back q r 1)
  · exact ⟨1, Or.inl rfl, h1⟩
  by_cases h2 : good q (back q r 2)
  · exact ⟨2, Or.inr (Or.inl rfl), h2⟩
  by_cases h4 : good q (back q r 4)
  · exact ⟨4, Or.inr (Or.inr rfl), h4⟩
  unfold good back at h1 h2 h4
  split at h1 <;> split at h2 <;> split at h4 <;> omega
theorem back_sum (q r a : Nat) (hq : 7 ≤ q) (_hr : r < q)
    (ha : a=1 ∨ a=2 ∨ a=4) :
    a + back q r a = r ∨ a + back q r a = r+q := by
  unfold back
  split <;> omega
def s9 : Nat → Int
  | 0 => 2
  | 1 => 8
  | n+2 => 8*s9 (n+1)-9*s9 n
theorem s9_growth (n : Nat) : 0 < s9 (n+1) ∧ 4*s9 (n+1) ≤ s9 (n+2) := by
  induction n with
  | zero => decide
  | succ n ih =>
    have hp : s9 (n+2) > 0 := by omega
    change 0 < s9 (n+2) ∧ 4*s9 (n+2) ≤ s9 (n+3)
    rw [show s9 (n+3) = 8*s9 (n+2)-9*s9 (n+1) by rfl]
    omega
theorem s9_upper_step (n : Nat) : s9 (n+2) ≤ 8*s9 (n+1) := by
  rw [s9]
  cases n with
  | zero => decide
  | succ k => have h := (s9_growth k).1; omega
theorem count8 : s9 8 + 8 = 3805002 := by decide
theorem count_all (k : Nat) : 10*s9 (8+k) ≤ (9:Int)^(8+k)-71 := by
  induction k with
  | zero => decide
  | succ k ih =>
    have ht := s9_upper_step (7+k)
    have ht1 : 7+k+1 = 8+k := by omega
    have ht2 : 7+k+2 = 8+k+1 := by omega
    rw [ht1, ht2] at ht
    have hp : 0 ≤ (9:Int)^(8+k) := Int.pow_nonneg (by decide)
    rw [show 8+(k+1)=8+k+1 by omega, Int.pow_succ]
    omega
def s3mul (a b : Fin 6) : Fin 6 :=
  ([#[0,1,2,3,4,5], #[1,0,4,5,2,3], #[2,3,0,1,5,4],
    #[3,2,5,4,0,1], #[4,5,1,0,3,2], #[5,4,3,2,1,0]][a.val]![b.val]!)
theorem s3_cover : ∀ r : Fin 6, ∃ a b : Fin 6,
    (a = 1 ∨ a = 3) ∧ (b = 2 ∨ b = 4 ∨ b = 5) ∧ s3mul a b = r := by decide
#print axioms s3_cover
#print axioms support_cover
#print axioms back_sum
#print axioms s9_growth
#print axioms s9_upper_step
#print axioms count8
#print axioms count_all
end DisjointHits26
