import Std

namespace FactorSpectrum47

theorem addition_row (u v w y r : Nat)
    (h₁ : w + y = r) (h₂ : u + v + y = r) :
    w = u + v := by omega

theorem clone_row (u v y r : Nat)
    (h₁ : u + y = r) (h₂ : v + y = r) :
    u = v := by omega

theorem equality_chain (x y : Nat → Nat) (r n : Nat)
    (h : ∀ i, i < n → x i + y i = r ∧ x (i+1) + y i = r) :
    ∀ j, j ≤ n → x j = x 0 := by
  intro j hj
  induction j with
  | zero => rfl
  | succ j ih =>
    have hp := h j (by omega)
    have he := clone_row (x j) (x (j+1)) (y j) r hp.1 hp.2
    exact he.symm.trans (ih (by omega))

theorem chain_values (p q t x : Nat → Nat) (L : Nat)
    (ht0 : t 0 = 1)
    (hidx : ∀ j, 0 < j → j ≤ L → p j < j ∧ q j < j)
    (ht : ∀ j, 0 < j → j ≤ L → t j = t (p j) + t (q j))
    (hx : ∀ j, 0 < j → j ≤ L → x j = x (p j) + x (q j)) :
    ∀ j, j ≤ L → x j = t j * x 0 := by
  intro j
  induction j using Nat.strongRecOn with
  | ind j ih =>
    intro hj
    by_cases h : j = 0
    · subst j
      simp [ht0]
    · have hpos : 0 < j := by omega
      obtain ⟨hp,hq⟩ := hidx j hpos hj
      rw [hx j hpos hj, ih (p j) hp (by omega), ih (q j) hq (by omega),
        ht j hpos hj, Nat.add_mul]

theorem chain_divisibility (p q t x : Nat → Nat) (L d r : Nat)
    (ht0 : t 0 = 1)
    (hidx : ∀ j, 0 < j → j ≤ L → p j < j ∧ q j < j)
    (ht : ∀ j, 0 < j → j ≤ L → t j = t (p j) + t (q j))
    (hx : ∀ j, 0 < j → j ≤ L → x j = x (p j) + x (q j))
    (hd : t L = d) (hr : x L = r) :
    d ∣ r := by
  exact ⟨x 0, by simpa [hd,hr] using chain_values p q t x L ht0 hidx ht hx L (Nat.le_refl L)⟩

theorem scale_pair (a b d s : Nat) (h : a+b=d) :
    a*s+b*s=d*s := by rw [← Nat.add_mul,h]

theorem scale_triple (a b c d s : Nat) (h : a+b+c=d) :
    a*s+b*s+c*s=d*s := by
  rw [← Nat.add_mul,← Nat.add_mul,h]

theorem scale_capacity (a s t : Nat) (h : s ≤ t) :
    a*s ≤ a*t := Nat.mul_le_mul_left a h

theorem lift_divisibility (d q r : Nat)
    (hc : Nat.Coprime d q) (h : d ∣ q*r) : d ∣ r :=
  hc.dvd_of_dvd_mul_left h

theorem choose_factor (d D r : Nat) (hd : 0 < d)
    (hD : d ∣ D) (hr : d ∣ r) (hle : r ≤ D) :
    ∃ s t : Nat, r = d*s ∧ D = d*t ∧ s ≤ t := by
  obtain ⟨s,hs⟩ := hr
  obtain ⟨t,ht⟩ := hD
  refine ⟨s,t,hs,ht,?_⟩
  rw [hs,ht] at hle
  exact Nat.le_of_mul_le_mul_left hle hd

#print axioms addition_row
#print axioms clone_row
#print axioms equality_chain
#print axioms chain_values
#print axioms chain_divisibility
#print axioms scale_pair
#print axioms scale_triple
#print axioms scale_capacity
#print axioms lift_divisibility
#print axioms choose_factor

end FactorSpectrum47
