import Std

/-! Algebraic checks accompanying the all-height cubic-cylinder exclusion.
    No unproved axioms or real-analysis formalization is claimed. -/
namespace EarCubic40

-- Compare the constant and j-th homogeneous derivative coefficients.
theorem coefficient_rank_one (d0 dj S M t f0 fj : Rat)
    (h0 : d0*S=t*f0) (hj : dj*M=t*fj) :
    (dj*f0)*M=(d0*fj)*S := by
  calc
    (dj*f0)*M=(dj*M)*f0 := by grind
    _=(t*fj)*f0 := by rw [hj]
    _=(t*f0)*fj := by grind
    _=(d0*S)*fj := by rw [h0]
    _=(d0*fj)*S := by grind

theorem zero_contraction (d0 dj S M t f0 fj : Rat)
    (h0 : d0*S=t*f0) (hj : dj*M=t*fj)
    (hS : S=0) (hf : f0≠0) (hd : dj≠0) : M=0 := by
  have h := coefficient_rank_one d0 dj S M t f0 fj h0 hj
  rw [hS, Rat.mul_zero] at h
  have hm := Rat.mul_eq_zero.mp h
  rcases hm with he | hm
  · rcases Rat.mul_eq_zero.mp he with h | h
    · exact False.elim (hd h)
    · exact False.elim (hf h)
  · exact hm

-- The degree-two and degree-three selectors distinguish the signed Euler types.
def singletonIndicator (area w : Rat) : Rat := 1-area/2-w^2/2

theorem indicator_singleton : singletonIndicator 0 0 = 1 := by unfold singletonIndicator; grind
theorem indicator_join_pos : singletonIndicator 1 1 = 0 := by unfold singletonIndicator; grind
theorem indicator_join_neg : singletonIndicator 1 (-1) = 0 := by unfold singletonIndicator; grind
theorem indicator_diagonal : singletonIndicator 2 0 = 0 := by unfold singletonIndicator; grind

theorem isolated_tip_selector (a w : Rat) :
    (1-(0:Rat))*a=a ∧ (1-(1:Rat))*w=0 ∧ (1-(2:Rat))*0=0 := by
  constructor
  · grind
  · constructor <;> grind

-- For pair-sum variables, the common baseline cancels. An equal-sign pair
-- at its own tip contributes +x or -x beyond that baseline.
theorem balanced_pairs (x y z : Rat) (h : x+y+z=0) :
    2*x+y+z=x ∧ 0*x+y+z= -x := by grind

-- The all-straddling case chooses the largest tip's incoming diagonal.
theorem weighted_group (D s d : Rat) (h : s<d) :
    0 < (D-s)-(D-d) := by grind

theorem weighted_singleton (D s : Rat) (h : s<D) : 0<D-s := by grind

theorem weighted_erase (D s : Rat) : (D-s)-(D-D)=D-s := by grind

-- A general positive-sum certificate for the four-dimensional restriction:
-- q is positive in the u-plane off the origin, and phi is the even-power
-- evaluator. The two W coordinates are its independent tip evaluations.
theorem weighted_four_space (u1 u2 t1 t2 j a b : Rat) (q : Rat)
    (phi : Rat → Rat)
    (hq0 : 0 ≤ q)
    (hq : u1 ≠ 0 ∨ u2 ≠ 0 → 0 < q)
    (hj : u1=0 → u2=0 → j=0)
    (ha : 0<a) (hb : 0<b)
    (hphi : ∀ x, 0 ≤ phi x)
    (hstrict : ∀ x, x≠0 → 0<phi x)
    (hne : u1≠0 ∨ u2≠0 ∨ t1≠0 ∨ t2≠0) :
    0 < q + a*phi t1 + b*phi (j+t2) := by
  have h1 := Rat.mul_nonneg (Rat.le_of_lt ha) (hphi t1)
  have h2 := Rat.mul_nonneg (Rat.le_of_lt hb) (hphi (j+t2))
  by_cases hu1 : u1=0
  · by_cases hu2 : u2=0
    · have hJ := hj hu1 hu2
      by_cases ht : t1=0
      · have ht2 : t2≠0 := by grind
        have hs : j+t2≠0 := by grind
        have hp := Rat.mul_pos hb (hstrict (j+t2) hs)
        grind
      · have hp := Rat.mul_pos ha (hstrict t1 ht)
        grind
    · have hp := hq (Or.inr hu2)
      grind
  · have hp := hq (Or.inl hu1)
    grind

-- Fiber argument for a separated polynomial restricted to a hyperplane.
-- The scalar functions lA, lB are the restricted linear equations; only
-- surjectivity of a nonzero linear form is used to prove fiber constancy.
theorem separated_fibers {X Y : Type} (F : X → Rat) (G : Y → Rat)
    (lA : X → Rat) (lB : Y → Rat)
    (hA : ∀ t, ∃ a, lA a=t) (hB : ∀ t, ∃ b, lB b=t)
    (hzero : ∀ a b, lA a+lB b=0 → F a+G b=0) :
    (∀ a a', lA a=lA a' → F a=F a') ∧
    (∀ b b', lB b=lB b' → G b=G b') := by
  constructor
  · intro a a' h
    obtain ⟨b,hb⟩ := hB (-lA a)
    have h1 := hzero a b (by grind)
    have h2 := hzero a' b (by grind)
    grind
  · intro b b' h
    obtain ⟨a,ha⟩ := hA (-lB b)
    have h1 := hzero a b (by grind)
    have h2 := hzero a b' (by grind)
    grind

-- Two-dimensional nonzero rational linear forms are surjective.
theorem nonzero_linear_surjective (p q : Rat) (h : p≠0 ∨ q≠0) :
    ∀ t : Rat, ∃ x y : Rat, p*x+q*y=t := by
  intro t
  rcases h with hp | hq
  · refine ⟨t/p,0,?_⟩
    calc
      p*(t/p)+q*0 = (t/p)*p := by grind
      _ = t := Rat.div_mul_cancel hp
  · refine ⟨0,t/q,?_⟩
    calc
      p*0+q*(t/q) = (t/q)*q := by grind
      _ = t := Rat.div_mul_cancel hq

-- The (+,-) and (-,+) restrictions of a nonstraddling row pair separate
-- the x+y and x-y variable planes by an invertible linear change.
theorem split_variables (a b : Rat) :
    let x := (a+b)/2
    let y := (a-b)/2
    x+y=a ∧ x-y=b := by
  dsimp
  constructor <;> grind

-- At a zero of a nonzero linear form, its e-th power cannot be strictly
-- positive. This supplies the final rank contradiction once dependence on
-- that form has been obtained from fiber/gradient identities.
theorem pure_power_not_positive (F : Rat → Rat → Rat) (p q c : Rat) (e : Nat)
    (he : e>0) (hl : p≠0 ∨ q≠0)
    (hF : ∀ x y, F x y=c*(p*x+q*y)^e)
    (hpos : ∀ x y, x≠0 ∨ y≠0 → 0<F x y) : False := by
  have hn : q≠0 ∨ -p≠0 := by grind
  have h0 : p*q+q*(-p)=0 := by grind
  have hp := hpos q (-p) hn
  have hz := hF q (-p)
  rw [h0] at hz
  cases e with
  | zero => omega
  | succ e => simp [Rat.pow_succ] at hz; grind

#print axioms coefficient_rank_one
#print axioms zero_contraction
#print axioms indicator_singleton
#print axioms indicator_join_pos
#print axioms indicator_join_neg
#print axioms indicator_diagonal
#print axioms isolated_tip_selector
#print axioms balanced_pairs
#print axioms weighted_group
#print axioms weighted_singleton
#print axioms weighted_erase
#print axioms weighted_four_space
#print axioms separated_fibers
#print axioms nonzero_linear_surjective
#print axioms split_variables
#print axioms pure_power_not_positive
end EarCubic40
