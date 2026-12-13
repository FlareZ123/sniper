import Std

/-! Dimension-free weighted extension of A40's antipodal projection bound.
The real Euclidean projection and trace-rank inequality are proved in the
accompanying manuscript. These are exact scalar and summation certificates. -/
namespace WeightedAntipodalRank57

theorem ordinary_entry (x : Int) (hx : x = -2 ∨ x = 0 ∨ x = 2) :
    x*x = -2*x + (if x = 2 then 8 else 0) := by
  rcases hx with h|h|h <;> subst x <;> decide

theorem exceptional_entry (x : Int) (hx : x = -1 ∨ x = 1) :
    x*x ≤ -2*x+3 := by
  rcases hx with h|h <;> subst x <;> decide

theorem exceptional_equality (x : Int) (hx : x = -1 ∨ x = 1) :
    x*x = -2*x+3 ↔ x=1 := by
  rcases hx with h|h <;> subst x <;> decide

/-- Cleared-denominator versions of the continuous spherical inequalities. -/
theorem continuous_negative (x D : Int) (hlo : -2*D ≤ x) (hhi : x ≤ 0) :
    x*x ≤ -2*D*x := by
  have h := Int.mul_nonpos_of_nonpos_of_nonneg hhi (show 0≤x+2*D by omega)
  have he : x*(x+2*D)=x*x+2*D*x := by grind
  rw [he] at h
  have he' : -2*D*x=-(2*D*x) := by grind
  rw [he']
  omega

theorem continuous_positive (x D : Int) (_hD : 0 ≤ D) (hlo : 0 ≤ x) (hhi : x ≤ 2*D) :
    x*x+2*D*x ≤ 8*D*D := by
  have h := Int.mul_nonneg (show 0≤2*D-x by omega) (show 0≤x+4*D by omega)
  have he : (2*D-x)*(x+4*D)=8*D*D-x*x-2*D*x := by grind
  rw [he] at h
  omega

theorem continuous_exceptional (x D : Int) (_hD : 0 ≤ D) (hlo : -2*D ≤ x) (hhi : x ≤ D) :
    x*x+2*D*x ≤ 3*D*D := by
  have h := Int.mul_nonneg (show 0≤D-x by omega) (show 0≤x+3*D by omega)
  have he : (D-x)*(x+3*D)=3*D*D-x*x-2*D*x := by grind
  rw [he] at h
  omega

/-- The residual squared lengths are 4 and 3. Multiplying the free vectors by
    sqrt(3), and the attached vectors by 2, gives squared length 12 in both cases. -/
def weight (attached : Bool) : Int := if attached then 4 else 3
def lengthSq (attached : Bool) : Int := if attached then 3 else 4

theorem weighted_diagonal (a : Bool) : weight a * lengthSq a = 12 := by
  cases a <;> decide

theorem weighted_sum_diagonal (a : Bool) :
    weight a * weight a * lengthSq a = (if a then 48 else 36) := by
  cases a <;> decide

/-- An unordered off-diagonal pair. Exceptional means two attachments to the
    same full line. Positive ordinary pairs have two free endpoints. -/
structure Entry where
  attached1 : Bool
  attached2 : Bool
  exceptional : Bool
  inner : Int

def valid (e : Entry) : Prop :=
  if e.exceptional then
    e.attached1 = true ∧ e.attached2 = true ∧ (e.inner = -1 ∨ e.inner = 1)
  else
    e.inner = -2 ∨ e.inner = 0 ∨
    (e.inner = 2 ∧ e.attached1 = false ∧ e.attached2 = false)

def weightedInner (e : Entry) : Int := weight e.attached1 * weight e.attached2 * e.inner
def weightedSquare (e : Entry) : Int := weight e.attached1 * weight e.attached2 * (e.inner*e.inner)
def ordinaryPositive (e : Entry) : Int := if !e.exceptional && e.inner == 2 then 1 else 0
def specialPair (e : Entry) : Int := if e.exceptional then 1 else 0

theorem entry_bound (e : Entry) (h : valid e) :
    weightedSquare e ≤ -2 * weightedInner e + 72 * ordinaryPositive e + 48 * specialPair e := by
  rcases e with ⟨a,b,c,x⟩
  cases a <;> cases b <;> cases c <;> simp [valid] at h <;>
    simp [weightedSquare, weightedInner, weight, ordinaryPositive, specialPair] <;> grind

/-- The per-entry inequality is lifted to arbitrary finite lists, not just
    a checked finite parameter table. Every unordered off-diagonal pair occurs once. -/
theorem sum_entry_bound (es : List Entry) (h : ∀ e ∈ es, valid e) :
    (es.map weightedSquare).sum ≤ -2 * (es.map weightedInner).sum +
      72 * (es.map ordinaryPositive).sum + 48 * (es.map specialPair).sum := by
  induction es with
  | nil => simp
  | cons e es ih =>
    have he := entry_bound e (h e (by simp))
    have hs := ih (fun x hx => h x (by simp [hx]))
    simp only [List.map_cons, List.sum_cons]
    omega

/-- For a residual set of f free and a attached vectors, the weighted sum
    of the original residuals has nonnegative squared norm. The off-diagonal
    positive pairs form a matching on the f free vectors, while exceptional
    pairs form a matching on the a attached vectors. -/
theorem weightedFrobenius (f a r p c inner F : Int)
    (hr : r = f+a)
    (hp : 2*p ≤ f) (hc : 2*c ≤ a)
    (hsum : 0 ≤ 36*f+48*a+2*inner)
    (hF : F ≤ 144*r-4*inner+144*p+96*c) :
    F ≤ 288*r := by omega

/-- The trace inequality for the scaled Gram matrix now has no dimension cap. -/
theorem dimensionFreeResidual (q f a r p c inner F : Int)
    (hq : 0 ≤ q) (hr0 : 0 ≤ r) (hr : r=f+a)
    (hp : 2*p ≤ f) (hc : 2*c ≤ a)
    (hsum : 0 ≤ 36*f+48*a+2*inner)
    (hF : F ≤ 144*r-4*inner+144*p+96*c)
    (hrank : (12*r)*(12*r) ≤ q*F) : r ≤ 2*q := by
  have hf := weightedFrobenius f a r p c inner F hr hp hc hsum hF
  have h := Int.le_trans hrank (Int.mul_le_mul_of_nonneg_left hf hq)
  by_cases hn : r ≤ 2*q
  · exact hn
  exfalso
  have hrp : 0 < 144*r := by omega
  have hlt : 2*q < r := by omega
  have hmul := Int.mul_lt_mul_of_pos_left hlt hrp
  have h1 : 144*r*(2*q) = q*(288*r) := by grind
  have h2 : 144*r*r = (12*r)*(12*r) := by grind
  rw [h1,h2] at hmul
  omega

theorem dimensionFreeMatchingRank (d n z q f a r p c inner F : Int)
    (_hz : 0 ≤ z) (hzd : z ≤ d) (hq : q=d-z) (hn : n=2*z+r)
    (hr0 : 0 ≤ r) (hr : r=f+a)
    (hp : 2*p ≤ f) (hc : 2*c ≤ a)
    (hsum : 0 ≤ 36*f+48*a+2*inner)
    (hF : F ≤ 144*r-4*inner+144*p+96*c)
    (hrank : (12*r)*(12*r) ≤ q*F) : n ≤ 2*d := by
  have := dimensionFreeResidual q f a r p c inner F (by omega) hr0 hr hp hc hsum hF hrank
  omega

/-- Equality in the scalar Frobenius bound forces both matching budgets tight
    and the weighted residual sum zero. -/
theorem equalityBudgets (f a r p c inner F : Int)
    (hr : r=f+a) (hp : 2*p ≤ f) (hc : 2*c ≤ a)
    (hsum : 0 ≤ 36*f+48*a+2*inner)
    (hF : F ≤ 144*r-4*inner+144*p+96*c) (heq : F=288*r) :
    2*p=f ∧ 2*c=a ∧ 36*f+48*a+2*inner=0 ∧
      F=144*r-4*inner+144*p+96*c := by omega

/-- The equal-rank row budget forbids nonorthogonal free/attached pairs. -/
theorem equality_free_row (kff kfa : Int)
    (hff : 1 ≤ kff) (hfa : 0 ≤ kfa) (h : 36*kff+48*kfa=144) :
    kff=4 ∧ kfa=0 := by omega

theorem equality_attached_row (kaa : Int) (h : 16+64*kaa=144) : kaa=2 := by omega

#print axioms continuous_negative
#print axioms continuous_positive
#print axioms continuous_exceptional
#print axioms ordinary_entry
#print axioms exceptional_entry
#print axioms exceptional_equality
#print axioms weighted_diagonal
#print axioms weighted_sum_diagonal
#print axioms entry_bound
#print axioms sum_entry_bound
#print axioms weightedFrobenius
#print axioms dimensionFreeResidual
#print axioms dimensionFreeMatchingRank
#print axioms equalityBudgets
#print axioms equality_free_row
#print axioms equality_attached_row
end WeightedAntipodalRank57
