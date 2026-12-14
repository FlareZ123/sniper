import Lean
open Lean
open Lean.Grind

namespace WeightedBipartiteTrace29

/-- A cut with at least two vertices on either side in K_{m,m+1}, m >= 3,
    has capacity at least m+1. d is the smaller side cardinality. -/
theorem nontrivial_cut (m d l h : Rat) (hm : 3 ≤ m) (hd : 2 ≤ d)
    (hdm : d ≤ m) (hl : 0 ≤ l) (hh : 0 ≤ h) (heq : l+h=d) :
    m+1 ≤ m*d+l-2*l*h := by
  have hs : 0 ≤ (l-h)*(l-h) := by
    rcases (show 0 ≤ l-h ∨ 0 ≤ h-l by grind) with h1 | h1
    · exact Rat.mul_nonneg h1 h1
    · have hp := Rat.mul_nonneg h1 h1
      grind
  have hp := Rat.mul_nonneg (show 0 ≤ d-2 by grind) (show 0 ≤ 2*m-d-2 by grind)
  have hd2 : d*d = (l+h)*(l+h) := congrArg (fun z : Rat => z*z) heq.symm
  have hid : 2*(m*d+l-2*l*h-(m+1)) = (d-2)*(2*m-d-2)+(l-h)*(l-h)+2*l+2*m-6 := by grind
  grind

/-- The special m=2, d=2 capacities in the three integer cases. -/
theorem cut_small (l : Rat) (hl : l=0 ∨ l=1 ∨ l=2) :
    3 ≤ 4+l-2*l*(2-l) := by
  rcases hl with h | h | h <;> rw [h] <;> grind

/-- A separating atom obeys the tangent inequality. -/
theorem separating_atom (b lam tau K : Rat) (hl : 0 < lam)
    (hlb : lam ≤ b) (hbt : b ≤ tau) (hk : tau*tau ≤ K) :
    0 ≤ tau-lam ∧ 4*lam*(tau-lam) ≤ K := by
  have hs : 0 ≤ (tau-2*lam)*(tau-2*lam) := by
    rcases (show 0 ≤ tau-2*lam ∨ 0 ≤ 2*lam-tau by grind) with h | h
    · exact Rat.mul_nonneg h h
    · have hp := Rat.mul_nonneg h h
      grind
  grind

/-- Leakage of a nonseparating cross atom is below the available cut budget.
    d = C_L - C_R; s = C_L + C_R. -/
theorem nonseparating_atom (b lam d s m a : Rat) (hb : 0 < b)
    (hl : 0 ≤ lam) (hlb : lam ≤ b) (hd : 0 ≤ d)
    (hs : 2*b ≤ s) (hm : 2 ≤ m) (hds : d*s=a+1) :
    4*lam*d ≤ m*(a+1) := by
  have h1 := Rat.mul_nonneg (show 0 ≤ b-lam by grind) hd
  have h2 := Rat.mul_nonneg (show 0 ≤ s-2*b by grind) hd
  have ha : 0 ≤ a+1 := by
    have h3 := Rat.mul_nonneg hd (show 0 ≤ s by grind)
    grind
  have h4 := Rat.mul_nonneg (show 0 ≤ m-2 by grind) ha
  grind

/-- The equality-star normalization makes the trace exactly the star cost. -/
theorem trace_identity (m n al be cl cr gam S : Rat)
    (h1 : S=(m-1)*al+n*cr) (h2 : gam=n*cr-(n-1)*be) :
    (m-1)*al+(n-1)*be+gam=S := by grind

/-- With the positive leakage parameters, the separating cross-cut
    coefficients are in [C_R,C_L]. -/
theorem cross_interval (cl cr z : Rat) (hcr : cr ≤ cl)
    (hz : 0 ≤ z) (hz1 : z ≤ cl-cr) : cr ≤ cl-z ∧ cl-z ≤ cl := by grind

/-- The termwise trace tangent gives sqrt(K) when lam=sqrt(K)/2. -/
theorem optimal_tangent (x lam K : Rat) (hx : 0 < x)
    (hl : 2*lam=x) (hk : K=x*x) : 4*lam*x=4*lam*lam+K := by grind

/-- For the right-bracket positivity, m*n>=6 and 2sqrt(m*n)<=m+n. -/
theorem right_bracket (m n r h : Rat) (hm : 2 ≤ m) (hn : n=m+1)
    (hr : r=m+n) (hh : 0 ≤ h) (hh1 : 2*h ≤ r) :
    2*(r+2*h) < m*n*r := by
  have hn3 : 3 ≤ n := by grind
  have hmn : 6 ≤ m*n := by
    have h1 := Rat.mul_nonneg (show 0 ≤ m-2 by grind) (show 0 ≤ n by grind)
    grind
  have hrp : 0 < r := by grind
  have hprod := Rat.mul_nonneg (show 0 ≤ m*n-6 by grind) (show 0 ≤ r by grind)
  grind

/-- The number of terms is r-1 and a lower bound beta holds individually.
    The budget S<=r*beta therefore bounds every term by 2*beta. -/
theorem term_cap (r S b x : Rat) (hS : S ≤ r*b)
    (hx : x+(r-2)*b ≤ S) : x ≤ 2*b := by grind

#print axioms nontrivial_cut
#print axioms cut_small
#print axioms separating_atom
#print axioms nonseparating_atom
#print axioms trace_identity
#print axioms cross_interval
#print axioms optimal_tangent
#print axioms right_bracket
#print axioms term_cap
end WeightedBipartiteTrace29
