import Lean

namespace FourFactorAll36

-- At and beyond the weighted cross transition, positive gap beta pays PQ-1.
theorem transition_payment (P Q a b alpha beta : Int)
    (ha : 1 <= a) (hb : 0 <= beta) (ht : Q*beta <= alpha)
    (hD : P*Q-1 <= beta) (hs : Q*(P+1)+1 <= Q*a+b) :
    alpha*a+beta*b+1 >= (alpha+1)+(beta+1)*P*Q-1 := by
  have h1 := Int.mul_nonneg hb (show 0 <= Q*a+b-Q*(P+1)-1 by omega)
  have h2 := Int.mul_nonneg (show 0 <= alpha-Q*beta by omega) (show 0 <= a-1 by omega)
  grind

theorem extra_payment (P Q a b alpha beta E : Int)
    (ha : 1 <= a) (hb : 0 <= beta) (ht : Q*beta <= alpha)
    (hE : P*Q-1 <= E) (hs : Q*(P+1) <= Q*a+b) :
    alpha*a+beta*b+E+1 >= (alpha+1)+(beta+1)*P*Q-1 := by
  have h1 := Int.mul_nonneg hb (show 0 <= Q*a+b-Q*(P+1) by omega)
  have h2 := Int.mul_nonneg (show 0 <= alpha-Q*beta by omega) (show 0 <= a-1 by omega)
  grind

-- Transition equality must be on the smaller slicing axis.
theorem equality_small (P Q a b : Int)
    (hq : 2 <= Q) (hu : P+Q <= a+b) (he : Q*a+b=Q*(P+1)) : a <= P := by
  by_cases h : a <= P
  · exact h
  · have hp : 1 <= a-P := by omega
    have h1 := Int.mul_nonneg (show 0 <= Q-2 by omega) (show 0 <= a-P-1 by omega)
    have h2 := Int.mul_nonneg (show 0 <= Q-2 by omega) (show 0 <= a-P by omega)
    grind

-- Both candidate CRT branches have slope at most PQ in each outer axis.
theorem recover_branch (A B X Y k h W E F R Z : Int)
    (hA : A <= Z) (hB : B <= Z) (hk : 1 <= k) (hh : 1 <= h)
    (hw : A*(X-k+1)+B*(Y-h+1)-1 <= W)
    (he : Z*(k-1) <= E) (hf : Z*(h-1) <= F) (hr : W+E+F <= R) :
    A*X+B*Y-1 <= R := by
  have h1 := Int.mul_nonneg (show 0 <= Z-A by omega) (show 0 <= k-1 by omega)
  have h2 := Int.mul_nonneg (show 0 <= Z-B by omega) (show 0 <= h-1 by omega)
  grind

-- In the equal-grouping case use the central branch and the slope surplus.
theorem equal_recover (P Q X Y k h W E F R : Int)
    (hP : 3 <= P) (hQ : P <= Q) (hk : 1 <= k) (hh : 1 <= h)
    (hc : 1 <= k+h-2)
    (hw : P*(X-k+1)+Q*(Y-h+1)-P <= W)
    (he : P*Q*(k-1) <= E) (hf : P*Q*(h-1) <= F) (hr : W+E+F <= R) :
    P*X+Q*Y-1 <= R := by
  have h1 := Int.mul_nonneg (show 0 <= Q-1 by omega) (show 0 <= P-1 by omega)
  have h2 := Int.mul_nonneg (show 0 <= P-1 by omega) (show 0 <= Q-1 by omega)
  have h3 := Int.mul_nonneg (show 0 <= P*Q-P-(P-1) by grind) (show 0 <= k-1 by omega)
  have h4 := Int.mul_nonneg (show 0 <= P*Q-Q-(P-1) by grind) (show 0 <= h-1 by omega)
  have h5 := Int.mul_nonneg (show 0 <= P-1 by omega) (show 0 <= k+h-3 by omega)
  grind

-- Stable-order payments need only P+1 on the heavier axis.
theorem stable_central (P Q X Y k h W E F R : Int)
    (hP : 1 <= P) (hQ : 1 <= Q) (hk : 1 <= k) (hh : 1 <= h)
    (hw : P*(X-k+1)+Q*(Y-h+1)-1 <= W)
    (he : (P+1)*(k-1) <= E) (hf : P*Q*(h-1) <= F) (hr : W+E+F <= R) :
    P*X+Q*Y-1 <= R := by
  have h1 := Int.mul_nonneg (show 0 <= P-1 by omega) (show 0 <= Q by omega)
  have h2 := Int.mul_nonneg (show 0 <= P*Q-Q by grind) (show 0 <= h-1 by omega)
  grind

theorem stable_constant (P Q X Y k h W E F R : Int)
    (hP : 0 <= P) (hk : 1 <= k)
    (hw : (X-k+1)+P*Q*(Y-h+1)-1 <= W)
    (he : (P+1)*(k-1) <= E) (hf : P*Q*(h-1) <= F) (hr : W+E+F <= R) :
    X+P*Q*Y-1 <= R := by
  have h1 := Int.mul_nonneg hP (show 0 <= k-1 by omega)
  grind

theorem stable_equal (P Q X Y k h W E F R : Int)
    (_hP : 1 <= P) (_hQ : 1 <= Q) (_hk : 1 <= k) (_hh : 1 <= h)
    (hc : P-1 <= k-1+Q*(P-1)*(h-1))
    (hw : P*(X-k+1)+Q*(Y-h+1)-P <= W)
    (he : (P+1)*(k-1) <= E) (hf : P*Q*(h-1) <= F) (hr : W+E+F <= R) :
    P*X+Q*Y-1 <= R := by grind

-- Both outer base primes exceeding Z=PQ give the uniform cut payments.
theorem big_base_payment (Z l m G : Int)
    (hZ : 1 <= Z) (hl : Z+2 <= l) (hm : Z+2 <= m) (hG : Z+1 <= G) :
    G*(l-2)>=Z*(l-1) /\ (l-1)*(m-2)>=Z*(m-1) := by
  have h1 := Int.mul_nonneg (show 0 <= G-Z-1 by omega) (show 0 <= l-2 by omega)
  have h2 := Int.mul_nonneg (show 0 <= l-Z-2 by omega) (show 0 <= m-2 by omega)
  grind

-- Raw top pair is expensive if the other outer base exceeds PQ.
theorem big_base_top (Z l u G : Int)
    (hZ : 0 <= Z) (hl : Z+2 <= l) (hu : 1 <= u) (hG : Z+1 <= G) :
    (l-1)*u*G >= Z*l*u := by
  have h1 := Int.mul_nonneg (show 0 <= G-Z-1 by omega) (show 0 <= l-1 by omega)
  have h2 : 0 <= (l-1)*G-Z*l := by grind
  have h3 := Int.mul_nonneg h2 (show 0 <= u by omega)
  grind

end FourFactorAll36

#print axioms FourFactorAll36.transition_payment
#print axioms FourFactorAll36.extra_payment
#print axioms FourFactorAll36.equality_small
#print axioms FourFactorAll36.recover_branch
#print axioms FourFactorAll36.equal_recover
#print axioms FourFactorAll36.stable_central
#print axioms FourFactorAll36.stable_constant
#print axioms FourFactorAll36.stable_equal
#print axioms FourFactorAll36.big_base_payment
#print axioms FourFactorAll36.big_base_top
