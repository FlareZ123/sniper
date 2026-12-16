import Lean

namespace Palette38

-- The literal-copy affine extension numerator over L_c.
def affine (S L a D : Int) : Int := (L-a)*D+a*S

-- Same actual vertex color: decoration preserves strict order.
theorem affine_strict (S L a D E : Int) (h : a < L) (hDE : D < E) :
    affine S L a D < affine S L a E := by
  unfold affine
  have := Int.mul_lt_mul_of_pos_left hDE (show 0 < L-a by omega)
  omega

-- Unequal endpoint decorations of a staircase, common denominator m-1.
theorem edge_difference (m M a b i j : Int)
    (heq : affine M (m-1) a i = affine M (m-1) b j) :
    (m-1-b)*(j-i) = (a-b)*(M-i) := by
  unfold affine at heq
  grind

-- A difference of at least two isolates cannot give a collision.
theorem edge_gap_two (m M a b i j : Int)
    (hm : 1 < m) (hM : 2*M=m*(m+1)) (hb : 0 ≤ b) (hL : 0 < m-1-b)
    (ha : b+2 ≤ a) (hi : 1 ≤ i ∧ i ≤ m) (hj : 1 ≤ j ∧ j ≤ m) :
    affine M (m-1) a i ≠ affine M (m-1) b j := by
  intro heq
  have eq := edge_difference m M a b i j heq
  have hMi : 0 ≤ M-i := by
    have := Int.mul_nonneg (show 0 ≤ m by omega) (show 0 ≤ m-1 by omega)
    grind
  have hlo := Int.mul_le_mul_of_nonneg_right (show 2 ≤ a-b by omega) hMi
  have hhi := Int.mul_le_mul_of_nonneg_left (show j-i ≤ m-1 by omega) (show 0 ≤ m-1-b by omega)
  have hhi' := Int.mul_le_mul_of_nonneg_right (show m-1-b ≤ m-1 by omega) (show 0 ≤ m-1 by omega)
  have hgap := Int.mul_pos (show 0 < m-1 by omega) (show 0 < (1:Int) by omega)
  grind

-- If the multiplicity difference is one, the modular solution is forced
-- to have the forbidden second rank m+K. t=L/2, M=(2t)(t+b+1)+t+K.
theorem edge_gap_one (t b K i j : Int)
    (ht : 0 < t) (hb : 0 ≤ b) (hK : 0 < K) (hlarge : b+1+K < t)
    (hi : 1 ≤ i ∧ i ≤ 2*t+b+1) (hj : 1 ≤ j ∧ j ≤ 2*t+b+1)
    (heq : (2*t)*(j-i)=(2*t)*(t+b+1)+t+K-i) : False := by
  let z := j-i-(t+b+1)
  have hz : (2*t)*z=t+K-i := by dsimp [z]; grind
  have hr : -(2*t) < t+K-i ∧ t+K-i < 2*t := by omega
  have hzero : z=0 := by
    by_cases h : z = 0
    · exact h
    · have hzsgn : z ≤ -1 ∨ 1 ≤ z := by omega
      rcases hzsgn with hn | hp
      · have hh := Int.mul_le_mul_of_nonneg_left hn (show 0 ≤ 2*t by omega)
        grind
      · have hh := Int.mul_le_mul_of_nonneg_left hp (show 0 ≤ 2*t by omega)
        grind
  have : i=t+K := by rw [hzero] at hz; simp at hz; omega
  dsimp [z] at hzero
  omega

-- Equal positive decorations, one extra host vertex on the second side.
-- The inequality below is the exact lower half-gap, valid at every rank.
theorem edge_equal_lower (m M a i : Int)
    (hm : 1 < m) (ha : 0 < a) (hM : 2*M=m*(m+1)) (hi : i ≤ m) :
    a*((m-1)*(m-a)) < 2*a*(M-i) := by
  have hp := Int.mul_pos (show 0 < m-1 by omega) ha
  have hh : (m-1)*(m-a) < 2*(M-i) := by grind
  have := Int.mul_lt_mul_of_pos_left hh ha
  grind

-- Exact identity and the complementary upper half-gap for equal decorations.
theorem edge_equal_difference (m M a i j : Int)
    (heq : m * affine M (m-1) a i = (m-1) * affine M m a j) :
    ((m-1)*(m-a))*(j-i) = a*(M-i) := by
  unfold affine at heq
  grind

theorem edge_equal_upper (m M a i : Int)
    (ha : 0 < a) (hm : a*a+3*a+1 < m)
    (hM : 2*M=m*(m+1)) (hi : 0 ≤ i) :
    2*a*(M-i) < (a+1)*((m-1)*(m-a)) := by
  have h1 : 0 < m := by
    have := Int.mul_nonneg (show 0 ≤ a by omega) (show 0 ≤ a by omega)
    omega
  have h2 := Int.mul_pos h1 (show 0 < m-(a*a+3*a+1) by omega)
  have h3 := Int.mul_pos ha (show 0 < a+1 by omega)
  have h4 := Int.mul_nonneg (show 0 ≤ a by omega) hi
  have heq : a*(2*M)=a*(m*(m+1)) := congrArg (fun x : Int => a*x) hM
  have hpoly : (a+1)*((m-1)*(m-a))-2*a*(M-i) = m*(m-(a*a+3*a+1))+a*(a+1)+2*(a*i) := by grind
  omega

theorem edge_equal_no_cross (m M a i j : Int)
    (ha : 0 < a) (hm : a*a+3*a+1 < m) (hm' : 1 < m) (hm'' : a < m)
    (hM : 2*M=m*(m+1)) (hi : 0 ≤ i ∧ i ≤ m) :
    m * affine M (m-1) a i ≠ (m-1) * affine M m a j := by
  intro heq
  have h := edge_equal_difference m M a i j heq
  have hlow := edge_equal_lower m M a i hm' ha hM hi.2
  have hhigh := edge_equal_upper m M a i ha hm hM hi.1
  have hpos := Int.mul_pos (show 0 < m-1 by omega) (show 0 < m-a by omega)
  have hc : 2*(j-i) ≤ a ∨ a+1 ≤ 2*(j-i) := by omega
  rcases hc with hleft | hright
  · have hh := Int.mul_le_mul_of_nonneg_left hleft (show 0 ≤ (m-1)*(m-a) by omega)
    grind
  · have hh := Int.mul_le_mul_of_nonneg_left hright (show 0 ≤ (m-1)*(m-a) by omega)
    grind

-- Cleared-denominator cross-side equality in a decorated edge attachment.
def attachP (n C a b : Int) : Int := n*(a*(n-1)-b*(n+C))-(n-1-b)*(n+C)

theorem attach_identity (n C a b M H Q i j : Int)
    (h : Q*((n+C-a)*(n-1)*i-(n-1-b)*(n+C)*j) +
          (a*(n-1)-b*(n+C))*(Q*M+n*H)-H*(n-1-b)*(n+C)=0) :
    Q*((n+C-a)*(n-1)*i-(n-1-b)*(n+C)*j+(a*(n-1)-b*(n+C))*M)+
        H*attachP n C a b=0 := by
  unfold attachP
  grind

-- Polynomial remainder at n=0, with explicit integer quotient.
theorem attach_remainder (p k C a b : Int) :
    attachP (p*k) C a b = (b+1)*C +
      p*(k*((a-b-1)*(p*k)-a-b*C-C+1+b)) := by
  unfold attachP
  grind

-- Any p-divisible Q and n make a cross collision impossible whenever
-- H*(b+1)*C is nonzero modulo p. This uses precisely the cleared equation.
theorem attach_no_cross (p k l C a b H Z : Int)
    (hnz : H*(b+1)*C % p ≠ 0) :
    (p*l)*Z+H*attachP (p*k) C a b ≠ 0 := by
  intro heq
  rw [attach_remainder] at heq
  have hh : H*(b+1)*C = p*(-l*Z-H*(k*((a-b-1)*(p*k)-a-b*C-C+1+b))) := by grind
  apply hnz
  rw [hh]
  exact Int.emod_eq_zero_of_dvd (Int.dvd_mul_right _ _)

#print axioms affine_strict
#print axioms edge_difference
#print axioms edge_gap_two
#print axioms edge_gap_one
#print axioms edge_equal_lower
#print axioms edge_equal_difference
#print axioms edge_equal_upper
#print axioms edge_equal_no_cross
#print axioms attach_identity
#print axioms attach_remainder
#print axioms attach_no_cross
end Palette38
