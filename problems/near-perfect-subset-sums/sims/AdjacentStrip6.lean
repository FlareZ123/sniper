import Std

namespace AdjacentStrip6

def fac : Nat → Nat
  | 0 => 1
  | n+1 => fac n * (n+1)

def rising (v : Nat) : Nat → Nat
  | 0 => 1
  | n+1 => rising v n * (v+n+1)

def falling (u : Nat) : Nat → Nat
  | 0 => 1
  | n+1 => falling u n * (u-n)

theorem fac_pos (n : Nat) : 0 < fac n := by
  induction n with
  | zero => decide
  | succ n ih => exact Nat.mul_pos ih (Nat.succ_pos n)

theorem rising_fact (v n : Nat) : rising v n * fac v = fac (v+n) := by
  induction n with
  | zero => simp [rising]
  | succ n ih =>
    rw [rising, Nat.mul_comm (rising v n) (v+n+1), Nat.mul_assoc, ih]
    change (v+n+1) * fac (v+n) = fac ((v+n)+1)
    rw [fac]
    exact Nat.mul_comm _ _

theorem falling_fact (u d : Nat) (h : d ≤ u) : falling u d * fac (u-d) = fac u := by
  induction d with
  | zero => simp [falling]
  | succ d ih =>
    have hd : d ≤ u := by omega
    have hs : u-d = (u-(d+1))+1 := by omega
    have he : (u-d)*fac (u-(d+1)) = fac (u-d) := by
      conv => rhs; rw [hs, fac]
      rw [← hs, Nat.mul_comm]
    rw [falling, Nat.mul_assoc, he, ih hd]

theorem falling_zero (u d : Nat) (h : u < d) : falling u d = 0 := by
  induction d with
  | zero => omega
  | succ d ih =>
    rw [falling]
    by_cases h' : u < d
    · rw [ih h']; simp
    · have h'' : u=d := by omega
      simp [h'']

theorem rising_split (v a b : Nat) : rising v (a+b) = rising v a * rising (v+a) b := by
  induction b with
  | zero => simp [rising]
  | succ b ih =>
    rw [Nat.add_succ, rising, rising, ih, Nat.mul_assoc]
    rw [Nat.add_assoc v a b]

-- The denominator-clearing weight: offset c=0 for even cycle baseline,
-- c=1 for odd cycle baseline. There are d falling and b rising factors.
def weight (u c d b : Nat) : Nat := falling u d * rising (u+c+d) b

theorem weight_cross (u c d b : Nat) :
    weight u c d b * rising (u+c) d = falling u d * rising (u+c) (d+b) := by
  rw [weight, rising_split]
  ac_rfl

-- The only binomial input is its factorial formula; T is the common
-- factorial of the total baseline. This proves both central/shift ratios.
theorem factorial_ratio (u c d center shift T : Nat) (hd : d ≤ u)
    (hc : center * fac u * fac (u+c) = T)
    (hs : shift * fac (u-d) * fac (u+c+d) = T) :
    shift * rising (u+c) d = center * falling u d := by
  have he : shift * rising (u+c) d * (fac (u-d) * fac (u+c)) =
      center * falling u d * (fac (u-d) * fac (u+c)) := by
    calc
      _ = shift * fac (u-d) * (rising (u+c) d * fac (u+c)) := by ac_rfl
      _ = T := by rw [rising_fact, hs]
      _ = center * fac u * fac (u+c) := hc.symm
      _ = center * (falling u d * fac (u-d)) * fac (u+c) := by rw [falling_fact u d hd]
      _ = _ := by ac_rfl
  exact Nat.eq_of_mul_eq_mul_right (Nat.mul_pos (fac_pos _) (fac_pos _)) he

-- If d is larger than u, shifted binomial and falling product are zero.
theorem outside_weight (u c d b : Nat) (h : u<d) : weight u c d b = 0 := by
  simp [weight, falling_zero u d h]

#print axioms rising_fact
#print axioms falling_fact
#print axioms falling_zero
#print axioms rising_split
#print axioms weight_cross
#print axioms factorial_ratio
#print axioms outside_weight

end AdjacentStrip6
