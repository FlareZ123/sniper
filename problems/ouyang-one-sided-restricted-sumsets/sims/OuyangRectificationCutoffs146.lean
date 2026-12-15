import Std

/-- All rational inequalities in the cutoff table, cleared of positive denominators. -/
def cutoffChecks (n q dq c dc r dr c0 off : Int) : Prop :=
  n*q^4 > 16*(dq+q)*dq^3 ∧
  c*dq*dr^2 > 2*(dq+q)*(dc*dr^2+(c-dc)*r^2) ∧
  (3*(dr+r)*dq-4*(dq+q)*dr)*n > 10*dq*dr ∧
  (2*c0*dq*dr-12*(dq+q)*dr+3*(dr+r)*dq)*n + 2*dq*dr*(off-3) > 0 ∧
  (dq-4*q)*n > 4*dq ∧
  (c0-2)*(dq-4*q)-2*dq > 0 ∧
  2*((c0-2)*(dq-4*q)-2*dq)*n + (off+4)*(dq-4*q)-4*(c0-2)*dq+4*dq > 0 ∧
  ((c0-2)*n+off+4)*((dq-4*q)*n-4*dq) > dq*n*(2*n-4) ∧
  (c0*dc-c)*n+off*dc >= 0

theorem cutoff_row_1 : cutoffChecks 360000 833 10000 4999 1000 57 100 5 (-12) := by
  unfold cutoffChecks
  decide
#print axioms cutoff_row_1
theorem cutoff_row_2 : cutoffChecks 36500 15 100 8 1 59 100 8 0 := by
  unfold cutoffChecks
  decide
#print axioms cutoff_row_2
theorem cutoff_row_3 : cutoffChecks 18000 18 100 10 1 598 1000 10 0 := by
  unfold cutoffChecks
  decide
#print axioms cutoff_row_3
theorem cutoff_row_4 : cutoffChecks 8400 22 100 40 1 628 1000 40 0 := by
  unfold cutoffChecks
  decide
#print axioms cutoff_row_4
theorem cutoff_row_5 : cutoffChecks 7400 227 1000 400 1 637 1000 400 0 := by
  unfold cutoffChecks
  decide
#print axioms cutoff_row_5
