import Std
namespace C4Diagonal55
set_option maxRecDepth 100000
set_option maxHeartbeats 0
abbrev Masks := Array Nat
def mem (m j : Nat) : Bool := (m / 2^j) % 2 == 1
def labels := List.range 8
def ordinary := List.range 7
def legal (R : Masks) : Bool := R.size == 8 && labels.all fun c =>
  !mem R[c]! c && (ordinary.filter fun b => mem R[c]! b).length == (if c == 7 then 5 else 4)
def load (R S : Masks) (b d : Nat) : Nat :=
  (labels.filter fun c => mem R[c]! b && mem S[c]! d).length
def overload (R S : Masks) : Nat := (ordinary.flatMap fun b => ordinary.filter fun d => load R S b d >= 3).length
def diagonal (R S : Masks) : Nat := (ordinary.filter fun b => load R S b b >= 3).length
def R1 : Masks := #[116,53,89,85,43,85,23,94]
def S1 : Masks := #[30,57,58,54,101,90,58,91]
def R2 : Masks := #[90,120,90,101,101,90,30,91]
def S2 : Masks := #[58,120,57,23,43,27,60,124]
theorem one_diag_witness : legal R1 = true ∧ legal S1 = true ∧ overload R1 S1 = 15 ∧ diagonal R1 S1 = 1 := by decide
theorem two_diag_witness : legal R2 = true ∧ legal S2 = true ∧ overload R2 S2 = 14 ∧ diagonal R2 S2 = 2 := by decide
-- Exact scalar consequence of the diagonal incidence bound.
theorem diagonal_positive (d o : Nat) (h : 17 + o ≤ 14 + 5*d) : 1 ≤ d := by omega
theorem one_diag_overlap (o : Nat) (h : 17 + o ≤ 14 + 5) : o ≤ 2 := by omega
theorem one_diag_load (x o : Nat) (h : 17 + o ≤ 12 + x) : 5 + o ≤ x := by omega
#print axioms one_diag_witness
#print axioms two_diag_witness
#print axioms diagonal_positive
#print axioms one_diag_overlap
#print axioms one_diag_load
end C4Diagonal55
