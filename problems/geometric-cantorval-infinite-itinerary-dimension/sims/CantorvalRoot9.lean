import Std

namespace CantorvalRoot9

inductive Digit where | zero | minus | plus
  deriving DecidableEq, Repr

def branch (q : Rat) (d : Digit) (w : Rat) : Rat :=
  match d with
  | .zero => q*q*w
  | .minus => 2*q-q*q*w
  | .plus => 1-q+q*q*w

def eval (q : Rat) : List Digit → Rat → Rat
  | [], w => w
  | d :: ds, w => branch q d (eval q ds w)

def unit (x : Rat) : Prop := 0 ≤ x ∧ x ≤ 1

def param (q : Rat) : Prop := 1/4 ≤ q ∧ q ≤ 1/3

def band (a x b : Rat) : Prop := a ≤ x ∧ x ≤ b

-- All actual words preserve the unit interval.
theorem branch_unit (q w : Rat) (d : Digit) (hq : param q) (hw : unit w) : unit (branch q d w) := by
  unfold param at hq; unfold unit at hw ⊢
  have h0 : 0 ≤ q := by grind
  have h1 : 0 ≤ q*q := Rat.mul_nonneg h0 h0
  have h2 := Rat.mul_le_mul_of_nonneg_right hq.2 h0
  have h3 := Rat.mul_le_mul_of_nonneg_left hq.2 (show 0 ≤ (1/3 : Rat) by grind)
  have hw0 := Rat.mul_nonneg h1 hw.1
  have hw1 := Rat.mul_le_mul_of_nonneg_left hw.2 h1
  have hq4 : q*q ≤ q := by
    have h := Rat.mul_le_mul_of_nonneg_left (show q ≤ 1 by grind) h0
    grind
  cases d <;> simp only [branch] <;> grind

theorem eval_unit (q : Rat) (ds : List Digit) (w : Rat) (hq : param q) (hw : unit w) : unit (eval q ds w) := by
  induction ds with
  | nil => exact hw
  | cons d ds ih => exact branch_unit q _ d hq ih

theorem eval_append (q : Rat) (a b : List Digit) (w : Rat) : eval q (a++b) w = eval q a (eval q b w) := by
  induction a with
  | nil => rfl
  | cons d ds ih => simp only [List.cons_append, eval, ih]

-- Literal signed contraction coefficient for a whole finite prefix.
def sign : Digit → Rat
  | .minus => -1
  | _ => 1

def orient : List Digit → Rat
  | [] => 1
  | d :: ds => sign d * orient ds

theorem orient_cases (ds : List Digit) : orient ds = 1 ∨ orient ds = -1 := by
  induction ds with
  | nil => simp [orient]
  | cons d ds ih => cases d <;> rcases ih with h|h <;> simp [orient,sign,h] <;> grind

theorem eval_diff (q x y : Rat) (ds : List Digit) :
  eval q ds x - eval q ds y = orient ds * (q*q)^ds.length * (x-y) := by
  induction ds with
  | nil => simp [eval,orient]
  | cons d ds ih =>
    cases d <;> simp only [eval,branch,orient,sign,List.length_cons,Rat.pow_succ] <;> grind

-- A positive first-difference gap for the three literal branches.
theorem separated_ordered (q x y δ : Rat) (hq : param q) (hx : unit x) (hy : unit y)
    (hd : 0 ≤ δ ∧ δ ≤ 1/3 ∧ δ ≤ 1-3*q)
    (d e : Digit) (hne : d ≠ e) :
    δ ≤ branch q d x - branch q e y ∨ δ ≤ branch q e y - branch q d x := by
  unfold unit at hx hy; unfold param at hq
  have h0 : 0 ≤ q := by grind
  have h1 : 0 ≤ q*q := Rat.mul_nonneg h0 h0
  have h2 := Rat.mul_le_mul_of_nonneg_right hq.2 h0
  have hx0 := Rat.mul_nonneg h1 hx.1
  have hy0 := Rat.mul_nonneg h1 hy.1
  have hx1 := Rat.mul_le_mul_of_nonneg_left hx.2 h1
  have hy1 := Rat.mul_le_mul_of_nonneg_left hy.2 h1
  have hzm : 1/3 ≤ 2*q-2*q*q := by grind
  cases d <;> cases e <;> simp [branch] at hne ⊢ <;> grind

-- Full first-difference bound for arbitrary tails, not merely one branch.
theorem finite_prefix_bounds (q x y δ : Rat) (pre : List Digit) (d e : Digit)
    (a b : List Digit) (hq : param q) (hx : unit x) (hy : unit y)
    (hd : 0 ≤ δ ∧ δ ≤ 1/3 ∧ δ ≤ 1-3*q) (hne : d ≠ e) :
    let A := eval q (pre ++ d :: a) x
    let B := eval q (pre ++ e :: b) y
    let t := (q*q)^pre.length
    ((δ*t ≤ A-B ∧ A-B ≤ t) ∨ (δ*t ≤ B-A ∧ B-A ≤ t)) := by
  dsimp only
  rw [eval_append, eval_append]
  have hu := eval_unit q a x hq hx
  have hv := eval_unit q b y hq hy
  have hA := branch_unit q _ d hq hu
  have hB := branch_unit q _ e hq hv
  have hgap := separated_ordered q _ _ δ hq hu hv hd d e hne
  have hdiff := eval_diff q (branch q d (eval q a x)) (branch q e (eval q b y)) pre
  have h0 : 0 ≤ q := by unfold param at hq; grind
  have ht : 0 ≤ (q*q)^pre.length := Rat.pow_nonneg (Rat.mul_nonneg h0 h0)
  simp only [eval]
  unfold unit at hA hB
  have hupper1 := Rat.mul_le_mul_of_nonneg_left (show branch q d (eval q a x)-branch q e (eval q b y) ≤ 1 by grind) ht
  have hupper2 := Rat.mul_le_mul_of_nonneg_left (show branch q e (eval q b y)-branch q d (eval q a x) ≤ 1 by grind) ht
  rcases hgap with hg|hg
  · have hl := Rat.mul_le_mul_of_nonneg_right hg ht
    rcases orient_cases pre with ho|ho <;> rw [ho] at hdiff <;> grind
  · have hl := Rat.mul_le_mul_of_nonneg_right hg ht
    rcases orient_cases pre with ho|ho <;> rw [ho] at hdiff <;> grind

-- Parameter Lipschitz bound on a literal branch (all q in the source interval).
theorem branch_parameter (p q w : Rat) (d : Digit) (hp : param p) (hq : param q)
    (hw : unit w) (hpq : q ≤ p) : band (-(2*(p-q))) (branch p d w - branch q d w) (2*(p-q)) := by
  unfold param at hp hq; unfold unit at hw; unfold band
  have h1 : 0 ≤ (p+q)*w := Rat.mul_nonneg (by grind) hw.1
  have h2 := Rat.mul_le_mul_of_nonneg_left hw.2 (show 0 ≤ p+q by grind)
  have h3 := Rat.mul_nonneg h1 (show 0 ≤ p-q by grind)
  have h4 := Rat.mul_le_mul_of_nonneg_right (show (p+q)*w ≤ 2/3 by grind) (show 0 ≤ p-q by grind)
  cases d <;> simp [branch] <;> constructor <;> grind

theorem branch_tail (q x y b : Rat) (d : Digit) (hq : param q) (hb : 0 ≤ b)
    (hxy : band (-b) (x-y) b) : band (-(b/9)) (branch q d x-branch q d y) (b/9) := by
  unfold band at hxy ⊢; unfold param at hq
  have h0 : 0 ≤ q := by grind
  have h1 : 0 ≤ q*q := Rat.mul_nonneg h0 h0
  have h2 := Rat.mul_le_mul_of_nonneg_right hq.2 h0
  have h3 := Rat.mul_le_mul_of_nonneg_left hq.2 (show 0 ≤ (1/3 : Rat) by grind)
  have h4 := Rat.mul_le_mul_of_nonneg_left hxy.1 h1
  have h5 := Rat.mul_le_mul_of_nonneg_left hxy.2 h1
  have h6 := Rat.mul_le_mul_of_nonneg_right (show q*q ≤ 1/9 by grind) hb
  cases d <;> simp [branch] <;> constructor <;> grind

-- Kernel-checks the actual arbitrary-length parameter Lipschitz induction.
theorem eval_parameter (p q w : Rat) (ds : List Digit) (hp : param p) (hq : param q)
    (hw : unit w) (hpq : q ≤ p) : band (-(3*(p-q))) (eval p ds w - eval q ds w) (3*(p-q)) := by
  induction ds with
  | nil => simp [eval,band]; grind
  | cons d ds ih =>
    have hpw := eval_unit p ds w hp hw
    have hqw := eval_unit q ds w hq hw
    have hA := branch_parameter p q (eval p ds w) d hp hq hpw hpq
    have hB := branch_tail q (eval p ds w) (eval q ds w) (3*(p-q)) d hq (by grind) ih
    unfold band at hA hB ⊢; simp only [eval]; grind

-- m(q) uses q^2 (Theorem 8.4), not the erroneous q^3 in the introduction.
def numerator (q : Rat) : Rat := 4*q-2*q*q-1

def m (q : Rat) : Rat := numerator q/(q*q)

-- Exact polynomial secant numerator, no differentiation or rounding.
theorem secant_identity (p q : Rat) :
  numerator p*(q*q)-numerator q*(p*p) = (p-q)*(p+q-4*p*q) := by
  unfold numerator; grind

-- Derivative-free transversality with convenient rational constants.
theorem secant_numerator_bounds (p q : Rat) (hp : param p) (hq : param q) (hpq : q ≤ p) :
    18*(p*p)*(q*q) ≤ p+q-4*p*q ∧ p+q-4*p*q ≤ 64*(p*p)*(q*q) := by
  unfold param at hp hq
  have hp0 : 0 ≤ p := by grind
  have hq0 : 0 ≤ q := by grind
  -- p+q-4pq = p(1-2q)+q(1-2p); both bounded separately.
  have hpa := Rat.mul_le_mul_of_nonneg_left (show 1/3 ≤ 1-2*q by grind) hp0
  have hqa := Rat.mul_le_mul_of_nonneg_left (show 1/3 ≤ 1-2*p by grind) hq0
  have hpb := Rat.mul_le_mul_of_nonneg_left (show 1-2*q ≤ 1/2 by grind) hp0
  have hqb := Rat.mul_le_mul_of_nonneg_left (show 1-2*p ≤ 1/2 by grind) hq0
  have hpp1 := Rat.mul_le_mul_of_nonneg_right hp.2 hp0
  have hqq1 := Rat.mul_le_mul_of_nonneg_right hq.2 hq0
  have hpp2 := Rat.mul_le_mul_of_nonneg_right hp.1 hp0
  have hqq2 := Rat.mul_le_mul_of_nonneg_right hq.1 hq0
  have hp2 := Rat.mul_nonneg hp0 hp0
  have hq2 := Rat.mul_nonneg hq0 hq0
  -- 18 p^2 q^2 <= 2pq <= (p+q)/3 on this rectangle.
  have hpp9 : p*p ≤ 1/9 := by
    have t := Rat.mul_le_mul_of_nonneg_left hp.2 (show 0 ≤ (1/3:Rat) by grind)
    grind
  have hqq9 : q*q ≤ 1/9 := by
    have t := Rat.mul_le_mul_of_nonneg_left hq.2 (show 0 ≤ (1/3:Rat) by grind)
    grind
  have hprod1 := Rat.mul_le_mul_of_nonneg_right (show p*q ≤ 1/9 by
    have t := Rat.mul_le_mul_of_nonneg_right hp.2 hq0
    have u := Rat.mul_le_mul_of_nonneg_left hq.2 (show 0 ≤ (1/3:Rat) by grind)
    grind) (Rat.mul_nonneg hp0 hq0)
  have hpq1 := Rat.mul_le_mul_of_nonneg_left hq.2 hp0
  have hpq2 := Rat.mul_le_mul_of_nonneg_left hp.2 hq0
  -- 64 p^2 q^2 >= 4pq >= (p+q)/2 since p,q>=1/4.
  have hprod2 := Rat.mul_le_mul_of_nonneg_right (show 1/16 ≤ p*q by
    have t := Rat.mul_le_mul_of_nonneg_right hp.1 hq0
    have u := Rat.mul_le_mul_of_nonneg_left hq.1 (show 0 ≤ (1/4:Rat) by grind)
    grind) (Rat.mul_nonneg hp0 hq0)
  have hpq3 := Rat.mul_le_mul_of_nonneg_left hq.1 hp0
  have hpq4 := Rat.mul_le_mul_of_nonneg_left hp.1 hq0
  constructor <;> grind

-- Literal rational secant of m, with denominators discharged.
theorem m_secants (p q : Rat) (hp : param p) (hq : param q) (hpq : q ≤ p) :
    band (18*(p-q)) (m p-m q) (64*(p-q)) := by
  have hp0 : 0 < p := by unfold param at hp; grind
  have hq0 : 0 < q := by unfold param at hq; grind
  have hp2 := Rat.mul_pos hp0 hp0
  have hq2 := Rat.mul_pos hq0 hq0
  have hp2ne : p*p ≠ 0 := by grind
  have hq2ne : q*q ≠ 0 := by grind
  have hden := Rat.mul_pos hp2 hq2
  have hpnum : m p*(p*p)=numerator p := Rat.div_mul_cancel hp2ne
  have hqnum : m q*(q*q)=numerator q := Rat.div_mul_cancel hq2ne
  have hcross : (m p-m q)*((p*p)*(q*q)) = (p-q)*(p+q-4*p*q) := by
    calc
      _ = (m p*(p*p))*(q*q)-(m q*(q*q))*(p*p) := by grind
      _ = numerator p*(q*q)-numerator q*(p*p) := by rw [hpnum,hqnum]
      _ = _ := secant_identity p q
  have hb := secant_numerator_bounds p q hp hq hpq
  have h1 := Rat.mul_le_mul_of_nonneg_left hb.1 (show 0 ≤ p-q by grind)
  have h2 := Rat.mul_le_mul_of_nonneg_left hb.2 (show 0 ≤ p-q by grind)
  unfold band
  constructor
  · apply Rat.le_of_mul_le_mul_right (c:=(p*p)*(q*q)) _ hden
    grind
  · apply Rat.le_of_mul_le_mul_right (c:=(p*p)*(q*q)) _ hden
    grind

def F (q : Rat) (ds : List Digit) (w : Rat) : Rat := m q - eval q ds w

theorem F_secants (p q w : Rat) (ds : List Digit) (hp : param p) (hq : param q)
    (hw : unit w) (hpq : q ≤ p) :
    band (15*(p-q)) (F p ds w-F q ds w) (67*(p-q)) := by
  have h1 := m_secants p q hp hq hpq
  have h2 := eval_parameter p q w ds hp hq hw hpq
  unfold band at h1 h2 ⊢; unfold F; grind

-- Actual first-difference parameter-root estimate for arbitrary finite words and tails.
-- Infinite-code estimate follows from the uniform bounds by taking limits in R.
theorem ordered_root_bound (p q x y δ : Rat) (pre : List Digit) (d e : Digit)
    (a b : List Digit) (hp : param p) (hq : param q) (hx : unit x) (hy : unit y)
    (hpq : q ≤ p) (hd : 0 ≤ δ ∧ δ ≤ 1/3 ∧ δ ≤ 1-3*q) (hne : d ≠ e)
    (hroot1 : F q (pre ++ d :: a) x = 0) (hroot2 : F p (pre ++ e :: b) y = 0) :
    band (δ*(q*q)^pre.length/67) (p-q) ((q*q)^pre.length/15) := by
  have hb := finite_prefix_bounds q x y δ pre d e a b hq hx hy hd hne
  have hs := F_secants p q y (pre ++ e :: b) hp hq hy hpq
  rw [hroot2] at hs
  unfold F at hroot1 hs; unfold band at hs ⊢
  have ht := Rat.mul_nonneg hd.1 (show 0 ≤ (q*q)^pre.length by
    have h0 : 0 ≤ q := by unfold param at hq; grind
    exact Rat.pow_nonneg (Rat.mul_nonneg h0 h0))
  dsimp only at hb
  rcases hb with hh|hh <;> grind

#print axioms eval_unit
#print axioms eval_append
#print axioms eval_diff
#print axioms separated_ordered
#print axioms finite_prefix_bounds
#print axioms eval_parameter
#print axioms secant_identity
#print axioms secant_numerator_bounds
#print axioms m_secants
#print axioms F_secants
#print axioms ordered_root_bound
end CantorvalRoot9
