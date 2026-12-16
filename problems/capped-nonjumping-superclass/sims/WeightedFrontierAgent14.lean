import Std

/-! Arithmetic core of the effective weighted interaction crossover.
The real variables E and b are encoded by E^3 and b^2. The sampling,
logarithmic asymptotics, and geometric estimates remain analytic. -/
namespace WeightedFrontierAgent14

def bSq (m n : Nat) : Nat := min m (n^2)
def interactionCube (p q m n : Nat) : Nat := min (p^2*q*n) (p*q^2*m)

-- x^2 = q^2*b^2/p^2 and t^3 = E^3/p^3.
-- In the subterminal range x>=1, x^(1/3)<=t<=x^(2/3).
theorem subterminalPowerSandwich (p q m n : Nat)
    (hx : p^2 ≤ q^2 * bSq m n) :
    p^4*q^2*bSq m n ≤ (interactionCube p q m n)^2 ∧
    (interactionCube p q m n)^2 ≤ p^2*q^4*(bSq m n)^2 := by
  have bm : bSq m n ≤ m := Nat.min_le_left _ _
  have bn : bSq m n ≤ n^2 := Nat.min_le_right _ _
  have hpn : p^2 ≤ q^2*n^2 := Nat.le_trans hx (Nat.mul_le_mul_left _ bn)
  have hpm : p^2 ≤ q^2*m := Nat.le_trans hx (Nat.mul_le_mul_left _ bm)
  constructor
  · have h1 : p^4*q^2*bSq m n ≤ (p^2*q*n)^2 := by
      have h := Nat.mul_le_mul_left (p^4*q^2) bn
      have heq : p^4*q^2*n^2 = (p^2*q*n)^2 := by
        simp only [Nat.pow_succ, Nat.pow_zero, Nat.one_mul]
        ac_rfl
      rwa [heq] at h
    have h2 : p^4*q^2*bSq m n ≤ (p*q^2*m)^2 := by
      have hh := Nat.mul_le_mul hpm bm
      have hh' := Nat.mul_le_mul_left (p^2*q^2) hh
      simpa [Nat.pow_succ, Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using hh'
    unfold interactionCube
    rw [Nat.min_def]
    split <;> assumption
  · by_cases hm : m ≤ n^2
    · have h := Nat.pow_le_pow_left (Nat.min_le_right (p^2*q*n) (p*q^2*m)) 2
      have hb : bSq m n = m := Nat.min_eq_left hm
      unfold interactionCube
      rw [hb]
      simpa [Nat.pow_succ, Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using h
    · have hb : bSq m n = n^2 := Nat.min_eq_right (by omega)
      have h := Nat.pow_le_pow_left (Nat.min_le_left (p^2*q*n) (p*q^2*m)) 2
      have h' := Nat.mul_le_mul_left (p^2*q^2*n^2) hpn
      have h'' : (p^2*q*n)^2 ≤ p^2*q^4*(n^2)^2 := by
        simpa [Nat.pow_succ, Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using h'
      rw [hb]
      exact Nat.le_trans h h''

-- In the terminal range x<=1 the interaction E is at most p.
theorem terminalInteraction (p q m n : Nat)
    (hx : q^2 * bSq m n ≤ p^2) : interactionCube p q m n ≤ p^3 := by
  by_cases hm : m ≤ n^2
  · have hb : bSq m n = m := Nat.min_eq_left hm
    rw [hb] at hx
    have h := Nat.mul_le_mul_left p hx
    exact Nat.le_trans (Nat.min_le_right (p^2*q*n) (p*q^2*m))
      (by simpa [Nat.pow_succ, Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using h)
  · have hb : bSq m n = n^2 := Nat.min_eq_right (by omega)
    rw [hb, ← Nat.mul_pow] at hx
    have hqn : q*n ≤ p := (Nat.pow_le_pow_iff_left (by decide : 2 ≠ 0)).mp hx
    have h := Nat.mul_le_mul_left (p^2) hqn
    exact Nat.le_trans (Nat.min_le_left (p^2*q*n) (p*q^2*m))
      (by simpa [Nat.pow_succ, Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using h)

-- Both candidate cubes are >=p^3 in the subterminal range.
theorem subterminalInteraction (p q m n : Nat)
    (hx : p^2 ≤ q^2 * bSq m n) : p^3 ≤ interactionCube p q m n := by
  have hm := Nat.le_trans hx (Nat.mul_le_mul_left (q^2) (Nat.min_le_left m (n^2)))
  have hn := Nat.le_trans hx (Nat.mul_le_mul_left (q^2) (Nat.min_le_right m (n^2)))
  rw [← Nat.mul_pow] at hn
  have hqn : p ≤ q*n := (Nat.pow_le_pow_iff_left (by decide : 2 ≠ 0)).mp hn
  apply Nat.le_min.mpr
  constructor
  · have h := Nat.mul_le_mul_left (p^2) hqn
    have heq : p^2*p = p^3 := by rfl
    have heq' : p^2*(q*n) = p^2*q*n := by ac_rfl
    rwa [heq, heq'] at h
  · simpa [Nat.pow_succ, Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using
      (Nat.mul_le_mul_left p hm)

-- Two ceiling caps compose exactly; a ceiling upper bound is just a
-- multiplicative inequality. Positivity avoids division by zero.
def cdiv (a b : Nat) : Nat := (a+b-1)/b

theorem cdivLe {a b k : Nat} (hb : 0 < b) : cdiv a b ≤ k ↔ a ≤ k*b := by
  unfold cdiv
  have h := Nat.div_lt_iff_lt_mul (x := a+b-1) (y := k+1) hb
  rw [Nat.add_mul, Nat.one_mul] at h
  omega

theorem doubleCap {a b c k : Nat} (hb : 0 < b) (hc : 0 < c) (h : a ≤ k*c*b) :
    cdiv (cdiv a b) c ≤ k := by
  apply (cdivLe hc).mpr
  exact (cdivLe hb).mpr h

-- The rounded sample schedule is encoded without floating point:
-- E^3 <= (2 r q g)^3 and E^3 <= (2 s p g)^3.
-- If E^3=p^2 q n, the original wire cap is <=8g^3.
theorem wireCapFromCubes (p q n r s g : Nat) (hp : 0 < p) (hq : 0 < q)
    (hr : 0 < r) (hs : 0 < s)
    (hR : p^2*q*n ≤ (2*r*q*g)^3)
    (hS : p^2*q*n ≤ (2*s*p*g)^3) :
    cdiv (cdiv n r) (s^2) ≤ 8*g^3 := by
  have h := Nat.mul_le_mul hR (Nat.pow_le_pow_left hS 2)
  have hLeft : (p^2*q*n)^3 = (p^2*q*n) * ((p^2*q*n)^2) := by
    simp only [Nat.pow_succ, Nat.pow_zero, Nat.one_mul]
    ac_rfl
  have hRight : (2*r*q*g)^3 * (((2*s*p*g)^3)^2) = (p^2*q*(8*g^3*s^2*r))^3 := by
    rw [show (8:Nat) = 2*2*2 from rfl]
    simp only [Nat.pow_succ, Nat.pow_zero, Nat.one_mul]
    ac_rfl
  have h' : (p^2*q*n)^3 ≤ (p^2*q*(8*g^3*s^2*r))^3 := by
    rw [hLeft, ← hRight]
    exact h
  have h'' := (Nat.pow_le_pow_iff_left (by decide : 3 ≠ 0)).mp h'
  have hcap := Nat.le_of_mul_le_mul_left h'' (Nat.mul_pos (Nat.pow_pos hp) hq)
  exact doubleCap hr (Nat.pow_pos hs) hcap

-- If E^3=p q^2 m, cap the other side in the *same* sampling orientation.
theorem markCapFromCubes (p q m r s g : Nat) (hp : 0 < p) (hq : 0 < q)
    (hr : 0 < r) (hs : 0 < s)
    (hR : p*q^2*m ≤ (2*r*q*g)^3)
    (hS : p*q^2*m ≤ (2*s*p*g)^3) :
    cdiv (cdiv m (r^2)) s ≤ 8*g^3 := by
  have h := Nat.mul_le_mul (Nat.pow_le_pow_left hR 2) hS
  have hLeft : (p*q^2*m)^3 = ((p*q^2*m)^2) * (p*q^2*m) := by
    simp only [Nat.pow_succ, Nat.pow_zero, Nat.one_mul]
  have hRight : (((2*r*q*g)^3)^2) * (2*s*p*g)^3 = (p*q^2*(8*g^3*s*r^2))^3 := by
    rw [show (8:Nat) = 2*2*2 from rfl]
    simp only [Nat.pow_succ, Nat.pow_zero, Nat.one_mul]
    ac_rfl
  have h' : (p*q^2*m)^3 ≤ (p*q^2*(8*g^3*s*r^2))^3 := by
    rw [hLeft, ← hRight]
    exact h
  have h'' := (Nat.pow_le_pow_iff_left (by decide : 3 ≠ 0)).mp h'
  have hcap := Nat.le_of_mul_le_mul_left h'' (Nat.mul_pos hp (Nat.pow_pos hq))
  exact doubleCap (Nat.pow_pos hr) hs hcap

#print axioms subterminalPowerSandwich
#print axioms terminalInteraction
#print axioms subterminalInteraction
#print axioms cdivLe
#print axioms doubleCap
#print axioms wireCapFromCubes
#print axioms markCapFromCubes
end WeightedFrontierAgent14
