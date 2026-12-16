import Lean
open Lean.Grind
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace ArbitraryQuartic41
variable {R : Type} [CommRing R]

-- Four arbitrary line positions: compare pairings whose crossed differences
-- are both nonzero multiples of k. Units express the scalar inverses.
theorem pairingSwitch (E a b c d : R) :
    E*(a+b)*(c+d)-E*(a+c)*(b+d)=E*(a-d)*(c-b) := by grind

theorem lineSquare (E a b c d k r t rInv tInv : R)
    (hr : rInv*r=1) (ht : tInv*t=1)
    (h1 : a-d=r*k) (h2 : c-b=t*k)
    (h3 : E*(a+b)*(c+d)=E*(a+c)*(b+d)) : E*k^2=0 := by
  have h : E*(r*k)*(t*k)=0 := by
    have H := pairingSwitch E a b c d
    grind
  calc
    E*k^2 = rInv*tInv*(E*(r*k)*(t*k)) := by grind
    _ = 0 := by grind

theorem outlierSquare (E a b c d k s r rInv t : R)
    (hr : rInv*r=1) (h1 : a-d=r*k) (h2 : c-b=s+t*k)
    (h3 : E*(a+b)*(c+d)=E*(a+c)*(b+d))
    (h4 : E*k^2=0) : E*k*s=0 := by
  have h : E*(r*k)*(s+t*k)=0 := by
    have H := pairingSwitch E a b c d
    grind
  calc
    E*k*s = rInv*(E*(r*k)*(s+t*k)) := by grind
    _ = 0 := by grind

theorem arbitraryContraction (E x k l t : R) (h : E*k^2=0) :
    E*k*(2*x+l*k)*(2*x+t*k)=4*E*k*x^2 := by grind

theorem arbitrarySwap (E x k s l t r : R) (h1 : E*k^2=0)
    (h2 : E*k*s=0) :
    E*(2*x+l*k)*(2*x+t*k+s)-E*(2*x+l*k-r*k)*(2*x+t*k+s)
      = 2*r*E*k*x := by grind

-- The majority case yields enough singleton affine groups for m >= 2.
theorem majorityGroups (m : Nat) (h : 2 <= m) : m+1 <= 2*m-1 := by omega

-- The four-line-position condition over F5 is finite: whenever a quartet
-- has no label occurring three times, at least one perfect matching has
-- two unequal pairs. (Positions, not just distinct label values.)
def unequalMatching (a b c d : Nat) : Bool :=
  (a != b && c != d) || (a != c && b != d) || (a != d && b != c)
def noTriple (a b c d : Nat) : Bool :=
  !(a == b && b == c) && !(a == b && b == d) &&
  !(a == c && c == d) && !(b == c && c == d)
theorem quartetMatching : (List.range 5).all (fun a =>
    (List.range 5).all (fun b => (List.range 5).all (fun c =>
      (List.range 5).all (fun d => !noTriple a b c d || unequalMatching a b c d)))) = true := by decide

#print axioms pairingSwitch
#print axioms lineSquare
#print axioms outlierSquare
#print axioms arbitraryContraction
#print axioms arbitrarySwap
#print axioms majorityGroups
#print axioms quartetMatching
end ArbitraryQuartic41
