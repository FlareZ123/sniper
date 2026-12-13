import Std

namespace TwoPrimaryCluster62

/-- The two biclique types have the same normalized edge density 15r. -/
theorem first_block_density (r : Nat) :
    (40*r)*(24*r) = (15*r)*(64*r) := by grind

theorem second_block_density (r : Nat) :
    (240*r)*(16*r) = (15*r)*(256*r) := by grind

theorem first_order (r : Nat) : 40*r + 24*r = 64*r := by omega

theorem second_order (r : Nat) : 240*r + 16*r = 256*r := by omega

/-- The gcd of the two maximal block orders is 64r, so the
    normalized maximal-density orders are 1 and 4. -/
theorem normalized_order_one (r : Nat) (hr : 0 < r) :
    (64*r)/(64*r) = 1 := by
  exact Nat.div_self (by omega)

theorem normalized_order_four (r : Nat) (hr : 0 < r) :
    (256*r)/(64*r) = 4 := by
  have h : 256*r = 4*(64*r) := by omega
  rw [h]
  rw [Nat.mul_comm 4 (64*r)]
  exact Nat.mul_div_cancel_left 4 (by omega)

theorem gcd_orders (r : Nat) : Nat.gcd (64*r) (256*r) = 64*r := by
  have h : 256*r = 4*(64*r) := by omega
  rw [h]
  exact Nat.gcd_eq_left_iff_dvd.mpr ⟨4, by omega⟩

/-- Six copies of each type give E=6*1+6*4=30. -/
theorem maximal_degree : 6*1 + 6*4 = 30 := by omega

theorem maximal_occurrences : 2 ≤ 6+6 := by omega

theorem both_multiplicities_even : 2 ∣ 6 ∧ 2 ∣ 6 := by decide

theorem maximal_orders_are_two_powers :
    (1:Nat) = 2^0 ∧ (4:Nat) = 2^2 := by decide

theorem padding_is_one_plus_power_two : 5 = 2^2+1 := by decide

/-- The total horizontal degree is A=1680r. -/
theorem total_horizontal_degree (r : Nat) :
    6*(40*r) + 6*(240*r) = 1680*r := by omega

/-- A redundant size margin; the proof uses the stronger identity
    L_5' = 1 modulo two. -/
theorem optional_size_margin (r : Nat) (hr : 1 ≤ r) :
    1680*r > 2*(5-1) := by omega

/-- The pole degree constraint is exactly 6 | k in this family. -/
theorem pole_gcd (r : Nat) (hr : 1 ≤ r) :
    Nat.gcd (Nat.gcd 30 5) (1680*r-5) = 5 := by
  have hdiv : 5 ∣ (1680*r-5) := by
    refine ⟨336*r-1, ?_⟩
    omega
  have h1 : Nat.gcd 30 5 = 5 := by decide
  rw [h1]
  exact Nat.gcd_eq_left_iff_dvd.mpr hdiv

theorem pole_degree_constraint (k : Nat) :
    30 ∣ 5*k ↔ 6 ∣ k := by omega

/-- The old Kummer initial-face criterion has D=5, m0=5,
    and m1=1680r-5, so its gcd obstruction is exactly 5. -/
theorem multiplicity_gcd : Nat.gcd 6 6 = 6 := by decide

theorem m0_value : 5 / Nat.gcd 6 5 = 5 := by decide

theorem m1_denominator (r : Nat) (hr : 1 ≤ r) :
    Nat.gcd 6 (1680*r-5) = 1 := by
  apply (Nat.gcd_eq_one_iff).2
  intro d hd6 hdx
  have hdecomp : 1680*r-5 = 6*(280*r-1)+1 := by omega
  have hmul : d ∣ 6*(280*r-1) := by
    obtain ⟨a, ha⟩ := hd6
    refine ⟨a*(280*r-1), ?_⟩
    calc
      6*(280*r-1) = (d*a)*(280*r-1) := by rw [← ha]
      _ = d*(a*(280*r-1)) := by rw [Nat.mul_assoc]
  have hsub : d ∣ (1680*r-5)-6*(280*r-1) := Nat.dvd_sub hdx hmul
  have heq : (1680*r-5)-6*(280*r-1)=1 := by omega
  have hdiv1 : d ∣ 1 := by simpa [heq] using hsub
  exact Nat.dvd_one.mp hdiv1

theorem old_kummer_gcd (r : Nat) (hr : 1 ≤ r) :
    Nat.gcd (Nat.gcd 5 5) ((1680*r-5)/Nat.gcd 6 (1680*r-5)) = 5 := by
  have hg : Nat.gcd 6 (1680*r-5) = 1 := m1_denominator r hr
  have h55 : Nat.gcd 5 5 = 5 := by decide
  rw [hg, h55]
  simp only [Nat.div_one]
  exact Nat.gcd_eq_left_iff_dvd.mpr ⟨336*r-1, by omega⟩

theorem old_kummer_test_fails (r : Nat) (hr : 1 ≤ r) :
    Nat.gcd (Nat.gcd 5 5) ((1680*r-5)/Nat.gcd 6 (1680*r-5)) ≠ 1 := by
  rw [old_kummer_gcd r hr]
  omega

/-- Rational cyclotomic allocation has two possible proper pieces:
    degree 6 from Phi_2^6 or degree 24 from Phi_8^6. -/
theorem rational_cluster_degrees (b2 b8 : Nat)
    (hb2 : b2 ≤ 1) (_hb8 : b8 ≤ 1) :
    6*b2 + 24*b8 = 0 ∨ 6*b2 + 24*b8 = 6 ∨
    6*b2 + 24*b8 = 24 ∨ 6*b2 + 24*b8 = 30 := by
  omega

theorem root_allocation_leaves_proper_degrees (b2 b8 : Nat)
    (hb2 : b2 ≤ 1) (hb8 : b8 ≤ 1)
    (hproper : 0 < 6*b2+24*b8) (hbelow : 6*b2+24*b8 < 30)
    (hpole : 6 ∣ 6*b2+24*b8) :
    6*b2+24*b8 = 6 ∨ 6*b2+24*b8 = 24 := by
  omega

/-- At Z=1, the twelve binomial occurrences contribute 2^12,
    hence the constant term before subtracting c is divisible by 4. -/
theorem p2_center_value_divisible_four : 4 ∣ (2:Nat)^12 := by decide

/-- The mod-2 maximal polynomial has a single cluster at Z=1:
    its total multiplicity is 6*1+6*4=30. -/
theorem p2_single_cluster_degree : 6*1 + 6*4 = 30 := by omega

theorem family_statement_data (r : Nat) (hr : 1 ≤ r) :
    (40*r+24*r=64*r) ∧ (240*r+16*r=256*r) ∧
    ((40*r)*(24*r)=(15*r)*(64*r)) ∧
    ((240*r)*(16*r)=(15*r)*(256*r)) ∧
    (6*(40*r)+6*(240*r)=1680*r) ∧
    (1680*r>2*(5-1)) := by
  exact ⟨first_order r, second_order r, first_block_density r,
    second_block_density r, total_horizontal_degree r, optional_size_margin r hr⟩

#print axioms first_block_density
#print axioms second_block_density
#print axioms normalized_order_one
#print axioms normalized_order_four
#print axioms gcd_orders
#print axioms pole_gcd
#print axioms m1_denominator
#print axioms old_kummer_test_fails
#print axioms rational_cluster_degrees
#print axioms root_allocation_leaves_proper_degrees
#print axioms family_statement_data

end TwoPrimaryCluster62
