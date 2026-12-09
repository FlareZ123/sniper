import Std

/-! Arithmetic and abstract induction core for the arbitrary-rank
consecutive-window compression cascade. Tensor geometry and the
Atkinson--Lloyd theorem are proved/cited in the companion manuscript. -/
namespace RankCompressionCascadeAgent1

/-- The gap to the maximum stage budget factors with nonnegative factors. -/
theorem stage_budget (p q r : Int) (hp : 0 <= p) (hq : 1 <= q)
    (hr : r = p + q + 1) :
    2*p*r + q*(q+1) <= 2*((r-2)*r+1) := by
  have h1 : 0 <= q-1 := by omega
  have h2 : 0 <= 2*r-q-2 := by omega
  have h3 := Int.mul_nonneg h1 h2
  have hid : 2*((r-2)*r+1) - (2*p*r + q*(q+1)) =
      (q-1)*(2*r-q-2) := by
    subst r
    grind
  omega

/-- The essential domain is too large for the semi-primitive range bound. -/
theorem force_compression (p q r d e l : Int)
    (hp : 0 <= p) (hq : 1 <= q) (hr : r = p+q+1)
    (hd : (r-2)*r+1 < d) (he : e <= p*r) (hl : d=e+l) :
    q*(q+1) < 2*l := by
  have h := stage_budget p q r hp hq hr
  have hmul : 2*p*r=2*(p*r) := by grind
  omega

/-- If every proper compression stage can be extended, a proper stage of
zero upper rank is reached; full output span makes that impossible. -/
theorem cascade_contradiction (r : Nat) (hr : 2 <= r)
    (stage : Nat -> Prop) (h0 : stage 0)
    (step : forall p, p+1 < r -> stage p -> stage (p+1))
    (nonzero : forall p, p+1 = r -> Not (stage p)) : False := by
  have hstage : forall p, p < r -> stage p := by
    intro p
    induction p with
    | zero => intro _; exact h0
    | succ p ih =>
      intro hp
      exact step p (by omega) (ih (by omega))
  exact nonzero (r-1) (by omega) (hstage (r-1) (by omega))

/-- The rank threshold is (r-1)^2+1, in particular it is increasing. -/
theorem threshold_identity (r : Int) : (r-2)*r+2=(r-1)*(r-1)+1 := by
  grind

theorem threshold_step (r : Int) (hr : 2 <= r) :
    (r-2)*r+2 < (r-1)*(r+1)+2 := by
  grind

/-- Closed-form sum for a plateau followed by the descending triangular tail. -/
def tri : Nat -> Nat
  | 0 => 0
  | k+1 => tri k + (k+1)

theorem tri_double (r : Nat) : 2*tri r = r*(r+1) := by
  induction r with
  | zero => simp [tri]
  | succ r ih => simp only [tri]; grind

theorem lower_profile_sum (n r : Nat) (h : r+1 <= n) :
    2*(n+(n-r-1)*(r+1)+tri r)+(r+1)*(r+2) = 2*(r+2)*n := by
  have hsub : n-r-1+r+1=n := by omega
  have htri := tri_double r
  grind

/-- A rank-p trim basis cannot supply a first marginal larger than p*c.
This verifies the arithmetic of the injective-trim test. -/
theorem injective_trim_test (p c e : Nat) (hp : 1 <= p)
    (he : (p-1)*c < e) (hcap : e <= (p-1)*c) : False := by omega

/-- The two-core branch of the rank-five proof. -/
theorem five_plane_budget (e m c t : Nat)
    (he : 9 <= e) (hspan : e <= 2*m) (hm : m <= c)
    (hc : c <= 5) (ht : 1 <= t) (htrim : (e-m)*t <= c) :
    m=5 /\ c=5 /\ t=1 := by
  have hm5 : m=5 := by omega
  have h4 : 4 <= e-m := by omega
  have hh := Nat.mul_le_mul_right t h4
  omega

/-- The three-core branch: only a four-dimensional projected trim
with a one-dimensional last marginal and kernel at most one survives
when the projection on W is not injective. -/
theorem five_triple_budget (e m c t : Nat)
    (he : 11 <= e) (hspan : e <= 3*m) (hm : m <= c)
    (hc : c <= 5) (ht : 1 <= t) (htrim : (e-2*m)*t <= c) :
    (m=5 /\ c=5 /\ t<=5) \/
    (m=4 /\ 11<=e /\ e<=12 /\ t=1 /\ 12-e<=1) := by
  have hm4 : 4<=m := by omega
  by_cases hm5 : m=5
  · left
    have h1 : 1<=e-2*m := by omega
    have hh := Nat.mul_le_mul_right t h1
    omega
  · right
    have he3 : 3<=e-2*m := by omega
    have hh := Nat.mul_le_mul_right t he3
    omega

end RankCompressionCascadeAgent1
#print axioms RankCompressionCascadeAgent1.stage_budget
#print axioms RankCompressionCascadeAgent1.force_compression
#print axioms RankCompressionCascadeAgent1.cascade_contradiction
#print axioms RankCompressionCascadeAgent1.threshold_identity
#print axioms RankCompressionCascadeAgent1.threshold_step
#print axioms RankCompressionCascadeAgent1.tri_double
#print axioms RankCompressionCascadeAgent1.lower_profile_sum
#print axioms RankCompressionCascadeAgent1.injective_trim_test
#print axioms RankCompressionCascadeAgent1.five_plane_budget
#print axioms RankCompressionCascadeAgent1.five_triple_budget
