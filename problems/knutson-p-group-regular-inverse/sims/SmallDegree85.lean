import Std
namespace SmallDegree85

theorem degree_two_cases (k u v w : Nat)
    (hk : k = 2*u+v) (ha : 2 = u+v+w)
    (rank : 2 ≤ k) (notNear : k < 3) :
    k = 2 ∧ ((u=0 ∧ v=2 ∧ w=0) ∨ (u=1 ∧ v=0 ∧ w=1)) := by
  omega

theorem degree_one_near (k : Nat) (rank : 2 ≤ k) : 2*1 ≤ k+1 := by omega

theorem small_index_divides_degree (p k u w : Nat)
    (hk : k ≤ 3) (hu : 2*u ≤ k) (hw : 1 ≤ w) :
    p^u ∣ p^w := by
  have h : u ≤ w := by omega
  exact Nat.pow_dvd_pow p h

theorem near_support_divides (p k a u : Nat)
    (hnear : 2*a ≤ k+1) (hu : 2*u ≤ k) :
    p^u ∣ p^(k-a) := by
  apply Nat.pow_dvd_pow
  omega

theorem nonlinear_sector_lifts (p k u w : Nat)
    (hu : 2*u ≤ k) (hw : k/2 ≤ w) : p^u ∣ p^w := by
  apply Nat.pow_dvd_pow
  omega

theorem shrink_case (k : Nat) (hk : k=2) : 2*2 ≤ (k+1)+1 := by omega

theorem order_seven_cases (n a z : Nat) (hn : n ≤ 7) (hz : 1 ≤ z)
    (bound : 2*a+z ≤ n) : a ≤ 2 ∨ (a=3 ∧ n=7 ∧ z=1) := by omega

theorem small_abelian_index (k u v a : Nat) (hk : k ≤ 3)
    (hu : 1 ≤ u) (bound : 2*u+v ≤ k) (ha : a=u+v) : a ≤ 2 := by omega

#print axioms order_seven_cases
#print axioms small_abelian_index
#print axioms degree_two_cases
#print axioms degree_one_near
#print axioms small_index_divides_degree
#print axioms near_support_divides
#print axioms nonlinear_sector_lifts
#print axioms shrink_case
end SmallDegree85
