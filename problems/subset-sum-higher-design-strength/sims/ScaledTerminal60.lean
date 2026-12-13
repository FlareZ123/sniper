import Std.Tactic

-- At exponent e=3, the leading interior gap dominates the higher cohorts
-- using Theta(H) <= 7 H / 9 and p>=13.
theorem terminalGap (p H : Nat) (hp : 13 ≤ p) (hH : 3 ≤ H) :
    112*p^2*H < 9*(H*p^3-1) := by
  have t : 0 < p^2*H := Nat.mul_pos (Nat.pow_pos (by omega)) (by omega)
  have hp2 : 1 ≤ p^2 := Nat.pow_pos (by omega)
  have t3 := Nat.mul_le_mul_right H hp2
  simp at t3
  have t2 : 5*p^2*H = 5*(p^2*H) := by grind
  have t4 : 5*p^2*H ≥ 10 := by rw [t2]; omega
  have hh : 9*p ≥ 117 := by omega
  have h := Nat.mul_le_mul_right (p^2*H) hh
  have he : 9*(H*p^3) = (9*p)*(p^2*H) := by grind
  have hn : 117*(p^2*H) = 112*p^2*H+5*p^2*H := by grind
  rw [← he, hn] at h
  omega

-- After subtracting the unit average, the parity endpoint corrections cancel.
theorem scaleAverageClearing (H J K w c M F : Int) :
    M*(H*J-K)-(H*w^2-F*c^2) = H*(M*J-w^2)-(M*K-F*c^2) := by grind

-- The F=1 average congruence implies p | (H-1)*c^2.
theorem firstScaleResidue (H w p c : Int) (h : H*w=p+c) :
    H*(H*w^2-c^2) = p*(p+2*c)+(1-H)*c^2 := by grind

theorem HnotOne (p H : Nat) (_hp : 3 ≤ p) (hH : 3 ≤ H) (h2 : H < 2*p)
    (hpOdd : p%2=1) (hHOdd : H%2=1) : H%p ≠ 1 := by
  intro h
  by_cases hh : H < p
  · rw [Nat.mod_eq_of_lt hh] at h
    omega
  · have hh' : p ≤ H := by omega
    have hs : H-p < p := by omega
    rw [Nat.mod_eq_sub_mod hh', Nat.mod_eq_of_lt hs] at h
    omega

-- lambda=2, e=2: if one a in the small interval has X=a mod p,
-- the two necessary congruences imply p divides 2V, impossible.
theorem oneResidue (p v : Nat) (hp : p%2=1) (hv : 0<v) (hv2 : v<p) :
    (2*v)%p ≠ 0 := by
  intro h
  by_cases hh : 2*v<p
  · rw [Nat.mod_eq_of_lt hh] at h
    omega
  · have hh' : p ≤ 2*v := by omega
    have hs : 2*v-p<p := by omega
    rw [Nat.mod_eq_sub_mod hh', Nat.mod_eq_of_lt hs] at h
    omega

-- With two a in the p-residue, their absolute values sum to p,
-- and the combined positive residue V0+2w-p is strictly below p.
theorem twoResidues (p w v : Nat) (hv : 0<v) (hvw : v≤w)
    (hw : p<2*w) (hw2 : 3*w<2*p) : (v+2*w-p)%p ≠ 0 := by
  have h : v+2*w-p<p := by omega
  rw [Nat.mod_eq_of_lt h]
  omega

theorem parityCancel (R p : Int) (r : Int) :
    (R*p-r)-(R-r)=R*(p-1) := by grind

#print axioms terminalGap
#print axioms scaleAverageClearing
#print axioms firstScaleResidue
#print axioms HnotOne
#print axioms oneResidue
#print axioms twoResidues
#print axioms parityCancel
