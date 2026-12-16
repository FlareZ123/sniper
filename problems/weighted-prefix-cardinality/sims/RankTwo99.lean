import Std
set_option autoImplicit false
set_option warningAsError true

namespace RankTwo99

/-- The aggregate rank-one/rank-two mass after a gap is independent
    of the chosen paid rank-one count. -/
theorem aggregate_identity (h1 h2 g arrivals extra r x : Int) :
    (h2 + g*h1 + extra - (r-2*x)) + 2*(h1+arrivals-x)
      = (h2+2*h1) + g*h1+2*arrivals+extra-r := by
  grind

/-- Dominance of both coordinates implies dominance of prepayment
    aggregate stock for any nonnegative gap. -/
theorem aggregate_monotone (h H e E g r a t : Int)
    (hh : h ≤ H) (he : e ≤ E) (hg : 0 ≤ g) :
    e+g*h+2*a+t-r ≤ E+g*H+2*a+t-r := by
  have hm := Int.mul_le_mul_of_nonneg_left hh hg
  omega

/-- Rank-one consumption caps propagate backwards. -/
theorem cap_lower (h a m Bprev B : Int)
    (hc : h ≤ Bprev) (hb : Bprev = B-a+m) :
    h+a-m ≤ B := by omega

/-- Odd-payment obstruction when the whole two-rank inventory is zero. -/
theorem parity_obstruction (v x y r : Nat)
    (hv : v=0) (hy : y≤v) (hr : r=2*x+y) :
    r%2=0 := by omega

/-- Enough real rank-two stock implies the largest feasible rank-one
    residual lies above the lower bound imposed by the demand. -/
theorem parity_lower (u v r : Int)
    (hv : r%2 ≤ v) :
    u-r/2 ≤ (2*u+v-r)/2 := by omega

/-- After the terminal cap binds, using the full rank-one capacity
    leaves exactly the next cap and only a parity payment. -/
theorem cap_suffix (prev a r next : Int)
    (hcap : next=prev+a-r/2) :
    prev+a-r/2=next ∧ r-2*(r/2)=r%2 := by omega

theorem spare_pays_parity (h1 h2 g extra r : Nat)
    (hs : 1≤h1) (hg : 1≤g) :
    r%2 ≤ h2+g*h1+extra := by
  have hp := Nat.mul_le_mul hg hs
  have hr := Nat.mod_lt r (by decide : 0<2)
  omega

/-- Exact cost in rank-two units with fictitious rank-three payments.
    z counts units of rank two paid as two fictitious rank-three leaves. -/
theorem relaxed_cost (c x0 x1 x2 z : Int)
    (hw : c=4*x0+2*x1+x2+z) :
    x0+x1+x2+2*z=c-3*x0-x1+z := by omega

theorem terminal_gap (C A hstar hrel S : Int)
    (hh : hstar ≤ hrel) (hs : 1 ≤ S) :
    C-A+hstar+1 ≤ C-A+hrel+S := by omega

theorem early_axis_capacity (c x y : Int)
    (h : x≤(c-4)/2) (hy : y≤2) :
    x+y≤c/2 := by omega

theorem early_axis_spare (stock spare y : Int)
    (h : spare≤stock) (hy : y≤spare) :
    0≤stock-y := by omega

theorem joint_relaxed_lower (C Xstar X S z : Int)
    (hz : z=1) (hx : X≤Xstar) (hs : 1≤S) :
    C-3*z-X+S≥C-3-Xstar+1 := by omega

theorem joint_no_axis_lower (C Xstar X S : Int)
    (hx : X≤Xstar+2) (hs : 0≤S) :
    C-X+S≥C-3-Xstar+1 := by omega

#print axioms aggregate_identity
#print axioms aggregate_monotone
#print axioms cap_lower
#print axioms parity_obstruction
#print axioms parity_lower
#print axioms cap_suffix
#print axioms spare_pays_parity
#print axioms relaxed_cost
#print axioms terminal_gap
#print axioms early_axis_capacity
#print axioms early_axis_spare
#print axioms joint_relaxed_lower
#print axioms joint_no_axis_lower

end RankTwo99
