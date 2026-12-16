import Std

namespace PrimeBlockNested

def entry (d r : Nat) : Bool := decide (d ∣ r - 1)

theorem nested_columns_equal
    (rows : List Nat) (d e : Nat)
    (hde : d ∣ e)
    (hrows : ∀ r, r ∈ rows → d ∣ r - 1 → e ∣ r - 1) :
    ∀ r, r ∈ rows → entry d r = entry e r := by
  intro r hr
  apply Bool.eq_iff_iff.mpr
  constructor
  · intro hd
    exact decide_eq_true_eq.mpr (hrows r hr (of_decide_eq_true hd))
  · intro he
    exact decide_eq_true_eq.mpr (Nat.dvd_trans hde (of_decide_eq_true he))

def window : List Nat := [11, 13, 17, 19, 23, 29, 31]

theorem window_nested_condition :
    ∀ r, r ∈ window → 5 ∣ r - 1 → 10 ∣ r - 1 := by
  decide

theorem window_columns_equal :
    ∀ r, r ∈ window → entry 5 r = entry 10 r :=
  nested_columns_equal window 5 10 (by decide) window_nested_condition

theorem window_column_support :
    window.map (entry 5) = [true, false, false, false, false, false, true] := by
  decide

theorem window_column_support_order10 :
    window.map (entry 10) = [true, false, false, false, false, false, true] := by
  decide

def IsPrimeCheck (n : Nat) : Bool :=
  decide (2 ≤ n) &&
    ((List.range n).all fun a =>
      (List.range n).all fun b =>
        if n == a * b then (a == 1 || b == 1) else true)

theorem primes_below_32 :
    (List.range 32).filter IsPrimeCheck =
      [2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31] := by
  decide

theorem ord11_upper : 2 ^ 10 % 11 = 1 := by decide
theorem ord11_not_div2 : 2 ^ 5 % 11 ≠ 1 := by decide
theorem ord11_not_div5 : 2 ^ 2 % 11 ≠ 1 := by decide
theorem ord31_upper : 2 ^ 5 % 31 = 1 := by decide
theorem ord31_not_div5 : 2 ^ 1 % 31 ≠ 1 := by decide

def IsLeastPow2Order (p d : Nat) : Bool :=
  (2 ^ d % p == 1) &&
    ((List.range d).all fun k =>
      if k == 0 then true else !(2 ^ k % p == 1))

theorem exact_order_11 : IsLeastPow2Order 11 10 = true := by decide
theorem exact_order_31 : IsLeastPow2Order 31 5 = true := by decide

end PrimeBlockNested


/-- If nested columns are identical, the larger order must also divide
    the smaller-order column's own row prime minus one. -/
theorem nested_equal_forces_cross_divisibility
    (rows : List Nat) (d e s : Nat)
    (hcol : ∀ r, r ∈ rows → entry d r = entry e r)
    (hs : s ∈ rows) (hds : d ∣ s - 1) : e ∣ s - 1 := by
  have h := Bool.eq_iff_iff.mp (hcol s hs)
  exact of_decide_eq_true (h.mp (decide_eq_true_eq.mpr hds))

theorem window_cross_divisibility : 10 ∣ 31 - 1 :=
  nested_equal_forces_cross_divisibility window 5 10 31
    window_columns_equal (by decide) (by decide)
