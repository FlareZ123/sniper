import Std

/-!
The numeric separation used in the A68 pole-isolation argument for
M = 1089, S = 363 and K = 3*M + S + A.  These lemmas formalize the
arithmetic bands once the tree-theoretic component classification and
the minimal-extra-mass hypothesis have been established.
-/

namespace ForestReverseIsolation61

theorem proper_component_order_separation (A c w : Int)
    (hA : 1 <= A) (hA' : A <= 484)
    (hc : 1 <= c) (hc' : c <= 4)
    (hw : 1 <= w) (hw' : w <= 1088) :
    -(3630 + A) < w - 1089 * (c - 1) /\
      w - 1089 * (c - 1) < 3630 + A := by
  omega

theorem five_component_order_band (A W : Int)
    (hA : 1 <= A) (_hA' : A <= 484)
    (hW : 363 + A <= W) (hW' : W <= 1089) :
    3630 + A <= 3267 + W /\ 3267 + W < 2 * (3630 + A) := by
  omega

theorem five_component_minimal_iff (A W : Int) :
    (3267 + W = 3630 + A) <-> W = 363 + A := by
  omega

theorem full_tree_exponent_below_order (A : Int) (hA : 1 <= A) :
    0 < 2178 /\ 2178 < 3630 + A := by
  omega

theorem K_not_multiple_1089 (A : Nat)
    (hA : 1 <= A) (hA' : A <= 484) :
    Not (1089 ∣ 3630 + A) := by
  intro hdiv
  rcases hdiv with ⟨q, hq⟩
  have hqpos : 0 < q := by omega
  have hqlo : 3 <= q := by omega
  have hqhi : q <= 3 := by omega
  have hqeq : q = 3 := by omega
  omega

theorem proper_divisor_1089_bound (h : Nat)
    (hdiv : h ∣ 1089) (hne : h ≠ 1089) :
    h <= 363 := by
  rcases hdiv with ⟨q, hq⟩
  have hqpos : 0 < q := by
    by_cases hq0 : q = 0
    · simp [hq0] at hq
    · omega
  by_cases hq1 : q = 1
  · subst q
    omega
  by_cases hq2 : q = 2
  · subst q
    omega
  have hq3 : 3 <= q := by omega
  have hmul : 3 * h <= q * h := Nat.mul_le_mul_right h hq3
  have hqeq : q * h = 1089 := by
    calc
      q * h = h * q := Nat.mul_comm q h
      _ = 1089 := hq.symm
  omega

theorem gcd_factor_is_proper (A h : Nat)
    (hA : 1 <= A) (hA' : A <= 484)
    (_hdivM : h ∣ 1089) (hdivK : h ∣ 3630 + A) :
    h ≠ 1089 := by
  intro heq
  rcases hdivK with ⟨q, hq⟩
  have hdivFull : 1089 ∣ 3630 + A := by
    refine ⟨q, ?_⟩
    simpa [heq] using hq
  exact (K_not_multiple_1089 A hA hA') hdivFull

theorem gcd_factor_le_363 (A h : Nat)
    (hA : 1 <= A) (hA' : A <= 484)
    (hdivM : h ∣ 1089) (hdivK : h ∣ 3630 + A) :
    h <= 363 := by
  have hne := gcd_factor_is_proper A h hA hA' hdivM hdivK
  exact proper_divisor_1089_bound h hdivM hne

theorem primitive_order_ge_eleven (A h t : Nat)
    (hA : 1 <= A) (hA' : A <= 484)
    (hdivM : h ∣ 1089) (hdivK : h ∣ 3630 + A)
    (hK : 3630 + A = h * t) :
    11 <= t := by
  have hmax := gcd_factor_le_363 A h hA hA' hdivM hdivK
  by_cases ht11 : 11 <= t
  · exact ht11
  · have htmax : t <= 10 := by omega
    have hmul : h * t <= 363 * 10 := Nat.mul_le_mul hmax htmax
    omega

end ForestReverseIsolation61

#print axioms ForestReverseIsolation61.proper_component_order_separation
#print axioms ForestReverseIsolation61.five_component_order_band
#print axioms ForestReverseIsolation61.five_component_minimal_iff
#print axioms ForestReverseIsolation61.full_tree_exponent_below_order
#print axioms ForestReverseIsolation61.K_not_multiple_1089
#print axioms ForestReverseIsolation61.proper_divisor_1089_bound
#print axioms ForestReverseIsolation61.gcd_factor_is_proper
#print axioms ForestReverseIsolation61.gcd_factor_le_363
#print axioms ForestReverseIsolation61.primitive_order_ge_eleven
