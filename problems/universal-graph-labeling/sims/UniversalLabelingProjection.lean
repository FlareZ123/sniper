import Lean

namespace UniversalLabelingProjection

abbrev Term := Int × Int -- (positive integer multiplier, neighbor color)

def coeff0 (a : Int) (xs : List Term) : Int :=
  (xs.map fun e => e.1 * (a*a*e.2*e.2)).sum

def coeff1 (a : Int) (xs : List Term) : Int :=
  (xs.map fun e => e.1 * (2*a*e.2*(a+e.2))).sum

def coeff2 (a : Int) (xs : List Term) : Int :=
  (xs.map fun e => e.1 * (a*a+4*a*e.2+e.2*e.2)).sum

def coeff3 (a : Int) (xs : List Term) : Int :=
  (xs.map fun e => e.1 * (2*(a+e.2))).sum

def coeff4 (xs : List Term) : Int := (xs.map Prod.fst).sum

def eval (a t : Int) (xs : List Term) : Int :=
  (xs.map fun e => e.1 * ((t+a)*(t+a)*((t+e.2)*(t+e.2)))).sum

theorem eval_expansion (a t : Int) (xs : List Term) :
  eval a t xs = coeff0 a xs + coeff1 a xs*t + coeff2 a xs*t*t +
    coeff3 a xs*t*t*t + coeff4 xs*t*t*t*t := by
  induction xs with
  | nil => simp [eval, coeff0, coeff1, coeff2, coeff3, coeff4]
  | cons e es ih =>
    rcases e with ⟨w,z⟩
    simp [eval, coeff0, coeff1, coeff2, coeff3, coeff4] at ih ⊢
    grind

theorem eval_center (a : Int) (xs : List Term) : eval a (-a) xs = 0 := by
  induction xs with
  | nil => simp [eval]
  | cons e es ih => simp [eval] at ih ⊢; grind

private theorem square_nonnegative (x : Int) : 0 ≤ x*x := by
  by_cases hx : 0 ≤ x
  · exact Int.mul_nonneg hx hx
  · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)

theorem eval_nonnegative (a t : Int) (xs : List Term)
    (hp : ∀ e ∈ xs, 0 ≤ e.1) : 0 ≤ eval a t xs := by
  induction xs with
  | nil => simp [eval]
  | cons e es ih =>
    have he := hp e (by simp)
    have ht : ∀ f ∈ es, 0 ≤ f.1 := fun f hf => hp f (by simp [hf])
    have hh := ih ht
    have hs : 0 ≤ (t+a)*(t+a) := square_nonnegative _
    have hz : 0 ≤ (t+e.2)*(t+e.2) := square_nonnegative _
    have hterm := Int.mul_nonneg he (Int.mul_nonneg hs hz)
    simp [eval] at hh ⊢
    omega

theorem eval_zero_forces_color (a b : Int) (xs : List Term)
    (hab : a ≠ b) (hp : ∀ e ∈ xs, 0 < e.1)
    (hz : eval a (-b) xs = 0) : ∀ e ∈ xs, e.2 = b := by
  induction xs with
  | nil => simp
  | cons e es ih =>
    have he := hp e (by simp)
    have ht : ∀ f ∈ es, 0 < f.1 := fun f hf => hp f (by simp [hf])
    have hn := eval_nonnegative a (-b) es (fun f hf => Int.le_of_lt (ht f hf))
    have hs : 0 ≤ (-b+a)*(-b+a) := square_nonnegative _
    have hc : 0 ≤ (-b+e.2)*(-b+e.2) := square_nonnegative _
    have hterm := Int.mul_nonneg (Int.le_of_lt he) (Int.mul_nonneg hs hc)
    simp [eval] at hz hn
    have ht0 : e.1 * ((-b+a)*(-b+a)*((-b+e.2)*(-b+e.2))) = 0 := by omega
    have htail0 : eval a (-b) es = 0 := by simp [eval]; omega
    have hcolor : e.2 = b := by
      rcases Int.mul_eq_zero.mp ht0 with h | h
      · omega
      rcases Int.mul_eq_zero.mp h with h | h
      · rcases Int.mul_eq_zero.mp h with h | h <;> omega
      · rcases Int.mul_eq_zero.mp h with h | h <;> omega
    intro f hf
    rcases List.mem_cons.mp hf with h | h
    · simpa [h] using hcolor
    · exact ih ht htail0 f h

theorem projected_separation (a b : Int) (xs ys : List Term)
    (hab : a ≠ b)
    (hpx : ∀ e ∈ xs, 0 < e.1) (hpy : ∀ e ∈ ys, 0 < e.1)
    (h1 : coeff1 a xs = coeff1 b ys)
    (h2 : coeff2 a xs = coeff2 b ys)
    (h3 : coeff3 a xs = coeff3 b ys)
    (h4 : coeff4 xs = coeff4 ys) :
    (∀ e ∈ xs, e.2 = b) ∧ (∀ e ∈ ys, e.2 = a) := by
  have hd (t : Int) : eval a t xs - eval b t ys = coeff0 a xs - coeff0 b ys := by
    rw [eval_expansion, eval_expansion, h1, h2, h3, h4]
    omega
  have ha := hd (-a)
  have hb := hd (-b)
  rw [eval_center] at ha hb
  have hna := eval_nonnegative b (-a) ys (fun e he => Int.le_of_lt (hpy e he))
  have hnb := eval_nonnegative a (-b) xs (fun e he => Int.le_of_lt (hpx e he))
  have hza : eval b (-a) ys = 0 := by omega
  have hzb : eval a (-b) xs = 0 := by omega
  exact ⟨eval_zero_forces_color a b xs hab hpx hzb,
    eval_zero_forces_color b a ys (Ne.symm hab) hpy hza⟩

#print axioms projected_separation


def moment1 (xs : List Term) : Int := (xs.map fun e => e.1*e.2).sum

def moment2 (xs : List Term) : Int := (xs.map fun e => e.1*e.2*e.2).sum

def deviation (b : Int) (xs : List Term) : Int :=
  (xs.map fun e => e.1*((e.2-b)*(e.2-b))).sum

theorem coeff1_moments (a : Int) (xs : List Term) :
  coeff1 a xs = 2*a*(a*moment1 xs+moment2 xs) := by
  induction xs with
  | nil => simp [coeff1, moment1, moment2]
  | cons e es ih => rcases e with ⟨w,z⟩; simp [coeff1, moment1, moment2] at ih ⊢; grind

theorem coeff2_moments (a : Int) (xs : List Term) :
  coeff2 a xs = a*a*coeff4 xs + 4*a*moment1 xs + moment2 xs := by
  induction xs with
  | nil => simp [coeff2, coeff4, moment1, moment2]
  | cons e es ih => rcases e with ⟨w,z⟩; simp [coeff2, coeff4, moment1, moment2] at ih ⊢; grind

theorem coeff3_moments (a : Int) (xs : List Term) :
  coeff3 a xs = 2*(a*coeff4 xs+moment1 xs) := by
  induction xs with
  | nil => simp [coeff3, coeff4, moment1]
  | cons e es ih => rcases e with ⟨w,z⟩; simp [coeff3, coeff4, moment1] at ih ⊢; grind

theorem deviation_moments (b : Int) (xs : List Term) :
  deviation b xs = moment2 xs - 2*b*moment1 xs + b*b*coeff4 xs := by
  induction xs with
  | nil => simp [deviation, coeff4, moment1, moment2]
  | cons e es ih => rcases e with ⟨w,z⟩; simp [deviation, coeff4, moment1, moment2] at ih ⊢; grind

theorem moment_separation_identity (a b : Int) (xs ys : List Term)
    (h3 : coeff3 a xs = coeff3 b ys) (h4 : coeff4 xs = coeff4 ys) :
    coeff1 a xs - coeff1 b ys - (a+b)*(coeff2 a xs-coeff2 b ys) =
    (a-b)*(deviation b xs+deviation a ys) := by
  simp only [coeff3_moments] at h3
  have hm : moment1 xs = moment1 ys+(b-a)*coeff4 ys := by
    rw [h4] at h3
    have h : a*coeff4 ys+moment1 xs=b*coeff4 ys+moment1 ys := by omega
    grind
  simp only [coeff1_moments, coeff2_moments, deviation_moments, h4, hm]
  grind

theorem deviation_nonnegative (b : Int) (xs : List Term)
    (hp : ∀ e ∈ xs, 0 ≤ e.1) : 0 ≤ deviation b xs := by
  induction xs with
  | nil => simp [deviation]
  | cons e es ih =>
    have he := hp e (by simp)
    have ht : ∀ f ∈ es, 0 ≤ f.1 := fun f hf => hp f (by simp [hf])
    have hh := ih ht
    have hterm := Int.mul_nonneg he (square_nonnegative (e.2-b))
    simp [deviation] at hh ⊢
    omega

theorem deviation_zero (b : Int) (xs : List Term)
    (hp : ∀ e ∈ xs, 0 < e.1) (hz : deviation b xs = 0) :
    ∀ e ∈ xs, e.2 = b := by
  induction xs with
  | nil => simp
  | cons e es ih =>
    have he := hp e (by simp)
    have ht : ∀ f ∈ es, 0 < f.1 := fun f hf => hp f (by simp [hf])
    have hn := deviation_nonnegative b es (fun f hf => Int.le_of_lt (ht f hf))
    have hterm := Int.mul_nonneg (Int.le_of_lt he) (square_nonnegative (e.2-b))
    simp [deviation] at hz hn
    have he0 : e.1 * ((e.2-b)*(e.2-b)) = 0 := by omega
    have ht0 : deviation b es = 0 := by simp [deviation]; omega
    have hc : e.2 = b := by
      rcases Int.mul_eq_zero.mp he0 with h | h
      · omega
      rcases Int.mul_eq_zero.mp h with h | h <;> omega
    intro f hf
    rcases List.mem_cons.mp hf with h | h
    · simpa [h] using hc
    · exact ih ht ht0 f h

-- A short-interval prime pair gives Bezout data for the half-sum and
-- half-difference. We keep that arithmetic premise explicit here.
theorem short_interval_separation (a b T P Q r s : Int) (xs ys : List Term)
    (hp : 0 < P) (hP : 2*P = 2*T+a+b) (hQ : 2*Q = a-b)
    (hBezout : r*P+s*Q=1)
    (hpx : ∀ e ∈ xs, 0 < e.1) (hpy : ∀ e ∈ ys, 0 < e.1)
    (hbound : deviation b xs+deviation a ys < P)
    (h3 : coeff3 a xs = coeff3 b ys) (h4 : coeff4 xs = coeff4 ys)
    (hq : coeff1 a xs+2*T*coeff2 a xs = coeff1 b ys+2*T*coeff2 b ys) :
    (∀ e ∈ xs, e.2=b) ∧ (∀ e ∈ ys, e.2=a) := by
  let D := coeff2 a xs-coeff2 b ys
  let E := deviation b xs+deviation a ys
  have hi := moment_separation_identity a b xs ys h3 h4
  have hrel : P*D + Q*E = 0 := by
    have hq' : coeff1 a xs-coeff1 b ys = -(2*T)*(coeff2 a xs-coeff2 b ys) := by grind
    change P*(coeff2 a xs-coeff2 b ys)+Q*(deviation b xs+deviation a ys)=0
    grind
  have he : E = P*(r*E-s*D) := by grind
  have hx := deviation_nonnegative b xs (fun e he => Int.le_of_lt (hpx e he))
  have hy := deviation_nonnegative a ys (fun e he => Int.le_of_lt (hpy e he))
  have he0 : 0 ≤ E := by omega
  have he1 : E < P := hbound
  have hz : E = 0 := by
    have hc : r*E-s*D = 0 := by
      by_cases hn : r*E-s*D = 0
      · exact hn
      · have hh : r*E-s*D ≤ -1 ∨ 1 ≤ r*E-s*D := by omega
        rcases hh with h | h
        · have hk := Int.mul_le_mul_of_nonneg_left h (Int.le_of_lt hp)
          rw [Int.mul_neg, Int.mul_one] at hk
          omega
        · have hk := Int.mul_le_mul_of_nonneg_left h (Int.le_of_lt hp)
          rw [Int.mul_one] at hk
          omega
    rw [he, hc, Int.mul_zero]
  have hx0 : deviation b xs = 0 := by omega
  have hy0 : deviation a ys = 0 := by omega
  exact ⟨deviation_zero b xs hpx hx0, deviation_zero a ys hpy hy0⟩

#print axioms moment_separation_identity
#print axioms short_interval_separation

end UniversalLabelingProjection
