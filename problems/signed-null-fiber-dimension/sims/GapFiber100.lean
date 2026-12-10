import Std

namespace GapFiber100

-- A binary window value is an integer residue; the unknown earlier
-- dyadic contributions change only its quotient. Allow the endpoint
-- tail 1 as well as 0, to include both expansions of dyadic numbers.
theorem window_integer (a q : Int) (f e tail : Rat)
    (hf : 0 <= f ∧ f < 1) (he : -(1/8 : Rat) <= e ∧ e <= 1/8)
    (ht : 0 <= tail ∧ tail <= 1)
    (h : (q : Rat) + tail = (a : Rat) + f + e) :
    a-1 <= q ∧ q <= a+1 := by
  have hlow : -(9/8 : Rat) <= (q : Rat) - (a : Rat) := by grind
  have hhigh : (q : Rat) - (a : Rat) < 9/8 := by grind
  have hlo : (a-2 : Int) < q := by
    apply Rat.intCast_lt_intCast.mp
    simp only [Rat.intCast_sub, Rat.intCast_ofNat]
    grind
  have hhi : q < (a+2 : Int) := by
    apply Rat.intCast_lt_intCast.mp
    simp only [Rat.intCast_add, Rat.intCast_ofNat]
    grind
  omega

-- Every possible block word has one of three integer residues, even
-- when a preceding signed dyadic offset is completely arbitrary.
theorem window_residues (a b v z M : Int)
    (_hM : 0 < M) (hv : 0 <= v ∧ v < M)
    (h : a-1 <= b ∧ b <= a+1) (hb : b = z*M+v) :
    v = (a-1)%M ∨ v = a%M ∨ v = (a+1)%M := by
  have hmod : b%M = v := by
    rw [hb, Int.add_comm, Int.add_mul_emod_self_right]
    exact Int.emod_eq_of_lt hv.1 hv.2
  have hr : b = a-1 ∨ b=a ∨ b=a+1 := by omega
  rcases hr with h'|h'|h' <;> simp_all

-- Combining the rational interval and residue arguments, for every
-- admissible unknown prefix there are at most three candidate words.
theorem guarded_window (a v z M : Int) (f e tail : Rat)
    (hM : 0 < M) (hv : 0 <= v ∧ v < M)
    (hf : 0 <= f ∧ f < 1) (he : -(1/8 : Rat) <= e ∧ e <= 1/8)
    (ht : 0 <= tail ∧ tail <= 1)
    (h : ((z*M+v : Int) : Rat) + tail = (a : Rat) + f + e) :
    v = (a-1)%M ∨ v = a%M ∨ v = (a+1)%M := by
  exact window_residues a (z*M+v) v z M hM hv (window_integer a (z*M+v) f e tail hf he ht h) rfl

-- The chosen cubic recurrence leaves room for k guarded digits after
-- every horizontal denominator from stage k, with five spare bits.
theorem cubic_gap (T k : Nat) (hT : k+64 <= T) :
    4*T+20+k+5 <= T^3 := by
  have h64 : 64 <= T := by omega
  have hmul := Nat.mul_le_mul_right T (show 8 <= T by omega)
  have hpow : T*T <= T*T*T := by
    have := Nat.mul_le_mul_right (T*T) (show 1 <= T by omega)
    simpa [Nat.mul_comm] using this
  simp [Nat.pow_succ] at *
  omega

-- All named stage exponents are below the common denominator exponent.
theorem common_denominator (T d ell : Nat) (hd : d <= T) (he : ell <= d) :
    T <= 4*T+20 ∧ 2*T <= 4*T+20 ∧ 3*T+10 <= 4*T+20 ∧
    2*T+ell <= 4*T+20 := by omega

-- The next T is exactly divisible by the next stage index + 1.
theorem recurrence_quotient (T k : Nat) :
    ((k+2)*T^3)/(k+2) = T^3 := by
  rw [Nat.mul_comm]
  exact Nat.mul_div_cancel _ (by omega)

-- If p > r, the usual exponent comparison for the p/r-mass
-- eventually becomes negative as the vertical exponent T-D
-- approaches T. This finite integer inequality handles every rational
-- exponent p/r > 1, without a real logarithm or floating point.
theorem eventual_mass_exponent (T D k p r : Nat)
    (h : T=(k+1)*D) (hpr : r+1 <= p) (hk : p <= k+1) :
    r*T <= p*(T-D) := by
  have hsub : T-D=k*D := by rw [h, Nat.add_mul]; omega
  rw [hsub,h]
  have hpk : r*(k+1) <= p*k := by
    have h1 := Nat.mul_le_mul_right k hpr
    simp [Nat.add_mul, Nat.mul_add] at h1 ⊢
    omega
  simpa [Nat.mul_assoc] using Nat.mul_le_mul_right D hpk

-- Stronger exponent inequality with a uniform positive margin D/r.
theorem eventual_mass_margin (T D k p r : Nat)
    (h : T=(k+1)*D) (hpr : r+1 <= p) (hk : p+1 <= k+1) :
    r*T + D <= p*(T-D) := by
  have hsub : T-D=k*D := by rw [h, Nat.add_mul]; omega
  rw [hsub,h]
  have hpk : r*(k+1)+1 <= p*k := by
    have h1 := Nat.mul_le_mul_right k hpr
    simp [Nat.add_mul, Nat.mul_add] at h1 ⊢
    omega
  have hh := Nat.mul_le_mul_right D hpk
  simpa [Nat.add_mul, Nat.mul_assoc] using hh

#print axioms window_integer
#print axioms window_residues
#print axioms guarded_window
#print axioms cubic_gap
#print axioms common_denominator
#print axioms recurrence_quotient
#print axioms eventual_mass_exponent
#print axioms eventual_mass_margin
end GapFiber100
