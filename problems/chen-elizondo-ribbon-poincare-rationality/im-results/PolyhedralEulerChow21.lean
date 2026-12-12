import Std

namespace PolyhedralEulerChow21

-- All numerical statements are over exact rational numbers. The same identities
-- and positivity arguments work in the real numerical divisor space.
def quad (N a b c : Rat) : Rat :=
  (5*N^2-22*N+25)*a^2 + (20*N^2-400*N+400)*(b^2+c^2) +
  2*(-N+100)*a*b + 2*(-N+100)*a*c + 800*b*c

private theorem sq_nonneg (a : Rat) : 0 ≤ a^2 := by
  have h : 0 ≤ a*a := by
    by_cases h : 0 ≤ a
    · exact Rat.mul_nonneg h h
    · have h' : 0 ≤ -a := by grind
      have hh := Rat.mul_nonneg h' h'
      grind
  grind

-- The matrix of N times the negative orthogonal intersection form.
theorem gram_lower (N a b c : Rat) (hN : 1000 ≤ N) :
    (19/20)*N^2*(5*a^2+20*b^2+20*c^2) ≤ quad N a b c := by
  have h1 : 0 ≤ N-100 := by grind
  have h2 : 0 ≤ N-400 := by grind
  have h3 : 0 ≤ N := by grind
  have ha := sq_nonneg a
  have hb := sq_nonneg b
  have hc := sq_nonneg c
  have hab := sq_nonneg (a-b)
  have hac := sq_nonneg (a-c)
  have hbc := sq_nonneg (b+c)
  have p1 := Rat.mul_nonneg h1 hab
  have p2 := Rat.mul_nonneg h1 hac
  have p3 := Rat.mul_nonneg h2 (by grind : 0 ≤ b^2+c^2)
  have p4 := Rat.mul_nonneg (by decide : (0:Rat) ≤ 400) hbc
  have p5 := Rat.mul_nonneg (by decide : (0:Rat) ≤ 100) (by grind : 0 ≤ a^2+b^2)
  have p6 := Rat.mul_nonneg (by decide : (0:Rat) ≤ 100) (by grind : 0 ≤ a^2+c^2)
  have p7 := Rat.mul_nonneg (by decide : (0:Rat) ≤ 25) ha
  have p8 := Rat.mul_nonneg (by decide : (0:Rat) ≤ 400) (by grind : 0 ≤ b^2+c^2)
  have r1 : 0 ≤ N/4-24 := by grind
  have r2 : 0 ≤ N-402 := by grind
  have p9 := Rat.mul_nonneg (Rat.mul_nonneg h3 r1) ha
  have p10 := Rat.mul_nonneg (Rat.mul_nonneg h3 r2) (by grind : 0 ≤ b^2+c^2)
  unfold quad
  grind

-- Weighted box estimate after scaling the solution of the Gram equations by N.
-- q is N times w^T M^{-1}w, where the lower-bound hypothesis follows from
-- gram_lower and the Gram equations. The conclusion is N D^2 >= 1/19.
theorem dual_positive (a b c x y z : Rat)
    (hx : -2 ≤ x) (hx' : x ≤ 2)
    (hy : -1 ≤ y) (hy' : y ≤ 1)
    (hz : -1 ≤ z) (hz' : z ≤ 1)
    (h : (19/20)*(5*a^2+20*b^2+20*c^2) ≤ a*x+b*y+c*z) :
    (1:Rat)/19 ≤ 1-(a*x+b*y+c*z) := by
  have p1 := sq_nonneg (19*a-4*x)
  have p2 := sq_nonneg (19*b-y)
  have p3 := sq_nonneg (19*c-z)
  have x2 := Rat.mul_nonneg (by grind : 0 ≤ 2-x) (by grind : 0 ≤ 2+x)
  have y2 := Rat.mul_nonneg (by grind : 0 ≤ 1-y) (by grind : 0 ≤ 1+y)
  have z2 := Rat.mul_nonneg (by grind : 0 ≤ 1-z) (by grind : 0 ≤ 1+z)
  grind

-- Adjunction and the literal additive Picard restrictions of the construction.
theorem adjunction_restriction (N : Int) : (5*N-22)-5*(N-4) = -2 := by omega

theorem cubic_jump (m n j0 j1 : Int) :
    -2*m-12*(j0+j1*m+n)=2*(-m)^3 ↔ 6*n=m^3-m-6*j1*m-6*j0 := by
  grind

-- The coefficient of u^j z^(Mj) selects exactly the affine Picard plane.
-- This is the scalar-coordinate equation, applied simultaneously to each
-- integral functional of the injective Picard lattice embedding.
theorem diagonal_index (M j m n d d0 d1 d2 : Int) (hj : j=1+m+n) :
    d+(M-d0)+m*(M-d1)+n*(M-d2)=M*j ↔ d=d0+m*d1+n*d2 := by
  grind

-- Literal support of the shifted cubic after the diagonal specialization.
-- No choice of the large positive padding integers changes this obstruction.
def jump (j0 j1 k : Int) : Prop := ∃ m n : Int,
  0 ≤ m ∧ 0 ≤ n ∧ k=m+n ∧ 6*n=m^3-m-6*j1*m-6*j0

def f (j0 j1 m : Int) : Int := m^3+(5-6*j1)*m-6*j0

theorem support_exponent (j0 j1 k m n : Int)
    (hk : k=m+n) (hn : 6*n=m^3-m-6*j1*m-6*j0) :
    6*k=f j0 j1 m := by unfold f; grind

theorem exponent_difference (j0 j1 m t : Int) :
    f j0 j1 m-f j0 j1 t=(m-t)*(m^2+m*t+t^2+5-6*j1) := by
  unfold f
  grind

theorem shifted_no_eventual_zero_propagation (j0 j1 width threshold : Int)
    (hj0 : 0 ≤ j0) (hj1 : 0 ≤ j1) (hw : 0 ≤ width) (ht : 0 ≤ threshold)
    (propagate : ∀ k ≥ threshold,
      (∀ l, k-width ≤ l → l < k → ¬ jump j0 j1 l) → ¬ jump j0 j1 k) : False := by
  let r := width+threshold+j0+j1+1
  let m := 6*r
  let n := 36*r^3-r-6*j1*r-j0
  let k := m+n
  have hr : 1 ≤ r := by unfold r; omega
  have hrw : width ≤ r := by unfold r; omega
  have hrt : threshold ≤ r := by unfold r; omega
  have hr0 : j0 ≤ r := by unfold r; omega
  have hr1 : j1 ≤ r := by unfold r; omega
  have hrn : 0 ≤ r := by omega
  have hmul := Int.mul_le_mul_of_nonneg_right hr1 hrn
  have hrr := Int.mul_le_mul_of_nonneg_right hr hrn
  have hrr3 := Int.mul_le_mul_of_nonneg_right hr (Int.mul_nonneg hrn hrn)
  have hn : 0 ≤ n := by unfold n; grind
  have hm : 0 ≤ m := by unfold m; omega
  have h6n : 6*n=m^3-m-6*j1*m-6*j0 := by unfold n m; grind
  have hk : 6*k=f j0 j1 m := support_exponent j0 j1 k m n rfl h6n
  have hkt : threshold ≤ k := by unfold k m; omega
  have hsupport : jump j0 j1 k := ⟨m,n,hm,hn,rfl,h6n⟩
  apply propagate k hkt _ hsupport
  intro l hlw hl ⟨t,s,ht0,_,hls,hs⟩
  have h6l := support_exponent j0 j1 l t s hls hs
  have hd := exponent_difference j0 j1 m t
  have ht2 := Int.mul_nonneg ht0 ht0
  have hmt := Int.mul_nonneg hm ht0
  have hmsq : m^2+5-6*j1 ≥ 6*width+1 := by
    unfold m
    grind
  let B := m^2+m*t+t^2+5-6*j1
  have hB : 6*width+1 ≤ B := by unfold B; grind
  have hB0 : 0 ≤ B := by omega
  have hprod : 6*(k-l)=(m-t)*B := by unfold B; grind
  by_cases hmt' : m ≤ t
  · have hneg : m-t ≤ 0 := by omega
    have hnonpos := Int.mul_nonpos_of_nonpos_of_nonneg hneg hB0
    omega
  · have hpos : 1 ≤ m-t := by omega
    have hlarge := Int.mul_le_mul_of_nonneg_right hpos hB0
    omega

#print axioms gram_lower
#print axioms dual_positive
#print axioms adjunction_restriction
#print axioms cubic_jump
#print axioms diagonal_index
#print axioms support_exponent
#print axioms exponent_difference
#print axioms shifted_no_eventual_zero_propagation

end PolyhedralEulerChow21
