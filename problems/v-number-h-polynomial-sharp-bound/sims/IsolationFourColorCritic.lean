import Std

namespace IsolationFourColorCritic

def mass : List (Nat × Nat) → Nat
  | [] => 0
  | p :: ps => p.1 + mass ps

def debt : List (Nat × Nat) → Nat
  | [] => 0
  | p :: ps => p.2 + debt ps

theorem child_mass (ps : List (Nat × Nat))
    (h : ∀ p ∈ ps, p.1 ≤ 500*p.2+8) :
    mass ps ≤ 500*debt ps+8*ps.length := by
  induction ps with
  | nil => simp [mass, debt]
  | cons p ps ih =>
    have hp := h p (by simp)
    have ht := ih (fun q hq => h q (by simp [hq]))
    simp only [mass, debt, List.length_cons]
    omega

theorem child_debt (ps : List (Nat × Nat)) (p : Nat × Nat)
    (hp : p ∈ ps) : p.2 ≤ debt ps := by
  induction ps with
  | nil => simp at hp
  | cons q qs ih =>
    simp only [List.mem_cons] at hp
    simp only [debt]
    rcases hp with h | h
    · subst q; omega
    · have := ih h; omega

theorem small_step (n D g b : Nat) (ps : List (Nat × Nat))
    (hD : D ≤ 3) (hg : 1 ≤ g) (hb : b ≤ 57)
    (hr : ps.length ≤ 48) (hn : n = b+mass ps)
    (haccount : g+debt ps ≤ D)
    (hchildren : ∀ p ∈ ps, p.2 ≤ 3 → p.1 ≤ 500*p.2+8) :
    n ≤ 500*D+8 := by
  have ht := child_mass ps (fun p hp => hchildren p hp (by
    have := child_debt ps p hp; omega))
  omega

theorem good_small_load (a e m x s h g : Nat)
    (ha : 1 ≤ a) (hs : e+m = a+s) (havg : s ≤ a*h)
    (hg : g = a+m+x+2*h) (hsmall : g ≤ 3) :
    a+x ≤ 3 ∧ e+m ≤ 3 := by
  have hh : h ≤ 1 := by omega
  have hc : h = 0 ∨ h = 1 := by omega
  rcases hc with rfl | rfl <;> simp at havg <;> omega

theorem arbitrary_deletion_accounting (d D delta dh Hn n sum p c : Int)
    (hn : n = d+1+Hn) (hv : d-1+dh ≤ delta)
    (hD : D+n=4*delta) (hH : Hn+sum-p ≤ 4*dh)
    (hp : p ≤ 2*(d+1)+2*c) :
    d-7-2*c+sum ≤ D := by omega

theorem good_degree (d c D sum : Nat)
    (hc : c ≤ 3) (hD : D ≤ 3) (haccount : d+sum ≤ D+7+2*c) : d ≤ 16 := by omega

theorem good_mass (a e m x q2 q5 b : Nat)
    (ha : a+x ≤ 3) (hc : e+m ≤ 3)
    (hp : 2*q2+q5 ≤ 2*x)
    (hb : b = a+2*e+5*m+x+2*q2+5*q5) : b ≤ 57 := by omega

theorem good_children (a x d r : Nat)
    (ha : a+x ≤ 3) (hd : d ≤ 16) (hr : r ≤ (a+x)*d) : r ≤ 48 := by
  have h1 := Nat.mul_le_mul_right d ha
  have h2 := Nat.mul_le_mul_left 3 hd
  omega

theorem pure_accounting (d D delta dh Hn n sum p : Int)
    (hn : n = d+1+Hn) (hv : d-1+dh ≤ delta)
    (hD : D+n=4*delta) (hH : Hn+sum-p ≤ 4*dh)
    (hp : p ≤ 2*d-2) : d-3+sum ≤ D := by omega

theorem pure_small (d D g q2 q5 b r : Nat)
    (hd : 4 ≤ d) (hg : g+3=d) (hD : D ≤ 3) (hgd : g ≤ D)
    (hp : 2*q2+q5+2 ≤ 2*d) (hb : b=d+1+2*q2+5*q5)
    (hr : r ≤ d*(d+1)) : 1 ≤ g ∧ b ≤ 57 ∧ r ≤ 48 := by
  have hd6 : d ≤ 6 := by omega
  have h1 := Nat.mul_le_mul_right (d+1) hd6
  have h2 := Nat.mul_le_mul_left 6 (show d+1 ≤ 7 by omega)
  omega

theorem pivot_budget (d q2 q5 gain loss : Nat)
    (hnear : 2*d ≤ 2*q2+q5+1)
    (hgain : 2*q2+2*q5 ≤ gain) (hmax : gain ≤ loss)
    (hloss : loss ≤ 2*d) : gain = loss := by omega

theorem subcubic (n v D : Nat)
    (hv : 3*v ≤ n+1) (hD : D+8*v=3*n) : n ≤ 3*D+8 := by omega

theorem eventual (n D v t : Nat)
    (hn : 1509 ≤ n) (hsmall : D ≤ 3 → n ≤ 500*D+8)
    (hD : D+8*v=3*n) (ht : t=n%2) : 4+t ≤ D := by omega

theorem rounding (R t v D n : Nat)
    (_ht : t ≤ 1) (hn : n=4+t+2*R) (hR : t ≤ R)
    (hD : D+8*v=3*n) (hmin : 4+t ≤ D) :
    v ≤ R+1-(R-t+3)/4 := by omega

#print axioms child_mass
#print axioms child_debt
#print axioms small_step
#print axioms good_small_load
#print axioms arbitrary_deletion_accounting
#print axioms good_degree
#print axioms good_mass
#print axioms good_children
#print axioms pure_accounting
#print axioms pure_small
#print axioms pivot_budget
#print axioms subcubic
#print axioms eventual
#print axioms rounding
end IsolationFourColorCritic
