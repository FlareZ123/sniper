import Lean
open Lean.Grind

/-! Scalar identities supporting the field-uniform planar Walsh-mode gate. -/
namespace PlaneWalsh78

theorem diagonal_two_active_difference {K : Type} [Field K]
    (P Q t s : K)
    (h0 : (1-t*t)*(P-Q)=1)
    (h1 : (1-s*s)*(P+Q)=1)
    (h2 : s*(1-t*t)*(P+Q)=0)
    (h3 : t*(1-s*s)*(P-Q)=0) : t=0 ∧ s=0 := by
  constructor <;> grind

theorem mean_scale {K : Type} [Field K] (n : K)
    (h : n*n+1=2*n) : n=1 := by
  have h' : (n-1)*(n-1)=0 := by grind
  grind

theorem coefficients_opposite {K : Type} [Field K]
    (b a r : K) (h1 : b=r*a) (h2 : a=r*b) :
    b=0 ∨ r*r=1 := by
  have h : b*(1-r*r)=0 := by grind
  grind

theorem group_mean_zero {K : Type} [Field K]
    (p r : K) (h2 : (2:K)≠0)
    (h1 : p*(1+r)*(1+r)*(1-r)=1)
    (h3 : p*(1-r)*(1-r)*(1+r)=1) : r=0 := by
  have hp : p*(1+r)*(1-r) ≠ 0 := by grind
  have h : p*(1+r)*(1-r)*(2*r)=0 := by grind
  grind

theorem diagonal_last_cross {K : Type} [Field K]
    (q t1 t2 g : K) (hn : t1 ≠ 0)
    (h1 : t1+q*t2=1) (h3 : t2+q*t1=0)
    (h6 : t1*t1=4*g*g) (h7 : t2*t2=4*g*g) : False := by
  have hq : q*q ≠ 1 := by grind
  have h : (q*q-1)*t1*t1=0 := by grind
  grind

theorem zero_mode_diagonal {K : Type} [Field K]
    (p q t0 t1 t2 t3 : K)
    (h0 : t1+q*t2=1) (h1 : t0+q*t3=0)
    (h2 : p+t3+q*t0=0) (h3 : t2+q*t1=0) :
    (1-q*q)*t1=1 ∧ (1-q*q)*t2= -q ∧
    (1-q*q)*t3= -p ∧ (1-q*q)*t0=p*q := by
  constructor
  · grind
  constructor
  · grind
  constructor <;> grind

theorem rank_one_block_zero_t3 {K : Type} [Field K]
    (a b t0 t3 gamma : K)
    (h0 : a*b=0) (h1 : gamma=a*t0) (h2 : t3=b*gamma) :
    t3=0 := by grind

theorem rank_one_block_nonzero_q {K : Type} [Field K]
    (a c d t1 t2 : K) (h1 : t1≠0) (h2 : t2≠0)
    (hd : c*d=t1*t2) (ha : d*a=0) : a=0 := by
  have hn : d≠0 := by grind
  grind

-- The q=0 mismatched left/right block case forces gamma to be
-- both zero and minus a nonzero entry.
theorem mismatched_block {K : Type} [Field K]
    (p a b gamma : K) (ha : a≠0) (hb : b=0)
    (hg : gamma=0) (h : gamma= -a-p*b) : False := by
  grind

#print axioms diagonal_two_active_difference
#print axioms mean_scale
#print axioms coefficients_opposite
#print axioms group_mean_zero
#print axioms diagonal_last_cross
#print axioms zero_mode_diagonal
#print axioms rank_one_block_zero_t3
#print axioms rank_one_block_nonzero_q
#print axioms mismatched_block

end PlaneWalsh78
