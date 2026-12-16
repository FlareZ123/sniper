import Agent34LowOrderThresholds

/-!
Generic arithmetic bridge for the anchored delta = 1 family.

The final theorem uses the SAME `ErdosAgent34.primitive` predicate as the
finite certificates.  This file does not formalize the DHR sieve or the
graph-theoretic proof that this predicate characterizes denominator primitivity.
All statements here quantify over arbitrary parameters; there is no finite
testing, native_decide, sorry, or additional axiom.
-/

namespace ErdosAgent34.Anchored

def modulusA (m : Int) : Int := 2*m+1
def modulusB (m : Int) : Int := m+1
def modulusC (m : Int) : Int := 3*m+2

theorem gcd_one_of_linear_combination (a b u v : Int)
    (h : u*a + v*b = 1) : Int.gcd a b = 1 := by
  apply Int.gcd_eq_one_iff.mpr
  intro c ha hb
  have hc : c ∣ u*a + v*b := Int.dvd_add
    (Int.dvd_mul_of_dvd_right ha) (Int.dvd_mul_of_dvd_right hb)
  simpa [h] using hc

theorem moduli_pairwise_coprime (m : Int) :
    Int.gcd (modulusA m) (modulusB m) = 1 ∧
    Int.gcd (modulusA m) (modulusC m) = 1 ∧
    Int.gcd (modulusB m) (modulusC m) = 1 := by
  refine ⟨?_, ?_, ?_⟩
  · apply gcd_one_of_linear_combination _ _ (-1) 2
    unfold modulusA modulusB
    omega
  · apply gcd_one_of_linear_combination _ _ (-3) 2
    unfold modulusA modulusC
    omega
  · apply gcd_one_of_linear_combination _ _ 3 (-1)
    unfold modulusB modulusC
    omega

theorem odd_gcd_two (x : Int) (hx : x % 2 = 1) : Int.gcd x 2 = 1 := by
  have hx' : x = 1 + (x / 2) * 2 := by omega
  calc
    Int.gcd x 2 = Int.gcd (1 + (x/2)*2) 2 := by rw [← hx']
    _ = Int.gcd 1 2 := Int.gcd_add_mul_right_left 2 1 (x/2)
    _ = 1 := by simp

theorem two_coprime_A (m : Int) : Int.gcd 2 (modulusA m) = 1 := by
  unfold modulusA
  rw [Int.gcd_mul_left_add_right]
  simp

theorem three_coprime_C (m : Int) : Int.gcd 3 (modulusC m) = 1 := by
  unfold modulusC
  rw [Int.gcd_mul_left_add_right]
  decide

theorem gcd_left_arm (m d : Int) :
    Int.gcd (m-d) (modulusC m) = Int.gcd (3*d+2) (modulusC m) := by
  calc
    Int.gcd (m-d) (modulusC m) =
        Int.gcd (3*(m-d)) (modulusC m) :=
      (Int.gcd_mul_right_left_of_gcd_eq_one (three_coprime_C m)).symm
    _ = Int.gcd (modulusC m - (3*d+2)) (modulusC m) := by
      congr 1
      unfold modulusC
      omega
    _ = Int.gcd (3*d+2) (modulusC m) := Int.gcd_self_sub_left _ _

theorem gcd_middle_arm (m : Int) (hm : m % 2 = 1) :
    Int.gcd m (modulusC m) = 1 := by
  unfold modulusC
  rw [Int.gcd_mul_right_add_right]
  exact odd_gcd_two m hm

theorem gcd_right_arm (m d : Int) :
    Int.gcd (m+d+1) (modulusC m) = Int.gcd (3*d+1) (modulusC m) := by
  calc
    Int.gcd (m+d+1) (modulusC m) =
        Int.gcd (3*(m+d+1)) (modulusC m) :=
      (Int.gcd_mul_right_left_of_gcd_eq_one (three_coprime_C m)).symm
    _ = Int.gcd (modulusC m + (3*d+1)) (modulusC m) := by
      congr 1
      unfold modulusC
      omega
    _ = Int.gcd (3*d+1) (modulusC m) := Int.gcd_self_add_left _ _

theorem gcd_first_second_odd (m d : Int) :
    Int.gcd (2*(m-d)+1) (2*m+1) = Int.gcd d (modulusA m) := by
  calc
    Int.gcd (2*(m-d)+1) (2*m+1) =
        Int.gcd (modulusA m - 2*d) (modulusA m) := by
      unfold modulusA
      congr 1
      omega
    _ = Int.gcd (2*d) (modulusA m) := Int.gcd_self_sub_left _ _
    _ = Int.gcd d (modulusA m) :=
      Int.gcd_mul_right_left_of_gcd_eq_one (two_coprime_A m)

theorem gcd_second_third_odd (m d : Int) :
    Int.gcd (2*m+1) (2*(m+d+1)+1) =
        Int.gcd (d+1) (modulusA m) := by
  calc
    Int.gcd (2*m+1) (2*(m+d+1)+1) =
        Int.gcd (modulusA m) (modulusA m + 2*(d+1)) := by
      unfold modulusA
      congr 1
      omega
    _ = Int.gcd (modulusA m) (2*(d+1)) := Int.gcd_self_add_right _ _
    _ = Int.gcd (modulusA m) (d+1) :=
      Int.gcd_mul_right_right_of_gcd_eq_one
        (by rw [Int.gcd_comm]; exact two_coprime_A m)
    _ = Int.gcd (d+1) (modulusA m) := Int.gcd_comm _ _

theorem gcd_first_third_odd (m d : Int) :
    Int.gcd (2*(m-d)+1) (2*(m+d+1)+1) =
        Int.gcd (2*d+1) (modulusB m) := by
  have h2 : Int.gcd (2*(m-d)+1) 2 = 1 := odd_gcd_two _ (by omega)
  have h4 : Int.gcd (2*(m-d)+1) 4 = 1 :=
    Int.gcd_pow_right_of_gcd_eq_one (k := 2) h2
  calc
    Int.gcd (2*(m-d)+1) (2*(m+d+1)+1) =
        Int.gcd (2*(m-d)+1) ((2*(m+d+1)+1)+(2*(m-d)+1)) :=
      (Int.gcd_add_self_right _ _).symm
    _ = Int.gcd (2*(m-d)+1) (4 * modulusB m) := by
      unfold modulusB
      congr 1
      omega
    _ = Int.gcd (2*(m-d)+1) (modulusB m) :=
      Int.gcd_mul_right_right_of_gcd_eq_one h4
    _ = Int.gcd (2 * modulusB m - (2*d+1)) (modulusB m) := by
      unfold modulusB
      congr 1
      omega
    _ = Int.gcd (2*d+1) (modulusB m) := Int.gcd_mul_right_sub_left _ _ _

theorem no_binary_exception (m d : Int) :
    ¬ ((m-d)%3 = 2 ∧ m%3 = 2 ∧ (m+d+1)%3 = 2) := by
  omega

theorem no_parity_obstruction (d : Int) : ¬ (2 : Int) ∣ 2*d+1 := by
  intro h
  obtain ⟨k, hk⟩ := h
  omega

theorem three_not_dividing_C (m : Int) : ¬ (3 : Int) ∣ modulusC m := by
  intro h
  obtain ⟨k, hk⟩ := h
  unfold modulusC at hk
  omega

theorem no_overlap_of_modulus_divisors (m p : Int) (hp : 2 ≤ p) :
    ¬ (p ∣ modulusA m ∧ p ∣ modulusB m) ∧
    ¬ (p ∣ modulusA m ∧ p ∣ modulusC m) ∧
    ¬ (p ∣ modulusB m ∧ p ∣ modulusC m) := by
  have hnonunit : ¬ p ∣ 1 := by
    intro h
    have := Int.eq_one_of_dvd_one (by omega) h
    omega
  obtain ⟨hAB, hAC, hBC⟩ := moduli_pairwise_coprime m
  exact ⟨fun ⟨hA, hB⟩ => hnonunit (Int.gcd_eq_one_iff.mp hAB p hA hB),
    fun ⟨hA, hC⟩ => hnonunit (Int.gcd_eq_one_iff.mp hAC p hA hC),
    fun ⟨hB, hC⟩ => hnonunit (Int.gcd_eq_one_iff.mp hBC p hB hC)⟩

/-- A linear factor with invertible leading coefficient has at most one
residue class of roots.  Congruence is written as divisibility of a difference. -/
theorem linear_roots_congruent (p a b x y : Int)
    (hpa : Int.gcd p a = 1)
    (hx : p ∣ a*x+b) (hy : p ∣ a*y+b) : p ∣ x-y := by
  have hdiff : p ∣ (a*x+b)-(a*y+b) := Int.dvd_sub hx hy
  have heq : (a*x+b)-(a*y+b) = a*(x-y) := by
    rw [Int.mul_sub]
    omega
  rw [heq] at hdiff
  have hg : p ∣ (Int.gcd p a : Int)*(x-y) :=
    Int.dvd_gcd_mul_iff_dvd_mul.mpr hdiff
  simpa [hpa] using hg

theorem linear_roots_modulusB (p b x y : Int) (hp : p%2 = 1)
    (hx : p ∣ 2*x+b) (hy : p ∣ 2*y+b) : p ∣ x-y :=
  linear_roots_congruent p 2 b x y (odd_gcd_two p hp) hx hy

theorem linear_roots_modulusC (m p b x y : Int)
    (hp : p ∣ modulusC m)
    (hx : p ∣ 3*x+b) (hy : p ∣ 3*y+b) : p ∣ x-y := by
  have h3p : Int.gcd 3 p = 1 := by
    apply Nat.eq_one_of_dvd_one
    rw [← three_coprime_C m]
    exact Int.gcd_dvd_gcd_of_dvd_right 3 hp
  apply linear_roots_congruent p 3 b x y
    (by rw [Int.gcd_comm]; exact h3p) hx hy

theorem gcd_product_eq_one_iff (a b c : Int) :
    Int.gcd (a*b) c = 1 ↔ Int.gcd a c = 1 ∧ Int.gcd b c = 1 := by
  simpa only [Int.gcd_eq_natAbs_gcd_natAbs, Int.natAbs_mul,
      ← Nat.coprime_iff_gcd_eq_one] using
    (Nat.coprime_mul_iff_left (m := a.natAbs) (n := b.natAbs) (k := c.natAbs))

def arithmeticPrimitive (n r s t N : Int) : Prop :=
  Int.gcd r N = 1 ∧ Int.gcd s N = 1 ∧ Int.gcd t N = 1 ∧
  Int.gcd (2*r+1) (2*s+1) = 1 ∧
  Int.gcd (2*r+1) (2*t+1) = 1 ∧
  Int.gcd (2*s+1) (2*t+1) = 1 ∧
  ¬ (n%2 = 1 ∧ r%3 = 2 ∧ s%3 = 2 ∧ t%3 = 2)

theorem anchored_arithmetic_iff (n m d : Int) (hm : m%2 = 1) :
    arithmeticPrimitive n (m-d) m (m+d+1) (modulusC m) ↔
    Int.gcd (d*(d+1)) (modulusA m) = 1 ∧
    Int.gcd (2*d+1) (modulusB m) = 1 ∧
    Int.gcd ((3*d+1)*(3*d+2)) (modulusC m) = 1 := by
  unfold arithmeticPrimitive
  rw [gcd_left_arm, gcd_middle_arm m hm, gcd_right_arm,
    gcd_first_second_odd, gcd_first_third_odd, gcd_second_third_odd,
    gcd_product_eq_one_iff, gcd_product_eq_one_iff]
  have hb : ¬ (n%2 = 1 ∧ (m-d)%3 = 2 ∧ m%3 = 2 ∧ (m+d+1)%3 = 2) := by
    intro h
    exact no_binary_exception m d h.2
  simp only [hb, not_false_eq_true, and_true, true_and]
  constructor
  · rintro ⟨hC2, hC1, hA0, hB, hA1⟩
    exact ⟨⟨hA0, hA1⟩, hB, hC1, hC2⟩
  · rintro ⟨⟨hA0, hA1⟩, hB, hC1, hC2⟩
    exact ⟨hC2, hC1, hA0, hB, hA1⟩

def anchoredOrder (m : Nat) : Nat := (3*m+5)/2
def anchoredArms (m d : Nat) : Arms := ⟨m-d, m, m+d+1⟩

theorem arithmetic_nat_cast (n r s t N : Nat) :
    arithmeticPrimitive n r s t N ↔
    Nat.gcd r N = 1 ∧ Nat.gcd s N = 1 ∧ Nat.gcd t N = 1 ∧
    Nat.gcd (2*r+1) (2*s+1) = 1 ∧
    Nat.gcd (2*r+1) (2*t+1) = 1 ∧
    Nat.gcd (2*s+1) (2*t+1) = 1 ∧
    ¬ (n%2 = 1 ∧ r%3 = 2 ∧ s%3 = 2 ∧ t%3 = 2) := by
  have hg (x y : Nat) : Int.gcd (2*(x : Int)+1) (2*(y : Int)+1) =
      Nat.gcd (2*x+1) (2*y+1) := rfl
  have h2 (x : Nat) : ((x : Int)%2 = 1) ↔ x%2 = 1 := by
    change ((x%2 : Nat) : Int) = ((1 : Nat) : Int) ↔ x%2 = 1
    exact Int.ofNat_inj
  have h3 (x : Nat) : ((x : Int)%3 = 2) ↔ x%3 = 2 := by
    change ((x%3 : Nat) : Int) = ((2 : Nat) : Int) ↔ x%3 = 2
    exact Int.ofNat_inj
  simp only [arithmeticPrimitive, Int.gcd_natCast_natCast, hg, h2, h3]

theorem anchored_order_identity (m : Nat) (hm : m%2 = 1) :
    2 * anchoredOrder m = 3*m+5 := by
  unfold anchoredOrder
  omega

theorem anchored_primitive_iff (m d : Nat) (hm : m%2 = 1)
    (hd : 1 ≤ d) (hdm : d < m) :
    primitive (anchoredOrder m) (anchoredArms m d) ↔
    Nat.gcd (d*(d+1)) (2*m+1) = 1 ∧
    Nat.gcd (2*d+1) (m+1) = 1 ∧
    Nat.gcd ((3*d+1)*(3*d+2)) (3*m+2) = 1 := by
  have ho := anchored_order_identity m hm
  have hN : 2*anchoredOrder m-3 = 3*m+2 := by omega
  have hT : (m-d)+m+(m+d+1) = 2*anchoredOrder m-4 := by omega
  have hp : 0 < m-d := by omega
  have hrs : m-d < m := by omega
  have hst : m < m+d+1 := by omega
  have hmi : (m : Int)%2 = 1 := by omega
  have hsub : ((m-d : Nat) : Int) = (m : Int)-(d : Int) :=
    Int.ofNat_sub (by omega)
  have hi := anchored_arithmetic_iff (anchoredOrder m) m d hmi
  unfold modulusA modulusB modulusC at hi
  rw [← hsub] at hi
  change arithmeticPrimitive (anchoredOrder m) (m-d : Nat) m
      (m+d+1 : Nat) (3*m+2 : Nat) ↔
    Int.gcd (d*(d+1) : Nat) (2*m+1 : Nat) = 1 ∧
    Int.gcd (2*d+1 : Nat) (m+1 : Nat) = 1 ∧
    Int.gcd ((3*d+1)*(3*d+2) : Nat) (3*m+2 : Nat) = 1 at hi
  simp only [arithmetic_nat_cast, Int.gcd_natCast_natCast] at hi
  simpa only [primitive, anchoredArms, hp, hrs, hst, hT, hN, true_and] using hi

end ErdosAgent34.Anchored

#print axioms ErdosAgent34.Anchored.moduli_pairwise_coprime
#print axioms ErdosAgent34.Anchored.no_overlap_of_modulus_divisors
#print axioms ErdosAgent34.Anchored.linear_roots_congruent
#print axioms ErdosAgent34.Anchored.linear_roots_modulusC
#print axioms ErdosAgent34.Anchored.anchored_arithmetic_iff
#print axioms ErdosAgent34.Anchored.anchored_primitive_iff
#check ErdosAgent34.Anchored.anchored_primitive_iff
