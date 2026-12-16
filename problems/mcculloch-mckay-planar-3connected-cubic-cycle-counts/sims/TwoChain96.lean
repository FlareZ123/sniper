import Std
namespace TwoChain96

def scale (t : Int) : Nat → Int
  | 0 => t
  | n+1 => 128*scale t n+30

theorem scale_identity (t : Int) (n : Nat) :
    127*scale t n+30 = (127*t+30)*128^n := by
  induction n with
  | zero => simp [scale]
  | succ n ih =>
    simp only [scale, Int.pow_succ]
    calc
      127*(128*scale t n+30)+30 = (127*scale t n+30)*128 := by omega
      _ = ((127*t+30)*128^n)*128 := by rw [ih]
      _ = (127*t+30)*(128^n*128) := Int.mul_assoc _ _ _

theorem grouped_gap (a b k : Int)
    (ha : -871600456 ≤ a ∧ a ≤ 871600456)
    (hb : -8057 ≤ b ∧ b ≤ 8057) (hk : 0 ≤ k) :
    -(871600456*k+8057) ≤ a*k+b ∧ a*k+b ≤ 871600456*k+8057 := by
  have h1 := Int.mul_le_mul_of_nonneg_right ha.1 hk
  have h2 := Int.mul_le_mul_of_nonneg_right ha.2 hk
  omega

theorem initial_overlap (L : Int) (hL : 6863060 ≤ L) :
    871600456+8057 ≤ 127*(L+1) := by omega

theorem overlap_step (k L : Int) (hk : 1 ≤ k)
    (hL : 14666155408724*k-8057 ≤ 127*L) :
    871600456*(16384*k)+8057 ≤ 127*(L+1) := by omega

theorem positive_width (k L : Int) (hk : 1 ≤ k)
    (hL : 14666155408724*k-8057 ≤ 127*L) : k ≤ L := by omega

theorem compact_filler : (5796 * 40^3 - 510 : Nat) ≥ 39 * 6863060 := by decide

#print axioms scale_identity
#print axioms grouped_gap
#print axioms initial_overlap
#print axioms overlap_step
#print axioms positive_width
#print axioms compact_filler
end TwoChain96
