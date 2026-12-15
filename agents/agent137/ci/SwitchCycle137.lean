import Std
namespace SwitchCycle137

-- Algebraic spectral gap test: d = a+b-c, d^2 >= a^2+b^2.
-- Integer theorem also proves the rational form by clearing positive denominators.
def sq (x : Int) : Int := x*x

theorem sq_nonneg (x : Int) : 0 ≤ sq x := by
  unfold sq
  by_cases h : 0 ≤ x
  · exact Int.mul_nonneg h h
  · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)

theorem complex_block_identity (a b d x y v w : Int) :
    d*(d*(sq x+sq y+sq v+sq w)-2*(a*(x*v+y*w)+b*(y*v-x*w))) =
    sq (d*v-a*x-b*y)+sq (d*w-a*y+b*x)+(sq d-sq a-sq b)*(sq x+sq y) := by
  unfold sq
  grind

theorem complex_block (a b d x y v w : Int) (hd : 0 < d)
    (hs : sq a+sq b ≤ sq d) :
    0 ≤ d*(sq x+sq y+sq v+sq w)-2*(a*(x*v+y*w)+b*(y*v-x*w)) := by
  have h1 := sq_nonneg (d*v-a*x-b*y)
  have h2 := sq_nonneg (d*w-a*y+b*x)
  have h3 := Int.mul_nonneg (show 0 ≤ sq d-sq a-sq b by omega)
    (Int.add_nonneg (sq_nonneg x) (sq_nonneg y))
  have hh : 0 ≤ d*(d*(sq x+sq y+sq v+sq w)-2*(a*(x*v+y*w)+b*(y*v-x*w))) := by
    rw [complex_block_identity]
    omega
  by_cases hn : 0 ≤ d*(sq x+sq y+sq v+sq w)-2*(a*(x*v+y*w)+b*(y*v-x*w))
  · exact hn
  · have hhneg := Int.mul_neg_of_pos_of_neg hd (show d*(sq x+sq y+sq v+sq w)-2*(a*(x*v+y*w)+b*(y*v-x*w)) < 0 by omega)
    omega

theorem real_block_identity (a b d x v : Int) :
    d*(d*(sq x+sq v)-2*(a-b)*x*v) =
    sq (d*v-(a-b)*x)+(sq d-sq (a-b))*sq x := by
  unfold sq
  grind

theorem real_block (a b d x v : Int) (ha : 0 ≤ a) (hb : 0 ≤ b)
    (hd : 0 < d) (hs : sq a+sq b ≤ sq d) :
    0 ≤ d*(sq x+sq v)-2*(a-b)*x*v := by
  have h0 := Int.mul_nonneg ha hb
  have hi : sq (a-b) = sq a+sq b-2*a*b := by unfold sq; grind
  have h1 := sq_nonneg (d*v-(a-b)*x)
  have h2 := Int.mul_nonneg (show 0 ≤ sq d-sq (a-b) by rw [hi]; grind) (sq_nonneg x)
  have hh : 0 ≤ d*(d*(sq x+sq v)-2*(a-b)*x*v) := by rw [real_block_identity]; omega
  by_cases hn : 0 ≤ d*(sq x+sq v)-2*(a-b)*x*v
  · exact hn
  · have hhneg := Int.mul_neg_of_pos_of_neg hd (show d*(sq x+sq v)-2*(a-b)*x*v < 0 by omega)
    omega

def norm8 (u0 v0 u1 v1 u2 v2 u3 v3 : Int) := sq u0+sq v0+sq u1+sq v1+sq u2+sq v2+sq u3+sq v3

def energy (a b u0 v0 u1 v1 u2 v2 u3 v3 : Int) :=
    a*(sq (u0-v0)+sq (u1-v1)+sq (u2-v2)+sq (u3-v3))+
    b*(sq (v0-u1)+sq (v1-u2)+sq (v2-u3)+sq (v3-u0))

theorem fourier_decomposition (a b c u0 v0 u1 v1 u2 v2 u3 v3 : Int) :
    4*(energy a b u0 v0 u1 v1 u2 v2 u3 v3-c*norm8 u0 v0 u1 v1 u2 v2 u3 v3) =
    let d := a+b-c
    let U := u0+u1+u2+u3
    let V := v0+v1+v2+v3
    let X := u0-u1+u2-u3
    let Y := v0-v1+v2-v3
    let x := u0-u2
    let y := u1-u3
    let v := v0-v2
    let w := v1-v3
    d*(sq U+sq V)-2*(a+b)*U*V +
    (d*(sq X+sq Y)-2*(a-b)*X*Y)+
    2*(d*(sq x+sq y+sq v+sq w)-2*(a*(x*v+y*w)+b*(y*v-x*w))) := by
  unfold energy norm8 sq
  dsimp only
  grind

-- Complete alternating-cycle inequality for centered integer data.
-- This is the exact polynomial spectral-gap certificate used by the local boxes.
theorem alternating_cycle (a b c u0 v0 u1 v1 u2 v2 u3 v3 : Int)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hd : 0 < a+b-c)
    (hs : sq a+sq b ≤ sq (a+b-c))
    (hmean : u0+v0+u1+v1+u2+v2+u3+v3=0) :
    c*norm8 u0 v0 u1 v1 u2 v2 u3 v3 ≤ energy a b u0 v0 u1 v1 u2 v2 u3 v3 := by
  have hr := real_block a b (a+b-c) (u0-u1+u2-u3) (v0-v1+v2-v3) ha hb hd hs
  have hc := complex_block a b (a+b-c) (u0-u2) (u1-u3) (v0-v2) (v1-v3) hd hs
  have hm : v0+v1+v2+v3 = -(u0+u1+u2+u3) := by omega
  have hconst : 0 ≤ (a+b-c)*(sq (u0+u1+u2+u3)+sq (v0+v1+v2+v3))-2*(a+b)*(u0+u1+u2+u3)*(v0+v1+v2+v3) := by
    rw [hm]
    have hp := Int.mul_nonneg (show 0 ≤ a+b-c by omega) (Int.add_nonneg (sq_nonneg (u0+u1+u2+u3)) (sq_nonneg (-(u0+u1+u2+u3))))
    have hq := Int.mul_nonneg (show 0 ≤ 2*(a+b) by omega) (sq_nonneg (u0+u1+u2+u3))
    unfold sq at hp hq ⊢
    grind
  have h := fourier_decomposition a b c u0 v0 u1 v1 u2 v2 u3 v3
  dsimp only at h
  omega

-- Rational comparisons used by the small-mean analytic branch.
theorem near_square_constants :
    (6*2048*16 : Nat) > 9216*17 ∧
    (7*272 : Nat) < 2048 ∧
    (441*7 : Nat) < 124*25 ∧
    (384+3+512+32 : Nat) < 960 ∧
    (50*15*21*5 : Nat) > 4*121*16*2*5 ∧
    (41*121 : Nat) > 50*48 ∧
    (647*647 : Nat) > 640*640+32*32 := by decide

#print axioms complex_block_identity
#print axioms complex_block
#print axioms real_block_identity
#print axioms real_block
#print axioms fourier_decomposition
#print axioms alternating_cycle
#print axioms near_square_constants
end SwitchCycle137
