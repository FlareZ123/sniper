import Std

namespace BroadValley3

def mass : Nat → Nat
  | 0 => 0
  | j+1 => mass j + 8^j

theorem mass_exact (j : Nat) : 7 * mass j + 1 = 8^j := by
  induction j with
  | zero => decide
  | succ j ih => simp only [mass, Nat.pow_succ]; omega

theorem mass_small (j : Nat) : 7 * mass j < 8^j := by
  have := mass_exact j
  omega

def base (j : Nat) : Nat := 2^((8^j)^2)

theorem base_scale (j : Nat) : base (j+1) = (base j)^64 := by
  unfold base
  have h : (8^(j+1) : Nat)^2 = (8^j)^2 * 64 := by
    rw [Nat.pow_succ (8 : Nat) j, Nat.mul_pow]
  rw [h, Nat.pow_mul]

theorem bernoulli_flat (n k : Nat) (hk : k ≤ n) :
    (n+1)^k * (n-k) ≤ n^(k+1) := by
  induction k with
  | zero => simp
  | succ k ih =>
    have hp := ih (by omega)
    have hmul : (n+1)*(n-(k+1)) ≤ n*(n-k) := by
      rw [show n-k = n-(k+1)+1 by omega, Nat.add_mul, Nat.mul_add]
      simp only [Nat.one_mul, Nat.mul_one]
      omega
    calc
      (n+1)^(k+1)*(n-(k+1)) = (n+1)^k*((n+1)*(n-(k+1))) := by rw [Nat.pow_succ, Nat.mul_assoc]
      _ ≤ (n+1)^k*(n*(n-k)) := Nat.mul_le_mul_left _ hmul
      _ = ((n+1)^k*(n-k))*n := by ac_rfl
      _ ≤ n^(k+1)*n := Nat.mul_le_mul_right _ hp
      _ = n^(k+1+1) := (Nat.pow_succ n (k+1)).symm

theorem plateau_power (m : Nat) (hm : 0 < m) : (2*m+1)^m ≤ 2*(2*m)^m := by
  have h := bernoulli_flat (2*m) m (by omega)
  rw [show 2*m-m=m by omega, Nat.pow_succ] at h
  have h' : (2*m+1)^m * m ≤ (2*(2*m)^m)*m := by
    calc
      _ ≤ (2*m)^m*(2*m) := h
      _ = _ := by ac_rfl
  exact Nat.le_of_mul_le_mul_right h' hm

theorem separated_centers (x b d : Int) (_hd : 0 ≤ d) :
    (x-b ≥ d ∨ b-x ≥ d) ∨ (x-(b+2*d) ≥ d ∨ b+2*d-x ≥ d) := by omega

theorem plateau_geometry (x b d e : Int) (_hd : 0 ≤ d) (_he : 0 ≤ e)
    (hlo : b+d-e ≤ x) (hhi : x ≤ b+d+e) :
    -(d+e) ≤ x-b ∧ x-b ≤ d+e ∧ -(d+e) ≤ x-(b+2*d) ∧ x-(b+2*d) ≤ d+e := by omega

#print axioms mass_exact
#print axioms mass_small
#print axioms base_scale
#print axioms bernoulli_flat
#print axioms plateau_power
#print axioms separated_centers
#print axioms plateau_geometry
end BroadValley3
