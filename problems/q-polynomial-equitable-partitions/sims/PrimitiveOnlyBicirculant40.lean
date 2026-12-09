import Std

set_option warningAsError true

namespace PrimitiveOnlyBicirculant40

/-- Arithmetic contradiction after counting mixed nonunit frequencies.
The coprimality assumption holds for distinct primes p<q and p>=3. -/
theorem mixed_divisibility_obstruction (p q a b d A B : Nat)
    (hq : 3 <= q) (hc : Nat.Coprime ((p-2)*p^a) q)
    (hA : d*A = (p-2)*p^a) (hB : d*B = (q-2)*q^b)
    (hlarge : q-1 <= d) : False := by
  have hdA : d ∣ ((p-2)*p^a) := ⟨A, hA.symm⟩
  have hdB : d ∣ ((q-2)*q^b) := ⟨B, hB.symm⟩
  have hdc : Nat.Coprime d q := Nat.Coprime.coprime_dvd_left hdA hc
  have hpw : Nat.Coprime d (q^b) := hdc.pow_right b
  have hdq : d ∣ q-2 := hpw.dvd_of_dvd_mul_right hdB
  have hle : d <= q-2 := Nat.le_of_dvd (by omega) hdq
  omega

/-- A scaled ternary coefficient strictly between minus and plus one is zero. -/
theorem cross_digit (D N z : Int) (_hD : 0 < D)
    (hN : -D < N ∧ N < D) (hz : z*D = N)
    (hd : z = -1 ∨ z = 0 ∨ z = 1) : z = 0 := by
  rcases hd with h|h|h <;> subst z <;> simp_all <;> omega

/-- The order-three fiber with two equal-parity entries has zero central digit. -/
theorem three_fiber_parity (x y z : Int)
    (hx : -1 <= x ∧ x <= 1) (hs : x+y+z=0)
    (hp : y % 2 = z % 2) : x=0 := by omega

/-- An odd number of same-parity ternary digits cannot sum to zero unless all vanish. -/
theorem odd_ternary_fiber (xs : List Int) (hodd : xs.length % 2 = 1)
    (hs : xs.sum = 0)
    (hd : ∀ x ∈ xs, -1 <= x ∧ x <= 1)
    (hp : ∀ x ∈ xs, ∀ y ∈ xs, x % 2 = y % 2) : ∀ x ∈ xs, x = 0 := by
  have hsum : ∀ (ys : List Int) (r : Int),
      (∀ y ∈ ys, y % 2 = r) → ys.sum % 2 = ((ys.length : Int)*r) % 2 := by
    intro ys
    induction ys with
    | nil => simp
    | cons y ys ih =>
      intro r hr
      have hy : y % 2 = r := hr y (by simp)
      have ht : ∀ z ∈ ys, z % 2 = r := fun z hz => hr z (by simp [hz])
      have h := ih r ht
      simp only [List.sum_cons, List.length_cons, Int.natCast_succ]
      have hr2 : r % 2 = r := by omega
      calc
        (y + ys.sum) % 2 = (y % 2 + ys.sum % 2) % 2 := Int.add_emod ..
        _ = (r + ((ys.length : Int)*r) % 2) % 2 := by rw [hy, h]
        _ = (r + (ys.length : Int)*r) % 2 := by
          have hmod := Int.add_emod r ((ys.length : Int)*r) 2
          rw [hr2] at hmod
          exact hmod.symm
        _ = (((ys.length : Int)+1)*r) % 2 := by
          rw [Int.add_mul, Int.one_mul, Int.add_comm r]
  intro x hx
  have h := hsum xs (x%2) (fun y hy => hp y hy x hx)
  have h1 : (xs.length : Int) % 2 = 1 := by exact_mod_cast hodd
  rw [hs, Int.mul_emod, h1] at h
  have h0 : x % 2 = 0 := by omega
  have hx' := hd x hx
  omega

/-- Terminal equality of two distinct q-adic trace grades cannot occur
when the common fiber weight is 2 or 4 and its digit is integral. -/
theorem terminal_trace_obstruction (Q K h : Int) (hQ : Q > 0)
    (hK : K = 2 ∨ K = 4) (hz : Q*(K-3*h)=0) : False := by
  rcases Int.mul_eq_zero.mp hz with hq|hh
  · omega
  · omega

#print axioms mixed_divisibility_obstruction
#print axioms cross_digit
#print axioms three_fiber_parity
#print axioms odd_ternary_fiber
#print axioms terminal_trace_obstruction

end PrimitiveOnlyBicirculant40
