import Lean

namespace DoubleCut36

-- The worst ratio (phi(q^i)-1)/(q^i-1) is at i=1.
theorem totient_ratio (q u : Int) (_hq : 3 <= q) (hu : 1 <= u) :
    (q-1)*((q-1)*u-1) >= (q-2)*(q*u-1) := by grind

-- A collapsed conductor pays A times the lost effective axis size.
theorem payment (q u H A : Int) (hq : 3 <= q) (hu : 1 <= u)
    (hH : 0 <= H) (_hA : 0 <= A)
    (hpay : H*(q-2) >= A*(q-1)) :
    H*((q-1)*u-1) >= A*(q*u-1) := by
  have hk : 0 <= q*u-1 := by
    have := Int.mul_nonneg (show 0 <= q by omega) (show 0 <= u-1 by omega)
    grind
  have h1 := Int.mul_nonneg hH (show 0 <= (q-1)*((q-1)*u-1)-(q-2)*(q*u-1) from by
    have := totient_ratio q u hq hu
    omega)
  have h2 := Int.mul_nonneg (show 0 <= H*(q-2)-A*(q-1) by omega) hk
  apply Int.le_of_mul_le_mul_left (a := q-1) _ (by omega)
  have he : (q-1)*(H*((q-1)*u-1))-(q-1)*(A*(q*u-1)) =
      H*((q-1)*((q-1)*u-1)-(q-2)*(q*u-1)) + (H*(q-2)-A*(q-1))*(q*u-1) := by grind
  omega

-- Both orientations of the weighted CRT lower bound pay the original target.
theorem cut_unequal (A B C k h M N w P Q rank : Int)
    (hA : 1 <= A) (hBC : B <= C) (hk : 1 <= k) (hh : 1 <= h)
    (hM : M=B-k+1) (hN : N=C-h+1)
    (hW : min (M+A*N-1) (N+A*M-1) <= w)
    (hP : A*(k-1) <= P) (hQ : A*(h-1) <= Q)
    (hrank : w+P+Q <= rank) : A*B+C-1 <= rank := by
  have h1 := Int.mul_nonneg (show 0 <= A-1 by omega) (show 0 <= C-B by omega)
  have h2 := Int.mul_nonneg (show 0 <= A-1 by omega) (show 0 <= k-1 by omega)
  have h3 := Int.mul_nonneg (show 0 <= A-1 by omega) (show 0 <= h-1 by omega)
  have e1 : M+A*N-1+A*(k-1)+A*(h-1) = A*B+C-1+(A-1)*(C-B)+(A-1)*(k-1) := by
    rw [hM,hN]; grind
  have e2 : N+A*M-1+A*(k-1)+A*(h-1) = A*B+C-1+(A-1)*(h-1) := by
    rw [hM,hN]; grind
  simp only [Int.min_def] at hW
  split at hW <;> omega

-- The equal-size deficit A-1 is paid by the extra h-1>=2.
theorem cut_equal (A B C k h M N w P Q rank : Int)
    (hA : 1 <= A) (hBC : B+2 <= C) (hk : 1 <= k)
    (hM : M=B-k+1) (hN : N=C-h+1) (heq : M=N)
    (hW : (A+1)*(M-1)+1 <= w)
    (hP : A*(k-1) <= P) (hQ : A*(h-1) <= Q)
    (hrank : w+P+Q <= rank) : A*B+C-1 <= rank := by
  have hh : 3 <= h := by omega
  have h1 := Int.mul_nonneg (show 0 <= A-1 by omega) (show 0 <= h-2 by omega)
  have e : (A+1)*(M-1)+1+A*(k-1)+A*(h-1) = A*B+C-1+(A-1)*(h-2) := by
    have he : M=C-h+1 := by omega
    have hAB : A*B = A*(M+k-1) := by rw [show B=M+k-1 by omega]
    rw [hAB,show C=M+h-1 by omega]
    grind
  omega

-- A large middle base prime makes the full middle-largest block prohibitive.
theorem full_block (A B C F H : Int)
    (hA : 3 <= A) (hBC : B <= C) (hB : 0 <= B)
    (hF : 2*A <= F) (hH : 2*C <= 3*H) : A*B+C-1 <= F*H := by
  have h1 := Int.mul_nonneg (show 0 <= F by omega) (show 0 <= 3*H-2*C by omega)
  have h2 := Int.mul_nonneg (show 0 <= C by omega) (show 0 <= 2*F-3*A-3 by omega)
  have h3 := Int.mul_nonneg (show 0 <= A by omega) (show 0 <= C-B by omega)
  grind

-- The two simple uniform payment conditions follow from q-1>=2A.
theorem first_large_base (A B q H : Int) (hA : 3 <= A)
    (hq : 2*A <= q-1) (hB : q <= B) (hH : 2*B <= 3*H) :
    A*(q-1) <= H*(q-2) := by
  have h1 : A+2 <= H := by omega
  have h2 := Int.mul_nonneg (show 0 <= H-A-2 by omega) (show 0 <= q-2 by omega)
  grind

theorem second_large_base (A q r : Int) (hA : 0 <= A)
    (hq : 2*A <= q-1) (hr : 3 <= r) :
    A*(r-1) <= (q-1)*(r-2) := by
  have h1 := Int.mul_nonneg (show 0 <= q-1-2*A by omega) (show 0 <= r-2 by omega)
  have h2 := Int.mul_nonneg hA (show 0 <= r-3 by omega)
  grind

-- At equal effective sizes, a one-unit pair-cost slack pays the mean deficit.
theorem equal_cost_slack (P M a b W : Int)
    (hP : 1 <= P) (hM : P <= M) (hc : P+2 <= a+b)
    (hW : (M-1)*(a+b)+1 <= W) : (P+1)*M-1 <= W := by
  have h1 := Int.mul_nonneg (show 0 <= M-1 by omega) (show 0 <= a+b-P-2 by omega)
  have he : (M-1)*(a+b)+1 = (P+1)*M-1+(M-P)+(M-1)*(a+b-P-2) := by grind
  omega

-- The excess in the two full-top orbits pays the mean deficit.
theorem equal_both_top (P M L H a b E W : Int)
    (_hL : 0 <= L) (hc : a+b=P+1)
    (hE : L*(H-a)+L*(H-b) <= E)
    (hpay : P-1 <= L*(2*H-P-1))
    (hW : (M-1)*(a+b)+E+1 <= W) : (P+1)*M-1 <= W := by
  have he : L*(H-a)+L*(H-b)=L*(2*H-P-1) := by grind
  have he2 : (M-1)*(a+b)+E+1=(P+1)*M-1+E-(P-1) := by grind
  omega

theorem equal_prime_ge5 (p u : Int) (hp : 5 <= p) (hu : 1 <= u) :
    p*u-1 <= 2*(2*((p-1)*u)-p*u-1) := by
  have h1 := Int.mul_nonneg (show 0 <= p-5 by omega) (show 0 <= u by omega)
  grind

theorem equal_prime3 (u : Int) (hu : 3 <= u) :
    3*u-1 <= 4*(2*(2*u)-3*u-1) := by omega

theorem equal_lower_cut (P M h d W : Int) (hh : h <= d)
    (hW : (P-h)*M+(h+1)*(M-1)+1 <= W) : (P+1)*M-d <= W := by
  have he : (P-h)*M+(h+1)*(M-1)+1=(P+1)*M-h := by grind
  omega

end DoubleCut36
#print axioms DoubleCut36.totient_ratio
#print axioms DoubleCut36.payment
#print axioms DoubleCut36.cut_unequal
#print axioms DoubleCut36.cut_equal
#print axioms DoubleCut36.full_block
#print axioms DoubleCut36.first_large_base
#print axioms DoubleCut36.second_large_base

#print axioms DoubleCut36.equal_cost_slack
#print axioms DoubleCut36.equal_both_top
#print axioms DoubleCut36.equal_prime_ge5
#print axioms DoubleCut36.equal_prime3
#print axioms DoubleCut36.equal_lower_cut
