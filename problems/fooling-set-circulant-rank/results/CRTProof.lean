import Std

namespace CRTFooling

def p (m : Int) : Int := 2*m+1
def q (m : Int) : Int := p m + 1
def h (m d : Int) : Int := if 0 < d % p m ∧ d % p m ≤ m then 1 else 0
def t (m d : Int) : Int := if d % q m = 0 then 1 else 0
def f (m d : Int) : Int := t m d - h m d

theorem signed (m d : Int) : f m d = -1 ∨ f m d = 0 ∨ f m d = 1 := by
  unfold f t h
  split <;> split <;> decide

theorem diagonal (m : Int) : f m 0 = 1 := by
  simp [f, t, h]

theorem h_values (m d : Int) : h m d = 0 ∨ h m d = 1 := by
  unfold h
  split <;> decide

theorem t_values (m d : Int) : t m d = 0 ∨ t m d = 1 := by
  unfold t
  split <;> decide

theorem t_neg (m d : Int) : t m (-d) = t m d := by
  unfold t
  have he : (-d) % q m = 0 ↔ d % q m = 0 := by
    simp only [← Int.dvd_iff_emod_eq_zero, Int.dvd_neg]
  simp only [he]

theorem h_complement (m d : Int) (hm : 1 ≤ m) (hd : ¬ p m ∣ d) :
    h m d + h m (-d) = 1 := by
  have hp : 0 < p m := by unfold p; omega
  have hnonneg : 0 ≤ d % p m := Int.emod_nonneg _ (by omega)
  have hlt : d % p m < p m := Int.emod_lt_of_pos _ hp
  have hne : d % p m ≠ 0 := fun hz => hd (Int.dvd_of_emod_eq_zero hz)
  unfold h
  rw [Int.neg_emod, if_neg hd, Int.natAbs_of_nonneg (by omega : 0 ≤ p m)]
  unfold p at *
  split <;> split <;> omega

theorem crt_dvd (m d : Int) (hp : p m ∣ d) (hq : q m ∣ d) : p m * q m ∣ d := by
  obtain ⟨b, hb⟩ := hq
  have hpb : p m ∣ p m * b := ⟨b, rfl⟩
  have hs := Int.dvd_sub hp hpb
  have he : d - p m * b = b := by
    rw [hb]
    simp [q, Int.add_mul]
    omega
  rw [he] at hs
  obtain ⟨c, hc⟩ := hs
  refine ⟨c, ?_⟩
  rw [hb, hc]
  ac_rfl

theorem fooling_product (m d : Int) (hm : 1 ≤ m) (hd : ¬ p m * q m ∣ d) :
    f m d * f m (-d) = 0 := by
  by_cases hp : p m ∣ d
  · have hq : ¬ q m ∣ d := fun hq => hd (crt_dvd m d hp hq)
    have hpneg : p m ∣ -d := Int.dvd_neg.mpr hp
    have hz : d % q m ≠ 0 := fun hz => hq (Int.dvd_of_emod_eq_zero hz)
    have ht : t m d = 0 := by simp [t, hz]
    have hh : h m d = 0 := by simp [h, Int.emod_eq_zero_of_dvd hp]
    have hhn : h m (-d) = 0 := by simp [h, Int.emod_eq_zero_of_dvd hpneg]
    simp [f, t_neg, ht, hh, hhn]
  · have hc := h_complement m d hm hp
    rcases h_values m d with h0 | h1
    · have hneg : h m (-d) = 1 := by omega
      rcases t_values m d with t0 | t1
      · simp [f, t_neg, h0, hneg, t0]
      · simp [f, t_neg, h0, hneg, t1]
    · have hneg : h m (-d) = 0 := by omega
      rcases t_values m d with t0 | t1
      · simp [f, t_neg, h1, hneg, t0]
      · simp [f, t_neg, h1, hneg, t1]

theorem periodic (m d : Int) : f m (d+p m*q m) = f m d := by
  have hp : p m ∣ p m*q m := ⟨q m,rfl⟩
  have hq : q m ∣ p m*q m := ⟨p m, Int.mul_comm _ _⟩
  have ep : (d+p m*q m) % p m = d % p m := by
    rw [Int.add_emod, Int.emod_eq_zero_of_dvd hp]; simp
  have eq : (d+p m*q m) % q m = d % q m := by
    rw [Int.add_emod, Int.emod_eq_zero_of_dvd hq]; simp
  simp [f, h, t, ep, eq]

theorem periodic_row_decomposition (m i j : Int) :
    f m (j-i) = t m (j % q m - i % q m) - h m (j % p m - i % p m) := by
  have hp := Int.sub_emod j i (p m)
  have hq := Int.sub_emod j i (q m)
  unfold f h t
  rw [hp, hq]

#print axioms signed
#print axioms diagonal
#print axioms h_complement
#print axioms crt_dvd
#print axioms fooling_product
#print axioms periodic
#print axioms periodic_row_decomposition

end CRTFooling
