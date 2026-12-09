import Std

/-! Kernel-checked scalar consequences in A67's semiprime completion.
The orbit and complex moment bridges and the C++ exhaustion are separate. -/
namespace SemiprimeComplete67

theorem common_divisor (R k w T r s a : Int)
    (_hR : 0 < R) (hw : 0 < w ∧ w < R)
    (hr : 0 ≤ r ∧ r < w) (hs : 0 ≤ s ∧ s < R)
    (hk1 : k = R*a+s) (hk2 : k = w*T+r)
    (hc : (2*(k+1)-w*(T+1)) % R = 0) :
    (s=R-1 → w ∣ k+1) ∧ (s≠R-1 → w ∣ k+s+2) := by
  have hf : 2*(k+1)-w*(T+1)=k+r+2-w := by
    rw [Int.mul_add w T 1, Int.mul_one]
    omega
  rw [hf] at hc
  have hd : (k+r+2-w)-(s+r+2-w)=R*a := by omega
  have hz : ((k+r+2-w)-(s+r+2-w)) % R=0 := by
    rw [hd, Int.mul_emod]
    simp
  have he := Int.emod_eq_emod_iff_emod_sub_eq_zero.mpr hz
  rw [hc] at he
  have hm : (s+r+2-w)%R=0 := he.symm
  have hn : 0 ≤ s+r+2-w := by
    by_cases h : 0 ≤ s+r+2-w
    · exact h
    · exfalso
      have hl : 0 < (s+r+2-w)+R := by omega
      have hu : (s+r+2-w)+R < R := by omega
      have hh : ((s+r+2-w)+R)%R=0 := by
        rw [Int.add_emod, hm]
        simp
      rw [Int.emod_eq_of_lt (by omega) hu] at hh
      omega
  have hupper : s+r+2-w ≤ R := by omega
  have hcases : s+r+2-w=0 ∨ s+r+2-w=R := by
    by_cases h : s+r+2-w < R
    · left
      rw [Int.emod_eq_of_lt hn h] at hm
      exact hm
    · right; omega
  constructor
  · intro h
    have hrr : r=w-1 := by omega
    refine ⟨T+1, ?_⟩
    rw [Int.mul_add w T 1, Int.mul_one]
    omega
  · intro h
    have hrr : s+r+2=w := by omega
    refine ⟨T+1, ?_⟩
    rw [Int.mul_add w T 1, Int.mul_one]
    omega

theorem first_margin (p : Nat) (hp : 173 ≤ p) :
    5608*81*720*10^6 < 9^6*p^4 := by
  have h := Nat.mul_le_mul_left (9^6) (Nat.pow_le_pow_left hp 4)
  exact Nat.lt_of_lt_of_le (by decide : 5608*81*720*10^6 < 9^6*173^4) h

theorem central_margin (q : Nat) (hq : 175 ≤ q) :
    5608*40320*10^8 < 4*9^8*q^4 := by
  have h := Nat.mul_le_mul_left (4*9^8) (Nat.pow_le_pow_left hq 4)
  exact Nat.lt_of_lt_of_le (by decide : 5608*40320*10^8 < 4*9^8*175^4) h

theorem unbalanced_margin (q : Nat) (hq : 75 ≤ q) :
    5608*40320*5^8 < 900*4^8*q^4 := by
  have h := Nat.mul_le_mul_left (900*4^8) (Nat.pow_le_pow_left hq 4)
  exact Nat.lt_of_lt_of_le (by decide : 5608*40320*5^8 < 900*4^8*75^4) h

theorem three_slope_margin (p : Nat) (hp : 173 ≤ p) : 14*1024 < p^2 := by
  exact Nat.lt_of_lt_of_le (by decide : 14*1024 < 173^2) (Nat.pow_le_pow_left hp 2)

theorem isolated_det (n d : Int) (_hn : 0 < n)
    (hl : -n < d) (hu : d < n) (hd : d % n=0) : d=0 := by
  by_cases h : 0 ≤ d
  · rw [Int.emod_eq_of_lt h hu] at hd
    exact hd
  · have hh : (d+n)%n=0 := by
      rw [Int.add_emod, hd]
      simp
    rw [Int.emod_eq_of_lt (by omega) (by omega : d+n<n)] at hh
    omega

#print axioms common_divisor
#print axioms first_margin
#print axioms central_margin
#print axioms unbalanced_margin
#print axioms three_slope_margin
#print axioms isolated_det
end SemiprimeComplete67
