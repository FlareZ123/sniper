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


namespace LinearSound79

def zeroRow : Row := ⟨fun _ => 0, 0⟩

def linearCombination : List (Row × F) → Row
  | [] => zeroRow
  | (r,c)::terms => plus (scale c r) (linearCombination terms)

theorem zeroRow_sat (n : Nat) (x : Vec) : sat n zeroRow x := by
  unfold sat zeroRow
  induction n with
  | zero => rfl
  | succ n ih => simp [dot, ih, zero_mul5]

theorem linearCombination_sat (n : Nat) (terms : List (Row × F)) (x : Vec)
    (h : ∀ r c, (r,c) ∈ terms → sat n r x) :
    sat n (linearCombination terms) x := by
  induction terms with
  | nil => exact zeroRow_sat n x
  | cons term terms ih =>
    rcases term with ⟨r,c⟩
    have hr : sat n r x := h r c (by simp)
    have ht : sat n (linearCombination terms) x := by
      apply ih
      intro q d hq
      exact h q d (List.mem_cons_of_mem _ hq)
    exact plus_sat n (scale c r) (linearCombination terms) x (scale_sat n c r x hr) ht

def CombinationOf (input : List Row) (r : Row) : Prop :=
  ∃ terms : List (Row × F),
    (∀ q c, (q,c) ∈ terms → q ∈ input) ∧ linearCombination terms = r

theorem combination_sat {input : List Row} {r : Row} {n : Nat} {x : Vec}
    (h : CombinationOf input r) (hx : ∀ q ∈ input, sat n q x) : sat n r x := by
  obtain ⟨terms, hmem, heq⟩ := h
  rw [← heq]
  apply linearCombination_sat n terms x
  intro q c hq
  exact hx q (hmem q c hq)

def RowCombinationEquivalent (input output : List Row) : Prop :=
  (∀ r ∈ output, CombinationOf input r) ∧
  (∀ r ∈ input, CombinationOf output r)

theorem row_combination_equivalent_sat {input output : List Row} {n : Nat} {x : Vec}
    (h : RowCombinationEquivalent input output) :
    (∀ r ∈ input, sat n r x) ↔ (∀ r ∈ output, sat n r x) := by
  constructor
  · intro hin r hr
    exact combination_sat (h.1 r hr) hin
  · intro hout r hr
    exact combination_sat (h.2 r hr) hout

#print axioms zeroRow_sat
#print axioms linearCombination_sat
#print axioms combination_sat
#print axioms row_combination_equivalent_sat
end LinearSound79


namespace LinearSound79

def coefficientCombination : List Row → List F → Row
  | [], _ => zeroRow
  | _, [] => zeroRow
  | r::rows, c::coeffs => plus (scale c r) (coefficientCombination rows coeffs)

theorem coefficientCombination_sat (n : Nat) (rows : List Row) (coeffs : List F)
    (hlen : rows.length=coeffs.length) (x : Vec)
    (hx : ∀ r ∈ rows, sat n r x) : sat n (coefficientCombination rows coeffs) x := by
  induction rows generalizing coeffs with
  | nil =>
    cases coeffs with
    | nil => exact zeroRow_sat n x
    | cons c cs => simp at hlen
  | cons r rows ih =>
    cases coeffs with
    | nil => simp at hlen
    | cons c coeffs =>
      have htail : rows.length=coeffs.length := by simpa using hlen
      have hr : sat n r x := hx r (by simp)
      have ht : sat n (coefficientCombination rows coeffs) x := by
        apply ih htail
        intro q hq
        exact hx q (List.mem_cons_of_mem _ hq)
      exact plus_sat n (scale c r) (coefficientCombination rows coeffs) x
        (scale_sat n c r x hr) ht

def CoefficientCombinationOf (input : List Row) (r : Row) : Prop :=
  ∃ coeffs : List F, coeffs.length=input.length ∧ coefficientCombination input coeffs=r

theorem coefficientCombinationOf_sat {input : List Row} {r : Row} {n : Nat} {x : Vec}
    (h : CoefficientCombinationOf input r) (hx : ∀ q ∈ input, sat n q x) :
    sat n r x := by
  obtain ⟨coeffs,hlen,heq⟩ := h
  rw [← heq]
  exact coefficientCombination_sat n input coeffs hlen x hx

def RowCoefficientEquivalent (input output : List Row) : Prop :=
  (∀ r ∈ output, CoefficientCombinationOf input r) ∧
  (∀ r ∈ input, CoefficientCombinationOf output r)

theorem row_coefficient_equivalent_sat {input output : List Row} {n : Nat} {x : Vec}
    (h : RowCoefficientEquivalent input output) :
    (∀ r ∈ input, sat n r x) ↔ (∀ r ∈ output, sat n r x) := by
  constructor
  · intro hin r hr
    exact coefficientCombinationOf_sat (h.1 r hr) hin
  · intro hout r hr
    exact coefficientCombinationOf_sat (h.2 r hr) hout

#print axioms coefficientCombination_sat
#print axioms coefficientCombinationOf_sat
#print axioms row_coefficient_equivalent_sat
end LinearSound79


namespace LinearSound79

theorem dot_eq_of_support_eq (n : Nat) (a x y : Vec)
    (h : ∀ i, i<n → (a i=0 ∨ x i=y i)) : dot n a x=dot n a y := by
  induction n with
  | zero => rfl
  | succ n ih =>
    have hpre : dot n a x=dot n a y := ih (fun i hi => h i (by omega))
    have hlast := h n (by omega)
    rw [dot,dot,hpre]
    rcases hlast with hz|heq
    · simp [hz]
    · simp [heq]

theorem dot_eq_except (n k : Nat) (a x y : Vec)
    (hk : k<n) (ha : a k=1)
    (h : ∀ i, i<n → i≠k → (a i=0 ∨ x i=y i))
    (hd : dot n a x=dot n a y) : x k=y k := by
  induction n with
  | zero => omega
  | succ n ih =>
    by_cases hkn : k=n
    · subst k
      have hpre : dot n a x=dot n a y :=
        dot_eq_of_support_eq n a x y (fun i hi => h i (by omega) (by omega))
      have hsum : dot n a x + a n*x n = dot n a y + a n*y n := by
        simpa [dot] using hd
      rw [hpre,ha] at hsum
      exact add_left_cancel hsum
    · have hlast := h n (by omega) (by omega)
      have htail : a n*x n = a n*y n := by
        rcases hlast with hz|heq
        · simp [hz]
        · simp [heq]
      have hpre : dot n a x=dot n a y := by
        have hsum : dot n a x + a n*x n = dot n a y + a n*y n := by
          simpa [dot] using hd
        rw [htail] at hsum
        exact add_right_cancel hsum
      exact ih (by omega) ha (fun i hi hne => h i (by omega) hne) hpre

theorem pivot_coordinate_unique {r : Row} {n k : Nat} {x y : Vec}
    (hk : k<n) (ha : r.lhs k=1)
    (h : ∀ i, i<n → i≠k → (r.lhs i=0 ∨ x i=y i))
    (hx : sat n r x) (hy : sat n r y) : x k=y k := by
  apply dot_eq_except n k r.lhs x y hk ha h
  exact hx.trans hy.symm

#print axioms dot_eq_of_support_eq
#print axioms dot_eq_except
#print axioms pivot_coordinate_unique
end LinearSound79


namespace LinearSound79

structure PivotSystem (n r : Nat) where
  rows : Fin r → Row
  pivots : Fin r → Nat
  pivots_lt : ∀ j, pivots j<n
  pivots_injective : Function.Injective pivots
  pivot_one : ∀ j, (rows j).lhs (pivots j)=1
  pivot_zero : ∀ j l, j≠l → (rows j).lhs (pivots l)=0

theorem pivot_system_solution_unique {n r : Nat} (P : PivotSystem n r)
    {x y : Vec}
    (hx : ∀ j, sat n (P.rows j) x)
    (hy : ∀ j, sat n (P.rows j) y)
    (hfree : ∀ i, i<n → (∀ j, P.pivots j≠i) → x i=y i) :
    ∀ i, i<n → x i=y i := by
  intro i hi
  by_cases hp : ∃ j, P.pivots j=i
  · obtain ⟨j,hj⟩ := hp
    subst i
    apply pivot_coordinate_unique (P.pivots_lt j) (P.pivot_one j)
    · intro k hk hne
      by_cases hpk : ∃ l, P.pivots l=k
      · obtain ⟨l,hl⟩ := hpk
        have hlj : l≠j := by
          intro hEq
          subst l
          exact hne hl.symm
        left
        rw [← hl]
        exact P.pivot_zero j l hlj
      · right
        apply hfree k hk
        intro l hl
        exact hpk ⟨l,hl⟩
    · exact hx j
    · exact hy j
  · apply hfree i hi
    intro j hj
    exact hp ⟨j,hj⟩

#print axioms pivot_system_solution_unique
end LinearSound79
