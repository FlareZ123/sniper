import Std

namespace LogCycle116

-- Integer-area calculation underlying exact collinearity.
theorem affine_area (x y z u v w a b : Int) :
    (y-x)*(w-u)-(z-x)*(v-u) =
      (y-x)*((w-a-b*z)-(u-a-b*x))-
      (z-x)*((v-a-b*y)-(u-a-b*x)) := by
  grind

theorem scaled_cofactor (x p q m s t r : Int)
    (hp : x = m*p+s) (hq : x = r*q+t) :
    (m-r)*p = r*(q-p)+t-s := by grind

theorem pow_two_gt (d : Nat) : d < 2^d := by
  induction d with
  | zero => decide
  | succ d ih =>
    rw [Nat.pow_succ]
    omega

theorem no_self_power (d : Nat) (hd : 0 < d) (h : 2^d ∣ d) : False := by
  have hle := Nat.le_of_dvd hd h
  have hlt := pow_two_gt d
  omega

-- At length four the bipartite gap balance is d0+d2=d1+d3.
theorem cycle_end (n j m : Nat) (d : Nat → Nat)
    (hn : 4 ≤ n) (he : n % 2 = 0)
    (hj : 2 ≤ j) (hj' : j < n)
    (hd0 : d 0 = 0) (hm : d j = m)
    (hl : ∀ i, 0 < i → i < n → i ≠ j → m < d i)
    (hna : ∀ i, 0 < i → i+1 < n → ¬ (m < d i ∧ m < d (i+1)))
    (hs : n = 4 → d 0 + d 2 = d 1 + d 3) : False := by
  have hn4 : n = 4 := by
    by_cases h : n = 4
    · exact h
    exfalso
    have hn6 : 6 ≤ n := by omega
    by_cases hj2 : j = 2
    · have h3 := hl 3 (by omega) (by omega) (by omega)
      have h4 := hl 4 (by omega) (by omega) (by omega)
      exact hna 3 (by omega) (by omega) ⟨h3,h4⟩
    · have h1 := hl 1 (by omega) (by omega) (by omega)
      have h2 := hl 2 (by omega) (by omega) (by omega)
      exact hna 1 (by omega) (by omega) ⟨h1,h2⟩
  have hj2 : j = 2 := by
    by_cases h : j = 2
    · exact h
    exfalso
    have h1 := hl 1 (by omega) (by omega) (by omega)
    have h2 := hl 2 (by omega) (by omega) (by omega)
    exact hna 1 (by omega) (by omega) ⟨h1,h2⟩
  have h1 := hl 1 (by omega) (by omega) (by omega)
  have h3 := hl 3 (by omega) (by omega) (by omega)
  have heq := hs hn4
  rw [hj2] at hm
  omega

#print axioms affine_area
#print axioms scaled_cofactor
#print axioms pow_two_gt
#print axioms no_self_power
#print axioms cycle_end
end LogCycle116
