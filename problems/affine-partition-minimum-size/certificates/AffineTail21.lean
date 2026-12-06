import Std

-- Arithmetic consequences only; finite-field geometry is in the manuscript.
set_option maxHeartbeats 1000000
set_option linter.unusedSimpArgs false
set_option linter.unusedVariables false

-- Every nonzero residual line weight c <= q/2 would force too much mass.
theorem residual_low (q c M : Int) (hq : 3 ≤ q) (hc : 1 ≤ c)
    (hc2 : 2*c ≤ q) (hM : c+q*(q-c) ≤ M) (hcap : 2*M ≤ q*q) : False := by
  have h := Int.mul_nonneg (show 0 ≤ q by omega) (show 0 ≤ q-2*c by omega)
  rw [Int.mul_sub, ← Int.mul_assoc, Int.mul_comm q 2, Int.mul_assoc] at h
  have h' : q*(q-c) = q*q-q*c := by rw [Int.mul_sub]
  omega

-- If all residual weights exceed q/2, each point needs incidence >= 2q.
theorem residual_high (q c M : Int) (hq : 3 ≤ q) (hc : 1 ≤ c)
    (hcq : c < q) (hM : c+q*(2*q-c) ≤ M) (hcap : 2*M ≤ q*q) : False := by
  have h := Int.mul_nonneg (show 0 ≤ q by omega) (show 0 ≤ q-c by omega)
  rw [Int.mul_sub] at h
  have h' : q*(2*q-c) = 2*(q*q)-q*c := by
    rw [Int.mul_sub, ← Int.mul_assoc, Int.mul_comm q 2, Int.mul_assoc]
  have hq2 := Int.mul_nonneg (show 0 ≤ q by omega) (show 0 ≤ q by omega)
  omega

-- Two non-isolated components cannot fit the quotient hole budget.
theorem two_components (q t ell n1 n2 d1 d2 : Int)
    (hq : 3 ≤ q) (ht : 1 ≤ t) (hd : d1+d2 ≤ t)
    (h1 : q*(q+1) - 2*(q-1)*d1 ≤ 2*n1)
    (h2 : q*(q+1) - 2*(q-1)*d2 ≤ 2*n2)
    (hell : ell+t ≤ q+1) (hn : n1+n2 ≤ q*ell) : False := by
  have a := Int.mul_le_mul_of_nonneg_left hd (show 0 ≤ 2*(q-1) by omega)
  have b := Int.mul_le_mul_of_nonneg_left hell (show 0 ≤ 2*q by omega)
  rw [Int.mul_add] at a b
  simp only [Int.mul_sub, Int.mul_add, Int.mul_one, Int.mul_assoc, Int.sub_mul, Int.one_mul] at h1 h2 a b
  have c : 2*(q*ell) = 2*q*ell := by rw [Int.mul_assoc]
  omega

-- Tail-only fibers: at least q-g vertical lines per such fiber.
theorem tail_only (q t g u : Int) (hq : 3 ≤ q) (hg : 0 ≤ g)
    (hgt : g ≤ t) (ht : 2*t ≤ q) (hu : 0 ≤ u)
    (h : u*(q-g) ≤ q*(t-g)) : u ≤ 2*(t-g) := by
  have a := Int.mul_le_mul_of_nonneg_left (show q ≤ 2*(q-g) by omega) hu
  have b := Int.mul_le_mul_of_nonneg_left h (show 0 ≤ (2:Int) by decide)
  rw [Int.mul_left_comm u 2 (q-g)] at a
  rw [Int.mul_comm u q] at a
  rw [Int.mul_left_comm 2 q (t-g)] at b
  exact Int.le_of_mul_le_mul_left (Int.le_trans a b) (by omega)

-- Exclusive positions in the unique non-isolated component.
-- z is the number of isolated components meeting L, each consuming k deficits.
theorem many_positions (q t g k u z m : Int) (hk : 2 ≤ k) (hkg : k ≤ g)
    (hgt : g ≤ t) (ht : 2*t ≤ q) (hu : 0 ≤ u) (hub : u ≤ 2*(t-g))
    (hz : 0 ≤ z) (hbudget : k*z+u+1 ≤ t)
    (hm : q-g+k-u-z ≤ m) : 2*k ≤ m := by
  by_cases hn : 2*k ≤ m
  · exact hn
  have h1 : z ≥ q-g-k-u+1 := by omega
  have h2 := Int.mul_le_mul_of_nonneg_left h1 (show 0 ≤ k by omega)
  have h3 := Int.mul_le_mul_of_nonneg_left hub (show 0 ≤ k-1 by omega)
  have h4 := Int.mul_nonneg (show 0 ≤ k-2 by omega) (show 0 ≤ g-k by omega)
  have h5 := Int.mul_nonneg (show 0 ≤ k by omega) (show 0 ≤ q-2*t by omega)
  simp only [Int.mul_add, Int.mul_sub, Int.sub_mul, Int.mul_assoc, Int.mul_one, Int.one_mul] at h2 h3 h4 h5
  rw [← Int.mul_assoc, Int.mul_comm k 2, Int.mul_assoc] at h5
  have e1 : k*(2*t) = 2*(k*t) := Int.mul_left_comm k 2 t
  have e2 : k*(2*g) = 2*(k*g) := Int.mul_left_comm k 2 g
  rw [e1,e2] at h3
  omega

-- Before reserving one unit for the main component, at least one exists.
theorem positive_positions (q t g k u z m : Int) (hk : 2 ≤ k) (hkg : k ≤ g)
    (hgt : g ≤ t) (ht : 2*t ≤ q) (_hu : 0 ≤ u) (hub : u ≤ 2*(t-g))
    (_hz : 0 ≤ z) (hbudget : k*z+u ≤ t)
    (hm : q-g+k-u-z ≤ m) : 2*k-1 ≤ m := by
  by_cases hn : 2*k-1 ≤ m
  · exact hn
  have h1 : z ≥ q-g-k-u+2 := by omega
  have h2 := Int.mul_le_mul_of_nonneg_left h1 (show 0 ≤ k by omega)
  have h3 := Int.mul_le_mul_of_nonneg_left hub (show 0 ≤ k-1 by omega)
  have h4 := Int.mul_nonneg (show 0 ≤ k-2 by omega) (show 0 ≤ g-k by omega)
  have h5 := Int.mul_nonneg (show 0 ≤ k by omega) (show 0 ≤ q-2*t by omega)
  simp only [Int.mul_add, Int.mul_sub, Int.sub_mul, Int.mul_one, Int.one_mul] at h2 h3 h4 h5
  rw [← Int.mul_assoc, Int.mul_comm k 2, Int.mul_assoc] at h5
  have e1 : k*(2*t) = 2*(k*t) := Int.mul_left_comm k 2 t
  have e2 : k*(2*g) = 2*(k*g) := Int.mul_left_comm k 2 g
  rw [e1,e2] at h3
  omega

theorem single_group_positions (q t g u z m b : Int) (hgt : g ≤ t)
    (ht : 2*t ≤ q) (hb : 0 ≤ b) (hbudget : z+u+b ≤ t)
    (hm : q-g+1-u-z ≤ m) : 1+b ≤ m := by omega

-- A hypothetical family of q*k maps with no multiplicity q cannot have
-- q-multiple fibers at 2*k distinct parameters.
theorem map_collision (q k c m : Int) (hq : 3 ≤ q) (hk : 1 ≤ k)
    (hc : 1 ≤ c) (hcq : 2*c ≤ q) (hm : 2*k ≤ m)
    (h : m*(q-c) ≤ q*k-c) : False := by
  have a := Int.mul_le_mul_of_nonneg_right hm (show 0 ≤ q-c by omega)
  have b := Int.mul_le_mul_of_nonneg_left hcq (show 0 ≤ k by omega)
  simp only [Int.mul_sub, Int.sub_mul, Int.mul_assoc] at a b h
  rw [Int.mul_comm q k] at h
  rw [← Int.mul_assoc, Int.mul_comm k 2, Int.mul_assoc] at b
  omega

#print axioms residual_low
#print axioms residual_high
#print axioms two_components
#print axioms tail_only
#print axioms many_positions
#print axioms map_collision
#print axioms positive_positions
#print axioms single_group_positions
