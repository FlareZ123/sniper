import Std
set_option maxHeartbeats 0
namespace BellShift34

-- Rational coefficients of the exponential series, exact in every degree.
def fac : Nat → Rat
  | 0 => 1
  | n+1 => ((n+1 : Nat) : Rat) * fac n

def fall : Nat → Nat → Rat
  | 0, _ => 1
  | m+1, k => (k : Rat) * fall m (k-1)

theorem fac_pos (n : Nat) : 0 < fac n := by
  induction n with
  | zero => decide
  | succ n ih =>
    rw [fac]
    apply Rat.mul_pos _ ih
    grind

theorem fac_ne (n : Nat) : fac n ≠ 0 := by
  have h := fac_pos n
  grind

theorem fall_vanish (m k : Nat) (h : k < m) : fall m k = 0 := by
  induction m generalizing k with
  | zero => omega
  | succ m ih =>
    cases k with
    | zero => simp [fall] <;> grind
    | succ k =>
      rw [fall, show k+1-1=k by omega, ih k (by omega)]
      simp

theorem fall_factorial (m k : Nat) : fall m (k+m) * fac k = fac (k+m) := by
  induction m with
  | zero => simp [fall] <;> grind
  | succ m ih =>
    have he : k+(m+1)-1=k+m := by omega
    rw [fall, he]
    have hf : fac (k+(m+1)) = ((k+(m+1):Nat):Rat) * fac (k+m) := by
      rw [show k+(m+1)=k+m+1 by omega, fac]
    rw [hf, ← ih]
    grind

def sampleCoeff (p : Nat → Rat) (k : Nat) : Rat := p k / fac k

theorem shift_low (q : Nat → Rat) (m k : Nat) (h : k < m) :
    sampleCoeff (fun j => fall m j * q j) k = 0 := by
  unfold sampleCoeff
  change fall m k * q k / fac k = 0
  rw [fall_vanish m k h]
  grind

theorem shift_high (q : Nat → Rat) (m k : Nat) :
    sampleCoeff (fun j => fall m j * q j) (k+m) = sampleCoeff (fun j => q (j+m)) k := by
  unfold sampleCoeff
  have h := fall_factorial m k
  have h1 := fac_ne k
  have h2 := fac_ne (k+m)
  change fall m (k+m) * q (k+m) / fac (k+m) = q (k+m) / fac k
  have h3 := Rat.div_mul_cancel (a := fall m (k+m) * q (k+m)) h2
  have h4 := Rat.div_mul_cancel (a := q (k+m)) h1
  grind

#print axioms fall_vanish
#print axioms fall_factorial
#print axioms shift_low
#print axioms shift_high
end BellShift34
