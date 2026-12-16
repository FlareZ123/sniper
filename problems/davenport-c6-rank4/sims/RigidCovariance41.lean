import Lean
open Lean.Grind
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace RigidCovariance41
variable {R : Type} [CommRing R]
-- S=2T, with independent entries 2,1,1,-1 in the aligned basis.
def S (a b c : R × R × R) : R :=
  2*a.1*b.1*c.1 + a.1*b.1*c.2.1 + a.1*b.2.1*c.1 + a.2.1*b.1*c.1 +
  a.2.1*b.2.1*c.2.1 - a.2.1*b.2.2*c.2.2 - a.2.2*b.2.1*c.2.2 - a.2.2*b.2.2*c.2.1

def V (R : Type) [CommRing R] : List (R × R × R) :=
  [(1,1,0),(1,-1,0),(1,0,1),(1,0,-1),(0,1,-1),(0,1,1)]

theorem tableAplus : (V R).map (fun v => S (1,1,0) v v) = [6,2,2,2,0,0] := by simp [V,S]; grind
theorem tableAminus : (V R).map (fun v => S (1,-1,0) v v) = [2,-2,2,2,0,0] := by simp [V,S]; grind
theorem tableBplus : (V R).map (fun v => S (1,0,1) v v) = [4,0,2,2,2,-2] := by simp [V,S]; grind

theorem cancelTwo (u x : R) (hu : 2*u=1) (hx : 2*x=0) : x=0 := by
  calc
    x = (2*u)*x := by rw [hu]; grind
    _ = u*(2*x) := by grind
    _ = 0 := by rw [hx]; grind

theorem covarianceRows (a b c d e f u : R) (hu : 2*u=1)
    (h1 : a+b+c+d = -4) (h2 : a-b+e+f = -2)
    (h3 : c-d-e+f=0) (h4 : 3*a+b+c+d = -6)
    (h5 : a-b+c+d = -2) (h6 : 2*a+c+d+e-f = -4) :
    a = -1 ∧ b = -1 ∧ c = -1 ∧ d = -1 ∧ e = -1 ∧ f = -1 := by
  have ha : 2*(a+1)=0 := by grind
  have hb : 2*(b+1)=0 := by grind
  have ha0 := cancelTwo u (a+1) hu ha
  have hA : a = -1 := by grind
  have hb0 := cancelTwo u (b+1) hu hb
  have hB : b = -1 := by grind
  have hE : e=f := by grind
  have he : 2*(e+1)=0 := by grind
  have he0 := cancelTwo u (e+1) hu he
  have hF : e = -1 := by grind
  have hc : 2*(c+1)=0 := by grind
  have hc0 := cancelTwo u (c+1) hu hc
  grind

theorem budget (p a b c d e f : Nat) (hp : 5 <= p)
    (_ha : p-1 <= a) (_hb : p-1 <= b) (_hc : p-1 <= c)
    (_hd : p-1 <= d) (_he : p-1 <= e) (_hf : p-1 <= f) :
    a+b+c+d+e+f ≠ 4*p-7 := by omega
#print axioms cancelTwo
#print axioms tableAplus
#print axioms tableAminus
#print axioms tableBplus
#print axioms covarianceRows
#print axioms budget
end RigidCovariance41
