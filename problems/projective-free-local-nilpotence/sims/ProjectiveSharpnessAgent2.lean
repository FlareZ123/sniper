import Std

/- Arithmetic core for the explicit minimal-simple sharpness family.
   The construction and product/term-function decomposition are analytic. -/
namespace ProjectiveSharpnessAgent2

def H (d m : Nat) : Nat := 2^m + 2^d - 1

def genRank (d m : Nat) : Nat := max 2 (m/d+1)

-- Exact least exponent rank for the homomorphism count 2^m+2^d-1.
theorem exact_rank (d m : Nat) (hd : 2 ≤ d) (hm : 0 < m) :
    H d m ≤ 2^(d*genRank d m) ∧
    ∀ s : Nat, s < genRank d m → 2^(d*s) < H d m := by
  have hdpos : 0 < d := by omega
  have h2d : 1 < 2^d := by
    have := Nat.pow_lt_pow_right (a:=2) (m:=0) (n:=d) (by decide) hdpos
    simpa using this
  have h2m : 1 < 2^m := by
    have := Nat.pow_lt_pow_right (a:=2) (m:=0) (n:=m) (by decide) hm
    simpa using this
  by_cases hmd : m < d
  · have hg : genRank d m = 2 := by simp [genRank, Nat.div_eq_of_lt hmd]
    have hp : 2^m ≤ 2^d := Nat.pow_le_pow_right (by decide) (by omega)
    have hlt : H d m < 2^(d+1) := by
      rw [H, Nat.pow_add]; simp; omega
    have hd2 : d+1 ≤ d*2 := by omega
    constructor
    · rw [hg]
      exact Nat.le_trans (Nat.le_of_lt hlt) (Nat.pow_le_pow_right (by decide) hd2)
    · intro s hs
      rw [hg] at hs
      have hs1 : s ≤ 1 := by omega
      have hds : d*s ≤ d := by simpa using Nat.mul_le_mul_left d hs1
      have hp := Nat.pow_le_pow_right (n:=2) (by decide) hds
      unfold H
      omega
  · have hdm : d ≤ m := by omega
    have hdiv : 0 < m/d := Nat.div_pos hdm hdpos
    have hg : genRank d m = m/d+1 := by
      unfold genRank
      exact Nat.max_eq_right (by omega)
    have hlt : H d m < 2^(m+1) := by
      have hp := Nat.pow_le_pow_right (n:=2) (by decide) hdm
      rw [H, Nat.pow_add]; simp; omega
    have hmul : m+1 ≤ d*(m/d+1) := by
      have := Nat.lt_mul_div_succ m hdpos
      omega
    constructor
    · rw [hg]
      exact Nat.le_trans (Nat.le_of_lt hlt) (Nat.pow_le_pow_right (by decide) hmul)
    · intro s hs
      rw [hg] at hs
      have hs' : s ≤ m/d := by omega
      have hdsm : d*s ≤ m := by
        have ha := Nat.mul_le_mul_left d hs'
        have hb := Nat.div_add_mod m d
        omega
      have hp := Nat.pow_le_pow_right (n:=2) (by decide) hdsm
      unfold H
      omega

-- The count is odd and strictly exceeds one, so is never a power of 2.
theorem nonfree_count (d m : Nat) (hd : 0 < d) (hm : 0 < m) :
    ∀ t : Nat, H d m ≠ 2^t := by
  have even_pow (n : Nat) (hn : 0 < n) : ∃ a : Nat, 0 < a ∧ 2^n = 2*a := by
    obtain ⟨j,hj⟩ := Nat.exists_eq_add_of_le (show 1 ≤ n by omega)
    refine ⟨2^j,Nat.pow_pos (by decide),?_⟩
    rw [hj, Nat.pow_add]
  obtain ⟨a,ha,ea⟩ := even_pow d hd
  obtain ⟨b,hb,eb⟩ := even_pow m hm
  intro t he
  by_cases ht : t = 0
  · subst t
    simp [H, ea, eb] at he
    omega
  · obtain ⟨c,hc,ec⟩ := even_pow t (by omega)
    simp [H, ea, eb, ec] at he
    omega

#print axioms exact_rank
#print axioms nonfree_count
end ProjectiveSharpnessAgent2
