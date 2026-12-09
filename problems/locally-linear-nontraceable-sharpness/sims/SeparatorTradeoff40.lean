import Lean

namespace SeparatorTradeoff40

def emin (h n : Int) : Int := max 0 ((8*h+7-n)/4)

theorem budget_iff (h n e : Int) (he : 0 ≤ e) :
    emin h n ≤ e ↔ 8*h+4 ≤ n+4*e := by
  unfold emin
  omega

theorem slack_identity (n h e s a d j r g T ell eta rho E : Int)
    (hn : n = 2*s+4*h+3*a+4*d+4*j+ell)
    (he : e = a+d+j+r-1+g)
    (hi : 2*E-3*T = s+4*h+4*a-2*d+4*j+eta)
    (ht : 2*E = 3*s+4*r-8+4*g+T-rho) :
    n = 8*h+4-4*e+11*a+6*d+12*j+eta+rho+2*T+ell := by omega

theorem bound_from_slack (n h e a d j eta rho T ell : Int)
    (hn : n = 8*h+4-4*e+11*a+6*d+12*j+eta+rho+2*T+ell)
    (ha : 0 ≤ a) (hd : 0 ≤ d) (hj : 0 ≤ j) (hη : 0 ≤ eta)
    (hρ : 0 ≤ rho) (hT : 0 ≤ T) (hℓ : 0 ≤ ell) (he : 0 ≤ e) :
    emin h n ≤ e := by
  apply (budget_iff h n e he).2
  omega

theorem zero_slacks (n h e a d j eta rho T ell : Int)
    (hn : n = 8*h+4-4*e+11*a+6*d+12*j+eta+rho+2*T+ell)
    (heq : n = 8*h+4-4*e)
    (ha : 0 ≤ a) (hd : 0 ≤ d) (hj : 0 ≤ j) (hη : 0 ≤ eta)
    (hρ : 0 ≤ rho) (hT : 0 ≤ T) (hℓ : 0 ≤ ell) :
    a = 0 ∧ d = 0 ∧ j = 0 ∧ eta = 0 ∧ rho = 0 ∧ T = 0 ∧ ell = 0 := by omega

theorem even_face_counts (s k h L E n m e : Int)
    (hs : s = 2*k) (hL : L = s) (hE : 2*E = 4*h+L)
    (hn : n = 2*s+4*h) (hm : m = 3*E+8*h+s)
    (he : e = E-s-h+1) :
    e = h-k+1 ∧ n = 8*h+4-4*e ∧ m = 2*n+3*(h-1+e) := by omega

theorem odd_face_counts (s k h L E n m e : Int)
    (hs : s = 2*k-1) (hL : L = s+1) (hE : 2*E = 4*h+L)
    (hn : n = 2*s+4*h) (hm : m = 3*E+8*h+s)
    (he : e = E-s-h+1) :
    e = h-k+2 ∧ n = 8*h+6-4*e ∧ m = 2*n+3*(h-1+e) := by omega

theorem even_capacity_four (q : Nat) (hq : 5 ≤ q) :
    4*q-3 ≤ q*(q-1) := by
  have h := Nat.mul_le_mul_left q (show 4 ≤ q-1 by omega)
  omega

theorem even_capacity_two (q : Nat) (hq : 4 ≤ q) :
    4*q-1 ≤ q*q := by
  have h := Nat.mul_le_mul_left q hq
  omega

theorem odd_capacity (q : Nat) (hq : 4 ≤ q) :
    4*q ≤ q*q := by
  have h := Nat.mul_le_mul_left q hq
  omega

theorem unbalanced_capacity_even (l : Nat) :
    l-2 ≤ 2*((l-1)/2) := by omega

theorem unbalanced_capacity_odd (l : Nat) :
    l-2 ≤ 2*(l/2) := by omega

-- In the even minimum-separator case, an order-feasible target has a
-- budget no larger than the order-minimal construction's budget.
theorem even_budget_selection (h n k0 : Int)
    (hh : 1 ≤ h) (hk : 2 ≤ k0) (hhk : k0-1 ≤ h)
    (hn : 4*h+4*k0 ≤ n) :
    let e := emin h n
    let k := h+1-e
    0 ≤ e ∧ k0 ≤ k ∧ 4*h+4*k ≤ n := by
  dsimp
  have h0 : 0 ≤ h-k0+1 := by omega
  have h1 := (budget_iff h n (h-k0+1) h0).2 (by omega)
  have h2 : 0 ≤ emin h n := by unfold emin; omega
  have h3 := (budget_iff h n (emin h n) h2).1 (Int.le_refl _)
  omega

theorem odd_budget_selection (h n k0 : Int)
    (hh : 1 ≤ h) (hk : 4 ≤ k0) (hhk : k0-1 ≤ h)
    (hn : 4*h+4*k0-2 ≤ n) :
    let e := emin h n
    (e = h-k0+2) ∨ (0 ≤ e ∧ k0 ≤ h+1-e ∧ 4*h+4*(h+1-e) ≤ n) := by
  dsimp
  have h0 : 0 ≤ h-k0+2 := by omega
  have h1 := (budget_iff h n (h-k0+2) h0).2 (by omega)
  have h2 : 0 ≤ emin h n := by unfold emin; omega
  have h3 := (budget_iff h n (emin h n) h2).1 (Int.le_refl _)
  omega

#print axioms budget_iff
#print axioms slack_identity
#print axioms bound_from_slack
#print axioms zero_slacks
#print axioms even_face_counts
#print axioms odd_face_counts
#print axioms even_capacity_four
#print axioms even_capacity_two
#print axioms odd_capacity
#print axioms unbalanced_capacity_even
#print axioms unbalanced_capacity_odd
#print axioms even_budget_selection
#print axioms odd_budget_selection

end SeparatorTradeoff40
