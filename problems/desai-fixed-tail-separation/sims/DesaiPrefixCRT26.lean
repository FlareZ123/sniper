import Std

namespace DesaiPrefixCRT26

/-- The order of one residual monomial is length minus inverse-M degree. -/
def order (x : Nat × Nat) : Nat := x.1 - x.2

/-- If every selected residual factor contributes order at least L, k factors cost kL. -/
theorem sum_order_ge (L : Nat) (xs : List (Nat × Nat))
    (h : ∀ x ∈ xs, L ≤ order x) :
    L * xs.length ≤ (xs.map order).sum := by
  induction xs with
  | nil => simp
  | cons a t ih =>
    have ha := h a (by simp)
    have ht : ∀ x ∈ t, L ≤ order x := by
      intro x hx
      exact h x (by simp [hx])
    have htail := ih ht
    simp only [List.length_cons, Nat.mul_succ, List.map_cons, List.sum_cons]
    omega

/-- Below order 3L, only zero, one or two selected residual cycles can occur. -/
theorem at_most_two (L J : Nat) (xs : List (Nat × Nat))
    (hL : 0 < L) (hJ : J < 3 * L)
    (h : ∀ x ∈ xs, L ≤ order x)
    (hcost : (xs.map order).sum ≤ J) : xs.length ≤ 2 := by
  have hsum := sum_order_ge L xs h
  by_cases h3 : 3 ≤ xs.length
  · have hm := Nat.mul_le_mul_left L h3
    rw [Nat.mul_comm L 3] at hm
    omega
  · omega

/-- Common coefficients beyond k cannot enter order L+k if a residual costs >=L. -/
theorem common_prefix_bound (L k residual common expansion : Nat)
    (hr : L ≤ residual) (h : residual + common + expansion ≤ L+k) : common ≤ k := by omega

/-- If an offset is from a rational slope p/q and an integer M, its integer
    numerator satisfies the exact congruence with M. -/
theorem offset_congruence (p q M c B : Int)
    (h : B = q*c - p*M) : (B+p*M) % q = 0 := by
  rw [h]
  have he : q*c - p*M + p*M = q*c := by omega
  rw [he, Int.mul_emod]
  simp

/-- Any two integer quantities that differ by a multiple of q and by a multiple
    of the mass progression d agree modulo each common divisor g. -/
theorem common_divisor_gate (B p M m q d g u v aq ad : Int)
    (hB : B+p*M = q*u) (hM : M-m = d*v)
    (hq : q=g*aq) (hd : d=g*ad) :
    ∃ t : Int, B+p*m=g*t := by
  refine ⟨aq*u - p*ad*v, ?_⟩
  grind

/-- If all available asymptotic mass is already allocated to a finite prefix,
    remaining actual mass is a fixed offset. This is the saturation pruning rule. -/
theorem saturated_mass (M C allocatedOffset allocatedMass remaining : Int)
    (h : allocatedMass = M + allocatedOffset)
    (hM : C + allocatedMass + remaining = M) : remaining = -C-allocatedOffset := by omega

#print axioms sum_order_ge
#print axioms at_most_two
#print axioms common_prefix_bound
#print axioms offset_congruence
#print axioms common_divisor_gate
#print axioms saturated_mass
end DesaiPrefixCRT26
