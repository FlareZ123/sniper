import PositiveWidthExpr146

/-! Independent exact interval soundness and positive derivative certificate.
Every arithmetic operation below uses Lean's exact rational numbers.  The
interval evaluator's containment theorem is proved for arbitrary expressions
and arbitrary rational environments.  Its finite derivative check therefore
certifies a continuum of environments, not a sample of rational points. -/
namespace PositiveWidth6

private def qlo (a b : Rat) : Rat := if a ≤ b then a else b
private def qhi (a b : Rat) : Rat := if a ≤ b then b else a

private theorem qlo_bounds (a b : Rat) : qlo a b ≤ a ∧ qlo a b ≤ b := by
  unfold qlo
  split <;> grind

private theorem qhi_bounds (a b : Rat) : a ≤ qhi a b ∧ b ≤ qhi a b := by
  unfold qhi
  split <;> grind

private def lo4 (a b c d : Rat) : Rat := qlo (qlo a b) (qlo c d)
private def hi4 (a b c d : Rat) : Rat := qhi (qhi a b) (qhi c d)

private theorem lo4_bounds (a b c d : Rat) :
    lo4 a b c d ≤ a ∧ lo4 a b c d ≤ b ∧
    lo4 a b c d ≤ c ∧ lo4 a b c d ≤ d := by
  have h := qlo_bounds (qlo a b) (qlo c d)
  have hab := qlo_bounds a b
  have hcd := qlo_bounds c d
  unfold lo4
  grind

private theorem hi4_bounds (a b c d : Rat) :
    a ≤ hi4 a b c d ∧ b ≤ hi4 a b c d ∧
    c ≤ hi4 a b c d ∧ d ≤ hi4 a b c d := by
  have h := qhi_bounds (qhi a b) (qhi c d)
  have hab := qhi_bounds a b
  have hcd := qhi_bounds c d
  unfold hi4
  grind

-- A real affine function on an interval is bounded by its two endpoints.
-- Here the underlying ordered field is Rat because the nonexistence theorem
-- concerns rational matrices. No finite-value hypothesis is imposed.
private theorem linear_mul_bounds (a b x y L H : Rat)
    (hx : a ≤ x ∧ x ≤ b)
    (hLa : L ≤ a*y) (hLb : L ≤ b*y)
    (haH : a*y ≤ H) (hbH : b*y ≤ H) :
    L ≤ x*y ∧ x*y ≤ H := by
  rcases Rat.le_total (a := 0) (b := y) with hy | hy
  · have hlo := Rat.mul_le_mul_of_nonneg_right hx.1 hy
    have hhi := Rat.mul_le_mul_of_nonneg_right hx.2 hy
    exact ⟨Rat.le_trans hLa hlo, Rat.le_trans hhi hbH⟩
  · have hy' : 0 ≤ -y := by grind
    have hlo := Rat.mul_le_mul_of_nonneg_right hx.1 hy'
    have hhi := Rat.mul_le_mul_of_nonneg_right hx.2 hy'
    constructor <;> grind

def mulBounds (I J : Rat × Rat) : Rat × Rat :=
  (lo4 (I.1*J.1) (I.1*J.2) (I.2*J.1) (I.2*J.2),
   hi4 (I.1*J.1) (I.1*J.2) (I.2*J.1) (I.2*J.2))

theorem mulBounds_sound (I J : Rat × Rat) (x y : Rat)
    (hx : I.1 ≤ x ∧ x ≤ I.2) (hy : J.1 ≤ y ∧ y ≤ J.2) :
    (mulBounds I J).1 ≤ x*y ∧ x*y ≤ (mulBounds I J).2 := by
  let L := lo4 (I.1*J.1) (I.1*J.2) (I.2*J.1) (I.2*J.2)
  let H := hi4 (I.1*J.1) (I.1*J.2) (I.2*J.1) (I.2*J.2)
  have hL := lo4_bounds (I.1*J.1) (I.1*J.2) (I.2*J.1) (I.2*J.2)
  have hH := hi4_bounds (I.1*J.1) (I.1*J.2) (I.2*J.1) (I.2*J.2)
  have h1 := linear_mul_bounds I.1 I.2 x J.1 L H hx hL.1 hL.2.2.1 hH.1 hH.2.2.1
  have h2 := linear_mul_bounds I.1 I.2 x J.2 L H hx hL.2.1 hL.2.2.2 hH.2.1 hH.2.2.2
  have h1' : L ≤ J.1*x ∧ J.1*x ≤ H := by simpa [Rat.mul_comm] using h1
  have h2' : L ≤ J.2*x ∧ J.2*x ≤ H := by simpa [Rat.mul_comm] using h2
  have h := linear_mul_bounds J.1 J.2 y x L H hy h1'.1 h2'.1 h1'.2 h2'.2
  simpa [Rat.mul_comm, mulBounds, L, H] using h

def enclose : Expr → Rat × Rat
  | .const a => (a,a)
  | .var n => limits n
  | .add a b =>
      let A := enclose a
      let B := enclose b
      (A.1+B.1,A.2+B.2)
  | .sub a b =>
      let A := enclose a
      let B := enclose b
      (A.1-B.2,A.2-B.1)
  | .mul a b => mulBounds (enclose a) (enclose b)

theorem enclose_sound (x : Nat → Rat) (hx : InDomain x) (e : Expr) :
    (enclose e).1 ≤ eval x e ∧ eval x e ≤ (enclose e).2 := by
  induction e with
  | const a => simp [enclose,eval]
  | var n => exact hx n
  | add a b ha hb =>
    simp only [enclose,eval]
    constructor <;> grind
  | sub a b ha hb =>
    simp only [enclose,eval]
    constructor <;> grind
  | mul a b ha hb =>
    exact mulBounds_sound (enclose a) (enclose b) (eval x a) (eval x b) ha hb

set_option maxRecDepth 100000 in
set_option maxHeartbeats 10000000 in
-- eps is 1/1000 in the imported specification, and all 20 coordinates
-- vary simultaneously over their entire one-sided intervals.
theorem derivative_interval_certificates :
    ∀ i : Fin 20, (1/20 : Rat) ≤ (enclose (derive i.val G)).1 := by
  decide +kernel

theorem derivative_lower_bound (x : Nat → Rat) (hx : InDomain x) (i : Fin 20) :
    (1/20 : Rat) ≤ eval x (derive i.val G) :=
  Rat.le_trans (derivative_interval_certificates i) (enclose_sound x hx _).1

theorem derivative_nonneg (x : Nat → Rat) (hx : InDomain x) (i : Fin 20) :
    0 ≤ eval x (derive i.val G) := by
  have h := derivative_lower_bound x hx i
  grind

#print axioms mulBounds_sound
#print axioms enclose_sound
#print axioms derivative_interval_certificates
#print axioms derivative_lower_bound
#print axioms derivative_nonneg
end PositiveWidth6
