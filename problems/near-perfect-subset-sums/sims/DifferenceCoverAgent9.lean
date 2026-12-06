import Std

namespace DifferenceCover

-- The t >= 8 contradiction is C(t,4) > t(t-1)+1, after clearing 24.
theorem sizeBound (t : Int) (ht : 8 ≤ t) :
    24*(t*(t-1)+1) < t*(t-1)*(t-2)*(t-3) := by
  have h1 : 0 ≤ t-8 := by omega
  have h2 : 0 ≤ t-1 := by omega
  have h3 : 0 ≤ t := by omega
  have h4 : 0 ≤ t*(t-1) := Int.mul_nonneg h3 h2
  have h5 : 56 ≤ t*(t-1) := by
    have H := Int.mul_nonneg h1 h1
    grind
  have h6 : 30 ≤ (t-2)*(t-3) := by
    have H := Int.mul_nonneg h1 h1
    grind
  have H := Int.mul_nonneg h4 (show 0 ≤ (t-2)*(t-3)-30 by omega)
  grind

-- Two distinct specified elements are picked in the four-element block.
theorem centralP2 (r : Int) (hr : 5 ≤ r) :
    12*r*(r-1) < 4*(2*r-1)*(2*r-3) := by
  have h : 0 ≤ r-5 := by omega
  have H := Int.mul_nonneg h h
  grind

-- The ratio of the two consecutive probability terms is <= 1.
theorem centralP2Step (r m : Int) (_hr : 5 ≤ r) (hm : 2*r ≤ m) :
    (m-r+1)*(m-3) ≤ (m-r-1)*(m+1) := by grind

-- Three-element block: h=5 expectation cannot be one.
theorem h5No (r u : Int) (hr : 5 ≤ r) (hu : 0 ≤ u) (hub : u ≤ r+2) :
    (2*r+u)*(2*r+u-1) < 5*r*(r+u) := by
  have H := Int.mul_nonneg hu (show 0 ≤ r+2-u by omega)
  have R := Int.mul_nonneg (show 0 ≤ r-5 by omega) (show 0 ≤ r-5 by omega)
  grind

-- h=4 expectation equals 1 precisely if u^2=m.
theorem h4Equation (r u : Int) :
    (2*r+u)*(2*r+u-1) = 4*r*(r+u) ↔ u*u = 2*r+u := by grind

theorem h4Large (r u : Int) (hu : 7 ≤ u) (h : u*u = 2*r+u) :
    3*u ≤ r := by
  have H := Int.mul_nonneg (show 0 ≤ u-7 by omega) (show 0 ≤ u by omega)
  grind

-- Positivity of the quartic for the h=6 and h=7 four-element blocks.
def quartic (r u : Int) : Int :=
    2*r^4+4*r^3*u-14*r^2-2*r*u^3+12*r*u^2-14*r*u+12*r-u^4+6*u^3-11*u^2+6*u

def b0 (a : Int) := 12*a^3+144*a^2+564*a+720
def b1 (a : Int) := 72*a^3+936*a^2+3972*a+5496
def b2 (a : Int) := 144*a^3+2016*a^2+9402*a+14520
def b3 (a : Int) := 108*a^3+1584*a^2+7992*a+13896
def b4 (a : Int) := 18*a^3+216*a^2+846*a+1080

theorem bernstein (a u : Int) :
    6*(a+8)^3*quartic (a+5) u =
      b0 a*(a+8-u)^4 + b1 a*u*(a+8-u)^3 + b2 a*u^2*(a+8-u)^2 +
      b3 a*u^3*(a+8-u) + b4 a*u^4 := by
  unfold quartic b0 b1 b2 b3 b4
  grind

private theorem coeffs (a : Int) (ha : 0 ≤ a) :
    0 < b0 a ∧ 0 < b1 a ∧ 0 < b2 a ∧ 0 < b3 a ∧ 0 < b4 a := by
  have h2 : 0 ≤ a^2 := Int.pow_nonneg ha
  have h3 : 0 ≤ a^3 := Int.pow_nonneg ha
  unfold b0 b1 b2 b3 b4
  omega

theorem quarticPositive (a u : Int) (ha : 0 ≤ a) (hu : 0 ≤ u) (hv : u ≤ a+8) :
    0 < quartic (a+5) u := by
  obtain ⟨hb0,hb1,hb2,hb3,hb4⟩ := coeffs a ha
  have v0 : 0 ≤ a+8-u := by omega
  have h0 := Int.mul_nonneg (Int.le_of_lt hb0) (Int.pow_nonneg (m:=4) v0)
  have h1 := Int.mul_nonneg (Int.mul_nonneg (Int.le_of_lt hb1) hu) (Int.pow_nonneg (m:=3) v0)
  have h2 := Int.mul_nonneg (Int.mul_nonneg (Int.le_of_lt hb2) (Int.pow_nonneg (m:=2) hu)) (Int.pow_nonneg (m:=2) v0)
  have h3 := Int.mul_nonneg (Int.mul_nonneg (Int.le_of_lt hb3) (Int.pow_nonneg (m:=3) hu)) v0
  have h4 := Int.mul_nonneg (Int.le_of_lt hb4) (Int.pow_nonneg (m:=4) hu)
  have H := bernstein a u
  have pos : 0 < 6*(a+8)^3*quartic (a+5) u := by
    by_cases h : 0 < u
    · have hp := Int.mul_pos hb4 (Int.pow_pos (m:=4) h)
      omega
    · have hp := Int.mul_pos hb0 (Int.pow_pos (m:=4) (show 0 < a+8-u by omega))
      omega
  by_cases hn : 0 < quartic (a+5) u
  · exact hn
  · 
    have hn' : 0 ≤ -quartic (a+5) u := by omega
    have hp := Int.mul_nonneg (Int.mul_nonneg (show 0 ≤ (6:Int) by decide) (Int.pow_nonneg (m:=3) (show 0 ≤ a+8 by omega))) hn'
    grind

-- This is exactly the numerator of 6 times the three layer expectations minus one.
theorem quarticRatio (r u : Int) :
    quartic r u =
    6*(r*(r+u)*(r+u-1)*(r+u-2)+r*(r-1)*(r+u)*(r+u-1)+r*(r-1)*(r-2)*(r+u))-
      (2*r+u)*(2*r+u-1)*(2*r+u-2)*(2*r+u-3) := by
  unfold quartic
  grind

-- At m=2r the required central expectations are already too large (or too small).
theorem centralH7 (r : Int) (hr : 5 ≤ r) : 7*r < 4*(2*r-1) := by omega

theorem centralH8 (r : Int) (hr : 5 ≤ r) : 4*(2*r-1) < 8*r := by omega

theorem centralH11 (r : Int) (hr : 5 ≤ r) :
    8*(2*r-1)*(2*r-3) < 11*r*(3*r-5) := by
  have H := Int.mul_nonneg (show 0 ≤ r-5 by omega) (show 0 ≤ r-5 by omega)
  grind

-- In the order-four three-element case u^2=m, hence r=u(u-1)/2.
theorem h4Exponent (r u : Int) (hu : 7 ≤ u) (h : u*u = 2*r+u) :
    4*u-8 ≤ r := by
  have H := Int.mul_nonneg (show 0 ≤ u-7 by omega) (show 0 ≤ u-7 by omega)
  grind

theorem cubeGrowth (u : Int) (hu : 7 ≤ u) : (u+1)^3 < 3*u^3 := by
  have H2 := Int.pow_nonneg (m:=2) (show 0 ≤ u-7 by omega)
  have H3 := Int.pow_nonneg (m:=3) (show 0 ≤ u-7 by omega)
  grind

-- The exact cubic equation in the two-fibre case has no small solutions.
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem smallTriple :
    (List.range 25).all (fun n => (List.range (n+5)).all (fun v =>
      let r := n+5
      (r+v+1)*(r+v+2)*(r+v+3) != 2*r*(r-1)*(r-2))) = true := by decide

-- Small u=4,5,6 sharp 2-torsion complement inequalities.
def fact : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fact n

def choose (n k : Nat) : Nat := if k≤n then fact n/(fact k*fact (n-k)) else 0

theorem smallInvolution4 :
    2*4*choose 14 2 < choose 14 6 - choose 14 4 := by decide

theorem smallInvolution5 :
    2*4*choose 23 3 < choose 23 10 - choose 23 8 := by decide

theorem smallInvolution6 :
    2*16*choose 34 4 < choose 34 15 - choose 34 13 := by decide

-- If m >= 3r+t, each later nonempty deleted layer has less than half
-- the preceding expected cardinality, after clearing the denominator.
theorem dominanceStep (r b t i : Int) (hr : 5 ≤ r) (hb : 2*r+t ≤ b) (hi : 1 ≤ i) :
    2*(r-i) < b-t+i+1 := by omega

end DifferenceCover

#print axioms DifferenceCover.sizeBound
#print axioms DifferenceCover.centralP2
#print axioms DifferenceCover.centralP2Step
#print axioms DifferenceCover.h5No
#print axioms DifferenceCover.h4Equation
#print axioms DifferenceCover.h4Large
#print axioms DifferenceCover.bernstein
#print axioms DifferenceCover.quarticPositive
#print axioms DifferenceCover.quarticRatio

#print axioms DifferenceCover.centralH7
#print axioms DifferenceCover.centralH8
#print axioms DifferenceCover.centralH11
#print axioms DifferenceCover.h4Exponent
#print axioms DifferenceCover.cubeGrowth
#print axioms DifferenceCover.smallTriple
#print axioms DifferenceCover.smallInvolution4
#print axioms DifferenceCover.smallInvolution5
#print axioms DifferenceCover.smallInvolution6
#print axioms DifferenceCover.dominanceStep
