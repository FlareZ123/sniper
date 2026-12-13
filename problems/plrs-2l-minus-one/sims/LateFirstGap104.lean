import Std

/- Scalar endpoint cancellation and tail trigger; the generating-series
   bridge is proved in the accompanying manuscript. -/
namespace LateGap104

theorem dyadicLarge (n : Nat) : 2^(n+5) ≥ 3*(n+6)+9 := by
  induction n with
  | zero => decide
  | succ n ih =>
    rw [show n.succ+5 = n+5+1 by omega, Nat.pow_succ]
    omega

theorem halfExponent (k d : Nat) (hk : k ≥ 6) (hd : d ≤ k) :
    (2^(k-1) : Nat) ≥ d + 2*(2*d-k) + 9 := by
  have h := dyadicLarge (k-6)
  have he : k-6+5 = k-1 := by omega
  rw [he] at h
  omega

theorem quadraticEndpoint (p q w : Int) (_hp : 0 ≤ p) (hq : 0 ≤ q)
    (hw : q ≤ 2*p+1) (hmax : p+1 ≤ w) :
    -q*(q-2*p)+p ≥ -w := by
  by_cases h : q ≤ 2*p
  · have hh : 0 ≤ (-q)*(q-2*p) :=
      Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)
    omega
  · have he : q-2*p = 1 := by omega
    rw [he, Int.mul_one]
    omega

theorem halfGate (p δ a E b : Int) (hp : 1 ≤ p) (hδ : 1 ≤ δ)
    (ha : 9 ≤ a) (hE : E ≤ 4*p-1)
    (hb : b ≥ δ*p*a-p-1) : b ≥ 2*(E-δ) := by
  have h₁ : p ≤ δ*p := by
    have h := Int.mul_le_mul_of_nonneg_right hδ (by omega : 0 ≤ p)
    simpa using h
  have h₂ : 0 ≤ δ*p := by omega
  have h₃ : 9*(δ*p) ≤ a*(δ*p) := Int.mul_le_mul_of_nonneg_right ha h₂
  have h₄ : a*(δ*p) = δ*p*a := Int.mul_comm _ _
  rw [h₄] at h₃
  omega

/-- Two consecutive gaps >= s propagate under the signed recurrence
    inequality with c_1=c_2=1. -/
theorem step (s x y b : Int) (hx : x ≥ s) (hy : y ≥ s)
    (hb : b ≥ x+y-s) : b ≥ s := by omega

#print axioms dyadicLarge
#print axioms halfExponent
#print axioms quadraticEndpoint
#print axioms halfGate
#print axioms step
end LateGap104
