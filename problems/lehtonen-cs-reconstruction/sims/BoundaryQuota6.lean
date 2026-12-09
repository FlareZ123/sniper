import Std

namespace BoundaryQuota6

theorem reserveOne (b C : Nat) (hb : 0 < b) (hC : 0 < C) :
    (C - 1) / b + (if C % b = 0 then 1 else 0) = C / b := by
  have h := Nat.mod_add_div C b
  have hlt := Nat.mod_lt C hb
  by_cases hz : C % b = 0
  · simp [hz]
    have hn : C / b ≠ 0 := by
      intro hn
      rw [hz, hn] at h
      simp at h
      omega
    have hp : 0 < C / b := Nat.pos_of_ne_zero hn
    have hle : b ≤ b * (C / b) := by
      simpa using Nat.mul_le_mul_left b hp
    have he : C - 1 = (b - 1) + b * (C / b - 1) := by
      rw [Nat.mul_sub_left_distrib, Nat.mul_one]
      omega
    rw [he, Nat.add_mul_div_left _ _ hb]
    have hh : (b - 1) / b = 0 := Nat.div_eq_of_lt (by omega)
    rw [hh]
    omega
  · simp [hz]
    have he : C - 1 = (C % b - 1) + b * (C / b) := by omega
    rw [he, Nat.add_mul_div_left _ _ hb]
    have hh : (C % b - 1) / b = 0 := Nat.div_eq_of_lt (by omega)
    rw [hh, Nat.zero_add]

theorem residueChange (b C : Nat) (hb : 2 ≤ b) (hC : C % b = b - 1) :
    (C + (b - 1)) % b ≠ b - 1 := by
  rw [Nat.add_mod]
  have hlt : b - 1 < b := by omega
  rw [Nat.mod_eq_of_lt hlt, hC]
  have he : b - 1 + (b - 1) = b + (b - 2) := by omega
  rw [he, Nat.add_mod, Nat.mod_self, Nat.zero_add]
  have hlt2 : b - 2 < b := by omega
  rw [Nat.mod_eq_of_lt hlt2, Nat.mod_eq_of_lt hlt2]
  omega

theorem bypassBudget (b k t m : Nat) (hb : 3 ≤ b) (ht : t ≤ k)
    (hm : m = (b - 1) * k) : 2*t ≤ m := by
  have h : 2*k ≤ (b - 1)*k := Nat.mul_le_mul_right k (by omega)
  omega

theorem denseTripleBudget (k t Q : Nat) (hk : 3 ≤ k)
    (ht : 2*k-2 ≤ t) (hQ : t-1 ≤ Q) :
    k < Q ∨ (k = 3 ∧ t = 4 ∧ Q = 3) := by omega

theorem tripleDetour (A C R D : Nat) (hA : A = 0) (hC : C ≤ 1)
    (hD : A ≤ 2 ∧ C ≤ 2 ∧ R ≤ 2*D)
    (hSum : A + C + R = 2*(D+2)-3) : C = 1 ∧ R = 2*D := by omega

#print axioms reserveOne
#print axioms residueChange
#print axioms bypassBudget
#print axioms denseTripleBudget
#print axioms tripleDetour
end BoundaryQuota6
