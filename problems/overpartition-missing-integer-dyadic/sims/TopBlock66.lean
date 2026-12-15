import Std

namespace TopBlock66

/-- The actual top-depth layer lies in the stabilized range. -/
theorem top_indices (n j r d D : Nat)
    (hd : d ≤ D) (hn : 7*D ≤ n)
    (h1 : n = 3*j+d+2) (h2 : n = r+2*j) (hD : 1 ≤ D) :
    r = j+d+2 ∧ d ≤ j ∧ 3*d ≤ r ∧ 2*d+2 ≤ r := by
  omega

/-- Removing the radial correction is exact when Q dominates M^2. -/
theorem integer_cutoff (M Q t e : Nat) (he : 1 ≤ e)
    (hq : M*M ≤ Q) (_hM : 0 < M) :
    t*e < M ↔ t*t+Q*(t*e) < Q*M := by
  constructor
  · intro h
    have ht : t ≤ t*e := by
      simpa using Nat.mul_le_mul_left t he
    have htM : t < M := Nat.lt_of_le_of_lt ht h
    have htt : t*t < M*M :=
      Nat.mul_lt_mul_of_lt_of_le htM (Nat.le_of_lt htM) (Nat.zero_lt_of_lt htM)
    have htQ : t*t < Q := Nat.lt_of_lt_of_le htt hq
    have hmul := Nat.mul_le_mul_left Q (show t*e+1 ≤ M by omega)
    rw [Nat.mul_add, Nat.mul_one] at hmul
    omega
  · intro h
    by_cases hlt : t*e < M
    · exact hlt
    · have hle : M ≤ t*e := by omega
      have hmul := Nat.mul_le_mul_left Q hle
      omega

/-- The competing-prime auxiliary integer lies strictly between adjacent p-powers. -/
theorem extended_competitor_interval (p A c : Nat)
    (hp : 5 ≤ p) (_hA : 0 < A) (hc : 0 < c) (hu : c < 3*A) :
    A < c+A ∧ c+A < p*A := by
  have h := Nat.mul_le_mul_right A hp
  omega

/-- The homogeneous factor identity used to exclude all competing primes. -/
theorem competitor_factor (A H c x : Nat) (h : A*H=x) :
    A*(c*H+1)=c*x+A := by
  rw [← h, Nat.mul_add, Nat.mul_one]
  congr 1
  ac_rfl

/-- Both possible pulse positions belong to different n-mod-3 classes. -/
theorem pulse_classes (n d : Nat) (h : (n+d+d+4)%3=0) :
    n%3 = (d+2)%3 := by
  omega

/-- At most two depth layers can contain an odd modulus in the extended range. -/
theorem two_depths (M e q t : Nat) (hm : M < 3*e)
    (hq : q ≤ M) (ht : t*e < q) (hodd : t%2=1) : t=1 := by
  by_cases h : t=1
  · exact h
  · have ht3 : 3 ≤ t := by omega
    have hmul := Nat.mul_le_mul_right e ht3
    omega

/-- A window of eight consecutive bits preserves a period. -/
def window (f : Nat → Nat) (n : Nat) : Nat :=
  (f n+f (n+1)+f (n+2)+f (n+3)+f (n+4)+f (n+5)+f (n+6)+f (n+7))%2

theorem window_period (f : Nat → Nat) (L : Nat)
    (h : ∀ n, f (n+L)=f n) : ∀ n, window f (n+L)=window f n := by
  intro n
  unfold window
  have hh (i : Nat) : f (n+L+i)=f (n+i) := by
    rw [show n+L+i=n+i+L by omega,h]
  simp only [h,hh]

#print axioms top_indices
#print axioms integer_cutoff
#print axioms extended_competitor_interval
#print axioms competitor_factor
#print axioms pulse_classes
#print axioms two_depths
#print axioms window_period
end TopBlock66
