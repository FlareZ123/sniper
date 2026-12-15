import Std
namespace DaoSeptic102

-- The degree threshold in the three-generator filtered quotient.
theorem triple_gcd_degree (q d : Int) (h : 6*d>q-3) :
    5*q >= 6*(q-d)-2 := by omega

theorem base_mass (r : Nat) (h : 3*r<=28) : r<=9 := by omega

theorem constant_relation_centers (r n : Nat) (hr : 6<=r ∧ r<=9)
    (hn : r+3*n=49) : r=7 ∧ n=14 := by omega

-- A simple noncontracted curve on the resolved Fermat surface must be a line.
-- This is the consequence after the monotone S^2-7S substitution.
theorem fermat_high_degree_impossible (d : Int) (hd : 2<=d) :
    ¬ (18*d*d-24*d-6<=0) := by
  have hm := Int.mul_le_mul_of_nonneg_right hd (by omega : 0<=d)
  rw [Int.mul_assoc]
  omega

theorem high_shared_prime_impossible (c : Int) (hc : 2<=c) :
    ¬ (27*c*c-27*c-18<=0) := by
  have hm := Int.mul_le_mul_of_nonneg_right hc (by omega : 0<=c)
  rw [Int.mul_assoc]
  omega

theorem derivative_impossible (c s h e0 : Int)
    (hc : 1<=c) (hs : 0<=s) (hh : 2<=h ∧ h<=4)
    (h0 : e0<=h*s) : ¬ (68*c <= 3*((24-h)*c-5*s+e0)) := by
  have hh' : h=2 ∨ h=3 ∨ h=4 := by omega
  rcases hh' with hh' | hh' | hh' <;> subst h <;> omega

theorem ordinary_cost_contradiction (h e tau : Int)
    (hh : 2<=h ∧ h<=4) (he : e+h=4)
    (upper : tau<=3*h) : ¬ (3*tau>=165-25*e) := by omega

theorem contracted_cost_contradiction (h e tau : Int)
    (hh : 3<=h ∧ h<=4) (he : e+h=4)
    (upper : tau<=3*(h-3)) : ¬ (3*tau>=45-25*e) := by omega

theorem contracted_local_cost_unequal (a b li lj k p : Int)
    (ha : 1<=a ∧ a<=7) (hb : 1<=b ∧ b<=7)
    (hl : 0<=li ∧ li<=1 ∧ 0<=lj ∧ lj<=1)
    (hk : 0<=k ∧ k<=1) (hab : a≠b)
    (hp : p=min (3*a+li) (3*b+lj)-k) : k+2*(p-1)<=36 := by omega

theorem contracted_local_cost_equal (a k : Int)
    (ha : 1<=a ∧ a<=5) (hk : 0<=k ∧ k<=1) :
    k+2*(4*a-2*k)<=40 := by omega

theorem contracted_line_multiplicity (a b : Int) (ha : 1<=a) (hb : 1<=b) :
    a+2*b<=3*(a+b-1) := by omega

theorem constant_fermat_count (n : Int) (hn : n<=3) : ¬ (63<=3*4+n) := by omega

#print axioms triple_gcd_degree
#print axioms base_mass
#print axioms constant_relation_centers
#print axioms fermat_high_degree_impossible
#print axioms high_shared_prime_impossible
#print axioms derivative_impossible
#print axioms ordinary_cost_contradiction
#print axioms contracted_cost_contradiction
#print axioms contracted_local_cost_unequal
#print axioms contracted_local_cost_equal
#print axioms contracted_line_multiplicity
#print axioms constant_fermat_count
end DaoSeptic102
