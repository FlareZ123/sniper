import Std

namespace LowMassActive23

-- Polynomial identity used in reducing the q-multiple partial triangle.
theorem residuePartial (v a q : Int) :
    (v-a)*(v+a-q) - q*v*(v-1) = a*(q-a) - (q-1)*v*v := by
  grind

-- A congruence between nonnegative numbers strictly below the modulus
-- is an integer equality, not merely a modular observation.
theorem liftSmall (p x y : Nat) (hx : x < p) (hy : y < p)
    (he : x%p = y%p) : x = y := by
  rwa [Nat.mod_eq_of_lt hx, Nat.mod_eq_of_lt hy] at he

-- For L=0, g*s = z*(H-1), with 0<z<=g/2 and g<D. Neither
-- terminal residue of s can satisfy D | g*s+z.
theorem forbiddenTerminal (D g z r : Nat) (hg : g < D)
    (hz : 0 < z) (hz2 : 2*z <= g) (hm : (g*r+z)%D = 0)
    (hr : r = 0 \/ r = D-1) : False := by
  rcases hr with h | h
  · subst r
    have hlt : z < D := by omega
    simp [Nat.mod_eq_of_lt hlt] at hm
    omega
  · subst r
    have hD : 0 < D := by omega
    have hgpos : 0 < g := by omega
    have hzlt : z < g := by omega
    have he : g*(D-1)+z = (g-1)*D+(D-g+z) := by
      have hd1 : D-1+1 = D := by omega
      have hg1 : g-1+1 = g := by omega
      have h1 := congrArg (fun x : Nat => g*x) hd1
      have h2 := congrArg (fun x : Nat => x*D) hg1
      simp only [Nat.mul_add, Nat.add_mul, Nat.mul_one, Nat.one_mul] at h1 h2
      omega
    rw [he, Nat.add_mod, Nat.mul_mod] at hm
    have htail : D-g+z < D := by omega
    simp [Nat.mod_eq_of_lt htail] at hm
    omega

-- Arithmetic constants for the unbounded binomial domination ranges.
theorem largeMargins (H : Nat) (hH : 5000 <= H) :
    4608*H^3 < H^4 /\ 524880*H^4 < 9*H^6 /\
    384*19^2*H^2 < H^4 /\ 18*(3^2*7^2*6^2) < H^2 /\
    1944*(9^2*19^4) < H^4 /\ 1536*H^2 < H^3 := by
  have hpos : 0 < H := by omega
  have h2 : 0 < H^2 := Nat.pow_pos hpos
  have h3 : 0 < H^3 := Nat.pow_pos hpos
  have h4 : 0 < H^4 := Nat.pow_pos hpos
  have hsq := Nat.mul_le_mul hH hH
  have hsq' : 25000000 <= H^2 := by
    simpa [Nat.pow_succ, Nat.pow_zero, Nat.one_mul] using hsq
  have ht1 := Nat.mul_lt_mul_of_pos_right (show 4608 < H by omega) h3
  have ht2 := Nat.mul_lt_mul_of_pos_right (show 524880 < 9*H^2 by omega) h4
  have ht3 := Nat.mul_lt_mul_of_pos_right (show 384*19^2 < H^2 by omega) h2
  have ht4 := Nat.mul_lt_mul_of_pos_right (show 1536 < H by omega) h2
  have hH4 := Nat.mul_le_mul hsq' hsq'
  have he2 : (9*H^2)*H^4 = 9*H^6 := by
    rw [Nat.mul_assoc, ← Nat.pow_add]
  rw [he2] at ht2
  rw [← Nat.pow_succ'] at ht1 ht4
  rw [← Nat.pow_add] at ht3 hH4
  change 625000000000000 <= H^4 at hH4
  exact ⟨ht1, ht2, ht3, by omega, by omega, ht4⟩

end LowMassActive23
#print axioms LowMassActive23.residuePartial
#print axioms LowMassActive23.liftSmall
#print axioms LowMassActive23.forbiddenTerminal
#print axioms LowMassActive23.largeMargins
