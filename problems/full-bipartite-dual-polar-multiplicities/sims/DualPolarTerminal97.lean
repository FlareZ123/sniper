import DualPolarReal97
set_option maxHeartbeats 0
set_option maxRecDepth 1000000
set_option linter.unusedVariables false

namespace Compare97

theorem div_nonneg {a b : Rat} (ha : 0 ≤ a) (hb : 0 < b) : 0 ≤ a/b := by
  apply Rat.not_lt.mp
  intro h
  have h' := (Rat.div_lt_iff hb).mp h
  grind

theorem div_antitone {a p q : Rat} (ha : 0 ≤ a) (hp : 0 < p) (hq : 0 < q)
    (hpq : p ≤ q) : a/q ≤ a/p := by
  have hmul := Rat.mul_le_mul_of_nonneg_left hpq ha
  have hpp : p ≠ 0 := by grind
  have hqq : q ≠ 0 := by grind
  have hpqpos : 0 < p*q := Rat.mul_pos hp hq
  apply Rat.le_of_mul_le_mul_right (c := p*q) _ hpqpos
  have h1 := Rat.div_mul_cancel (a := a) hpp
  have h2 := Rat.div_mul_cancel (a := a) hqq
  have e1 : a/q*(p*q) = a*p := by grind
  have e2 : a/p*(p*q) = a*q := by grind
  rw [e1,e2]
  grind

theorem compare_step (d w delta u v : Rat)
    (hd : 0 < d) (hw : 0 ≤ w) (hdel : 0 ≤ delta) (hu : 0 ≤ u) (huv : u ≤ v)
    (hbudget : w*(v-u) ≤ delta*(d+u)) :
    w/(d+u) ≤ (w+delta)/(d+v) ∧ (w+delta)/(d+v) - w/(d+u) ≤ delta/d := by
  have hp : 0 < d+u := by grind
  have hq : 0 < d+v := by grind
  have hpp : d+u ≠ 0 := by grind
  have hqq : d+v ≠ 0 := by grind
  have hdp : d ≤ d+u := by grind
  have hpq : d+u ≤ d+v := by grind
  have hmul : 0 < (d+u)*(d+v) := Rat.mul_pos hp hq
  have h1 := Rat.div_mul_cancel (a := w) hpp
  have h2 := Rat.div_mul_cancel (a := w+delta) hqq
  have e1 : w/(d+u)*((d+u)*(d+v)) = w*(d+v) := by grind
  have e2 : (w+delta)/(d+v)*((d+u)*(d+v)) = (w+delta)*(d+u) := by grind
  constructor
  · apply Rat.le_of_mul_le_mul_right (c := (d+u)*(d+v)) _ hmul
    rw [e1,e2]
    grind
  · have hwd : 0 ≤ w+delta := by grind
    have h3 := div_antitone hwd hp hq hpq
    have h4 := div_antitone hdel hd hp hdp
    have e3 : (w+delta)/(d+u) = w/(d+u)+delta/(d+u) := by
      have hh := Rat.div_mul_cancel (a := delta) hpp
      have hh2 := Rat.div_mul_cancel (a := w+delta) hpp
      have hh3 : ((w+delta)/(d+u))*(d+u) = (w/(d+u)+delta/(d+u))*(d+u) := by grind
      have hleft : (w+delta)/(d+u) ≤ w/(d+u)+delta/(d+u) := Rat.le_of_mul_le_mul_right (c := d+u) (by rw [hh3]; grind) hp
      have hright : w/(d+u)+delta/(d+u) ≤ (w+delta)/(d+u) := Rat.le_of_mul_le_mul_right (c := d+u) (by rw [←hh3]; grind) hp
      exact Rat.le_antisymm hleft hright
    grind


-- A local budget sufficient for the order comparison; the next delta
-- is no larger, and the previous weight is bounded by the two diagonals.
theorem budget_step (d e w delta deltaNext u v : Rat)
    (hd : 0 < d) (he : 0 < e) (hw : 0 ≤ w) (hdel : 0 ≤ delta)
    (hnext : 0 ≤ deltaNext) (hu : 0 ≤ u) (huv : u ≤ v)
    (hmon : deltaNext ≤ delta) (hprod : w ≤ d*e)
    (hbound : v-u ≤ deltaNext/e) :
    w*(v-u) ≤ delta*(d+u) := by
  have he0 : e ≠ 0 := by grind
  have hege : 0 ≤ e := by grind
  have h0 := Rat.mul_le_mul_of_nonneg_right hbound hege
  rw [Rat.div_mul_cancel he0] at h0
  have h1 := Rat.mul_le_mul_of_nonneg_left h0 hw
  have h2 := Rat.mul_le_mul_of_nonneg_left hmon hw
  have h3 := Rat.mul_le_mul_of_nonneg_right hprod hdel
  have h4 : w*(v-u)*e ≤ (d*delta)*e := by grind
  have h5 := Rat.le_of_mul_le_mul_right h4 he
  have h6 := Rat.mul_nonneg hdel hu
  grind

structure Row where
  d : Rat
  w : Rat
  delta : Rat

def value : List Row → Rat
  | [] => 0
  | r :: rs => r.w/(r.d + value rs)

def larger : List Row → Rat
  | [] => 0
  | r :: rs => (r.w+r.delta)/(r.d + larger rs)

def Good : List Row → Prop
  | [] => True
  | r :: rs =>
    0 < r.d ∧ 0 ≤ r.w ∧ 0 ≤ r.delta ∧ Good rs ∧
    (match rs with
      | [] => True
      | s :: _ => s.delta ≤ r.delta ∧ r.w ≤ r.d*s.d)

theorem cf_nonneg (rs : List Row) (h : Good rs) : 0 ≤ value rs := by
  induction rs with
  | nil => simp [value]
  | cons r rs ih =>
    rcases h with ⟨hd,hw,hdel,hg,hm⟩
    have hu := ih hg
    have hpos : 0 < r.d + value rs := by grind
    exact div_nonneg hw hpos

theorem finite_comparison (r : Row) (rs : List Row) (h : Good (r::rs)) :
    value (r::rs) ≤ larger (r::rs) ∧
    larger (r::rs)-value (r::rs) ≤ r.delta/r.d := by
  induction rs generalizing r with
  | nil =>
    rcases h with ⟨hd,hw,hdel,hg,hm⟩
    have hz : (0:Rat) ≤ 0 := by decide
    have hbud : r.w*((0:Rat)-0) ≤ r.delta*(r.d+0) := by
      have hh := Rat.mul_nonneg hdel (show 0 ≤ r.d by grind)
      grind
    exact compare_step r.d r.w r.delta 0 0 hd hw hdel hz hz hbud
  | cons s rs ih =>
    rcases h with ⟨hd,hw,hdel,hg,hmon,hprod⟩
    have hh := ih s hg
    have hu := cf_nonneg (s::rs) hg
    have hs : 0 < s.d ∧ 0 ≤ s.w ∧ 0 ≤ s.delta := ⟨hg.1,hg.2.1,hg.2.2.1⟩
    have hb := budget_step r.d s.d r.w r.delta s.delta
       (value (s::rs)) (larger (s::rs))
       hd hs.1 hw hdel hs.2.2 hu hh.1 hmon hprod hh.2
    exact compare_step r.d r.w r.delta (value (s::rs)) (larger (s::rs))
      hd hw hdel hu hh.1 hb

#print axioms compare_step
#print axioms budget_step
#print axioms finite_comparison
end Compare97

namespace Terminal97
open DualPolarReal97
local infixl:65 " +ₚ " => add
local infixl:65 " -ₚ " => fun p q => add p (neg q)
local infixl:70 " *ₚ " => mul
local infixr:80 " ^ₚ " => power
local infixr:75 " •ₚ " => scale

def rightBudget : Poly :=
  let q := av +ₚ const 2
  20 •ₚ (q ^ₚ 7) -ₚ 29 •ₚ (q ^ₚ 6) -ₚ 37 •ₚ (q ^ₚ 5) -ₚ
  2 •ₚ (q ^ₚ 4) +ₚ 66 •ₚ (q ^ₚ 3) +ₚ 19 •ₚ (q ^ₚ 2) -ₚ
  18 •ₚ q -ₚ const 19
def rightBudgetExpanded : Poly :=
  [(7,0,20),(6,0,251),(5,0,1295),(4,0,3488),(3,0,5130),
   (2,0,3887),(1,0,1218),(0,0,37)]
theorem interior_cut_coefficients :
    sameBox rightBudget rightBudgetExpanded 7 0 = true ∧
    rightBudgetExpanded.all (fun t => 0 < t.2.2) = true := by decide

theorem contraction_factorization (r : Rat) :
    2*(1-r)*(1+r)^2-9*r^2=(1-2*r)*(r^2+6*r+2) := by grind
theorem field_derivative_factorization (r : Rat) :
    4-11*r+6*r^2=(1-2*r)*(4-3*r) := by grind

theorem scalar_budgets :
    (9/10:Rat)*7 > 6 ∧ (9/10:Rat)*3 > 1 ∧
    (1/18:Rat)*(2/(3/4)+1)=11/54 ∧
    (-2:Rat)+4*(2/9)+1/6 = -17/18 ∧
    (9/7:Rat)*(1/3+1/4)=3/4 ∧
    (1:Rat)-(1/32)*6/(1/2)^2=1/4 ∧
    (4:Rat)+(7/12)/(1/2)<6 ∧
    (3/2:Rat)*(7/12)=7/8 := by decide +kernel

-- Exact derivative of the positive truncated fraction. Index k
-- corresponds to the edge of weight tau*r^(2*k+1).
def cf (r tau c : Rat) (k : Nat) : Nat → Rat × Rat
  | 0 => (0,0)
  | n+1 =>
    let tail := cf r tau c (k+1) n
    let j := c-r^(k+1)+tail.1
    let w := tau*r^(2*k+1)
    (w/j, -w*(1+tail.2)/j^2)

def fValDer (q e c : Rat) (n : Nat) : Rat × Rat :=
  let tau := e/(e-1)^2
  let pair := cf (1/q) tau c 0 n
  ((c-1)*(q-c)-q*tau+(q-c)*pair.1,
   q+1-2*c-pair.1+(q-c)*pair.2)

def qL : Rat := 36779852/10000000
def qU : Rat := 36779853/10000000
def c1 : Rat := 22803685/10000000

theorem resonance_hypotheses :
    (3:Rat)<qL ∧ qL<qU ∧ qU<4 ∧
    (qL-1)^3>4*(qL+1) ∧ (qU-1)^3>4*(qU+1) ∧
    (qL+1/qL)/2<c1 ∧ c1<qL ∧ (qU+1/qU)/2<c1 ∧ c1<qU := by decide +kernel

theorem resonance_lower :
    let fd := fValDer qL qL c1 3
    fd.1+(9/17:Rat)*fd.2^2 < 0 := by decide +kernel

theorem resonance_upper :
    (fValDer qU qU c1 2).1 > 0 := by decide +kernel

#print axioms interior_cut_coefficients
#print axioms contraction_factorization
#print axioms field_derivative_factorization
#print axioms scalar_budgets
#print axioms resonance_hypotheses
#print axioms resonance_lower
#print axioms resonance_upper
end Terminal97
