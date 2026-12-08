import Std

namespace SeparatorExcess1

/-- The arithmetic consequence of the boundary-piece and local-link incidence
inequalities. `j` is the surplus above the required separator excess, `d` the
number of mergers of boundary pieces, `a` the number of boundary edges in S,
`u` the untouched cycles, and `c` the number of components outside S.
The graph-theoretic derivation of the hypotheses is in the accompanying proof. -/
theorem separator_order (n s h j d a u c I E T : Int)
    (hs : 2 ≤ s) (hh : 1 ≤ h) (hj : 0 ≤ j) (hd : 0 ≤ d)
    (ha : 0 ≤ a) (hc : c = s+h+j) (hu : u = h+a+d+j)
    (hn : 2*s+4*u ≤ n+a)
    (hl : 2*c+2*u-4*d ≤ I)
    (hi : I ≤ s+2*E-3*T-2*a)
    (hm : 2*(2*E-3*T) ≤ s*s) :
    ∃ q : Int, 2 ≤ q ∧ 2*q+4*h ≤ n ∧ 2*q+8*h ≤ q*q := by
  refine ⟨s+2*d, by omega, by omega, ?_⟩
  have h1 : 2*s+8*h+8*a-4*d+8*j ≤ s*s := by omega
  have h2 : (s+2*d)*(s+2*d) = s*s+4*(s*d)+4*(d*d) := by grind
  have h3 : 0 ≤ (s-2)*d := Int.mul_nonneg (by omega) hd
  have h4 : 0 ≤ d*d := Int.mul_nonneg hd hd
  have h5 : (s-2)*d = s*d-2*d := by grind
  omega

/-- Exact sharp surplus from Euler genus and the untouched boundary cycles. -/
theorem edge_surplus (n m h j d a u r g : Int)
    (hj : 0 ≤ j) (hd : 0 ≤ d) (ha : 0 ≤ a) (hr : 1 ≤ r)
    (hg : 0 ≤ g) (hu : u = h+a+d+j)
    (he : m-2*n = 3*(u+r-2+g)) :
    2*n+3*(h-1) ≤ m := by omega

/-- Simultaneous edge and order extremum, conditional on the planar
triangle-free outerplanar edge inequality (derived in the manuscript). -/
theorem planar_order (n m s h j d a u r g c I E T : Int)
    (hh : 1 ≤ h) (hj : 0 ≤ j) (hd : 0 ≤ d) (ha : 0 ≤ a)
    (hr : 1 ≤ r) (hg : 0 ≤ g) (ht : 0 ≤ T)
    (hc : c = s+h+j) (hu : u = h+a+d+j)
    (he : m-2*n = 3*(u+r-2+g)) (heq : m = 2*n+3*(h-1))
    (hn : 2*s+4*u ≤ n+a) (hl : 2*c+2*u-4*d ≤ I)
    (hi : I ≤ s+2*E-3*T-2*a)
    (hm : 2*(E-T) ≤ 3*s-4) :
    8*h+4 ≤ n ∧
      (n = 8*h+4 → s = 2*h+2 ∧ u = h ∧ r = 1 ∧ g = 0 ∧
        a = 0 ∧ d = 0 ∧ j = 0 ∧ T = 0 ∧ E = 3*h+1 ∧ I = 2*s+4*h) := by
  constructor
  · omega
  · intro hnEq
    omega

/-- The exact vertex/edge counts in the face-system lift. L is the total
length of designated walks; each other face becomes a four-cycle. -/
theorem lift_counts (s h e L M n m : Int)
    (hf : L+M = 2*e) (hn : n = 2*s+4*h)
    (hm : m = e+M+8*h+L+s) : m-2*n = 3*(e-s) := by omega

/-- A useful sufficient matching-budget inequality in the balanced case. -/
theorem balanced_merge_budget (k : Int) (hk : 3 ≤ k) :
    7*(k-3) < k*(k-2) := by
  by_cases h : k ≤ 6
  · have : k = 3 ∨ k = 4 ∨ k = 5 ∨ k = 6 := by omega
    rcases this with rfl | rfl | rfl | rfl <;> decide
  · have h1 : 0 ≤ (k-7)*(k-7) := Int.mul_nonneg (by omega) (by omega)
    have h2 : (k-7)*(k-7) = k*k-14*k+49 := by grind
    have h3 : k*(k-2) = k*k-2*k := by grind
    omega

/-- A uniform budget in both unbalanced parity cases. -/
theorem unbalanced_merge_budget (k d : Int) (hk : 4 ≤ k)
    (hd : 0 ≤ d) (h : 2*d ≤ k-4) :
    7*d ≤ k*(k-3)-2 := by
  have h1 : 0 ≤ (k-4)*(k-4) := Int.mul_nonneg (by omega) (by omega)
  have h2 : (k-4)*(k-4) = k*k-8*k+16 := by grind
  have h3 : k*(k-3) = k*k-3*k := by grind
  omega

#print axioms separator_order
#print axioms edge_surplus
#print axioms planar_order
#print axioms lift_counts
#print axioms balanced_merge_budget
#print axioms unbalanced_merge_budget
end SeparatorExcess1
