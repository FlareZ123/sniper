import Std

/-! Finite algebraic checks for the sublinear Pritsker profile theorem.
    No analytic, real logarithmic, number-field or measure theory is claimed.
    Coefficient inequalities are cleared of denominators; degree padding is exact. -/
namespace Profile95

def fac : Nat -> Nat
  | 0 => 1
  | n+1 => (n+1)*fac n

/-- Upward Poisson comparison, with all denominators cleared. -/
theorem upward (a : Nat -> Nat) (m k : Nat)
    (h : forall j, m <= j -> (j+1)*a (j+1) <= m*a j) :
    fac (m+k)*a (m+k) <= fac m*a m*m^k := by
  induction k with
  | zero => simp
  | succ k ih =>
    have hk := h (m+k) (by omega)
    calc
      fac (m+(k+1))*a (m+(k+1)) = fac (m+k)*((m+k+1)*a (m+k+1)) := by
        rw [show m+(k+1) = m+k+1 by omega, fac]
        ac_rfl
      _ <= fac (m+k)*(m*a (m+k)) := Nat.mul_le_mul_left _ hk
      _ = (fac (m+k)*a (m+k))*m := by ac_rfl
      _ <= (fac m*a m*m^k)*m := Nat.mul_le_mul_right _ ih
      _ = fac m*a m*m^(k+1) := by rw [Nat.pow_succ, Nat.mul_assoc]

/-- Downward Poisson comparison in a form that avoids truncated subtraction. -/
theorem downward (a : Nat -> Nat) (m j k : Nat) (hm : j+k=m)
    (h : forall i, i < m -> m*a i <= (i+1)*a (i+1)) :
    fac j*a j*m^k <= fac m*a m := by
  induction k generalizing j with
  | zero =>
    have eq : j=m := by omega
    subst j
    simp
  | succ k ih =>
    have hm' : j+1+k=m := by omega
    have hb := ih (j+1) hm'
    have ha := h j (by omega)
    calc
      fac j*a j*m^(k+1) = (fac j*(m*a j))*m^k := by rw [Nat.pow_succ]; ac_rfl
      _ <= (fac j*((j+1)*a (j+1)))*m^k :=
        Nat.mul_le_mul_right _ (Nat.mul_le_mul_left _ ha)
      _ = fac (j+1)*a (j+1)*m^k := by rw [fac]; ac_rfl
      _ <= fac m*a m := hb

/-- Distinct powers of two can pack every requested degree exactly.
    Exponents, not factors or conjugates, are checked here. -/
theorem nodup_succ_map (xs : List Nat) (h : xs.Nodup) :
    (xs.map Nat.succ).Nodup := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    rw [List.nodup_cons] at h
    rw [List.map_cons, List.nodup_cons]
    constructor
    . intro hh
      rcases List.mem_map.mp hh with ⟨y,hy,eq⟩
      have he : x=y := by omega
      subst y
      exact h.1 hy
    . exact ih h.2

theorem sum_pow_shift (xs : List Nat) :
    ((xs.map Nat.succ).map (fun j => 2^j)).sum =
      2*(xs.map (fun j => 2^j)).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.map_cons, List.sum_cons, Nat.pow_succ', ih, Nat.mul_add]

theorem binary_pack (n : Nat) :
    exists xs : List Nat, xs.Nodup /\ (xs.map (fun j => 2^j)).sum = n := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases hz : n=0
    . subst n
      exact ⟨[], by simp, by simp⟩
    . have hd : n/2<n := Nat.div_lt_self (by omega) (by decide)
      rcases ih (n/2) hd with ⟨xs,hn,hs⟩
      have hnd := nodup_succ_map xs hn
      have hsum := sum_pow_shift xs
      rw [hs] at hsum
      have hdiv := Nat.mod_add_div n 2
      rcases Nat.mod_two_eq_zero_or_one n with he | ho
      . refine ⟨xs.map Nat.succ, hnd, ?_⟩
        omega
      . refine ⟨0 :: xs.map Nat.succ, ?_, ?_⟩
        . rw [List.nodup_cons]
          constructor
          . intro h0
            rcases List.mem_map.mp h0 with ⟨x,_,e⟩
            omega
          . exact hnd
        . simp only [List.map_cons, List.sum_cons, Nat.pow_zero]
          omega

/-- Finite bookkeeping: exact filling of the leftover degree. -/
theorem pad_degree (base budget used : Nat) (h : used <= budget) :
    exists filler : Nat, base+used+filler=base+budget := by
  exact ⟨budget-used, by omega⟩

/-- Scaling a bounded support by h: the width-four blocks used in the
    construction have the indicated enclosure after rounding, in cleared
    natural-number arithmetic. -/
theorem shifted_block (k q p z : Nat) (hq : 0 < q)
    (hr : k*q <= p /\ p < (k+1)*q) (hz : k <= z /\ z <= k+4) :
    z*q < p+5*q /\ p < z*q+q := by
  constructor
  . have hu := Nat.mul_le_mul_right q hz.2
    simp only [Nat.add_mul] at hu
    omega
  . have hl := Nat.mul_le_mul_right q hz.1
    simp only [Nat.add_mul] at hr
    omega

end Profile95
#print axioms Profile95.upward
#print axioms Profile95.downward
#print axioms Profile95.nodup_succ_map
#print axioms Profile95.sum_pow_shift
#print axioms Profile95.binary_pack
#print axioms Profile95.pad_degree
#print axioms Profile95.shifted_block
