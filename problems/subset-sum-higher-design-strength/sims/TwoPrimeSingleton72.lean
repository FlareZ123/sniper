import Std

namespace TwoPrimeSingleton72

-- A small executable binomial evaluator; only fixed natural inputs are used below.
def choose (n k : Nat) : Nat :=
  (List.range k).foldl (fun x i => x * (n-i) / (i+1)) 1

def highCheck (a : Nat) : Bool :=
  let M := 55
  let b := a/2
  let A := choose (2*M-1) a
  let B := choose (M-1) b
  (4*M*M*((a+1)*(a+1)*M*M+M*B) < A) &&
  (if a%2=1 then 4*(a+1)*(a+1)*M < B
   else 9*(a+1)*(a+1)*M*(M+1) < 2*a*B)

theorem high_base : (List.range 17).all (fun i => highCheck (i+7)) = true := by decide

def higherRankCheck (a : Nat) : Bool :=
  let M := 2809
  let b := a/2
  let A := choose (2*M-1) a
  let B := choose (M-1) b
  if a<=4 then
    (8*((a+1)*(a+1)*M*M+M*B) < 53*A) &&
    (if a=4 then 2*((a+1)*(a+1)*M*M+M*B) < A else true)
  else
    (4*((a+1)*(a+1)*M^4+M^3*B) < 53*A) &&
    (if a%2=1 then 4*(a+1)*(a+1)*M < B
     else 9*(a+1)*(a+1)*M*(M+1) < 2*a*B)

theorem higher_rank_base : (List.range 5).all (fun i => higherRankCheck (i+2)) = true := by decide

-- The two small-quotient residue inequalities after multiplying by 212.
theorem even_residue_margin (a s : Int) (ha : 2<=a ∧ a<=4) (hs : 2<=s) :
    212*s*(s+1) > 4*a*(s+1)+106*a+53 := by
  have h1 := Int.mul_le_mul_of_nonneg_right hs (show 0 ≤ s+1 by omega)
  have h2 := Int.mul_le_mul_of_nonneg_right ha.2 (show 0 ≤ s+1 by omega)
  rw [Int.mul_assoc, Int.mul_assoc]
  omega

theorem odd_residue_margin (s : Int) (hs : 1<=s) :
    212*s*(s+1) > 12*(s+1)+318+53 := by
  have h1 := Int.mul_le_mul_of_nonneg_right hs (show 0 ≤ s+1 by omega)
  rw [Int.mul_assoc]
  omega

-- Exact numerator rearrangement underlying the cancellation-free integer expression.
theorem first_difference (a p q : Int) :
    2*q*(p-1)*(q-a)-p*(q-1)*(2*q-1) =
      p*q*(3-2*a)-2*q*q+2*a*q-p := by grind

def J (a c p s t : Int) : Int := a*c*p - 2*a*s*s - 2*a*(1-c)*s - c*(s-t)

theorem diagonal_difference (a p q s t : Int) (h : s-t = a*(q-p)) :
    J a a p s t - J a a q t s = a*(s-t)*(2*a-5-2*(s+t)) := by
  unfold J
  grind

theorem diagonal_unequal (a p q s t : Int) (ha : 0<a) (hpq : p<q)
    (h : s-t = a*(q-p)) : J a a p s t ≠ J a a q t s := by
  intro heq
  have hd := diagonal_difference a p q s t h
  have hp : 0 < s-t := by
    rw [h]
    exact Int.mul_pos ha (by omega)
  have hne : 2*a-5-2*(s+t) ≠ 0 := by omega
  have hprod := Int.mul_ne_zero (Int.mul_ne_zero (Int.ne_of_gt ha) (Int.ne_of_gt hp)) hne
  omega

#print axioms high_base
#print axioms higher_rank_base
#print axioms even_residue_margin
#print axioms odd_residue_margin
#print axioms first_difference
#print axioms diagonal_difference
#print axioms diagonal_unequal
end TwoPrimeSingleton72
