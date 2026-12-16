import Std

namespace HighSignedCube77

theorem even_support_obstruction (p H m z : Int)
    (hp : 0 < p) (hodd : p % 2 = 1) (hH : H < 2*p)
    (hlo : -H <= m) (hhi : m <= H)
    (hm : m = p*z) (he : m % 2 = 0) : m = 0 := by
  have hzlo : -1 <= z := by
    by_cases h : -1 <= z
    · exact h
    · have h' : z <= -2 := by omega
      have hm' := Int.mul_le_mul_of_nonneg_left h' (Int.le_of_lt hp)
      rw [← hm] at hm'
      omega
  have hzhi : z <= 1 := by
    by_cases h : z <= 1
    · exact h
    · have h' : 2 <= z := by omega
      have hm' := Int.mul_le_mul_of_nonneg_left h' (Int.le_of_lt hp)
      rw [← hm] at hm'
      omega
  have hz : z = -1 ∨ z = 0 ∨ z = 1 := by omega
  rcases hz with h | h | h <;> subst z <;> simp at hm <;> omega

def row4 : Fin 5 → Nat := fun i => #[1,4,6,4,1][i.val]!
theorem two_mass_four : ∀ i j : Fin 5, i ≠ j → row4 i + row4 j ≤ 10 := by decide

def coeff : Nat → Nat → Nat
  | 0, 0 => 1
  | 0, _ + 1 => 0
  | _+1, 0 => 1
  | n+1, k+1 => coeff n k + coeff n (k+1)
theorem high_levels_adjacent : ∀ t : Fin 6, ∀ i j : Fin 6,
    2 ≤ t.val → i.val < j.val → j.val ≤ t.val →
    2 * (coeff t.val i.val + coeff t.val j.val) > 2^t.val →
    j.val = i.val + 1 := by decide

def cubeWeight (j : Nat) : Nat := if j ≤ 3 then 3-j else j-3
def weighted : Nat := (List.range 7).drop 1 |>.foldl (fun s j => s + coeff 6 j * cubeWeight j) 0
theorem hamming_six : weighted = 57 := by decide

def omitSingletonLoss : Nat := coeff 6 1 * cubeWeight 1
theorem no_singletons_loss : omitSingletonLoss = 12 := by decide

def anchorLoss : Nat := (List.range 6).drop 1 |>.foldl
  (fun s j => s + coeff 5 j * min (cubeWeight j) (cubeWeight (j+1))) 0
theorem has_singleton_loss : anchorLoss = 12 := by decide

theorem duf_signed_bound (w mass loss : Int) (hw : 3*w ≤ mass-loss)
    (hm : mass ≤ 57) (hl : 12 ≤ loss) : w ≤ 15 := by omega

theorem two_distinct_forbidden (H unionSize intersectionSize supportSize : Int)
    (hu : unionSize = H/2 - intersectionSize)
    (hi : 8*intersectionSize ≤ H)
    (hs : supportSize ≤ H-unionSize)
    (he : H % 2 = 0) : 8*supportSize ≤ 5*H := by omega

#print axioms even_support_obstruction
#print axioms two_mass_four
#print axioms high_levels_adjacent
#print axioms hamming_six
#print axioms no_singletons_loss
#print axioms has_singleton_loss
#print axioms duf_signed_bound
#print axioms two_distinct_forbidden
end HighSignedCube77
