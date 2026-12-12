import Std

namespace AsymmetricPhase112

-- Coefficientwise comparison of the even and odd series in the
-- monotonicity of e^(-delta*x)/(2*sinh(x/2)) - 1/x + delta - c*x.
theorem evenCoefficient (j : Nat) (hj : 2 <= j) :
    (2*j+2)*(2*j+1) <= 2*4^j := by
  obtain ⟨m, rfl⟩ : ∃ m : Nat, j = m+2 := ⟨j-2, by omega⟩
  induction m with
  | zero => decide
  | succ m ih =>
    have hstep : (2*(m+1+2)+2)*(2*(m+1+2)+1) <=
        4*((2*(m+2)+2)*(2*(m+2)+1)) := by
      have h1 : 2*(m+1+2)+2 <= 2*(2*(m+2)+2) := by omega
      have h2 : 2*(m+1+2)+1 <= 2*(2*(m+2)+1) := by omega
      have hh := Nat.mul_le_mul h1 h2
      grind
    have hb := Nat.mul_le_mul_left 4 (ih (by omega))
    calc
      (2*(m+1+2)+2)*(2*(m+1+2)+1) <= 4*((2*(m+2)+2)*(2*(m+2)+1)) := hstep
      _ <= 4*(2*4^(m+2)) := hb
      _ = 2*4^(m+1+2) := by
        rw [show m+1+2 = (m+2)+1 by omega, Nat.pow_succ]
        grind

theorem oddCoefficient (j : Nat) : j+1 <= 4^j := by
  induction j with
  | zero => decide
  | succ j ih =>
    rw [Nat.pow_succ]
    have h := Nat.mul_le_mul_right 4 ih
    omega

-- The coefficient of x^(2j+1) in (1+x^2/3)sinh x - x cosh x,
-- multiplied by 3(2j+1)!, is 4j(j-1) for j>=1.
theorem cothCoefficient (j : Int) (hj : 1 <= j) :
    0 <= 3+(2*j)*(2*j+1)-3*(2*j+1) := by
  have h := Int.mul_nonneg (by omega : 0 <= j) (by omega : 0 <= j-1)
  grind

-- c = delta^2/2 - 1/24: clear denominators in the second-order
-- coefficient identity, and in the bound delta^2/48 <= 1/576.
theorem secondCoefficient (s c : Rat) (h : c = s/2-1/24) :
    s/2 + 1/12 - c = 1/8 := by
  grind

theorem fourthRemainder (s : Rat) (hs : s <= 1/12) :
    s/48 <= 1/576 := by
  grind

theorem comparisonMargin (t : Rat) (ht : 0 < t) (ht2 : t < 2) :
    t^4/36 < t^3/4 := by
  have h := Rat.mul_pos (Rat.mul_pos ht ht) ht
  have hh := Rat.mul_pos h (by grind : 0 < 9-t)
  grind

-- Exact near-critical upper-phase family.  Its phase numerator stays 1.
def phaseNum (d k : Int) : Int := d*d + 5*(d-1) - 6*k*(d-k)
def nextD (d k : Int) : Int := 6*k-d-5
def nextK (d k : Int) : Int := 5*k-d-5

theorem phaseInvariant (d k : Int) :
    phaseNum (nextD d k) (nextK d k) = phaseNum d k := by
  unfold phaseNum nextD nextK
  grind

theorem familyGrowth (d k : Int) (hd : 16 <= d) (hk : d < 2*k)
    (_hk' : k < d) :
    d < nextD d k ∧ nextD d k < 2*nextK d k ∧ nextK d k < nextD d k := by
  unfold nextD nextK
  omega

def family : Nat -> Int × Int
  | 0 => (16,11)
  | n+1 => let (d,k) := family n; (nextD d k,nextK d k)

theorem familyProperties (n : Nat) :
    let (d,k) := family n
    16 + (n:Int) <= d ∧ d < 2*k ∧ k < d ∧ phaseNum d k = 1 := by
  induction n with
  | zero => decide
  | succ n ih =>
    cases h : family n with
    | mk d k =>
      rw [h] at ih
      simp only at ih
      have grow := familyGrowth d k (by omega) ih.2.1 ih.2.2.1
      simp only [family, h]
      have hn : (↑(n+1) : Int) = (n:Int)+1 := by omega
      exact ⟨by omega, grow.2.1, grow.2.2, (phaseInvariant d k).trans ih.2.2.2⟩

-- Equivalent Pell equation, used to identify the limiting phase.
theorem pellIdentity (d k : Int) :
    (d-5)^2 - 3*(2*k-d)^2 = 15 - 2*phaseNum d k := by
  unfold phaseNum
  grind

-- Numerator of the exact Delta_2 identity after multiplication by 6(d-1).
-- For shifts d+1-k and (d*j+k-1)/(d-1), j=1..d-1, subtract 1..d.
theorem secondMoment (d k : Int) :
    6*(d-1)*(d+1-k)^2 + d^3*(2*d-1) + 6*d^2*(k-1) + 6*(k-1)^2
      - (d-1)*d*(d+1)*(2*d+1) =
    3*(d-1)*d^2 + d*phaseNum d k := by
  unfold phaseNum
  grind

theorem firstMoment (d k : Int) :
    2*(d+1-k)+d*d+2*(k-1)-d*(d+1) = d := by grind

-- Exact counterexample: d=16,u=1,k=11,r=10,m=999/100.
-- alpha^2=999/2599 and R=16^16/(26*15^15).
theorem positivePhaseCounterexample :
    phaseNum 16 11 = 1 ∧
    (999:Nat)*16^32 > 2599*(26*15^15)^2 ∧
    999*16^30 > 2599*15^30 ∧
    9*100 <= 999 ∧ 999 < 10*100 := by decide

-- Algebraic sharp bound for the third Bernoulli polynomial.  On 0<=z<=1,
-- 27[z(1-z^2)]^2<=4, with equality at z=1/sqrt(3).
theorem bernoulliSquareIdentity (z : Rat) :
    4 - 27*(z*(1-z^2))^2 = (1-3*z^2)^2*(4-3*z^2) := by grind

theorem bernoulliSquareBound (z : Rat) (h0 : 0 <= z) (h1 : z <= 1) :
    27*(z*(1-z^2))^2 <= 4 := by
  have hz := Rat.mul_le_mul_of_nonneg_right h1 h0
  have hsq : 0 <= (1-3*z^2)^2 := by
    by_cases h : 0 <= 1-3*z^2
    · have h' := Rat.mul_nonneg h h
      grind
    · have h' := Rat.mul_nonneg (by grind : 0 <= -(1-3*z^2))
           (by grind : 0 <= -(1-3*z^2))
      grind
  have h' : 0 <= 4-3*z^2 := by grind
  have hp := Rat.mul_nonneg hsq h'
  have he := bernoulliSquareIdentity z
  grind

theorem bernoulliPhase (theta : Rat) :
    8*(theta*(theta-1/2)*(theta-1)) = (2*theta-1)*((2*theta-1)^2-1) := by grind

-- The integer numerator of the positive phase C is at least one; this
-- implies d*C >= 2/(3d).  Here the denominator is cleared.
theorem positivePhaseDenominator (u v N : Rat) (hu : 0 <= u) (hv : 0 <= v)
    (hN : 1 <= N) : 4*u*v <= (u+v)^2*N := by
  have hsq : 0 <= (u-v)^2 := by
    by_cases h : 0 <= u-v
    · have h' := Rat.mul_nonneg h h
      grind
    · have h' := Rat.mul_nonneg (by grind : 0 <= -(u-v))
          (by grind : 0 <= -(u-v))
      grind
  have hp := Rat.mul_nonneg (by grind : 0 <= N-1)
    (Rat.mul_nonneg (by grind : 0 <= u+v) (by grind : 0 <= u+v))
  grind

-- Exact normalized cubic coefficient, with denominators cleared.
theorem cubicCoefficient (d C E B b3 w : Rat)
    (hE : 4*E = -(2/3)*b3*w-(1-C)^2)
    (hB : C*B = d*C+C^2+4*E) :
    C*B = (d+2)*C-1-(2/3)*b3*w := by grind

-- Arithmetic implication behind the explicit safe cutoff.  The scaled
-- assumptions are r>=a*d^3 and d^2*(r-B)>=16*(d+1)^4, a>1/6.
-- Then r*(r-B)>(21/8)*d*(d+1)^4 for d>0.
theorem cutoffMargin (d r B a : Rat) (hd : 0 < d) (ha : 1/6 < a)
    (hr : a*d^3 <= r) (hgap : 16*(d+1)^4 <= d^2*(r-B)) :
    (21/8)*d*(d+1)^4 < r*(r-B) := by
  have hd2 : 0 < d^2 := Rat.pow_pos hd
  have hd3 : 0 < d^3 := Rat.pow_pos hd
  have hp : 0 < (d+1)^4 := Rat.pow_pos (by grind)
  have hgapPos : 0 < r-B := by
    by_cases hn : 0 < r-B
    · exact hn
    · have hz := Rat.mul_le_mul_of_nonneg_left (by grind : r-B <= 0) (by grind : 0 <= d^2)
      grind
  have hm := Rat.mul_le_mul_of_nonneg_right hr (by grind : 0 <= r-B)
  have hm2 := Rat.mul_le_mul_of_nonneg_left hgap (Rat.mul_nonneg (by grind : 0 <= a) (by grind : 0 <= d))
  have hs : (21/8 : Rat) < 16*a := by grind
  have hs' := Rat.mul_lt_mul_of_pos_right hs (Rat.mul_pos hd hp)
  grind

#print axioms evenCoefficient
#print axioms oddCoefficient
#print axioms cothCoefficient
#print axioms secondCoefficient
#print axioms fourthRemainder
#print axioms comparisonMargin
#print axioms phaseInvariant
#print axioms familyGrowth
#print axioms familyProperties
#print axioms pellIdentity
#print axioms secondMoment
#print axioms firstMoment
#print axioms positivePhaseCounterexample
#print axioms bernoulliSquareIdentity
#print axioms bernoulliSquareBound
#print axioms bernoulliPhase
#print axioms positivePhaseDenominator
#print axioms cubicCoefficient
#print axioms cutoffMargin

end AsymmetricPhase112
