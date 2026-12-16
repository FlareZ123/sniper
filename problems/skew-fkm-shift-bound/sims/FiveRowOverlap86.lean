import Std
namespace FiveRowOverlap86

-- A disjoint pair of coarsenings can refund the finest donor.
theorem disjoint_refund (F G C D n m v w : Rat) :
  v*w*C*D = n*m*F*G - m*(n*F-v*C)*G - n*F*(m*G-w*D) +
    (n*F-v*C)*(m*G-w*D) := by grind

-- Including the singleton debts makes the returned defect weights explicit.
theorem pair_budget (F G C D n m v w a b c e : Rat) :
  e*F*G-a*v*C*G-b*w*F*D+c*v*w*C*D =
    (e-a*n-b*m+c*n*m)*F*G+(a-c*m)*(n*F-v*C)*G+
    (b-c*n)*F*(m*G-w*D)+c*(n*F-v*C)*(m*G-w*D) := by grind

-- Worst-case refund margin over four pair ratios in a common interval.
theorem margin_four (L eta cap a b c d : Rat)
    (hL : 0 ≤ L) (he : 0 ≤ eta) (hcap : 0 ≤ cap)
    (ha : 0 ≤ a ∧ a ≤ cap) (hb : 0 ≤ b ∧ b ≤ cap)
    (hc : 0 ≤ c ∧ c ≤ cap) (hd : 0 ≤ d ∧ d ≤ cap)
    (h : 2*eta*cap ≤ L) :
    1-4*L*cap+3*eta*cap^2 ≤ 1-L*(a+b+c+d)+eta*(a*c+a*d+b*d) := by
  have hcd := Rat.mul_le_mul_of_nonneg_left (by grind : c+d ≤ 2*cap) he
  have hecap := Rat.mul_nonneg he hcap
  have hed := Rat.mul_le_mul_of_nonneg_left hd.2 he
  have h1 : 0 ≤ (cap-a)*(L-eta*(c+d)) := Rat.mul_nonneg (by grind) (by grind)
  have h2 : 0 ≤ (cap-b)*(L-eta*d) := Rat.mul_nonneg (by grind) (by grind)
  have h3 : 0 ≤ (cap-c)*(L-eta*cap) := Rat.mul_nonneg (by grind) (by grind)
  have h4 : 0 ≤ (cap-d)*(L-2*eta*cap) := Rat.mul_nonneg (by grind) (by grind)
  grind

-- Exact small rational scalar budgets from the two density regimes.
def params (d : Rat) (l n A : Nat) : Bool :=
  let L : Rat := l
  let N : Rat := n
  let H : Rat := A
  let E := d/(1-d-1/L)
  let R := 1/(1-d/2)
  let b21 := R^2/4
  let b31 := 4*R^3/27
  let b41 := 27*R^4/256
  let b42 := R^4/16
  let b51 := 256*R^5/3125
  let b52 := 108*R^5/3125
  let ro := b51*(1+E/N)
  let ri := b52*(1+E/N)
  let Ko := 11+41*ro+18/H+9/N^2
  let Ki := 5+29*ri+6/H+9/N^2
  let eo := Ko/3+1/N^4+3*E/N^2
  let ei := Ki/3+1/N^4+3*E/N^2
  let T := (3+4/H+14/N^3)/2+1/N^4+2*E/N^3
  let P := (2+2/H+14/N^3)/2+1/N^4+2*E/N^3
  let X := max (6+2*Ko/H+12/N^3) (4+2*Ki/H+12/N^3)
  let B := 1+ro+6/H^3+4/N^4+X/H
  let Y := 1-2/H^2-7/N^4-(B/3+(1+E)/N^4)*max (max (b41+b21) (b42+b31)) (max (2*b41) (2*b31))
  let alpha := b21*(1+E/(2*L))
  let lam := 1+1/H+6/N^4
  decide (30*ro<6 ∧ 20*ri<2 ∧ b41*eo+b21*ei<2 ∧ b42*eo+b31*ei<1 ∧
    2*b41*eo<2 ∧ 2*b31*ei<1 ∧ 3*max (T*b31) (P*b21)<1 ∧
    0<6-12*ro-18/H^2-9/N^3 ∧ 0<4-10*ri-6/H^2-9/N^3 ∧
    4/5<Y-1/N^4 ∧ 2*alpha<1 ∧ (8/5)*alpha<lam ∧
    0<1-4*lam*alpha+(12/5)*alpha^2)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem eighth_budget : params (1/8) 8 40 34 = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem sixth_budget : params (1/6) 6 257 256 = true := by decide +kernel

end FiveRowOverlap86
#print axioms FiveRowOverlap86.disjoint_refund
#print axioms FiveRowOverlap86.pair_budget
#print axioms FiveRowOverlap86.margin_four
#print axioms FiveRowOverlap86.eighth_budget
#print axioms FiveRowOverlap86.sixth_budget
