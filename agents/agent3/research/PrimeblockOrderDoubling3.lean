import Init
set_option autoImplicit false

/-!
For odd row indices r and odd orders d, membership in the order-d
and order-(2d) columns is identical. This is the exact discrete
column-equality bridge for the MO 518397 prime-block matrix.
This file does NOT certify prime ranks or the existence of an
order-doubling pair inside a literal triangular source block.
-/

private theorem odd_coprime_two (d : Nat)
    (hd : ∃ k, d = 2*k+1) : Nat.Coprime 2 d := by
  rcases hd with ⟨k, rfl⟩
  simp [Nat.Coprime]

private theorem odd_minus_one_even (r : Nat)
    (hr : ∃ k, r=2*k+1) : 2 ∣ r-1 := by
  rcases hr with ⟨k,rfl⟩
  simpa using Nat.dvd_mul_right 2 k

theorem order_double_equiv (r d : Nat)
    (hr : ∃ k, r=2*k+1) (hd : ∃ k, d=2*k+1) :
    (d ∣ r-1) ↔ (2*d ∣ r-1) := by
  constructor
  · intro h
    exact (odd_coprime_two d hd).mul_dvd_of_dvd_of_dvd
      (odd_minus_one_even r hr) h
  · intro h
    exact Nat.dvd_trans (Nat.dvd_mul_left d 2) h

def primeColumnEntry (r d : Nat) : Bool := decide (d ∣ r-1)

theorem order_double_columns_equal (r d : Nat)
    (hr : ∃ k, r=2*k+1) (hd : ∃ k, d=2*k+1) :
    primeColumnEntry r d = primeColumnEntry r (2*d) := by
  simp [primeColumnEntry, order_double_equiv r d hr hd]

#print axioms order_double_equiv
#print axioms order_double_columns_equal
