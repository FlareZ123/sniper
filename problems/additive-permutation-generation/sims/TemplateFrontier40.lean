import Std

/-! Arithmetic kernel for the shared-carry template barrier. The complete
symbolic enumeration of tail permutations is in verify_template_frontier40.py.
These lemmas certify the endpoint eliminations, two-tail obstruction and
residual linear contradictions independently of the Python eliminator. -/
namespace TemplateFrontier40

theorem endpoint_placement (r a b c : Int) (hr : 0 < r)
    (ha : -r ≤ a ∧ a ≤ r) (hb : -r ≤ b ∧ b ≤ r)
    (hs : a+b+c=0) :
    ¬ (a=r ∧ c=r) ∧ ¬ (b= -r ∧ c= -r) := by omega

theorem two_tail_A (r a y z : Int) (hr : 0 < r)
    (ha : -r ≤ a ∧ a < r)
    (hy : y= -r ∨ y= -a) (hz : z= -r ∨ z=r)
    (hs : r+y+z=0) : a=0 := by omega

theorem two_tail_B (r y z : Int) (hr : 0 < r)
    (hy : y=r ∨ y= -1) (hz : z= -r ∨ z=r) :
    -r+y+z ≠ 0 := by omega

theorem terminal1 (r y : Int) (hr : 2 ≤ r) (hy : -r ≤ y)
    (h : y+3*r+1=0) : False := by omega

theorem terminal2 (r x : Int) (hr : 2 ≤ r) (hx : -r ≤ x)
    (h : x+2*r+1=0) : False := by omega

theorem charge_order : (2:Nat)^5 > 3^3 ∧ (2:Nat)^4 < 3^3 := by decide

-- The exact identity behind elimination by positive pivot and gcd.
-- It is valid for arbitrary evaluated affine expressions a,b,c.
theorem elimination_zero (a b c p k g : Int) (hb : b=0)
    (hp : 0<p) (hg : 0<g) (h : p*a-k*b=g*c) :
    a=0 ↔ c=0 := by
  subst b
  simp at h
  constructor
  · intro ha
    subst a
    simp at h
    have hh : g*c=0 := by omega
    rcases Int.mul_eq_zero.mp hh with h | h <;> omega
  · intro hc
    subst c
    simp at h
    have hh : p*a=0 := by omega
    rcases Int.mul_eq_zero.mp hh with h | h <;> omega

#print axioms endpoint_placement
#print axioms two_tail_A
#print axioms two_tail_B
#print axioms terminal1
#print axioms terminal2
#print axioms charge_order
#print axioms elimination_zero
end TemplateFrontier40
