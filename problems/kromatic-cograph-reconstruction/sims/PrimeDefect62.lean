import Std

namespace PrimeDefect62

/-- The nonintegral highest-degree pole criterion is exactly the same
    as the complementary defect criterion. -/
theorem complement_divisibility (E s delta : Int) (h : E ∣ s*(E-delta)) :
    E ∣ s*delta := by
  have h0 : E ∣ s*E := Int.dvd_mul_left s E
  have he : s*delta = s*E-s*(E-delta) := by grind
  rw [he]
  exact Int.dvd_sub h0 h

/-- A forbidden proper degree when every prime-power part is retained
    and the complementary degree is coprime to that part. -/
theorem combined_degree (a b k : Nat) (hab : Nat.Coprime a b)
    (ha : a ∣ k) (hb : b ∣ k) : a*b ∣ k := by
  exact Nat.Coprime.mul_dvd_of_dvd_of_dvd hab ha hb

/-- The explicit p-family has E=2p and a genuine defect delta=1. -/
theorem family_defect (p : Nat) (hp : 0<p) :
    2*p = p*2 ∧ ¬ (2 ∣ (1:Nat)) ∧ 2*p > p := by omega

/-- If all large root groups are connected and every other group has
    small degree, the pole degree lower bound gives a contradiction. -/
theorem small_groups (s E low k : Nat) (hs : 0<s)
    (hbig : s*low<E) (hk : k≤low) (hnecessary : E≤s*k) : False := by
  have h1 := Nat.mul_le_mul_left s hk
  omega

#print axioms complement_divisibility
#print axioms combined_degree
#print axioms family_defect
#print axioms small_groups
end PrimeDefect62
