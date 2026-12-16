import Std

namespace EffectiveDenseAgent2

-- Exact arithmetic parts of the effective cutoff proof; no analytic axioms.
theorem cross_gap_first (q : Nat) (hq : 13 ≤ q) :
    54*q + 1 ≤ 4*q*q + 27 := by
  have h : 0 ≤ q-13 := Nat.zero_le _
  have he : q = (q-13)+13 := by omega
  obtain ⟨k, hk⟩ : ∃ k : Nat, q = k+13 := ⟨q-13, he⟩
  subst q
  simp only [Nat.add_mul, Nat.mul_add]
  omega

theorem matveev_constant :
    3*30^6*3^6*8*6^4 < (2*10^16 : Nat) := by decide

theorem cutoff_constant :
    4*10^16*19+5 < (10^21/200 : Nat) := by decide

theorem small_q_cases (q j : Nat) (hq : q < 13) (hjq : j ∣ q)
    (hj : 3 ≤ j) (ho : q % 2 = 1) (hjle : j ≤ q) :
    j*q = 9 ∨ j*q = 25 ∨ j*q = 27 ∨ j*q = 49 ∨ j*q = 81 ∨ j*q = 121 := by
  have hb : j < 13 := by omega
  have tab : ∀ (u v : Fin 13),
      v.val ∣ u.val → 3 ≤ v.val → u.val % 2 = 1 → v.val ≤ u.val →
      v.val*u.val = 9 ∨ v.val*u.val = 25 ∨ v.val*u.val = 27 ∨
      v.val*u.val = 49 ∨ v.val*u.val = 81 ∨ v.val*u.val = 121 := by decide
  exact tab ⟨q,hq⟩ ⟨j,hb⟩ hjq hj ho hjle

-- A second first-discrepancy prime power t is separated by at least 2.
theorem other_prime_gap (j t : Nat) (hj : 3 ≤ j) (ht : j+2 ≤ t) :
    48 + j*j*j ≤ j*t*t := by
  have h : t = (t-(j+2))+j+2 := by omega
  obtain ⟨k,hk⟩ : ∃ k : Nat, t = k+j+2 := ⟨t-(j+2), h⟩
  subst t
  simp only [Nat.add_mul, Nat.mul_add]
  have hjj : 9 ≤ j*j := Nat.mul_le_mul hj hj
  have hjj2 : 18 ≤ j*2*j := Nat.mul_le_mul (Nat.mul_le_mul hj (Nat.le_refl 2)) hj
  omega

end EffectiveDenseAgent2
