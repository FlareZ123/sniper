import Std

/-! Exact scalar algebra for the min-plus tail transfer.
The real-probability coupling, Gamma comparison, and tail integrals are
proved in the accompanying manuscript, not asserted as Lean axioms. -/
namespace MinPlusTail73

def finiteStep (q r p : Rat) : Rat :=
  (1-r)*q + r*(p*q*q+(1-p)*(2*q-q*q))

theorem finite_step (q r p : Rat) :
    finiteStep q r p = q+r*(1-2*p)*q*(1-q) := by
  unfold finiteStep
  grind

theorem finite_masses (q r p : Rat) :
    finiteStep q r p = r*q*q + ((1-r)*q+2*r*(1-p)*q*(1-q)) := by
  unfold finiteStep
  grind

theorem binary_mass_le (q r p : Rat)
    (hq0 : 0 ≤ q) (hq1 : q ≤ 1) (hr0 : 0 ≤ r) (hr1 : r ≤ 1)
    (hp1 : p ≤ 1) : r*q*q ≤ finiteStep q r p := by
  rw [finite_masses]
  have h1 : 0 ≤ (1-r)*q := Rat.mul_nonneg (by grind) hq0
  have h2 : 0 ≤ 2*r*(1-p)*q*(1-q) := by
    apply Rat.mul_nonneg
    · apply Rat.mul_nonneg
      · apply Rat.mul_nonneg
        · apply Rat.mul_nonneg (by decide) hr0
        · grind
      · exact hq0
    · grind
  grind

theorem finite_lower (q r p b : Rat) (hq0 : 0 ≤ q) (hq1 : q ≤ 1)
    (hr0 : 0 ≤ r) (hb0 : 0 ≤ b) (hb : -b ≤ 1-2*p) :
    (1-r*b)*q ≤ finiteStep q r p := by
  rw [finite_step]
  have hA : 0 ≤ r*q := Rat.mul_nonneg hr0 hq0
  have hB : 0 ≤ (1-q) := by grind
  have hC : 0 ≤ b*q := Rat.mul_nonneg hb0 hq0
  have hD : 0 ≤ (1-2*p+b)*(1-q) := Rat.mul_nonneg (by grind) hB
  have hE : 0 ≤ r*q*((1-2*p+b)*(1-q)+b*q) := Rat.mul_nonneg hA (by grind)
  grind

theorem finite_upper (q r p b : Rat) (hq0 : 0 ≤ q) (hq1 : q ≤ 1)
    (hr0 : 0 ≤ r) (hb0 : 0 ≤ b) (hb : 1-2*p ≤ b) :
    finiteStep q r p ≤ (1+r*b)*q := by
  rw [finite_step]
  have hA : 0 ≤ r*q := Rat.mul_nonneg hr0 hq0
  have hB : 0 ≤ (1-q) := by grind
  have hC : 0 ≤ b*q := Rat.mul_nonneg hb0 hq0
  have hD : 0 ≤ (b-(1-2*p))*(1-q) := Rat.mul_nonneg (by grind) hB
  have hE : 0 ≤ r*q*((b-(1-2*p))*(1-q)+b*q) := Rat.mul_nonneg hA (by grind)
  grind

theorem complement_step (q r p : Rat) :
    1-finiteStep q r p = finiteStep (1-q) r (1-p) := by
  unfold finiteStep
  grind

theorem tail_lower (q r p b d : Rat) (hq0 : 0 ≤ q) (hq1 : q ≤ 1)
    (hr0 : 0 ≤ r) (hp0 : 0 ≤ p) (hb0 : 0 ≤ b) (hb : 1-2*p ≤ b)
    (hd : 0 ≤ d) :
    (1-r*b)*(1-q) ≤ 1-(finiteStep q r p-r*p*d) := by
  have h := finite_lower (1-q) r (1-p) b (by grind) (by grind) hr0 hb0 (by grind)
  rw [← complement_step] at h
  have hD : 0 ≤ r*p*d := Rat.mul_nonneg (Rat.mul_nonneg hr0 hp0) hd
  grind

theorem actual_cdf_upper (q r p b d : Rat) (hq0 : 0 ≤ q) (hq1 : q ≤ 1)
    (hr0 : 0 ≤ r) (hp0 : 0 ≤ p) (hb0 : 0 ≤ b) (hb : 1-2*p ≤ b)
    (hd : 0 ≤ d) : finiteStep q r p-r*p*d ≤ (1+r*b)*q := by
  have h := finite_upper q r p b hq0 hq1 hr0 hb0 hb
  have hD : 0 ≤ r*p*d := Rat.mul_nonneg (Rat.mul_nonneg hr0 hp0) hd
  grind

def product (f : Nat → Rat) : Nat → Rat
  | 0 => 1
  | n+1 => product f n * f n

theorem product_nonneg (f : Nat → Rat) (hf : ∀ j, 0 ≤ f j) (n : Nat) :
    0 ≤ product f n := by
  induction n with
  | zero => change (0 : Rat) ≤ 1; decide
  | succ n ih => exact Rat.mul_nonneg ih (hf n)

theorem iter_lower (v f : Nat → Rat) (hf : ∀ j, 0 ≤ f j)
    (hstep : ∀ j, f j*v j ≤ v (j+1)) (n : Nat) :
    product f n*v 0 ≤ v n := by
  induction n with
  | zero => simp [product]
  | succ n ih =>
    have h := Rat.mul_le_mul_of_nonneg_left ih (hf n)
    have h' := Rat.le_trans h (hstep n)
    rw [product]
    have he : f n * (product f n * v 0) = product f n * f n * v 0 := by grind
    simpa only [he] using h'

theorem iter_upper (v f : Nat → Rat) (hf : ∀ j, 0 ≤ f j)
    (hstep : ∀ j, v (j+1) ≤ f j*v j) (n : Nat) :
    v n ≤ product f n*v 0 := by
  induction n with
  | zero => simp [product]
  | succ n ih =>
    have h := Rat.mul_le_mul_of_nonneg_left ih (hf n)
    have h' := Rat.le_trans (hstep n) h
    rw [product]
    have he : f n * (product f n * v 0) = product f n * f n * v 0 := by grind
    simpa only [he] using h'

#print axioms finite_step
#print axioms finite_masses
#print axioms binary_mass_le
#print axioms finite_lower
#print axioms finite_upper
#print axioms complement_step
#print axioms tail_lower
#print axioms actual_cdf_upper
#print axioms product_nonneg
#print axioms iter_lower
#print axioms iter_upper
end MinPlusTail73
