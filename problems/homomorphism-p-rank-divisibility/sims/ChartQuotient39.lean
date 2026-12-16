import Lean

namespace ChartBounds

theorem cube_step (s : Nat) (hs : 1 <= s) : (s+2)^3 <= 4*(s+1)^3 := by
  have h : 2*(s+2) <= 3*(s+1) := by omega
  have hh : (2*(s+2))^3 <= (3*(s+1))^3 := Nat.pow_le_pow_left h 3
  simp only [Nat.mul_pow] at hh
  simp only [show (2 : Nat)^3 = 8 by decide, show (3 : Nat)^3 = 27 by decide] at hh
  omega

theorem cube_bound (s : Nat) (hs : 1 <= s) : (1+s)^3 <= 2^(2*s+1) := by
  cases s with
  | zero => omega
  | succ k =>
    induction k with
    | zero => decide
    | succ k ih =>
      have h := cube_step (k+1) (by omega)
      have he : 2*(k+1+1)+1 = (2*(k+1)+1)+2 := by omega
      rw [he, Nat.pow_add]
      have h' : (1+(k+1+1))^3 <= 4*(1+(k+1))^3 := by
        simpa [Nat.add_comm, Nat.add_left_comm, Nat.add_assoc] using h
      have hh := Nat.mul_le_mul_left 4 (ih (by omega))
      simpa [Nat.mul_comm, Nat.add_assoc] using Nat.le_trans h' hh

theorem two_bound (s : Nat) : 1+s <= 2^s := by
  induction s with
  | zero => decide
  | succ s ih =>
    rw [Nat.pow_succ]
    omega

theorem factor_bound (p s : Nat) (hp : 3 <= p) (hs : 1 <= s) :
    (1+s)^p <= 2^((p-1)*s+1) := by
  obtain ⟨k, hk⟩ : ∃ k, p = 3+k := ⟨p-3, by omega⟩
  subst p
  have h := Nat.mul_le_mul (cube_bound s hs) (Nat.pow_le_pow_left (two_bound s) k)
  have hpow : (2^s)^k = 2^(s*k) := (Nat.pow_mul 2 s k).symm
  rw [hpow, ← Nat.pow_add, ← Nat.pow_add] at h
  have he : 2*s+1+s*k = (3+k-1)*s+1 := by
    have hh : 3+k-1 = 2+k := by omega
    rw [hh, Nat.add_mul, Nat.mul_comm k s]
    omega
  simpa [he] using h

def budgetProduct : List Nat → Nat
  | [] => 1
  | s::ss => (1+s)*budgetProduct ss

theorem budget_bound (p : Nat) (hp : 3 <= p) (ss : List Nat)
    (hs : ∀ s ∈ ss, 1 <= s) :
    (budgetProduct ss)^p <= 2^((p-1)*ss.sum+ss.length) := by
  induction ss with
  | nil => simp [budgetProduct]
  | cons s ss ih =>
    simp only [budgetProduct, Nat.mul_pow, List.sum_cons, List.length_cons]
    have h := Nat.mul_le_mul (factor_bound p s hp (hs s (by simp)))
      (ih (fun q hq => hs q (by simp [hq])))
    rw [← Nat.pow_add] at h
    have he : (p-1)*s+1+((p-1)*ss.sum+ss.length) =
        (p-1)*(s+ss.sum)+(ss.length+1) := by
      rw [Nat.mul_add]
      omega
    simpa [he] using h

theorem rank_bound (p d t r : Nat) (hp : 3 <= p) (ss : List Nat)
    (hs : ∀ s ∈ ss, 1 <= s) (hD : ss.sum <= d) (hT : ss.length <= t)
    (hr : (p-1)*d+t <= r) :
    (budgetProduct ss)^p <= 2^r := by
  apply Nat.le_trans (budget_bound p hp ss hs)
  apply Nat.pow_le_pow_right (by decide : 0 < 2)
  have h := Nat.mul_le_mul_left (p-1) hD
  omega

#print axioms factor_bound
#print axioms rank_bound

end ChartBounds
