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

/-- The order signature on odd rows; odd (d) and (2d) have the same signature. -/
def orderSignature (d : Nat) : Nat := Nat.lcm 2 d

theorem order_signature_equiv (r d : Nat) (hr : ∃ k, r=2*k+1) :
  (d ∣ r-1) ↔ (orderSignature d ∣ r-1) := by
  rw [orderSignature, Nat.lcm_dvd_iff]
  constructor
  · intro h
    exact ⟨odd_minus_one_even r hr, h⟩
  · intro h
    exact h.2

/-- Complete classification on all odd natural row indices.
    This does NOT claim an if-and-only-if on a particular finite set
    of prime rows; accidental finite coincidences remain possible. -/
theorem order_signature_complete (d e : Nat) :
  (∀ r : Nat, (∃ k, r=2*k+1) → ((d ∣ r-1) ↔ (e ∣ r-1))) ↔
    orderSignature d = orderSignature e := by
  constructor
  · intro h
    have hbdiva : orderSignature e ∣ orderSignature d := by
      rcases Nat.dvd_lcm_left 2 d with ⟨k,hk⟩
      have hodd : ∃ z, orderSignature d + 1 = 2*z+1 := by
        refine ⟨k, ?_⟩
        dsimp [orderSignature]
        omega
      have hd : d ∣ (orderSignature d + 1) - 1 := by
        simpa [orderSignature] using Nat.dvd_lcm_right 2 d
      have he := (h (orderSignature d + 1) hodd).mp hd
      have : e ∣ orderSignature d := by simpa using he
      exact Nat.lcm_dvd (Nat.dvd_lcm_left 2 d) this
    have hadivb : orderSignature d ∣ orderSignature e := by
      rcases Nat.dvd_lcm_left 2 e with ⟨k,hk⟩
      have hodd : ∃ z, orderSignature e + 1 = 2*z+1 := by
        refine ⟨k, ?_⟩
        dsimp [orderSignature]
        omega
      have he : e ∣ (orderSignature e + 1) - 1 := by
        simpa [orderSignature] using Nat.dvd_lcm_right 2 e
      have hd := (h (orderSignature e + 1) hodd).mpr he
      have : d ∣ orderSignature e := by simpa using hd
      exact Nat.lcm_dvd (Nat.dvd_lcm_left 2 e) this
    exact Nat.dvd_antisymm hadivb hbdiva
  · intro h r hr
    rw [order_signature_equiv r d hr, order_signature_equiv r e hr, h]

#print axioms order_signature_complete

/-- The literal original-source divisibility entry, before order reduction. -/
def sourceEntry (r s : Nat) : Prop := s ∣ (2:Nat)^(r-1)-1

/-- Formal bridge back to the literal source entry. The hypotheses
    state exact order-to-exponent equivalence for the selected columns
    on the actual rows. Prime ranks and a determinant theorem are not
    asserted by this theorem; they require separate evidence. -/
theorem original_source_order_double (rows : List Nat) (s t d : Nat)
  (hrows : ∀ r ∈ rows, ∃ k, r=2*k+1)
  (hd : ∃ k, d=2*k+1)
  (hs : ∀ r ∈ rows, sourceEntry r s ↔ d ∣ r-1)
  (ht : ∀ r ∈ rows, sourceEntry r t ↔ 2*d ∣ r-1) :
  ∀ r ∈ rows, sourceEntry r s ↔ sourceEntry r t := by
  intro r hr
  exact (hs r hr).trans ((order_double_equiv r d (hrows r hr) hd).trans (ht r hr).symm)

#print axioms original_source_order_double
