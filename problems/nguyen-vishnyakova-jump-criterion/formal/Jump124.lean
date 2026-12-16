import Std.Tactic

namespace Jump124
set_option maxHeartbeats 0
set_option maxRecDepth 20000

/-- The discriminant of the reciprocal quartic's quadratic in y+1/y. -/
theorem discriminantFactor (b : Rat) :
    b^3-4*b^2+8 = (b-2)*(b^2-2*b-4) := by grind

/-- Rational form of the positive quartic at q2=q3=q4=3. -/
theorem quarticSquare (x : Rat) :
    1-x+x^2/3-x^3/27+x^4/729 =
    (x^2-(27/2)*x+27)^2/729 + x^2/108 := by grind

theorem quarticLower (x : Rat) :
    x^2/108 ≤ 1-x+x^2/3-x^3/27+x^4/729 := by
  rw [quarticSquare]
  have hs : 0 ≤ (x^2-(27/2)*x+27)^2 := by
    rw [Rat.pow_succ, Rat.pow_one]
    by_cases h : 0 ≤ x^2-(27/2)*x+27
    · exact Rat.mul_nonneg h h
    · have hneg : 0 ≤ -(x^2-(27/2)*x+27) := by grind
      have hn := Rat.mul_nonneg hneg hneg
      grind
  grind

/-- The explicit q5=q6=...=4096 example has a strict positive tail margin. -/
theorem exampleMargin : (0:Rat) < 1/108-27/4096 ∧
    (1:Rat)/2 + 3/(4096-3) < 1 := by decide +kernel

/-- Factor the cubic section used to construct LP completions for every B>3. -/
theorem cubicFactor (b t : Rat) :
    1-b*t+b*t^2-t^3 = (1-t)*(1+(1-b)*t+t^2) := by grind

/-- Compare the cubic and quartic terms of a reversed prefix using only ordered field algebra.
The cleared inequality is equivalent to Q/u * (1-t/(u*v)) >= 1-t/(Q*B),
for Q>=u>=B>=3, v>=B and 0<=t<=1.
The two steps compare v to B and u to Q, respectively. -/
theorem reciprocalPairCleared (b q u v t : Rat)
    (hb : 3 ≤ b) (hu : b ≤ u) (hq : u ≤ q) (hv : b ≤ v)
    (ht0 : 0 ≤ t) (ht1 : t ≤ 1) :
    q * (u*v-t)*q*b ≥ (q*b-t)*u^2*v := by
  have hv0 : 0 ≤ v := by grind
  have hq0 : 0 ≤ q := by grind
  have hbu := Rat.mul_nonneg (show 0 ≤ b-3 by grind) (show 0 ≤ u-3 by grind)
  have hbu2 : 0 ≤ b*u-2*t := by grind
  have hqu := Rat.mul_nonneg hq0 hbu2
  have htu := Rat.mul_nonneg ht0 (show 0 ≤ q-u by grind)
  have hcore : 0 ≤ q*b*u-t*(q+u) := by grind
  have hc := Rat.mul_nonneg (show 0 ≤ q-u by grind) hcore
  have hd := Rat.mul_nonneg hv0 hc
  have hvb := Rat.mul_nonneg (show 0 ≤ v-b by grind) ht0
  have hq2 := Rat.mul_nonneg hq0 hq0
  have he := Rat.mul_nonneg hq2 hvb
  grind

/-- The two sign-test polynomials admit positive shifted coefficient expansions. -/
theorem ordinarySignExpansion (s : Rat) :
    s^4-2*s^3+1+s^2/4-2*s/27 =
    (s-17/10)^4+(24/5)*(s-17/10)^3+(739/100)*(s-17/10)^2+
    (41687/13500)*(s-17/10)+16561/135000 := by grind

theorem jumpSignExpansion (s : Rat) :
    s^4-2*s^3+1-s/27 =
    (s-93/50)^4+(136/25)*(s-93/50)^3+(11997/1250)*(s-93/50)^2+
    (2086082/421875)*(s-93/50)+1700509/56250000 := by grind

theorem reverseTailMargins :
    (0:Rat) < -1/25+(8/63)*(4/5)^3-5/729 ∧
    (9:Rat)/50 < 1/5 ∧
    ((4:Rat)/5)^3 / 5 < 1/5 ∧
    (49:Rat)/972 < 1/8 ∧
    (1:Rat)/8 < 15/16 := by decide +kernel

/-- The stronger winding-count margins for all ordinary circles. -/
theorem ordinaryCircleMargin (s : Rat) (hs : 17/10 ≤ s) :
    0 < s^4-2*s^3+(9/10)*(1+s^2/4) := by
  have h : 0 ≤ s-17/10 := by grind
  have h2 := Rat.pow_nonneg (n := 2) h
  have h3 := Rat.pow_nonneg (n := 3) h
  have h4 := Rat.pow_nonneg (n := 4) h
  have hh2 := Rat.mul_nonneg (show (0:Rat) ≤ 1473/200 by decide +kernel) h2
  have hh3 := Rat.mul_nonneg (show (0:Rat) ≤ 24/5 by decide +kernel) h3
  have hh1 := Rat.mul_nonneg (show (0:Rat) ≤ 3077/1000 by decide +kernel) h
  have he : s^4-2*s^3+(9/10)*(1+s^2/4) =
    (s-17/10)^4+(24/5)*(s-17/10)^3+(1473/200)*(s-17/10)^2+
      (3077/1000)*(s-17/10)+1527/20000 := by grind
  grind

theorem jumpCircleMargin (s : Rat) (hs : 187/100 ≤ s) :
    0 < s^4-2*s^3+9/10 := by
  have h : 0 ≤ s-187/100 := by grind
  have h2 := Rat.pow_nonneg (n := 2) h
  have h3 := Rat.pow_nonneg (n := 3) h
  have h4 := Rat.pow_nonneg (n := 4) h
  have hh2 := Rat.mul_nonneg (show (0:Rat) ≤ 48807/5000 by decide +kernel) h2
  have hh3 := Rat.mul_nonneg (show (0:Rat) ≤ 137/25 by decide +kernel) h3
  have hh1 := Rat.mul_nonneg (show (0:Rat) ≤ 1293853/250000 by decide +kernel) h
  have he : s^4-2*s^3+9/10 =
    (s-187/100)^4+(137/25)*(s-187/100)^3+(48807/5000)*(s-187/100)^2+
      (1293853/250000)*(s-187/100)+4990361/100000000 := by grind
  grind

/-- The central quadratic in cos(theta) has its minimum at cos(theta)=-1.
Cleared version, using s>=17/10 and central second coefficient <=2/(3*s^2).
The lower bound follows from (x+1)*(6*s+3*s^2*C*(2*x-2)) >= 0. -/
theorem centralQuadratic (s c x : Rat) (hs : 17/10 ≤ s)
    (hc : 0 ≤ c) (hcu : 3*s^2*c ≤ 2) (hx0 : -1 ≤ x) :
    0 ≤ 2*s*(x+1)+2*s^2*c*(x^2-1) := by
  have h0 := Rat.mul_nonneg (show 0 ≤ s by grind) (show 0 ≤ s by grind)
  have hs2 : 0 ≤ s^2 := by grind
  have hsc := Rat.mul_nonneg hs2 hc
  have h1 := Rat.mul_nonneg hsc (show 0 ≤ x+1 by grind)
  have hb : 0 ≤ 2*s+2*s^2*c*(x-1) := by grind
  have hpos := Rat.mul_nonneg (show 0 ≤ x+1 by grind) hb
  grind

/-- The exact cubic first-prefix feasibility boundary is above B. -/
theorem cubicBoundaryIdentity (t : Rat) :
    t^3*(2-t)-(2*t-1) = (1-t)^3*(1+t) := by grind

/-- The tail coefficient weights grow by no more than a factor three. -/
theorem triangularWeightRatio (n : Nat) (hn : 1 ≤ n) :
    (n+1)*(n+2) ≤ 3*n*(n+1) := by
  have h : n+2 ≤ 3*n := by omega
  have hh := Nat.mul_le_mul_left (n+1) h
  simpa [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using hh

#print axioms discriminantFactor
#print axioms quarticSquare
#print axioms quarticLower
#print axioms exampleMargin
#print axioms cubicFactor
#print axioms reciprocalPairCleared
#print axioms ordinarySignExpansion
#print axioms jumpSignExpansion
#print axioms reverseTailMargins
#print axioms ordinaryCircleMargin
#print axioms jumpCircleMargin
#print axioms centralQuadratic
#print axioms cubicBoundaryIdentity
#print axioms triangularWeightRatio
end Jump124
