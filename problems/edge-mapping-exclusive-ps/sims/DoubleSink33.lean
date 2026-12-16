import Init

namespace DoubleSink33

-- Only arithmetic consequences of the host-to-tag correspondence are formalized.
theorem saturated_internal_budget
    (i0 i1 i2 i3 e : Nat)
    (hTotal : i0 + i1 + i2 + i3 + e = 28)
    (h0 : 4 <= i0) (h1 : 6 <= i1)
    (h2 : 4 <= i2) (h3 : 6 <= i3)
    (he : 8 <= e) :
    i0 = 4 ∧ i1 = 6 ∧ i2 = 4 ∧ i3 = 6 ∧ e = 8 := by
  omega

theorem mutual_row_one_incoming
    (satPairs incoming badOutgoing : Nat)
    (hSum : satPairs + incoming + badOutgoing = 6)
    (hPairs : 3 <= satPairs)
    (hIn : 1 <= incoming)
    (_hBad : badOutgoing <= 2)
    (hActual : satPairs + incoming = 4) :
    incoming = 1 ∧ satPairs = 3 ∧ badOutgoing = 2 := by
  omega

theorem nearclean_row_no_source_internal
    (satPairs incoming sourceInternal : Nat)
    (hTotal : satPairs + incoming + sourceInternal = 6)
    (hPairs : 3 <= satPairs)
    (hIncoming : incoming = 3) :
    satPairs = 3 ∧ sourceInternal = 0 := by
  omega

theorem two_distinct_external_targets_impossible
    (x y : Fin 8)
    (hx : x = 3) (hy : y = 3) (hxy : x ≠ y) : False := by
  exact hxy (hx.trans hy.symm)

end DoubleSink33
