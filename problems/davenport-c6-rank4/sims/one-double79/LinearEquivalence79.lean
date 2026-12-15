import LinearSound79
namespace LinearSound79

/-- A bidirectional row-space certificate: every output row is derived from
    the input and every input row is derived from the output. -/
def RowEquivalent (input output : List Row) : Prop :=
  (∀ r ∈ output, Derived input r) ∧ (∀ r ∈ input, Derived output r)

theorem row_equivalent_sat {input output : List Row} {n : Nat} {x : Vec}
    (h : RowEquivalent input output) :
    (∀ r ∈ input, sat n r x) ↔ (∀ r ∈ output, sat n r x) := by
  constructor
  · intro hin r hr
    exact derived_sat (h.1 r hr) hin
  · intro hout r hr
    exact derived_sat (h.2 r hr) hout

theorem row_equivalent_infeasible {input output : List Row} {n : Nat}
    (h : RowEquivalent input output)
    (hbad : ¬ ∃ x : Vec, ∀ r ∈ output, sat n r x) :
    ¬ ∃ x : Vec, ∀ r ∈ input, sat n r x := by
  intro hsol
  exact hbad (by
    obtain ⟨x,hx⟩ := hsol
    exact ⟨x,(row_equivalent_sat h).mp hx⟩)

/-- A unit-row certificate gives the exact value of a selected coordinate
    in every solution of the original system, not just the reduced system. -/
theorem row_equivalent_coordinate {input output : List Row} {n k : Nat}
    {r : Row} (h : RowEquivalent input output) (hr : r ∈ output)
    (hu : ∀ i, i<n → r.lhs i=if i=k then 1 else 0) (hk : k<n) :
    ∀ x : Vec, (∀ q ∈ input, sat n q x) → x k=r.rhs := by
  intro x hx
  exact unit_certificate (h.1 r hr) hu hk hx

#print axioms row_equivalent_sat
#print axioms row_equivalent_infeasible
#print axioms row_equivalent_coordinate
end LinearSound79
