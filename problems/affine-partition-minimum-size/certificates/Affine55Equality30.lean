import Std

/- Arithmetic cores for the analytic equality theorem in AG(5,5).
   All variables are natural counts; affine incidence and closure bridges
   are proved in the companion manuscript. No native reflection. -/
namespace Affine55Equality30

theorem equality_profile (A B C S T s : Nat)
    (vol : 125*A + 25*B + 5*C + S = 3125)
    (size : A+B+C+S = 61) (tail : 5*C+S=25*T)
    (hs : S=5*s) (ha : A<=20) (small : s=0 ∨ 3<=s) :
    (s=0 ∧ A=16+T ∧ C=5*T ∧ T<=4) ∨
    (A=20 ∧ T=1 ∧ s=3 ∧ C=2 ∧ S=15) := by
  omega

theorem strict_gap (R : Nat) (Rmod : R % 4 = 1) (h : 61 < R) : 65 <= R := by
  omega

-- A residual weight-one line needs >=21 total weight. For weights 2,3,4,
-- each incident sum on a weight-four line is >=10; a weight-two line
-- with any incident sum >=10 needs >=22 total weight.
theorem mod5_weight_one (M : Nat) (h : 1+5*4<=M) : 21<=M := by omega
theorem mod5_weight_four (M : Nat) (h : 4+5*6<=M) : 20<M := by omega
theorem mod5_weight_two_bad (M : Nat) (h : 2+4*3+8<=M) : 20<M := by omega
theorem mod5_weight_three_bad (M : Nat) (h : 3+4*2+12<=M) : 20<M := by omega
theorem mod5_five_each (x y M : Nat) (hx : 5<=x) (hy : 5<=y)
    (hM : 2*x+3*y<=M) : 20<M := by omega

-- For a unique weight-one line, D_out is deficit outside that line.
-- x and y count the weight-two and weight-three lines, respectively.
-- Each such line has at least four points outside the weight-one line.
theorem one_unit_d5 (M x y D_out : Nat)
    (hm : 16<=M ∧ M<=18) (mass : 1+2*x+3*y=M)
    (hd : D_out+16<=M)
    (h2 : x*(4-y)<=2*D_out) (h3 : y*(4-x)<=D_out) :
    M=18 ∧ x=4 ∧ y=3 ∧ D_out=2 := by
  have hy : y=0 ∨ y=1 ∨ y=2 ∨ y=3 ∨ y=4 ∨ y=5 := by omega
  rcases hy with h|h|h|h|h|h <;> subst y <;>
    simp at h2 h3 <;> omega

theorem two_unit_d5 (M x y D_out : Nat)
    (hm : 17<=M ∧ M<=18) (mass : 2+2*x+3*y=M)
    (hd : D_out+34<=2*M)
    (h2 : x*(3-y)<=2*D_out) (h3 : y*(3-x)<=D_out) :
    M=17 ∧ x=3 ∧ y=3 ∧ D_out=0 := by
  have hy : y=0 ∨ y=1 ∨ y=2 ∨ y=3 ∨ y=4 ∨ y=5 := by omega
  rcases hy with h|h|h|h|h|h <;> subst y <;>
    simp at h2 h3 <;> omega

theorem one_unit_d10 (M x y D_out : Nat)
    (hm : 11<=M ∧ M<=13) (mass : 1+2*x+3*y=M)
    (hd : D_out+11<=M)
    (h2 : x*(4-y)<=2*D_out) (h3 : y*(4-x)<=D_out) : False := by
  have hy : y=0 ∨ y=1 ∨ y=2 ∨ y=3 ∨ y=4 := by omega
  rcases hy with h|h|h|h|h <;> subst y <;>
    simp at h2 h3 <;> omega

-- Without unit weights, all weights in a nonisolated component are 2,3.
-- a,b: exclusive points of weight 2,3; e: 2+2; z: 2+3.
theorem no_unit_d5 (x y a b e z : Nat)
    (mass : 2*x+3*y<=18) (num : 2<=x+y)
    (d : 3*a+2*b+e=5) (hx : 5*x=a+2*e+z) (hy : 5*y=b+z)
    (he : 2*e<=x*(x-1)) (hz : z<=x*y) : False := by
  have hxs : x=0 ∨ x=1 ∨ x=2 ∨ x=3 ∨ x=4 ∨ x=5 ∨ x=6 ∨ x=7 ∨ x=8 ∨ x=9 := by omega
  rcases hxs with h|h|h|h|h|h|h|h|h|h <;> subst x <;>
    simp at he hz <;> omega

theorem no_unit_d10 (x y a b e z : Nat)
    (mass : 2*x+3*y<=13) (num : 2<=x+y)
    (d : 3*a+2*b+e=10) (hx : 5*x=a+2*e+z) (hy : 5*y=b+z)
    (he : 2*e<=x*(x-1)) (hz : z<=x*y) :
    x=5 ∧ y=1 ∧ a=0 ∧ b=0 ∧ e=10 ∧ z=5 := by
  have hxs : x=0 ∨ x=1 ∨ x=2 ∨ x=3 ∨ x=4 ∨ x=5 ∨ x=6 := by omega
  rcases hxs with h|h|h|h|h|h|h <;> subst x <;>
    simp at he hz <;> omega

-- Two nonisolated components cannot fit at the size-61 tail profiles.
def minSupport (d : Nat) : Nat :=
  if d=0 then 21 else if d=1 then 20 else if d=2 then 16 else if d=3 then 14 else 9

theorem two_components (T d e n m : Nat)
    (ht : 1<=T ∧ T<=4) (hd : d+e<=T)
    (hn : minSupport d<=n) (hm : minSupport e<=m) :
    45 < 5*T+n+m := by
  unfold minSupport at hn hm
  split at hn <;> split at hm <;> try omega
  all_goals (repeat' first | split at hn | split at hm) <;> omega

theorem same_projection_correction (T k u z : Nat)
    (ht : T<=4) (hk : 2<=k ∧ k<=T)
    (budget : (5-k)*u + 4*k*z <= 5*(T-k)) :
    5*k + (5-k)*(u+z)<=20 := by
  have hk' : k=2 ∨ k=3 ∨ k=4 := by omega
  rcases hk' with h|h|h <;> subst k <;> simp at budget ⊢ <;> omega

-- Bad positive components at T=4; d is their deficit in units of five.
theorem three_positive_d2 (n : Nat) (h : 16<=n) : 25 < n+5+5 := by omega
theorem isolated_three (T u : Nat) (ht : T=4) (hu : u<=1) : 5 < 2*(T-u) := by omega

#print axioms equality_profile
#print axioms strict_gap
#print axioms mod5_weight_one
#print axioms mod5_weight_four
#print axioms mod5_weight_two_bad
#print axioms mod5_weight_three_bad
#print axioms mod5_five_each
#print axioms one_unit_d5
#print axioms two_unit_d5
#print axioms one_unit_d10
#print axioms no_unit_d5
#print axioms no_unit_d10
#print axioms two_components
#print axioms same_projection_correction
#print axioms three_positive_d2
#print axioms isolated_three
end Affine55Equality30
