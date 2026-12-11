import Std

namespace TailSpeed25

-- A weighted max at a plus vertex has independent child events conditional
-- on its mark. The minus event is no larger than the unshifted intersection.
theorem weighted_max_linear (p u a b m : Rat)
    (hp : 1/2 <= p) (hp1 : p <= 1) (hu : 0 <= u)
    (ha : u <= a) (hb : u <= b) (hm : m <= u*u) :
    p*(a+b-a*b)+(1-p)*m <= p*(a+b) := by
  have ha0 : 0 <= a := by grind
  have h1 := Rat.mul_le_mul_of_nonneg_right ha hu
  have h2 := Rat.mul_le_mul_of_nonneg_left hb ha0
  have h3 : u*u <= a*b := by grind
  have h4 := Rat.mul_le_mul_of_nonneg_left h3 (show 0 <= p by grind)
  have h5 := Rat.mul_le_mul_of_nonneg_left hm (show 0 <= 1-p by grind)
  have h6 := Rat.mul_le_mul_of_nonneg_right (show 1-p <= p by grind)
    (Rat.mul_nonneg hu hu)
  grind

-- The lower event polynomial is the exact OR/AND success mixture.
def phi (p u : Rat) := p*(2*u-u*u)+(1-p)*u*u

theorem phi_increment (p u : Rat) :
    phi p u-u = (2*p-1)*u*(1-u) := by grind [phi]

theorem phi_lower (p u : Rat) (hp : 1/2 <= p)
    (hu : 0 <= u) (hu1 : u <= 1) : u <= phi p u := by
  have h := Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= 2*p-1 by grind) hu)
    (show 0 <= 1-u by grind)
  grind [phi]

theorem phi_contraction (p q u : Rat) (hp : 1/2 <= p)
    (_hq : 0 <= q) (hqu : q <= u) (hu : u <= 1) :
    1-phi p u <= (1-(2*p-1)*q)*(1-u) := by
  have h1 := Rat.mul_le_mul_of_nonneg_left hqu (show 0 <= 2*p-1 by grind)
  have h2 := Rat.mul_le_mul_of_nonneg_right h1 (show 0 <= 1-u by grind)
  grind [phi]

-- If every step dominates the OR/AND update, its failures decrease
-- geometrically from any initial nonzero lower bound q.
theorem iterated_failure (p q : Rat) (hp : 1/2 <= p) (hp1 : p <= 1)
    (hq : 0 <= q) (hq1 : q <= 1)
    (U : Nat -> Rat) (h0 : q <= U 0) (hU : ∀ n, 0 <= U n ∧ U n <= 1)
    (hstep : ∀ n, phi p (U n) <= U (n+1)) :
    ∀ n, q <= U n ∧ 1-U n <= (1-q)*(1-(2*p-1)*q)^n := by
  have hdelta : 2*p-1 <= 1 := by grind
  have hmul := Rat.mul_le_mul_of_nonneg_right hdelta hq
  have hc : 0 <= 1-(2*p-1)*q := by grind
  intro n
  induction n with
  | zero => simp; grind
  | succ n ih =>
    have h1 := phi_lower p (U n) hp (hU n).1 (hU n).2
    have h2 := phi_contraction p q (U n) hp hq ih.1 (hU n).2
    have h3 := Rat.mul_le_mul_of_nonneg_left ih.2 hc
    have hs := hstep n
    rw [Rat.pow_succ]
    grind

-- A stronger exact scalar comparison: the logistic OR/AND update
-- dominates multiplication of the odds by 2p.
theorem odds_step (p u v : Rat) (hp : 1/2 <= p)
    (hu : 0 <= u) (hu1 : u <= 1) (hv : phi p u <= v) :
    2*p*u*(1-v) <= (1-u)*v := by
  have hdelta : 0 <= 2*p-1 := by grind
  have hd : 0 <= (2*p-1)*(2*p-1) := Rat.mul_nonneg hdelta hdelta
  have h1 := Rat.mul_nonneg (Rat.mul_nonneg hd (Rat.mul_nonneg hu hu)) (show 0 <= 1-u by grind)
  have hfactor : 0 <= 1-u+2*p*u := by
    have h := Rat.mul_nonneg (show 0 <= 2*p by grind) hu
    grind
  have h2 := Rat.mul_le_mul_of_nonneg_right hv hfactor
  have hid : phi p u * (1-u+2*p*u)-2*p*u = (2*p-1)*(2*p-1)*(u*u)*(1-u) := by grind [phi]
  have h3 : 2*p*u <= phi p u*(1-u+2*p*u) := by grind
  grind

theorem odds_iterate (p q : Rat) (hp : 1/2 <= p)
    (hq : 0 < q) (_hq1 : q <= 1)
    (U : Nat -> Rat) (h0 : q <= U 0) (hU : ∀ n, 0 <= U n ∧ U n <= 1)
    (hstep : ∀ n, phi p (U n) <= U (n+1)) :
    ∀ n, q <= U n ∧ (2*p)^n*q*(1-U n) <= (1-q)*U n := by
  intro n
  induction n with
  | zero => simp; grind
  | succ n ih =>
    have hb := phi_lower p (U n) hp (hU n).1 (hU n).2
    have hn := hstep n
    have hnext : q <= U (n+1) := by grind
    have hs := odds_step p (U n) (U (n+1)) hp (hU n).1 (hU n).2 hn
    have hc : 0 < U n := by grind
    have hm : 0 <= (2*p)^n*q := Rat.mul_nonneg (Rat.pow_nonneg (show 0 <= 2*p by grind)) (show 0 <= q by grind)
    have hs1 := Rat.mul_le_mul_of_nonneg_left hs hm
    have hs2 := Rat.mul_le_mul_of_nonneg_right ih.2 (hU (n+1)).1
    have hs3 : ((2*p)^n*(2*p)*q*(1-U (n+1)))*(U n) <= ((1-q)*U (n+1))*(U n) := by grind
    refine ⟨hnext, ?_⟩
    rw [Rat.pow_succ]
    exact Rat.le_of_mul_le_mul_right hs3 hc

theorem logistic_upper (p u : Rat) (hp : 1/2 <= p) (hu : 0 <= u) :
    phi p u <= 2*p*u := by
  have h := Rat.mul_nonneg (show 0 <= 2*p-1 by grind) (Rat.mul_nonneg hu hu)
  grind [phi]

-- Exact discrete pure OR/AND bound; no real logarithms or limit theorem
-- are needed in this kernel-checked finite statement.
theorem upper_iterate (p q : Rat) (hp : 1/2 <= p)
    (U : Nat -> Rat) (h0 : U 0 <= q) (hU : ∀ n, 0 <= U n)
    (hstep : ∀ n, U (n+1) <= phi p (U n)) :
    ∀ n, U n <= (2*p)^n*q := by
  intro n
  induction n with
  | zero => simp; grind
  | succ n ih =>
    have h1 := logistic_upper p (U n) hp (hU n)
    have h2 := Rat.mul_le_mul_of_nonneg_left ih (show 0 <= 2*p by grind)
    have hs := hstep n
    rw [Rat.pow_succ]
    grind

-- The normalized second moments of a bounded-offspring supercritical GW
-- process have a geometric-increment recurrence. This proves the uniform
-- bound abstractly, using q=1/mu and a=sigma^2/mu^2.
theorem moment_geometric (q a C : Rat) (hq : 0 <= q) (_hq1 : q <= 1)
    (_hC : 0 <= C) (ha : a <= C*(1-q))
    (S : Nat -> Rat) (h0 : S 0 <= 1)
    (hs : ∀ n, S (n+1) <= S n + a*q^n) :
    ∀ n, S n <= 1+C*(1-q^n) := by
  intro n
  induction n with
  | zero => simp; grind
  | succ n ih =>
    have hpow : 0 <= q^n := Rat.pow_nonneg hq
    have h1 := Rat.mul_le_mul_of_nonneg_right ha hpow
    have h2 := hs n
    rw [Rat.pow_succ]
    grind

-- Convex interpolation of the exponential dispersion bound. Convexity
-- itself (for a real exponential expectation) is the analytic bridge.
theorem interpolation_margin (t a b eps : Rat)
    (ht : 0 <= t) (ht1 : t <= 1)
    (ha : a <= 1-eps) (hb : b <= 1-eps) :
    (1-t)*a+t*b <= 1-eps := by
  have h1 := Rat.mul_le_mul_of_nonneg_left ha (show 0 <= 1-t by grind)
  have h2 := Rat.mul_le_mul_of_nonneg_left hb ht
  grind

-- Absorb the double-high-child crossing probability in the linear slack.
theorem crossing_absorption (u v linear C eps actual : Rat)
    (hu : 0 <= u) (huv : u <= v) (_hv : 0 <= v)
    (_hC : 0 <= C) (heps : 0 <= eps) (hsmall : C*u <= eps)
    (hl : linear <= (1-eps)*v) (hactual : actual <= linear+C*u*u) :
    actual <= v := by
  have h1 := Rat.mul_le_mul_of_nonneg_right hsmall hu
  have h2 := Rat.mul_le_mul_of_nonneg_left huv heps
  grind

-- Finite-block order induction, for arbitrary survival functions and
-- any comparison operator commuting with a specified translation.
theorem translating_barrier {X : Type} (shift : X -> X)
    (T : (X -> Rat) -> X -> Rat)
    (mono : ∀ F G : X -> Rat, (∀ x, F x <= G x) -> ∀ x, T F x <= T G x)
    (commute : ∀ F : X -> Rat, ∀ x, T (fun y => F (shift y)) x = T F (shift x))
    (H : X -> Rat) (barrier : ∀ x, T H x <= H (shift x))
    (U : Nat -> X -> Rat) (init : ∀ x, U 0 x <= H x)
    (step : ∀ n x, U (n+1) x = T (U n) x) :
    ∀ n x, U n x <= H ((Nat.rec x (fun _ y => shift y) n)) := by
  let R : Nat -> X -> Rat := Nat.rec H (fun _ F x => F (shift x))
  have hr0 : ∀ x, R 0 x = H x := by intro x; rfl
  have hrs : ∀ n x, R (n+1) x = R n (shift x) := by intro n x; rfl
  have hr : ∀ n x, T (R n) x <= R (n+1) x := by
    intro n
    induction n with
    | zero => intro x; exact barrier x
    | succ n ih =>
      intro x
      change T (fun y => R n (shift y)) x <= R (n+1) (shift x)
      rw [commute]
      exact ih (shift x)
  have hU : ∀ n x, U n x <= R n x := by
    intro n
    induction n with
    | zero => exact init
    | succ n ih =>
      intro x
      rw [step]
      exact Rat.le_trans (mono (U n) (R n) ih x) (hr n x)
  have hR : ∀ n x, R n x = H (Nat.rec x (fun _ y => shift y) n) := by
    intro n
    induction n with
    | zero => intro x; rfl
    | succ n ih =>
      intro x
      rw [hrs, ih]
      congr 1
      have hx : ∀ k, Nat.rec (shift x) (fun _ y => shift y) k = shift (Nat.rec x (fun _ y => shift y) k) := by
        intro k
        induction k with
        | zero => rfl
        | succ k hk => exact congrArg shift hk
      exact hx n
  intro n x
  rw [← hR]
  exact hU n x

end TailSpeed25

#print axioms TailSpeed25.weighted_max_linear
#print axioms TailSpeed25.phi_increment
#print axioms TailSpeed25.phi_lower
#print axioms TailSpeed25.phi_contraction
#print axioms TailSpeed25.iterated_failure
#print axioms TailSpeed25.odds_step
#print axioms TailSpeed25.odds_iterate
#print axioms TailSpeed25.logistic_upper
#print axioms TailSpeed25.upper_iterate
#print axioms TailSpeed25.moment_geometric
#print axioms TailSpeed25.interpolation_margin
#print axioms TailSpeed25.crossing_absorption
#print axioms TailSpeed25.translating_barrier
