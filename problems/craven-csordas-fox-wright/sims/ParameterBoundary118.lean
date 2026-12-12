import Std

namespace ParameterBoundary118

-- If the entire arithmetic progression of numerator pole distances is
-- canceled by one denominator progression, the first two hits determine
-- the integer slope ratio and integral shift.
theorem two_hits (r d : Rat) (j0 j1 : Nat)
    (h0 : r = d + 1 + (j0 : Rat))
    (h1 : 2*r = d + 1 + (j1 : Rat)) :
    r = (j1 : Rat) - (j0 : Rat) ∧
    d = (j1 : Rat) - 2*(j0 : Rat) - 1 := by
  grind

theorem progression_hits (r d j0 k : Nat) (h : r = d+1+j0) (hk : 0 < k) :
    r*k = d+1+(j0+r*(k-1)) := by
  have hkk : k = (k-1)+1 := by omega
  calc
    r*k = r*((k-1)+1) := by rw [← hkk]
    _ = r*(k-1)+r := by simp [Nat.mul_add]
    _ = d+1+(j0+r*(k-1)) := by omega

-- A common pole follows once both slope ratios c/a and c/b are integers.
-- At t=(r_a*r_b)/c, a*t=r_b and b*t=r_a.
theorem common_pole (a b c ra rb : Rat) (_hc : 0 < c)
    (ha : a*ra=c) (hb : b*rb=c) :
    a*(ra*rb)=c*rb ∧ b*(ra*rb)=c*ra := by grind

-- Multiplicity cannot disappear when two simple numerator poles meet and
-- the denominator has at most one simple zero.
theorem multiplicity_survives (n d : Nat) (hn : 2 <= n) (hd : d <= 1) :
    0 < n-d := by omega

-- If a positive LP+ canonical product has a nonzero root factor, the
-- first log-concavity inequality must be strict. Algebra for one factor.
theorem one_factor_strict (p q : Rat) (hq : 0 < q) :
    0 < (p+q)^2 - (p^2+2*p*q) := by
  have h := Rat.mul_pos hq hq
  grind

-- The exact Mittag-Leffler first-Jensen obstruction for a=1,b=0,c=2.
theorem mittag_first_jensen (d : Rat) :
    (d+3)*(d+4)-2*(d+1)*(d+2) = 8+d-d^2 := by grind

#print axioms two_hits
#print axioms progression_hits
#print axioms common_pole
#print axioms multiplicity_survives
#print axioms one_factor_strict
#print axioms mittag_first_jensen

end ParameterBoundary118
