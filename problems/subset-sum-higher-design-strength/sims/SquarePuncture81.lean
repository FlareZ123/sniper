import Std
namespace SquarePuncture81

-- Twice the unit-triple total, after eliminating the middle carry count.
theorem unit_total (p s z u : Int) :
  (p-1)*s*(s+1)+2*s*(z-(p-1)/2)+2*u =
  p*(s*s)+(-s*s+2*s*z+2*u)+s*((p-1)-2*((p-1)/2)) := by
  grind

-- Mod-p expression in the terminal carry-zero case, after writing z=p-1-w.
theorem reflected_residue (p s w : Int) :
  -s*s+2*s*(p-1-w)+(p-1-2*w) =
    p*(2*s+1)-(s+1)*(s+1+2*w) := by grind

-- Algebra for the twice-normalized incidence difference in the nonunit case.
theorem nonunit_difference (p s r delta u : Int) :
  p*((p-1)*s*(s+1)+2*s*(r+delta)-(p-1)*s+2*u)
  - ((p*s+r)*(p*s+r+1)-2*s*(r+1)-p*s*(s-1))
  + 2*p*s*(1-delta) = 2*p*u-r*(r+1)+2*s*(r+1) := by grind

-- Evaluate the difference at the three terminal residues, using z=r+delta.
theorem residue_zero (p s : Int) :
    2*p*0-0*(0+1)+2*s*(0+1)-2*p*0=2*s := by grind

theorem residue_full (p s : Int) :
    p*(p-1)-(p-1)*p+2*s*p-2*p*s=0 := by grind

theorem residue_penultimate (p s : Int) :
    p*(p-1)-(p-2)*(p-1)+2*s*(p-1)-2*p*s=2*(p-1-s) := by grind

-- If the extreme carry is absent, the other carries cannot both have large sizes.
theorem small_divisor_terminal (s z R : Nat) (hs : 0 < s) (hR : s < R)
    (hz : z=1 ∨ z=R-1) (hdiv : R ∣ s*z) : False := by
  rcases hz with h | h
  · subst z
    simp at hdiv
    exact (Nat.not_dvd_of_pos_of_lt hs hR) hdiv
  · subst z
    have hpos : 0 < R := by omega
    have heq : s*(R-1)+s = s*R := by
      calc
        s*(R-1)+s = s*(R-1)+s*1 := by simp
        _ = s*((R-1)+1) := (Nat.mul_add ..).symm
        _ = s*R := by congr 1; omega
    have h2 : R ∣ s*(R-1)+s := by rw [heq]; exact Nat.dvd_mul_left R s
    have hd : R ∣ s := (Nat.dvd_add_iff_right hdiv).mpr h2
    exact (Nat.not_dvd_of_pos_of_lt hs hR) hd

#print axioms unit_total
#print axioms reflected_residue
#print axioms nonunit_difference
#print axioms residue_zero
#print axioms residue_full
#print axioms residue_penultimate
#print axioms small_divisor_terminal
end SquarePuncture81
