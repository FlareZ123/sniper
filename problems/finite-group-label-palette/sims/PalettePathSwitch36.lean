import Std

namespace PalettePathSwitch36

-- A red bit x is represented by its signed spin 2*x-1.
def spin (x : Bool) : Int := if x then 1 else -1

def toggled (x f : Bool) : Bool := x != f

-- The internal vertex of a suppressed mixed path has two aligned incidences
-- unless exactly one anti-aligned edge was selected. In the latter case the
-- extra unbalanced visit in its residual Euler component supplies both units.
theorem internal_spin (x left right : Bool) (h : !(left && right) = true) :
    spin (toggled x left) + spin (toggled x right) +
      (if left || right then 2 * spin x else 0) = 2 * spin x := by
  cases x <;> cases left <;> cases right <;> first | contradiction | decide

-- Red-parity compensation at an internal vertex is independent of baseline.
theorem internal_parity (x left right : Bool) :
    (toggled x left != toggled x right) = (left != right) := by
  cases x <;> cases left <;> cases right <;> decide

theorem endpoint_spin (x : Bool) :
    spin x + spin x = 2 * spin x := by
  cases x <;> decide

theorem complemented_spin (x : Bool) : spin (!x) = -spin x := by
  cases x <;> decide

-- Mixed degree residues and equal spins give weight difference four mod8.
theorem mixed_difference (d e s : Int) (h : (d-e) % 4 = 2) :
    ((2*d+s)-(2*e+s)) % 8 = 4 := by omega

-- Removing a pair of aligned incidences leaves red parity unchanged and
-- shifts the middle-bit offset from 1 to 0 at an even-degree internal vertex.
theorem suppressed_middle (d p : Nat) (hd : d >= 1) (hp : (p+d)%2=1) :
    (p+(d-1))%2=0 := by omega

-- At a turn, toggle precisely the residual red parity; the middle-bit
-- offset returns to one, so one unbalanced Euler visit is legal.
theorem switch_middle (d p : Nat) (hp : (p+d)%2=0) :
    (p+1+d)%2=1 := by omega

-- A pair of visits with opposite spins contributes zero; a marked visit
-- contributes twice the designated incident spin. This is the only scalar
-- identity needed when summing an Euler-tour transition system.
theorem balanced_visit (x : Bool) : spin x + spin (!x) = 0 := by
  cases x <;> decide

theorem marked_visit (x : Bool) : spin x + spin x = 2*spin x := endpoint_spin x

-- Euler circuit closes iff the number of opposite-spin transitions is even.
-- Here the parity identity follows from even sum p and b_v=p_v+m_v mod2.
theorem euler_closure (m b p : Nat) (h : b % 2 = (p+m)%2) (hp : p%2=0) :
    (m+b)%2=0 := by omega

-- Component complementation solves a single signed compatibility equation.
theorem child_complement (a b : Bool) :
    (a != (a != b)) = b := by cases a <;> cases b <;> decide

#print axioms internal_spin
#print axioms internal_parity
#print axioms endpoint_spin
#print axioms complemented_spin
#print axioms mixed_difference
#print axioms suppressed_middle
#print axioms switch_middle
#print axioms balanced_visit
#print axioms marked_visit
#print axioms euler_closure
#print axioms child_complement

end PalettePathSwitch36
