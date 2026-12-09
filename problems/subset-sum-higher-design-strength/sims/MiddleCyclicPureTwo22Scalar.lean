import Std

-- Arithmetic certificates only; Fourier and group arguments are analytic.
theorem exponentialDominance (r : Nat) (hr : 4 ≤ r) : 3*r-1 < 2^r := by
  obtain ⟨d,rfl⟩ := Nat.exists_eq_add_of_le hr
  induction d with
  | zero => decide
  | succ d ih =>
    rw [show 4+(d+1) = (4+d)+1 by omega, Nat.pow_succ]
    omega

theorem centralRatio (l : Nat) (h : 3 ≤ l) : 2*(l+1) < 4*l := by omega

-- Critical exceptional conductor and the first dominance endpoint.
theorem smallConductor : 3 % 8 = 3 ∧ (8-3)%8=5 ∧ 3^2%16=9 := by decide

def choose : Nat → Nat → Nat
  | 0,0 => 1
  | 0,_+1 => 0
  | _+1,0 => 1
  | n+1,k+1 => choose n k + choose n (k+1)

theorem nineDominates : choose 8 4 > 8 * choose 2 1 := by decide

#print axioms exponentialDominance
#print axioms centralRatio
#print axioms smallConductor
#print axioms nineDominates
