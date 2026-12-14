import Std

/-!
# Floor-balanced marked paths

Vertices are indexed 0,...,L-1.  The mark at vertex j is the actual floor
increment floor((j+1)d/L)-floor(jd/L).  For 0<L and d≤L the increments are
zero or one, and their sum is exactly d.

A Boolean list records an arbitrary vertex subset of the path in vertex
order.  `selectedCount` counts its selected vertices, `selectedMarksFrom`
counts its selected marks, and `pathBoundary` counts adjacent pairs with
different membership bits.  The final discrepancy theorem proves

    L*p ≤ d*a + L*delta   and   d*a ≤ L*p + L*delta.

These are exactly |p-(d/L)a|≤delta after division by positive L.  No final
discrepancy bound is supplied as a hypothesis.  The proof uses the actual
remainders (jd)%L, a telescoping charge identity, and finite-list induction.
It does not formalize the remaining eleven-cell graph construction.
-/

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace LowExpansion120

def floorPrefix (L d j : Nat) : Nat := j * d / L

def mark (L d j : Nat) : Nat := floorPrefix L d (j + 1) - floorPrefix L d j

def remainder (L d j : Nat) : Nat := (j * d) % L

def bit (b : Bool) : Nat := if b then 1 else 0

def marked (L d j : Nat) : Bool := decide (mark L d j = 1)

theorem floor_prefix_monotone_step (L d j : Nat) :
    floorPrefix L d j ≤ floorPrefix L d (j + 1) := by
  have hnum : j * d ≤ (j + 1) * d :=
    Nat.mul_le_mul_right d (Nat.le_succ j)
  exact Nat.div_le_div_right hnum

theorem floor_prefix_step_upper (L d j : Nat) (hL : 0 < L) (hd : d ≤ L) :
    floorPrefix L d (j + 1) ≤ floorPrefix L d j + 1 := by
  have hnum : (j + 1) * d ≤ j * d + L := by
    rw [Nat.add_mul, Nat.one_mul]
    omega
  have hdiv : ((j + 1) * d) / L ≤ (j * d + L) / L :=
    Nat.div_le_div_right hnum
  rw [Nat.add_div_right (j * d) hL] at hdiv
  exact hdiv

theorem mark_reconstructs_prefix (L d j : Nat) :
    mark L d j + floorPrefix L d j = floorPrefix L d (j + 1) := by
  exact Nat.sub_add_cancel (floor_prefix_monotone_step L d j)

theorem mark_le_one (L d j : Nat) (hL : 0 < L) (hd : d ≤ L) :
    mark L d j ≤ 1 := by
  have h := floor_prefix_step_upper L d j hL hd
  unfold mark
  omega

theorem mark_zero_or_one (L d j : Nat) (hL : 0 < L) (hd : d ≤ L) :
    mark L d j = 0 ∨ mark L d j = 1 := by
  have h := mark_le_one L d j hL hd
  omega

theorem mark_is_indicator (L d j : Nat) (hL : 0 < L) (hd : d ≤ L) :
    mark L d j = bit (marked L d j) := by
  rcases mark_zero_or_one L d j hL hd with hzero | hone
  · simp [marked, bit, hzero]
  · simp [marked, bit, hone]

def marksFrom (L d j : Nat) : Nat → List Nat
  | 0 => []
  | n + 1 => mark L d j :: marksFrom L d (j + 1) n

theorem marks_from_length (L d j n : Nat) : (marksFrom L d j n).length = n := by
  induction n generalizing j with
  | zero => simp [marksFrom]
  | succ n ih => simp [marksFrom, ih]

/-- Telescoping the actual natural-number floor increments. -/
theorem marks_from_sum (L d j n : Nat) :
    (marksFrom L d j n).sum + floorPrefix L d j = floorPrefix L d (j + n) := by
  induction n generalizing j with
  | zero => simp [marksFrom]
  | succ n ih =>
      have htail := ih (j + 1)
      have hstep := mark_reconstructs_prefix L d j
      have hindex : j + (n + 1) = (j + 1) + n := by omega
      simp only [marksFrom, List.sum_cons]
      rw [hindex]
      omega

theorem balanced_marks_count (L d : Nat) (hL : 0 < L) :
    (marksFrom L d 0 L).sum = d := by
  have h := marks_from_sum L d 0 L
  have hzero : floorPrefix L d 0 = 0 := by simp [floorPrefix]
  have hfinal : floorPrefix L d L = d := Nat.mul_div_cancel_left d hL
  simpa only [Nat.zero_add, hzero, Nat.add_zero, hfinal] using h

theorem marks_from_binary (L d j n : Nat) (hL : 0 < L) (hd : d ≤ L) :
    ∀ x ∈ marksFrom L d j n, x = 0 ∨ x = 1 := by
  induction n generalizing j with
  | zero =>
      intro x hx
      simp [marksFrom] at hx
  | succ n ih =>
      intro x hx
      simp only [marksFrom, List.mem_cons] at hx
      rcases hx with hhead | htail
      · cases hhead
        exact mark_zero_or_one L d j hL hd
      · exact ih (j + 1) x htail

/-- The scaled vertex charge is an exact difference of adjacent remainders. -/
theorem local_charge_identity (L d j : Nat) :
    L * mark L d j + remainder L d (j + 1) = d + remainder L d j := by
  have hcurrent := Nat.mod_add_div (j * d) L
  have hnext := Nat.mod_add_div ((j + 1) * d) L
  have hstep := mark_reconstructs_prefix L d j
  change remainder L d j + L * floorPrefix L d j = j * d at hcurrent
  change remainder L d (j + 1) + L * floorPrefix L d (j + 1) =
    (j + 1) * d at hnext
  rw [← hstep, Nat.mul_add, Nat.add_mul, Nat.one_mul] at hnext
  omega

theorem remainder_bound (L d j : Nat) (hL : 0 < L) : remainder L d j ≤ L := by
  exact Nat.le_of_lt (Nat.mod_lt (j * d) hL)

theorem remainder_start (L d : Nat) : remainder L d 0 = 0 := by
  simp [remainder]

theorem remainder_end (L d : Nat) : remainder L d L = 0 := by
  simp [remainder]

def selectedCount : List Bool → Nat
  | [] => 0
  | b :: bs => bit b + selectedCount bs

def selectedMarksFrom (L d j : Nat) : List Bool → Nat
  | [] => 0
  | b :: bs => (if b then mark L d j else 0) + selectedMarksFrom L d (j + 1) bs

theorem selected_marks_from_le_sum (L d j : Nat) (mask : List Bool) :
    selectedMarksFrom L d j mask ≤ (marksFrom L d j mask.length).sum := by
  induction mask generalizing j with
  | nil => simp [selectedMarksFrom, marksFrom]
  | cons b bs ih =>
      have htail := ih (j + 1)
      cases b <;>
        simp [selectedMarksFrom, marksFrom] at htail ⊢ <;>
        omega

theorem selected_marks_le_d (L d : Nat) (mask : List Bool)
    (hL : 0 < L) (hlength : mask.length = L) :
    selectedMarksFrom L d 0 mask ≤ d := by
  have h := selected_marks_from_le_sum L d 0 mask
  rw [hlength, balanced_marks_count L d hL] at h
  exact h

/-- Counts the actual successive membership changes, starting with `previous`.
    There is no artificial final edge to an outside vertex. -/
def transitions (previous : Bool) : List Bool → Nat
  | [] => 0
  | b :: bs => bit (previous != b) + transitions b bs

def pathBoundary : List Bool → Nat
  | [] => 0
  | b :: bs => transitions b bs

/-- Upward flow across a transition from unselected to selected.  The
    initial transition has weight R_j; there is no final upward transition. -/
def riseFlow (L d j : Nat) (previous : Bool) : List Bool → Nat
  | [] => 0
  | b :: bs =>
      (if !previous && b then remainder L d j else 0) +
      riseFlow L d (j + 1) b bs

/-- Downward flow includes the final transition to an unselected exterior
    vertex.  For a whole length-L path its weight is R_L=0. -/
def fallFlow (L d j : Nat) (previous : Bool) : List Bool → Nat
  | [] => if previous then remainder L d j else 0
  | b :: bs =>
      (if previous && !b then remainder L d j else 0) +
      fallFlow L d (j + 1) b bs

/-- Discrete integration by parts for an arbitrary Boolean subset, with
    every mark and flow evaluated from the actual floor sequence. -/
theorem subset_flow_identity (L d j : Nat) (previous : Bool) (mask : List Bool) :
    L * selectedMarksFrom L d j mask + fallFlow L d j previous mask =
    d * selectedCount mask + riseFlow L d j previous mask +
      (if previous then remainder L d j else 0) := by
  induction mask generalizing j previous with
  | nil =>
      simp [selectedMarksFrom, selectedCount, riseFlow, fallFlow]
  | cons b bs ih =>
      have hstep := local_charge_identity L d j
      have htail := ih (j + 1) b
      cases previous <;> cases b <;>
        simp [selectedMarksFrom, selectedCount, riseFlow, fallFlow, bit, Nat.mul_add]
          at htail ⊢ <;>
        omega

/-- When the final remainder vanishes, only the genuine successive
    transitions need to pay for either directed flow. -/
theorem flow_bounds (L d j : Nat) (previous : Bool) (mask : List Bool) (hL : 0 < L) :
    remainder L d (j + mask.length) = 0 →
      riseFlow L d j previous mask ≤ L * transitions previous mask ∧
      fallFlow L d j previous mask ≤ L * transitions previous mask := by
  induction mask generalizing j previous with
  | nil =>
      intro hend
      simp only [List.length_nil, Nat.add_zero] at hend
      cases previous <;> simp [riseFlow, fallFlow, transitions, hend]
  | cons b bs ih =>
      intro hend
      have hindex : (j + 1) + bs.length = j + (b :: bs).length := by
        simp only [List.length_cons]
        omega
      have hendTail : remainder L d ((j + 1) + bs.length) = 0 := by
        rw [hindex]
        exact hend
      obtain ⟨hrise, hfall⟩ := ih (j + 1) b hendTail
      have hrem := remainder_bound L d j hL
      constructor
      · cases previous <;> cases b <;>
          simp [riseFlow, transitions, bit, Nat.mul_add] at hrise ⊢ <;>
          omega
      · cases previous <;> cases b <;>
          simp [fallFlow, transitions, bit, Nat.mul_add] at hfall ⊢ <;>
          omega

theorem whole_path_flow_bounds (L d : Nat) (mask : List Bool)
    (hL : 0 < L) (hlength : mask.length = L) :
    riseFlow L d 0 false mask ≤ L * pathBoundary mask ∧
    fallFlow L d 0 false mask ≤ L * pathBoundary mask := by
  cases mask with
  | nil =>
      simp only [List.length_nil] at hlength
      omega
  | cons b bs =>
      have hindex : 1 + bs.length = L := by
        simp only [List.length_cons] at hlength
        omega
      have hend : remainder L d (1 + bs.length) = 0 := by
        rw [hindex]
        exact remainder_end L d
      have h := flow_bounds L d 1 b bs hL hend
      cases b <;>
        simpa [riseFlow, fallFlow, pathBoundary, remainder_start] using h

/-- Exact arbitrary-subset balanced-path discrepancy.  The theorem holds
    for every d; the earlier 0/1 theorem makes these genuine vertex marks
    in the construction's additional regime d≤L. -/
theorem balanced_path_discrepancy (L d : Nat) (mask : List Bool)
    (hL : 0 < L) (hlength : mask.length = L) :
    L * selectedMarksFrom L d 0 mask ≤
        d * selectedCount mask + L * pathBoundary mask ∧
    d * selectedCount mask ≤
        L * selectedMarksFrom L d 0 mask + L * pathBoundary mask := by
  have hidentity := subset_flow_identity L d 0 false mask
  simp at hidentity
  obtain ⟨hrise, hfall⟩ := whole_path_flow_bounds L d mask hL hlength
  exact ⟨by omega, by omega⟩

#print axioms floor_prefix_monotone_step
#print axioms mark_zero_or_one
#print axioms mark_is_indicator
#print axioms balanced_marks_count
#print axioms marks_from_binary
#print axioms local_charge_identity
#print axioms selected_marks_le_d
#print axioms subset_flow_identity
#print axioms whole_path_flow_bounds
#print axioms balanced_path_discrepancy

end LowExpansion120
