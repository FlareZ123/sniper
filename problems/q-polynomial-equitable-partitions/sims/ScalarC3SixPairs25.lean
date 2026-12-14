import Std

/- The arithmetic/finite combinatorial gates for the pair-only six-primary
   scalar-C3 proof.  The analytic slab restrictions are hypotheses, not axioms
   about actual graphs.  The main proof has a separate Fourier bridge. -/
namespace ScalarC3SixPairs25

-- Three distinct odd primes have product at least 3*5*7.
theorem three_distinct_odd_product (a b c : Nat)
    (ha : 3 <= a) (hab : a < b) (hbc : b < c)
    (hoddA : a % 2 = 1) (hoddB : b % 2 = 1) (hoddC : c % 2 = 1) :
    105 <= a * b * c := by
  have hb : 5 <= b := by omega
  have hc : 7 <= c := by omega
  exact Nat.mul_le_mul (Nat.mul_le_mul ha hb) hc

-- The only small product of distinct odd primes is 3*5.  No primality
-- assumptions are needed, just order and oddness.
theorem small_foreign_pair (a b : Nat)
    (ha : 3 <= a) (hab : a < b) (hoddA : a % 2 = 1) (hoddB : b % 2 = 1)
    (h : a * b <= 16) : a = 3 ∧ b = 5 := by
  have hb : 5 <= b := by omega
  have h1 : a * 5 <= 16 := Nat.le_trans (Nat.mul_le_mul_left a hb) h
  have h2 : 3 * b <= 16 := Nat.le_trans (Nat.mul_le_mul_right b ha) h
  omega

-- A nonzero four-anchor ternary digit divisible by 15 has magnitude 15.
theorem exceptional_digit (a : Int) (ha : -16 <= a ∧ a <= 16)
    (hd : (15 : Int) ∣ a) (hne : a ≠ 0) : a = 15 ∨ a = -15 := by
  obtain ⟨k, hk⟩ := hd
  omega

-- At a three-anchor slab the corresponding signed digit difference is at
-- most 13 or 14, according to which alien prime supplies divisibility.
theorem digit_bound_five (a b : Int) (ha : -8 <= a ∧ a <= 8)
    (hb : -8 <= b ∧ b <= 8) (hdiv : (5 : Int) ∣ b) :
    -13 <= a - b ∧ a - b <= 13 := by
  obtain ⟨k, hk⟩ := hdiv
  omega

theorem digit_bound_three (a b : Int) (ha : -8 <= a ∧ a <= 8)
    (hb : -8 <= b ∧ b <= 8) (hdiv : (3 : Int) ∣ b) :
    -14 <= a - b ∧ a - b <= 14 := by
  obtain ⟨k, hk⟩ := hdiv
  omega

-- z_i is the number of three-label mergers on matching edge i; e_i counts
-- four-label mergers there.  Foreign Z-count >=3 forces every local Z
-- extended.  If precisely two foreign Zs, the only exception is {3,5};
-- different edges containing Z have different foreign two-element sets.
-- Thus two positive edges with two foreign Zs cannot both fail to extend.
theorem merger_count_bound (z0 z1 z2 e0 e1 e2 : Nat)
    (hz0 : z0 <= 2) (hz1 : z1 <= 2) (hz2 : z2 <= 2)
    (he0 : e0 <= z0) (he1 : e1 <= z1) (he2 : e2 <= z2)
    (he : e0 + e1 + e2 <= 1)
    (h0 : 3 <= z1 + z2 → e0 = z0)
    (h1 : 3 <= z0 + z2 → e1 = z1)
    (h2 : 3 <= z0 + z1 → e2 = z2)
    (h01 : 0 < z0 → 0 < z1 → z1 + z2 = 2 → z0 + z2 = 2 →
       e0 = z0 ∨ e1 = z1)
    (h02 : 0 < z0 → 0 < z2 → z1 + z2 = 2 → z0 + z1 = 2 →
       e0 = z0 ∨ e2 = z2)
    (h12 : 0 < z1 → 0 < z2 → z0 + z2 = 2 → z0 + z1 = 2 →
       e1 = z1 ∨ e2 = z2) : z0 + z1 + z2 <= 3 := by
  have c0 : z0 = 0 ∨ z0 = 1 ∨ z0 = 2 := by omega
  have c1 : z1 = 0 ∨ z1 = 1 ∨ z1 = 2 := by omega
  have c2 : z2 = 0 ∨ z2 = 1 ∨ z2 = 2 := by omega
  rcases c0 with c0 | c0 | c0 <;> rcases c1 with c1 | c1 | c1 <;>
    rcases c2 with c2 | c2 | c2 <;> simp_all <;> omega

-- A separate clean version uses only the gates relevant to total >= 4.
-- In the (2,2,0) case, at least one of the two double edges extends.
theorem two_double_edges (e0 e1 : Nat) (he : e0 + e1 <= 1)
    (h : e0 = 2 ∨ e1 = 2) : False := by omega

-- If exactly three Zs are spread over all three matching edges, at most
-- one positive edge can be exceptional; hence at least two extended Zs.
theorem one_each_impossible (e0 e1 e2 : Nat) (he : e0 + e1 + e2 <= 1)
    (h01 : e0 = 1 ∨ e1 = 1) (h02 : e0 = 1 ∨ e2 = 1)
    (h12 : e1 = 1 ∨ e2 = 1) : False := by omega

-- Shared complement of a YY edge: both shared pairs have a Z, and each
-- sees at most one foreign Z (shared-foreign-two-Z obstruction).
theorem shared_complement_two_z (u v : Nat) (hu : 1 <= u) (hv : 1 <= v)
    (huv : u <= 1) (hvu : v <= 1) : u + v = 2 := by omega

-- If the two remaining shared edges each use one Z and cannot contain Y,
-- all Y vertices of the matching are precisely the two vertices of its
-- YY edge.  A second YY edge on the same six vertices is the same edge.
theorem unique_yy_pair {V : Type} (a b c d : V) (Y : V → Prop)
    (hcd : c ≠ d) (hc : Y c) (hd : Y d)
    (allY : ∀ x, Y x → x = a ∨ x = b) :
    (c = a ∧ d = b) ∨ (c = b ∧ d = a) := by
  rcases allY c hc with hc' | hc'
  · rcases allY d hd with hd' | hd'
    · exact False.elim (hcd (hc'.trans hd'.symm))
    · exact Or.inl ⟨hc', hd'⟩
  · rcases allY d hd with hd' | hd'
    · exact Or.inr ⟨hc', hd'⟩
    · exact False.elim (hcd (hc'.trans hd'.symm))

-- Fixed C count plus trace determines the A count (no eigenvalue ordering).
theorem fixed_c_trace (A B : Int) (a a' : Nat) (hAB : A ≠ B)
    (h : (a : Int) * (A - B) = (a' : Int) * (A - B)) : a = a' := by
  have hdiff : ((a : Int) - (a' : Int)) * (A - B) = 0 := by
    rw [Int.sub_mul, h, Int.sub_self]
  rcases Int.mul_eq_zero.mp hdiff with h1 | h2
  · omega
  · omega

#print axioms three_distinct_odd_product
#print axioms small_foreign_pair
#print axioms exceptional_digit
#print axioms digit_bound_five
#print axioms digit_bound_three
#print axioms merger_count_bound
#print axioms two_double_edges
#print axioms one_each_impossible
#print axioms shared_complement_two_z
#print axioms unique_yy_pair
#print axioms fixed_c_trace
end ScalarC3SixPairs25
