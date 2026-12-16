import Std

/-! Exact scalar certificates for the signed-permutation sextic threshold and
    two-sparse transitive moment lift. The real polynomial/group arguments are
    in the companion manuscript. No native_decide or custom axioms. -/
namespace SignedSexticAgent9

def factorial : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*factorial n

def choose (n k : Nat) : Nat :=
  if k ≤ n then factorial n / (factorial k * factorial (n-k)) else 0

def weight (N r : Nat) : Nat :=
  if r ≤ 7 then choose N r * choose (15-N) (7-r) else 0

def moment (N j : Nat) : Nat :=
  ((List.range (N+1)).map fun r => weight N r *
    (if j=0 then 1 else if j=1 then r else r*(r-1))).sum

-- Hypergeometric draw: choose 7 among 15, with N marked slots. Exact
-- unnormalized mass, first moment, and second falling factorial moment.
set_option maxRecDepth 10000 in
set_option maxHeartbeats 10000000 in
theorem hypergeomMoments : ∀ N : Fin 16,
    moment N.val 0 = 6435 ∧
    15 * moment N.val 1 = 7*N.val*6435 ∧
    5 * moment N.val 2 = N.val*(N.val-1)*6435 := by
  decide

-- The endpoint of the fourth-degree Laplacian: evaluation on a single
-- coordinate. The coefficient conventions count ordered pairs and unordered
-- triples. This form makes the nonnegative decomposition explicit.
theorem axisIdentity (N a b : Rat) :
    30*a+2*N*b = 2*(15-N)*a+2*N*(a+b) := by grind

theorem axisNonneg (N a b : Rat) (hN : 0 ≤ N) (h15 : N ≤ 15)
    (ha : 0 ≤ a) (hab : 0 ≤ a+b) : 0 ≤ 30*a+2*N*b := by
  rw [axisIdentity]
  exact Rat.add_nonneg (Rat.mul_nonneg (by grind) ha)
    (Rat.mul_nonneg (by grind) hab)

theorem axisPositive (N a b : Rat) (hN : 0 ≤ N) (h15 : N ≤ 15)
    (ha : 0 < a) (hab : 0 < a+b) : 0 < 30*a+2*N*b := by
  rw [axisIdentity]
  by_cases hn : N=0
  · have hp := Rat.mul_pos (show (0:Rat)<30 by decide) ha
    grind
  · have h1 := Rat.mul_nonneg (show 0 ≤ 2*(15-N) by grind) (Rat.le_of_lt ha)
    have h2 := Rat.mul_pos (show 0 < 2*N by grind) hab
    grind

-- Moment matching for the all-equal endpoint. M0,M1,M2 are the
-- unnormalized exact masses and falling moments in hypergeomMoments.
theorem uniformIdentity (N a b c M0 M1 M2 : Rat)
    (h0 : M0=6435) (h1 : 15*M1=7*N*6435)
    (h2 : 5*M2=N*(N-1)*6435) :
    30*(a*M0+b*M1+c*M2/6) =
      6435*(30*a+14*N*b+N*(N-1)*c) := by grind

-- Positive sums of endpoint evaluations imply positivity of the entire
-- linear quartic ratio. This uses precisely the interval [1/m,1] after
-- clearing denominators in the normalized p4/p2^2 variable.
theorem affineEndpoint (u v t : Rat) (ht0 : 0 ≤ t) (ht1 : t ≤ 1)
    (hu : 0 ≤ u) (hv : 0 ≤ v) : 0 ≤ (1-t)*u+t*v := by
  exact Rat.add_nonneg (Rat.mul_nonneg (by grind) hu) (Rat.mul_nonneg ht0 hv)

theorem affineEndpointPositive (u v t : Rat) (ht0 : 0 ≤ t) (ht1 : t ≤ 1)
    (hu : 0 < u) (hv : 0 < v) : 0 < (1-t)*u+t*v := by
  by_cases hz : t=0
  · grind
  · have h1 := Rat.mul_nonneg (show 0 ≤ 1-t by grind) (Rat.le_of_lt hu)
    have h2 := Rat.mul_pos (show 0 < t by grind) hv
    grind

-- Coefficientwise moment lift from two independent weighted edges, with
-- coincident edge pairs removed. p is the endpoint marginal, R the common
-- offdiagonal row sum, M the normalized quartic moment for one pair, q the
-- edge selection probability. W is the scaling of the remaining atoms.
-- The equations avoid division and are exactly the analytic construction.
theorem edgePairResidual (p R M q W m : Rat)
    (hp : p*m=2) (hq : R*q=p*M) (hw : 30*p^2*W=R) :
    R*(1+6*M-15*W*(2*p^2+(2+4*p)*q-8*q^2)) =
      R*(1-R+(4-m/2)*M)+4*M^2 := by
  grind

-- Nonnegative residual for a degree-d regular pair orbit, including
-- unequal magnitudes (0<=R<=1). Here d*M=R.
theorem edgeResidualNonneg (m d R M : Rat)
    (hd : 0 < d) (hR0 : 0 ≤ R) (hR1 : R ≤ 1) (hM : 0 ≤ M)
    (hm : m*d ≤ 8*d+8) (h : d*M=R) :
    0 ≤ R*(1-R+(4-m/2)*M)+4*M^2 := by
  have h1 : 0 ≤ R*(1-R) := Rat.mul_nonneg hR0 (by grind)
  have h2 : 0 ≤ 4*d+4-m*d/2 := by grind
  have h3 := Rat.mul_nonneg h2 (Rat.mul_nonneg hM hM)
  have he : R*(1-R+(4-m/2)*M)+4*M^2 =
      R*(1-R)+(4*d+4-m*d/2)*M^2 := by grind
  rw [he]
  have h4 : 0 ≤ (4*d+4-m*d/2)*M^2 := by grind
  exact Rat.add_nonneg h1 h4

-- Remaining diagonal mass after matching all off-diagonal second/third
-- moments. This formula includes the coincident-edge deletion terms S;
-- they cancel exactly when the residual pair atoms are added.
theorem edgeDiagonalIdentity (m R p S W : Rat)
    (hp : p*m=2) (hw : 30*p^2*W=R) :
    15*(1-W*(2*p+6*p^2-8*S) -
      ((m-1)+6*R)/15 + W*(2*p^2*(m-1)+(2+4*p)*p-8*S)) =
      16-m+(m-8)*R := by grind

theorem edgeDiagonalNonneg (m R : Rat) (hm0 : 0 ≤ m) (hm16 : m ≤ 16)
    (hR0 : 0 ≤ R) (hR1 : R ≤ 1) : 0 ≤ 16-m+(m-8)*R := by
  have h : 16-m+(m-8)*R = (16-m)*(1-R)+8*R := by grind
  rw [h]
  exact Rat.add_nonneg (Rat.mul_nonneg (by grind) (by grind))
    (Rat.mul_nonneg (by decide) hR0)

#print axioms hypergeomMoments
#print axioms axisIdentity
#print axioms axisNonneg
#print axioms axisPositive
#print axioms uniformIdentity
#print axioms affineEndpoint
#print axioms affineEndpointPositive
#print axioms edgePairResidual
#print axioms edgeResidualNonneg
#print axioms edgeDiagonalIdentity
#print axioms edgeDiagonalNonneg
end SignedSexticAgent9
