import Std
namespace GohWeighted11

-- All parameters are natural numbers; the analogous rational-scaled
-- statement follows by clearing denominators.
theorem weightedPointwise (r e f g k l : Nat)
    (hg : g < l) (hk : g <= k)
    (hcap : 2 * g * (l-g) <= k*l)
    (he : e > 0 -> r+f <= g)
    (hf : f > 0 -> r+e <= g) :
    k * min l r + (l-g) * (min k e + min k f) <= k*l := by
  have hrmin := Nat.min_le_left l r
  have hrmin' := Nat.min_le_right l r
  have hemin := Nat.min_le_left k e
  have hfmin := Nat.min_le_left k f
  by_cases ez : e = 0
  · by_cases fz : f = 0
    · simp [ez, fz]
      exact Nat.mul_le_mul_left k hrmin
    · have hrg : r <= g := by have := hf (by omega); omega
      have h1 := Nat.mul_le_mul_left k (show min l r <= g by omega)
      have h2 := Nat.mul_le_mul_left (l-g) hfmin
      have h3 : k*g + (l-g)*k = k*l := by
        rw [Nat.mul_comm (l-g) k, ← Nat.mul_add]
        congr 1
        omega
      simp only [ez, Nat.min_zero, Nat.zero_add]
      omega
  · by_cases fz : f = 0
    · have hrg : r <= g := by have := he (by omega); omega
      have h1 := Nat.mul_le_mul_left k (show min l r <= g by omega)
      have h2 := Nat.mul_le_mul_left (l-g) hemin
      have h3 : k*g + (l-g)*k = k*l := by
        rw [Nat.mul_comm (l-g) k, ← Nat.mul_add]
        congr 1
        omega
      simp only [fz, Nat.min_zero, Nat.add_zero]
      omega
    · have hrg : r <= g := by have := he (by omega); omega
      have hsum : min k e + min k f <= 2*(g-r) := by
        have h1 := he (by omega)
        have h2 := hf (by omega)
        have h3 := Nat.min_le_right k e
        have h4 := Nat.min_le_right k f
        omega
      have h1 := Nat.mul_le_mul_left (l-g) hsum
      have h2 : (l-g)*(2*(g-r)) = (2*(l-g))*(g-r) := by
        rw [← Nat.mul_assoc, Nat.mul_comm (l-g) 2]
      have h3 := Nat.mul_le_mul_left k hrmin'
      by_cases h : 2*(l-g) <= k
      · have h4 := Nat.mul_le_mul_right (g-r) h
        have h5 : k*r + k*(g-r) = k*g := by
          rw [← Nat.mul_add]
          congr 1
          omega
        have h6 := Nat.mul_le_mul_left k (show g <= l by omega)
        omega
      · have h4 := Nat.mul_le_mul_right r (show k <= 2*(l-g) by omega)
        have h5 : (2*(l-g))*r + (2*(l-g))*(g-r) = (2*(l-g))*g := by
          rw [← Nat.mul_add]
          congr 1
          omega
        have h6 : (2*(l-g))*g = 2*g*(l-g) := by
          rw [Nat.mul_assoc, Nat.mul_comm (l-g) g, ← Nat.mul_assoc]
        omega

#print axioms weightedPointwise
end GohWeighted11
