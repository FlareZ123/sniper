import Std

/-- In the same-side case, the two partition injections cannot meet.
    `i,j` count nonnegative steps of positive lengths `a,c`. -/
theorem sameSideLeft (a c b i j : Nat)
    (ha : 0 < a) (hc : 0 < c) (hb : b < 2*(a+c))
    (h : 2*a+c+a*i+c*j = b) : j = 0 := by
  by_cases hj : j = 0
  · exact hj
  · have hj1 : 1 ≤ j := by omega
    have hm : c ≤ c*j := by
      simpa using Nat.mul_le_mul_left c hj1
    omega

theorem sameSideRight (a c b i j : Nat)
    (ha : 0 < a) (hc : 0 < c) (hb : b < 2*(a+c))
    (h : a+2*c+a*i+c*j = b) : i = 0 := by
  by_cases hi : i = 0
  · exact hi
  · have hi1 : 1 ≤ i := by omega
    have hm : a ≤ a*i := by
      simpa using Nat.mul_le_mul_left a hi1
    omega

/-- After reduction mod `u`, the exceptional CRT class has a negative
    partition target: `j = u-1+u*t`, so no nonnegative `i,j` work. -/
theorem exceptional_no_rep (u v i t : Nat) (hu : 0 < u)
    (h : u*i + v*(u-1+u*t) + 3*u + v = u*v) : False := by
  have hv : u ≤ (u-1+u*t)+1 := by omega
  have hm := Nat.mul_le_mul_left v hv
  rw [Nat.mul_add, Nat.mul_one, Nat.mul_comm v u] at hm
  omega

/-- A polynomial's nonnegative coefficient at `v-u` contradicts the
    exceptional CRT case, once the partition-count identities are applied. -/
theorem exceptional_negative (p q : Nat) (z : Int)
    (h : z = -1 + (p : Int) - p + 0 - (q : Int)) : z < 0 := by omega

/-- Summing the simplex projection constraints gives the stronger rank bound.
    Doubled masses avoid half-integral inequalities. -/
theorem simplex_mass_bound (k j d M : Int) (hk : 0 < k)
    (h : (k+2)*j + 2*d ≤ 2*((k+1)*(j+d)-k*M)) : 2*(M-d) ≤ j := by
  have h1 : k * (2*(M-d)) ≤ k*j := by
    rw [← Int.mul_assoc, Int.mul_comm k 2, Int.mul_assoc, Int.mul_sub]
    simp only [Int.add_mul, Int.mul_add, Int.mul_sub] at h
    omega
  exact Int.le_of_mul_le_mul_left h1 hk

#print axioms sameSideLeft
#print axioms sameSideRight
#print axioms exceptional_no_rep
#print axioms exceptional_negative
#print axioms simplex_mass_bound
