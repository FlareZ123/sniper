/-! Joint high-degree and missing-degree budget, Agent 91.
    Scalar induction step for the rational harmonic concentration bound. -/
namespace JointCharge91
noncomputable section

theorem square_nonneg (x : Rat) : 0 ≤ x*x := by
  by_cases hx : 0 ≤ x
  · exact Rat.mul_nonneg hx hx
  · have hn : 0 ≤ -x := by grind
    have hp := Rat.mul_nonneg hn hn
    grind

/-- The two-term Cauchy/parallel-sum identity, with denominators cleared. -/
theorem merge_identity (M T x y : Rat) :
    (M+x)*(T+y)*(M+T)*(x+y)
      -(M*T*(x+y)+x*y*(M+T))*(M+T+x+y) =
    (M*y-T*x)*(M*y-T*x) := by grind

/-- For a finite nonempty family (delta_i,d_i) with delta_i+d_i<=b, begin
with one pair and apply this step. With M=sum delta, T=sum d and
S=sum delta*d, the conclusion is S*(M+T)<=b*M*T. -/
theorem joint_charge_step (M T S x y b : Rat)
    (_hM : 0 ≤ M) (_hT : 0 ≤ T) (hx : 0 ≤ x) (hy : 0 ≤ y)
    (hA : 0 < M+T) (hB : 0 < x+y)
    (hS : S*(M+T) ≤ b*M*T) (hcap : x+y ≤ b) :
    (S+x*y)*(M+T+x+y) ≤ b*(M+x)*(T+y) := by
  have hb : 0 ≤ b := by grind
  have htotal : 0 ≤ M+T+x+y := by grind
  have hB0 : 0 ≤ x+y := by grind
  have hA0 : 0 ≤ M+T := by grind
  have hp1 := Rat.mul_nonneg (Rat.mul_nonneg
      (show 0 ≤ b*M*T-S*(M+T) by grind) hB0) htotal
  have hp2 := Rat.mul_nonneg (Rat.mul_nonneg
      (Rat.mul_nonneg (Rat.mul_nonneg hx hy)
        (show 0 ≤ b-(x+y) by grind)) hA0) htotal
  have hp3 := Rat.mul_nonneg hb (square_nonneg (M*y-T*x))
  have ident :
      (b*(M+x)*(T+y)-(S+x*y)*(M+T+x+y))*(M+T)*(x+y) =
      (b*M*T-S*(M+T))*(x+y)*(M+T+x+y)+
      x*y*(b-(x+y))*(M+T)*(M+T+x+y)+
      b*(M*y-T*x)*(M*y-T*x) := by grind
  have hprod : 0 ≤
      (b*(M+x)*(T+y)-(S+x*y)*(M+T+x+y))*((M+T)*(x+y)) := by grind
  have hpos := Rat.mul_pos hA hB
  by_cases goal : (S+x*y)*(M+T+x+y) ≤ b*(M+x)*(T+y)
  · exact goal
  · have hn : 0 < - (b*(M+x)*(T+y)-(S+x*y)*(M+T+x+y)) := by grind
    have hp := Rat.mul_pos hn hpos
    have ident2 :
      (-(b*(M+x)*(T+y)-(S+x*y)*(M+T+x+y)))*((M+T)*(x+y)) =
      -((b*(M+x)*(T+y)-(S+x*y)*(M+T+x+y))*((M+T)*(x+y))) := by grind
    grind

theorem joint_charge_base (x y b : Rat)
    (hx : 0 ≤ x) (hy : 0 ≤ y) (hc : x+y ≤ b) :
    (x*y)*(x+y) ≤ b*x*y := by
  have hp := Rat.mul_nonneg (Rat.mul_nonneg hx hy) (show 0 ≤ b-(x+y) by grind)
  grind

/-- Total first coordinate in a finite family. -/
def sumX : List (Rat × Rat) → Rat
  | [] => 0
  | z::zs => z.1 + sumX zs

def sumY : List (Rat × Rat) → Rat
  | [] => 0
  | z::zs => z.2 + sumY zs

def sumCharge : List (Rat × Rat) → Rat
  | [] => 0
  | z::zs => z.1*z.2 + sumCharge zs

/-- Finite-family joint concentration. Positive pair sums hold for every
selected high vertex because its internal degree is at least two. The empty
family is included and satisfies the conclusion with all totals zero. -/
theorem finite_joint_charge (zs : List (Rat × Rat)) (b : Rat)
    (hc : ∀ z ∈ zs, 0 ≤ z.1 ∧ 0 ≤ z.2 ∧ 0 < z.1+z.2 ∧ z.1+z.2 ≤ b) :
    0 ≤ sumX zs ∧ 0 ≤ sumY zs ∧
      (zs = [] ∨ 0 < sumX zs+sumY zs) ∧
      sumCharge zs*(sumX zs+sumY zs) ≤ b*sumX zs*sumY zs := by
  induction zs with
  | nil => simp [sumX, sumY, sumCharge]
  | cons z zs ih =>
    have hz := hc z (by simp)
    have htail : ∀ w ∈ zs, 0 ≤ w.1 ∧ 0 ≤ w.2 ∧ 0 < w.1+w.2 ∧ w.1+w.2 ≤ b := by
      intro w hw
      exact hc w (by simp [hw])
    obtain ⟨hX,hY,hpos,hcharge⟩ := ih htail
    have hX' : 0 ≤ sumX (z::zs) := by simp only [sumX]; grind
    have hY' : 0 ≤ sumY (z::zs) := by simp only [sumY]; grind
    have hpos' : 0 < sumX (z::zs)+sumY (z::zs) := by
      simp only [sumX,sumY]
      grind
    refine ⟨hX',hY',Or.inr hpos',?_⟩
    rcases hpos with hemp | hpositive
    · subst zs
      have hbase := joint_charge_base z.1 z.2 b hz.1 hz.2.1 hz.2.2.2
      simp only [sumX,sumY,sumCharge]
      grind
    · have hstep := joint_charge_step (sumX zs) (sumY zs) (sumCharge zs) z.1 z.2 b
        hX hY hz.1 hz.2.1 hpositive hz.2.2.1 hcharge hz.2.2.2
      simp only [sumX,sumY,sumCharge]
      grind

/-- A single largest-incidence guard controls every smaller incidence branch.
Set B=t-k, R=m+p*q, and r=R(ell). This is the denominator-cleared
nonpositive slope condition for the entire harmonic maximum as M increases. -/
theorem joint_slope_guard (T R r B : Rat)
    (hT : 0 ≤ T) (hB : 0 ≤ B) (hr : 0 ≤ r) (hrR : r ≤ R)
    (hguard : T*R ≤ B*(T+R)) :
    T*r ≤ B*(T+r) := by
  by_cases hTB : T ≤ B
  · have hp1 := Rat.mul_nonneg hB hT
    have hp2 := Rat.mul_nonneg (show 0 ≤ B-T by grind) hr
    grind
  · have hp := Rat.mul_nonneg (show 0 ≤ T-B by grind) (show 0 ≤ R-r by grind)
    grind

#print axioms merge_identity
#print axioms joint_charge_step
#print axioms joint_charge_base
#print axioms finite_joint_charge
#print axioms joint_slope_guard
end
end JointCharge91
