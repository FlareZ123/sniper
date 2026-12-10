import Lean

/- Rational parts of the five-port replacement lemma. The weighted-tree,
   electrical, finite-kernel coverage and inverse-matrix checks remain analytic
   and exact Python, not end-to-end formalized. -/
namespace NBFivePort82

def f0 (q : Rat) : Rat := min (q*(3/5-q)) (q*(1/2-5*q/8))
def f1 (q : Rat) : Rat := f0 q+q*(1-2*q)

theorem cubic_overlap (a b q : Rat) (hab : a+b=1)
    (ha : q<=a) (hb : q<=b) :
    q*(1-2*q)<=a*(1-q-a)+b*(1-q-b) := by
  have hb' : b=1-a := by grind
  subst b
  have h := Rat.mul_nonneg (show 0<=a-q by grind) (show 0<=1-a-q by grind)
  grind

theorem direct_port_reserve (q w c : Rat) (hq : 0<=q) (hw : w<=1/3)
    (_hc : 0<=c) (hc2 : c<=2) :
    q*c/30+f0 q <= q*(1-q-w) := by
  unfold f0
  have h := Rat.mul_nonneg hq (show 0<=1/3-w by grind)
  have h' := Rat.mul_nonneg hq (show 0<=2-c by grind)
  grind

theorem subdiv_port_reserve (q w c b : Rat) (hq : 0<=q) (hw : w<=1/3)
    (_hc : 0<=c) (hc2 : c<=2) (hb : b<=5/8) :
    q/10+q*c/30+f0 q <= q-q*q*b-w*q := by
  unfold f0
  have h := Rat.mul_nonneg hq (show 0<=1/3-w by grind)
  have h' := Rat.mul_nonneg hq (show 0<=2-c by grind)
  have h'' := Rat.mul_nonneg (Rat.mul_nonneg hq hq) (show 0<=5/8-b by grind)
  grind

theorem concave_quadratic (a b l q r : Rat) (hb : 0<=b) (hl : l<=q) (hr : q<=r) :
    min (l*(a-b*l)) (r*(a-b*r)) <= q*(a-b*q) := by
  by_cases h : 0<=a-b*(q+l)
  · have hh := Rat.mul_nonneg (show 0<=q-l by grind) h
    grind
  · have hh := Rat.mul_nonneg (show 0<=r-q by grind) (show 0<=b*(q+r)-a by
      have hh := Rat.mul_nonneg hb (show 0<=r-l by grind)
      grind)
    grind

theorem f0_endpoint (l q : Rat) (hl : l<=q) (hr : q<=1/2) :
    min (f0 l) (f0 (1/2)) <= f0 q := by
  have h := concave_quadratic (3/5) 1 l q (1/2) (by grind) hl hr
  have h' := concave_quadratic (1/2) (5/8) l q (1/2) (by grind) hl hr
  unfold f0
  grind

theorem f1_endpoint (l q : Rat) (hl : l<=q) (hr : q<=1/2) :
    min (f1 l) (f1 (1/2)) <= f1 q := by
  have h := concave_quadratic (8/5) 3 l q (1/2) (by grind) hl hr
  have h' := concave_quadratic (3/2) (21/8) l q (1/2) (by grind) hl hr
  unfold f1 f0
  grind

theorem margin : (1/5:Rat)+1/1000=201/1000 := by grind

#print axioms cubic_overlap
#print axioms direct_port_reserve
#print axioms subdiv_port_reserve
#print axioms concave_quadratic
#print axioms f0_endpoint
#print axioms f1_endpoint
#print axioms margin
end NBFivePort82
