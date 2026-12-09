import Std

namespace BalancedCliques38

theorem balance (l r c a : Nat) (hl : l + c = a) (hr : r + c = a) : l = r := by
  omega

theorem degree (all own usable : Nat) (h : own + usable = all) :
    usable = all - own := by omega

theorem positiveDegree (all own : Nat) (h : own < all) : 0 < all - own := by omega

theorem hallCount (l r d e : Nat) (hd : 0 < d)
    (hl : d * l = e) (hr : e ≤ d * r) : l ≤ r := by
  apply Nat.le_of_mul_le_mul_left (c := d) _ hd
  omega

theorem sumBound (d : Nat) (xs : List Nat)
    (h : ∀ a ∈ xs, a ≤ d) : xs.sum ≤ d * xs.length := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := h a (by simp)
    have hx : ∀ b ∈ xs, b ≤ d := by
      intro b hb
      exact h b (by simp [hb])
    have hh := ih hx
    simp only [List.sum_cons, List.length_cons, Nat.mul_succ]
    omega

theorem hallList (l d : Nat) (xs : List Nat) (hd : 0 < d)
    (h : ∀ a ∈ xs, a ≤ d) (he : d*l = xs.sum) : l ≤ xs.length := by
  exact hallCount l xs.length d xs.sum hd he (sumBound d xs h)

theorem equalIncidence (r1 r2 m a k : Nat) (hm : 0 < m)
    (h1 : m*r1 = a*k) (h2 : m*r2 = a*k) : r1 = r2 := by
  apply Nat.le_antisymm
  · apply Nat.le_of_mul_le_mul_left (c := m) _ hm
    omega
  · apply Nat.le_of_mul_le_mul_left (c := m) _ hm
    omega

theorem nonedgeCost (rho eps k mu : Nat) (h : mu ≤ k) :
    2*rho + (k-mu)*eps + (k+mu)*eps = 2*(rho+k*eps) := by
  have he : k-mu+mu = k := by omega
  calc
    2*rho + (k-mu)*eps + (k+mu)*eps = 2*rho + ((k-mu)+(k+mu))*eps := by
      simp only [Nat.add_mul]
      omega
    _ = 2*rho + (2*k)*eps := by
      rw [show (k-mu)+(k+mu) = 2*k by omega]
    _ = 2*(rho+k*eps) := by
      rw [Nat.mul_add, Nat.mul_assoc]

#print axioms balance
#print axioms degree
#print axioms positiveDegree
#print axioms hallCount
#print axioms sumBound
#print axioms hallList
#print axioms equalIncidence
#print axioms nonedgeCost
end BalancedCliques38
