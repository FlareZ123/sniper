import Std.Tactic

namespace AlmostFlat43

-- A loss of at most 1/T per descent implies linear cumulative loss.
theorem retainStep (x y z T : Rat) (hT : 1 <= T)
    (hy : T*y >= (T-1)*x) (hz : z <= x) : T*y >= T*z-x := by
  have h := Rat.mul_le_mul_of_nonneg_left hz (show 0 <= T by grind)
  grind

-- At least half the labels survive L+1 cutoffs of factor 1-1/(2(L+1)).
theorem retainHalf (a b T L : Rat) (ha : 0 <= a) (hT : 0 < T)
    (hTL : 2*L <= T) (hb : T*b >= (T-L)*a) : a <= 2*b := by
  have h := Rat.mul_le_mul_of_nonneg_right hTL ha
  have hc : T*a <= T*(2*b) := by grind
  exact Rat.le_of_mul_le_mul_left hc hT

-- Three-step separation along a geodesic packs radius-one balls.
theorem packing (r n v : Nat) (h : (r/3+1)*v <= n) : r*v <= 3*n := by
  have h1 : r <= 3*(r/3+1) := by omega
  calc
    r*v <= (3*(r/3+1))*v := Nat.mul_le_mul_right v h1
    _ = 3*((r/3+1)*v) := Nat.mul_assoc ..
    _ <= 3*n := Nat.mul_le_mul_left 3 h

-- Near-cubic descent cannot continue arbitrarily many times.
theorem fixedCutoffGrowth : 343 < (2 : Nat)*6^3 := by decide

-- If k^3 >= b N, structural cube gives (b^2)N <= C m^2.
-- z is k^3; m is cyclic quotient order.
theorem structuralElimination (z m N C b : Rat) (hz : 0 <= z)
    (hb : 0 <= b) (hN : 0 < N) (h1 : b*N <= z)
    (h2 : z*z <= C*N*m*m) : b*b*N <= C*m*m := by
  have hbn : 0 <= b*N := Rat.mul_nonneg hb (Rat.le_of_lt hN)
  have u := Rat.mul_le_mul_of_nonneg_right h1 hbn
  have v := Rat.mul_le_mul_of_nonneg_left h1 hz
  have w : (b*b*N)*N <= (C*m*m)*N := by grind
  exact Rat.le_of_mul_le_mul_right w hN

-- Generic index elimination, used with a=k^3, b=k^6 or k^12.
-- A and B here include the relevant N and log N factors.
theorem indexElimination (a b i A B : Rat) (ha : 0 <= a)
    (_hi : 0 < i) (hB : 0 <= B) (h1 : a*i <= A) (h2 : b <= B*i) :
    a*b <= A*B := by
  have u := Rat.mul_le_mul_of_nonneg_left h2 ha
  have v := Rat.mul_le_mul_of_nonneg_right h1 hB
  calc
    a*b <= a*(B*i) := u
    _ = a*i*B := by grind
    _ <= A*B := v

-- Multiplying the projection and diameter inequalities gives the key
-- squared bound after cancellation of the positive diameter.
theorem squaredPacking (k g m u J T : Rat) (hk : 0 <= k)
    (_hJ : 0 <= J) (hT : 0 <= T)
    (h1 : k <= 2*J*(3*m*u/g)) (hg : 0 < g) (h2 : k <= T*g) :
    k*k <= 6*J*T*m*u := by
  have h := Rat.mul_le_mul_of_nonneg_right h1 (Rat.le_of_lt hg)
  have hi : g != 0 := by grind
  have h3 : k*g <= 6*J*m*u := by
    grind [Rat.div_def, Rat.mul_inv_cancel]
  have v := Rat.mul_le_mul_of_nonneg_left h2 hk
  have w := Rat.mul_le_mul_of_nonneg_right h3 hT
  grind

#print axioms retainStep
#print axioms retainHalf
#print axioms packing
#print axioms fixedCutoffGrowth
#print axioms structuralElimination
#print axioms indexElimination
#print axioms squaredPacking
end AlmostFlat43
