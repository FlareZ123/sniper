import Std

namespace HankelPower69

/-- Hankel matrix of order k with anti-diagonal 1 at k-2, anti-diagonal -m
    at k-1, and bottom-right n at 2*k-2. The top rows, in reverse order,
    are exactly the adjacent recurrence; the last row is the boundary equation. -/
def kernel (k : Nat) (m n : Int) (x : Nat → Int) : Prop :=
  (∀ j, j+1 < k → x j = m*x (j+1)) ∧ n*x (k-1) = m*x 0

theorem recurrence_power (k : Nat) (m : Int) (x : Nat → Int)
    (h : ∀ j, j+1 < k → x j = m*x (j+1))
    (j d : Nat) (hj : j+d = k-1) (hk : 0 < k) :
    x j = m^d*x (k-1) := by
  induction d generalizing j with
  | zero =>
    have he : j = k-1 := by omega
    simp [he]
  | succ d ih =>
    have hh : j+1 < k := by omega
    rw [h j hh, ih (j+1) (by omega), Int.pow_succ]
    grind

theorem kernel_equiv (k : Nat) (m n : Int) (x : Nat → Int) (hk : 2 <= k) :
    kernel k m n x ↔
      (∀ j, j < k → x j = m^(k-1-j)*x (k-1)) ∧
      (n-m^k)*x (k-1) = 0 := by
  constructor
  · intro h
    have hp : ∀ j, j < k → x j = m^(k-1-j)*x (k-1) := by
      intro j hj
      exact recurrence_power k m x h.1 j (k-1-j) (by omega) (by omega)
    refine ⟨hp,?_⟩
    have h0 := hp 0 (by omega)
    simp at h0
    have hpow : m^k = m^(k-1)*m := by
      have he : k = (k-1)+1 := by omega
      conv => lhs; rw [he]
      rw [Int.pow_succ]
    have hb := h.2
    rw [h0] at hb
    rw [hpow]
    grind
  · intro h
    constructor
    · intro j hj
      rw [h.1 j (by omega), h.1 (j+1) hj]
      have he : k-1-j = (k-1-(j+1))+1 := by omega
      rw [he, Int.pow_succ]
      grind
    · rw [h.1 0 (by omega)]
      simp
      have hpow : m^k = m^(k-1)*m := by
        have he : k = (k-1)+1 := by omega
        conv => lhs; rw [he]
        rw [Int.pow_succ]
      have hb := h.2
      rw [hpow] at hb
      grind

theorem nonsquare_trivial (k : Nat) (m n : Int) (x : Nat → Int)
    (hk : 2 <= k) (hn : n ≠ m^k) (hx : kernel k m n x) :
    ∀ j, j < k → x j = 0 := by
  obtain ⟨hp,hb⟩ := (kernel_equiv k m n x hk).mp hx
  have hne : n-m^k ≠ 0 := by omega
  have hlast := (Int.mul_eq_zero.mp hb).resolve_left hne
  intro j hj
  rw [hp j hj,hlast]
  simp

theorem power_witness (k : Nat) (m : Int) (hk : 2 <= k) :
    kernel k m (m^k) (fun j => m^(k-1-j)) ∧ (m^(k-1-(k-1)) : Int) = 1 := by
  have he : k-1-(k-1) = 0 := by omega
  constructor
  · apply (kernel_equiv k m (m^k) _ hk).mpr
    simp [he]
  · simp [he]

#print axioms recurrence_power
#print axioms kernel_equiv
#print axioms nonsquare_trivial
#print axioms power_witness
end HankelPower69
