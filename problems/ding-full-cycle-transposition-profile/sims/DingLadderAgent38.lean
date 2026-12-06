import Std

namespace DingLadderAgent38

-- All functions are evaluated on natural-number cycle counts.
-- At z=0 the truncated z-1 is harmless because its coefficient is zero.
def Raise (lam : Rat) (f : Nat → Rat) (z : Nat) : Rat :=
  (z : Rat) * f (z-1) - lam * f z

def Lower (f : Nat → Rat) (z : Nat) : Rat := f (z+1) - f z

theorem lower_raise_commutator (lam : Rat) (f : Nat → Rat) (z : Nat) :
    Lower (Raise lam f) z = Raise lam (Lower f) z + f z := by
  cases z with
  | zero =>
    simp [Lower, Raise]
    grind
  | succ z =>
    simp [Lower, Raise]
    grind

-- Raising from the constant 1 defines the monic Charlier sequence.
def Charlier (lam : Rat) : Nat → Nat → Rat
  | 0 => fun _ => 1
  | a+1 => Raise lam (Charlier lam a)

theorem charlier_lower (lam : Rat) (a z : Nat) :
    Lower (Charlier lam (a+1)) z = (a+1 : Rat) * Charlier lam a z := by
  induction a generalizing z with
  | zero =>
    change Lower (Raise lam (fun _ => 1)) z = _
    rw [lower_raise_commutator]
    simp [Charlier, Raise, Lower]
    grind
  | succ a ih =>
    change Lower (Raise lam (Charlier lam (a+1))) z = _
    rw [lower_raise_commutator]
    simp only [Raise]
    rw [ih (z-1), ih z]
    rw [show Charlier lam (a+1) z = Raise lam (Charlier lam a) z from rfl]
    simp [Raise]
    grind

-- Algebraic content difference, valid at every admissible first row.
theorem content_identity (n j c : Rat) :
    (n-j)*(n-j-1) + 2*c - 2*j = n*(n-1) - 2*n*j + j*(j-1) + 2*c := by
  grind

-- The Poisson mass recurrence converts density operations into shifts
-- of signed measures. These are pointwise equalities; no infinite-sum
-- or analytic estimate is asserted by this file.
theorem lower_density_transport (lam : Rat) (P f : Nat → Rat)
    (hP : ∀ z : Nat, ((z : Rat)+1)*P (z+1) = lam*P z) (z : Nat) :
    lam * P z * Lower f z = ((z : Rat)+1)*(P (z+1)*f (z+1)) - lam*(P z*f z) := by
  have h := hP z
  simp [Lower]
  grind

theorem raise_density_transport_succ (lam : Rat) (P f : Nat → Rat)
    (hP : ∀ z : Nat, ((z : Rat)+1)*P (z+1) = lam*P z) (z : Nat) :
    P (z+1) * Raise lam f (z+1) = lam*(P z*f z - P (z+1)*f (z+1)) := by
  have h := hP z
  simp [Raise]
  grind

theorem raise_density_transport_zero (lam : Rat) (P f : Nat → Rat) :
    P 0 * Raise lam f 0 = -(lam * (P 0 * f 0)) := by
  simp [Raise]
  grind

-- Denominator-cleared forms of the signal-energy inequalities.
theorem large_signal (lam mu d : Rat) (hl : 0 < lam) (hm : lam ≤ mu)
    (hd : 0 ≤ d) (he : d*(lam+mu) = mu*mu) : mu ≤ 2*d := by
  have hmpos : 0 < mu := by grind
  have hsum : lam+mu ≤ 2*mu := by grind
  have hb := Rat.mul_le_mul_of_nonneg_left hsum hd
  apply Rat.le_of_mul_le_mul_right _ hmpos
  grind

theorem small_signal (lam mu d : Rat) (hm : mu ≤ lam)
    (hd : 0 ≤ d) (he : d*(lam+mu) = mu*mu) : mu*mu ≤ 2*lam*d := by
  have hsum : lam+mu ≤ 2*lam := by grind
  have hb := Rat.mul_le_mul_of_nonneg_left hsum hd
  grind

theorem scaled_signal (lam mu a d d' : Rat) (hl : 0 < lam)
    (hm : 0 ≤ mu) (ha : 0 ≤ a) (ha1 : a ≤ 1) (hd : 0 ≤ d)
    (he : d*(lam+mu) = mu*mu) (he' : d'*(lam+a*mu) = (a*mu)*(a*mu)) :
    a*a*d ≤ d' := by
  have ham := Rat.mul_nonneg ha hm
  have hle := Rat.mul_le_mul_of_nonneg_right ha1 hm
  have hs : lam+a*mu ≤ lam+mu := by grind
  have had := Rat.mul_nonneg (Rat.mul_nonneg ha ha) hd
  have hb := Rat.mul_le_mul_of_nonneg_left hs had
  have hp : 0 < lam+a*mu := by grind
  apply Rat.le_of_mul_le_mul_right _ hp
  grind

end DingLadderAgent38
#print axioms DingLadderAgent38.lower_raise_commutator
#print axioms DingLadderAgent38.charlier_lower

#print axioms DingLadderAgent38.content_identity
#print axioms DingLadderAgent38.lower_density_transport
#print axioms DingLadderAgent38.raise_density_transport_succ
#print axioms DingLadderAgent38.raise_density_transport_zero
#print axioms DingLadderAgent38.large_signal
#print axioms DingLadderAgent38.small_signal
#print axioms DingLadderAgent38.scaled_signal
