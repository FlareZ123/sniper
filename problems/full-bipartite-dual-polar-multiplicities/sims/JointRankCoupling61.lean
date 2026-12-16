import Std

/- Finite scalar and induction kernel for the rank-growth coupling.
   The q-product generating-function and probability-law identification
   are proved in the accompanying manuscript, not assumed kernel results. -/
namespace JointRankCoupling61

theorem jointFactor (a x z y : Rat) :
    (1+a*x*z)*(1+a*x*y)-(1+a*x)*(1+a*x) =
      a*x*(z+y-2)+a*a*x*x*(z*y-1) := by grind

theorem conditionalFactor (a x z : Rat) :
    (1+a*x*z)-(1+a*x) = a*x*(z-1) := by grind

theorem dIdentity (a X c b e : Rat) (h : (1-X)*c = (1-a)*b+a*e) :
    c-b+a*(b-e)=X*c := by grind

theorem fluxFeasible (beta b c : Rat) (hb : 0 ≤ b) (hc : 0 ≤ c)
    (hs : b+c=beta) (hbeta : beta ≤ 1/3) :
    0 ≤ 1-2*b-c ∧ 1/3 ≤ 1-2*b-c ∧ b ≤ beta ∧ c ≤ beta := by grind

theorem betaBound (a x beta : Rat) (ha0 : 0 ≤ a) (ha : a ≤ 1/2)
    (hx0 : 0 ≤ x) (hx : x ≤ 1) (h : beta*(1+a*x)=a*x) : beta ≤ 1/3 := by
  have hax0 := Rat.mul_nonneg ha0 hx0
  have hax := Rat.mul_le_mul_of_nonneg_left hx ha0
  by_cases hb : beta ≤ 1/3
  · exact hb
  · have hb' : (1/3:Rat) < beta := by grind
    have hm := Rat.mul_lt_mul_of_pos_right hb' (by grind : 0 < 1+a*x)
    grind

theorem exactTailThreshold (Q a x : Rat) :
    Q*(1-a-a*x)-a*(1-Q*x)=Q-a*(1+Q) := by grind

theorem rankTwoObstruction (Q a : Rat) :
    Q*(1-2*a)-a*(1-Q)=Q-a*(1+Q) := by grind

/-- The nonnegative forcing induction, with arbitrary rank dependence.
    Together with the exact coefficient identity this proves every rank,
    rather than a bounded check of the first few recurrences. -/
theorem tailInduction (g beta gamma r delta : Nat → Rat)
    (hg : ∀ n, 0 ≤ g n) (hb : ∀ n, 0 ≤ beta n)
    (hc : ∀ n, 0 ≤ gamma n)
    (hbase : delta 0 = 2*beta 0*g 0)
    (hrec : ∀ n, delta (n+1)=2*beta (n+1)*g (n+1)-gamma (n+1)*delta n)
    (hgap : ∀ n, r n*g n ≤ g (n+1))
    (hbudget : ∀ n, gamma (n+1)*beta n ≤ beta (n+1)*r n) :
    ∀ n, 0 ≤ delta n ∧ delta n ≤ 2*beta n*g n := by
  intro n
  induction n with
  | zero =>
    have hp := Rat.mul_nonneg (hb 0) (hg 0)
    grind
  | succ n ih =>
    obtain ⟨hl,hu⟩ := ih
    have h1 := Rat.mul_le_mul_of_nonneg_left hu (hc (n+1))
    have h2 := Rat.mul_le_mul_of_nonneg_right (hbudget n) (hg n)
    have h3 := Rat.mul_le_mul_of_nonneg_left (hgap n) (hb (n+1))
    have h4 := Rat.mul_nonneg (hc (n+1)) hl
    have hh := hrec n
    grind

theorem martingaleStep (b x : Rat) :
    b*(x-1)+(1-2*b)*x+b*(x+1)=x := by grind

theorem jointIncrementMean (b c beta : Rat) (h : b+c=beta) :
    (1-2*b-c)+b+b+c=1 ∧ b+c=beta ∧ b-b=0 := by grind

#print axioms jointFactor
#print axioms conditionalFactor
#print axioms dIdentity
#print axioms fluxFeasible
#print axioms betaBound
#print axioms exactTailThreshold
#print axioms rankTwoObstruction
#print axioms tailInduction
#print axioms martingaleStep
#print axioms jointIncrementMean
end JointRankCoupling61
