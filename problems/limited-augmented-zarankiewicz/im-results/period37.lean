import Std

namespace ZL37

def correction (a b : Int) (F : Nat → Nat) (m : Nat) : Int :=
  b * (F m : Int) - a * (m : Int)

def PeriodFrom (a b : Int) (F : Nat → Nat) (p t : Nat) : Prop :=
  0 < p ∧ ∀ m, t ≤ m → correction a b F (m+p) = correction a b F m

theorem five_error (F : Nat → Nat)
    (h : ∀ m, 24 ≤ m → F m = m - 5 + (m+2)/8) (m : Nat) (hm : 24 ≤ m) :
    correction 9 8 F m = -38 - (((m+2)%8 : Nat) : Int) := by
  have hh := h m hm
  unfold correction
  omega

theorem six_error (F : Nat → Nat)
    (h : ∀ m, 20 ≤ m → F m = (3*m-15)/2) (m : Nat) (hm : 20 ≤ m) :
    correction 3 2 F m = -15 - (((3*m-15)%2 : Nat) : Int) := by
  have hh := h m hm
  unfold correction
  omega

theorem five_period (F : Nat → Nat)
    (h : ∀ m, 24 ≤ m → F m = m - 5 + (m+2)/8) (h23 : F 23 ≤ 20) :
    PeriodFrom 9 8 F 8 24 ∧ ∀ p t, PeriodFrom 9 8 F p t → 8 ∣ p ∧ 24 ≤ t := by
  constructor
  · refine ⟨by decide, ?_⟩
    intro m hm
    rw [five_error F h (m+8) (by omega), five_error F h m hm]
    omega
  · intro p t hp
    have he := hp.2 t (by omega)
    unfold correction at he
    have hd : p % 8 = 0 := by omega
    have hp8 : 8 ≤ p := by have := hp.1; omega
    constructor
    · exact Nat.dvd_of_mod_eq_zero hd
    · by_cases ht : 24 ≤ t
      · exact ht
      · have hm : t ≤ 23 := by omega
        have he23 := hp.2 23 hm
        rw [five_error F h (23+p) (by omega)] at he23
        unfold correction at he23
        omega

theorem six_period (F : Nat → Nat)
    (h : ∀ m, 20 ≤ m → F m = (3*m-15)/2) (h19 : F 19 ≤ 20) :
    PeriodFrom 3 2 F 2 20 ∧ ∀ p t, PeriodFrom 3 2 F p t → 2 ∣ p ∧ 20 ≤ t := by
  constructor
  · refine ⟨by decide, ?_⟩
    intro m hm
    rw [six_error F h (m+2) (by omega), six_error F h m hm]
    omega
  · intro p t hp
    have he := hp.2 t (by omega)
    unfold correction at he
    have hd : p % 2 = 0 := by omega
    have hp2 : 2 ≤ p := by have := hp.1; omega
    constructor
    · exact Nat.dvd_of_mod_eq_zero hd
    · by_cases ht : 20 ≤ t
      · exact ht
      · have hm : t ≤ 19 := by omega
        have he19 := hp.2 19 hm
        rw [six_error F h (19+p) (by omega)] at he19
        unfold correction at he19
        omega

#print axioms five_error
#print axioms six_error
#print axioms five_period
#print axioms six_period
end ZL37
