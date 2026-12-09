import Lean

/- Scalar core only. The folded-beta ordering, derivative identity, and
   logarithmic estimates are proved analytically in the manuscript. -/
namespace DesaiWeightedTwoGrid26

theorem integerGrid (a q en den : Nat) (ha : 0 < a)
    (h : a*q <= en*den) : q <= en*den := by
  have hq : q <= a*q := by
    have := Nat.mul_le_mul_right q (show 1 <= a by omega)
    simpa using this
  omega

theorem boundedGrid (a q en den bound : Nat) (ha : 0 < a)
    (h : a*q <= en*den) (hd : den <= bound) : q <= en*bound := by
  exact Nat.le_trans (integerGrid a q en den ha h) (Nat.mul_le_mul_left en hd)

theorem prefactorBound (b d : Nat) (hb : 3 <= b) (hd : 3 <= d) :
    (b+1)*d+1 <= 2*(b*d-1) := by
  have h : 3 <= (b-1)*d := by
    have h1 := Nat.mul_le_mul_right d (show 1 <= b-1 by omega)
    simp at h1
    omega
  have he : b*d = (b-1)*d+d := by
    have hh : b = (b-1)+1 := by omega
    calc
      b*d = ((b-1)+1)*d := congrArg (fun x => x*d) hh
      _ = (b-1)*d+d := by simp [Nat.add_mul]
  rw [Nat.add_mul]
  omega

theorem countBound (b d : Nat) (hd : 3 <= d) (h : 3*b < 4*(d+1)) : b < 2*d := by omega

theorem errorCubic (b : Nat) (hb : 3 <= b) (hodd : b % 2 = 1) :
    8*(b-2) < b*b := by
  have hne : b ≠ 4 := by omega
  by_cases h : b < 4
  · have : b=3 := by omega
    subst b
    decide
  · have h5 : 5 <= b := by omega
    have hsq : 1 <= (b-4)*(b-4) := by
      have hm := Nat.mul_le_mul (show 1<=b-4 by omega) (show 1<=b-4 by omega)
      simpa using hm
    have hex : b*b = (b-4)*(b-4)+8*(b-4)+16 := by
      have hbb : b = (b-4)+4 := by omega
      calc
        b*b = ((b-4)+4)*((b-4)+4) := congrArg (fun x => x*x) hbb
        _ = (b-4)*(b-4)+8*(b-4)+16 := by
          simp [Nat.add_mul, Nat.mul_add]
          omega
    omega

-- For cap=24 the maximal degree is 23, and k=11 gives P_23(11)<2048.
-- P_m(k)=29m/4+2+5(m+1)y/2+25y(y+1/9)/4, y=7(k+2)/10.
theorem cutoff24 :
    (2048 : Nat) * 144 > 178363 := by decide

theorem offsetBase : (5 : Nat)*10*2^10*2 < 3*3^10 := by decide

#print axioms integerGrid
#print axioms boundedGrid
#print axioms prefactorBound
#print axioms countBound
#print axioms errorCubic
#print axioms cutoff24
#print axioms offsetBase
end DesaiWeightedTwoGrid26
