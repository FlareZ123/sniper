import Lean

namespace PeripheralTwo59

-- Graph-theoretic hypotheses are supplied by the proof manuscript.
theorem connector_B_bound (b k p t r e : Nat)
    (ht : k = b+t) (hcost : e+b+p+2 = 2*k+2*r)
    (hp : p <= 2*t) : b+2*r <= e+2 := by omega

theorem connector_small (b k p t r e : Nat)
    (ht : k = b+t) (hcost : e+b+p+2 = 2*k+2*r)
    (hp : p <= 2*t) (hp5 : p <= 5) (hb : 1 <= b) (he : e <= 2) :
    r <= 1 ∧ k <= 6 ∧ b+2*r <= e+2 := by
  have := connector_B_bound b k p t r e ht hcost hp
  omega

theorem positive_patterns (n1 n2 : Nat) (h : n1+2*n2=2) :
    (n1=0 ∧ n2=1) ∨ (n1=2 ∧ n2=0) := by omega

theorem charged_zero_count (z h : Nat) (hz : 2*z <= h) (hh : h <= 2) : z <= 1 := by omega

theorem nonbare_zero_exhaustion (h p1 p2 : Nat)
    (hh : h<=2) (ha : 1<=p1) (hb : 1<=p2) (hp : p1+p2<=h) :
    h=2 ∧ p1=1 ∧ p2=1 := by omega

theorem active_far_lower (rho em fAct fFree : Nat)
    (hr : 3<=rho) (hn : rho+2+em <= fAct+fFree)
    (h0 : em=0 → fFree<=2) (h1 : 1<=em → fFree<=em+1) :
    3<=fAct ∧ (1<=em → 4<=fAct) := by
  constructor
  · by_cases hm : em=0
    · have := h0 hm
      omega
    · have := h1 (by omega)
      omega
  · intro hm
    have := h1 hm
    omega

-- A marked group containing forced connected subgraphs.  v0,m0,s0
-- count their vertices, edges and known leafless vertices.  There are
-- v1 other vertices, including t additional required leafless marks.
-- Connectivity supplies m1>=v1 extra edges.  At most one leaf per mark.
theorem marked_extension (v0 m0 s0 v1 m1 t p : Nat)
    (hconn : v1<=m1)
    (hp : p+s0+t <= v0+v1) :
    2*m0+s0+t+ p <= v0+2*(m0+m1) := by omega

-- Same inequality in the direct integer-cost form.
theorem marked_extension_cost (v0 m0 s0 v1 m1 t p : Int)
    (hv1 : 0<=v1) (hconn : v1<=m1)
    (hp : p+s0+t<=v0+v1) :
    2*m0-v0+s0+t <= 2*(m0+m1)-p := by omega

theorem marked_group_no_forced (v m s p : Int)
    (hv : 2<=v) (hm : v-1<=m) (hp : p+s<=v) : s<=2*m-p := by omega

end PeripheralTwo59

#print axioms PeripheralTwo59.connector_B_bound
#print axioms PeripheralTwo59.connector_small
#print axioms PeripheralTwo59.positive_patterns
#print axioms PeripheralTwo59.charged_zero_count
#print axioms PeripheralTwo59.nonbare_zero_exhaustion
#print axioms PeripheralTwo59.active_far_lower
#print axioms PeripheralTwo59.marked_extension
#print axioms PeripheralTwo59.marked_extension_cost
#print axioms PeripheralTwo59.marked_group_no_forced
