import Std

/-! Rational core: reweighted edge-product cubature and cycle ratio bound.
The real moment-cone and graph arguments are in the manuscript. -/
namespace CycleReserve97
set_option maxHeartbeats 0
set_option maxRecDepth 100000

-- Individual product expansion, valid even when edge supports overlap.
theorem triple_product (a b c d e f : Rat) :
  (a+d)*(b+e)*(c+f) = a*b*c+d*e*f+
    a*b*f+a*e*c+d*b*c+a*e*f+d*b*f+d*e*c := by grind

theorem pair_product (a b c d : Rat) :
  (a+c)^2*(b+d) = a^2*b+c^2*d+a^2*d+c^2*b+2*a*b*c+2*a*c*d := by grind

theorem pure_product (a b : Rat) :
  (a+b)^3=a^3+b^3+3*a^2*b+3*a*b^2 := by grind

theorem same_edge (m t : Rat) : m^2*(2*t)^3/2=4*m^2*t^3 := by grind

-- M is total mass, K=M+15*alpha; C=m*t^2, S=C*t.
theorem residual_pair (C D A B M m t alpha : Rat) :
  D*B+6*C*A-15*alpha*C*t -
  (M*C*t+D*B+2*C*A-4*m*C*t) = C*(4*A-(M+15*alpha-4*m)*t) := by grind

theorem residual_pure (C A K S Z : Rat) :
  15*C*A-K*S-3*C*A+4*Z = 8*C*A+(4*C*A-K*S+4*Z) := by grind

theorem pair_atom (a b : Rat) (ha : a≠0) (hb : b≠0) :
    let w := 1/(a*b)
    w*a^2*b=a ∧ w*a*b^2=b ∧ w*a^3=a^2/b ∧ w*b^3=b^2/a := by
  dsimp
  grind

-- In a cycle, at a vertex the two incident energy scales are b,c.
theorem cycle_pair (b c K : Rat) :
  b^2*(4*(b+c)-(K-4)*b)=b^2*(4*c-(K-8)*b) := by grind

theorem cycle_pure (b c L : Rat) :
  12*(b^2+c^2)*(b+c)-(4+L)*(b^3+c^3) =
  (8-L)*(b^3+c^3)+12*b*c*(b+c) := by grind

theorem cycle_numerator (b c L : Rat) :
  b*(4*c-L*b)^2+c*(4*b-L*c)^2 =
  L^2*(b^3+c^3)+(16-8*L)*b*c*(b+c) := by grind

theorem ratio_numerator (b c r : Rat) :
  (r^2-r+1)*b*c-r*(b^2-b*c+c^2) = (r*b-c)*(r*c-b) := by grind

theorem ratio_lower_cleared (b c r : Rat) (h1 : 0≤r*b-c) (h2 : 0≤r*c-b) :
  r*(b^2-b*c+c^2)≤(r^2-r+1)*b*c := by
  have h := Rat.mul_nonneg h1 h2
  have he := ratio_numerator b c r
  grind

theorem ratio_upper (b c : Rat) : b*c≤b^2-b*c+c^2 := by
  by_cases h : 0≤b-c
  · have hs : 0≤(b-c)^2 := Rat.pow_nonneg h
    grind
  · have hs : 0≤(c-b)^2 := Rat.pow_nonneg (show 0≤c-b by grind)
    grind

-- Use s=4/r, avoiding a division inside the algebraic identity.
def gap (s L t : Rat) : Rat := 8*s-(s+8)*L+(12*s-16-4*L)*t

theorem gap_identity (s L t : Rat) :
  (s-L)*(8-L+12*t)-(L^2+(16-8*L)*t)=gap s L t := by
  unfold gap; grind

theorem gap_interval (s L a t : Rat) (ha : a≤t) (ht : t≤1)
    (hl : 0≤gap s L a) (hr : 0≤gap s L 1) : 0≤gap s L t := by
  by_cases h : 0≤12*s-16-4*L
  · have hm := Rat.mul_nonneg h (show 0≤t-a by grind)
    unfold gap at *
    grind
  · have hm := Rat.mul_nonneg (show 0≤ -(12*s-16-4*L) by grind) (show 0≤1-t by grind)
    unfold gap at *
    grind

-- Exact checks for every claimed length and adjacent-energy ratio.
def rowOK (n r : Rat) : Bool :=
  let L := 8/(n-1)
  let s := 4/r
  let a := r/(r^2-r+1)
  decide (0<s-L ∧ 0≤gap s L a ∧ 0≤gap s L 1)

theorem rows : rowOK 4 (7/5)=true ∧ rowOK 5 (7/4)=true ∧
  rowOK 6 (41/20)=true ∧ rowOK 7 (7/3)=true ∧
  rowOK 8 (33/13)=true ∧ rowOK 9 (19/7)=true := by decide +kernel

theorem cycle_cost (n : Rat) (hn : n≠1) :
  (2*n-2)*(8+8/(n-1))=16*n := by grind

theorem graph_cycle_budget (E d l : Nat) (hl : 1≤l) (hle : l≤E) (h : 2*E+d≤18) :
  (2*l-2)+2*(E-l)+d≤16 := by omega

#print axioms triple_product
#print axioms pair_product
#print axioms pure_product
#print axioms same_edge
#print axioms residual_pair
#print axioms residual_pure
#print axioms pair_atom
#print axioms cycle_pair
#print axioms cycle_pure
#print axioms cycle_numerator
#print axioms ratio_numerator
#print axioms ratio_lower_cleared
#print axioms ratio_upper
#print axioms gap_identity
#print axioms gap_interval
#print axioms rows
#print axioms cycle_cost
#print axioms graph_cycle_budget
end CycleReserve97
