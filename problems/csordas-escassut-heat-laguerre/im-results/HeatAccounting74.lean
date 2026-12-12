import Std

namespace HeatAccounting74

-- All declarations below are exact rational algebra/finite accounting.
-- The analytic limits and root dynamics are established in the prose review.

/-- An iterated collision ledger with one multiplier and loss per step. -/
def product : List (Rat × Rat) → Rat
  | [] => 1
  | (q, _)::xs => q * product xs

def totalLoss : List (Rat × Rat) → Rat
  | [] => 0
  | (_, j)::xs => j + totalLoss xs

def ledger : Rat → List (Rat × Rat) → Rat → Prop
  | a, [], b => a <= b
  | a, (q,j)::xs, b => 0 <= q ∧ q <= 1 ∧ 0 <= j ∧
      ∃ v : Rat, q*a-j <= v ∧ ledger v xs b

theorem loss_nonneg (steps : List (Rat × Rat)) (a b : Rat)
    (h : ledger a steps b) : 0 <= totalLoss steps := by
  induction steps generalizing a with
  | nil => simp [totalLoss]
  | cons x xs ih =>
    rcases x with ⟨q,j⟩
    simp [ledger] at h
    obtain ⟨_,_,hj,v,_,hv⟩ := h
    have ht := ih v hv
    simp [totalLoss]
    grind

theorem product_bounds (steps : List (Rat × Rat)) (a b : Rat)
    (h : ledger a steps b) : 0 <= product steps ∧ product steps <= 1 := by
  induction steps generalizing a with
  | nil => simp [product]; decide
  | cons x xs ih =>
    rcases x with ⟨q,j⟩
    simp [ledger] at h
    obtain ⟨hq0,hq1,_,v,_,hv⟩ := h
    obtain ⟨hp0,hp1⟩ := ih v hv
    have h0 := Rat.mul_nonneg hq0 hp0
    have h1 := Rat.mul_nonneg hp0 (show 0 <= 1-q by grind)
    simp [product]
    grind

/-- If each step obeys W_next ≥ q W_old − jump, then the total loss
    plus final W is at least the product of multipliers times initial W. -/
theorem collision_ledger (steps : List (Rat × Rat)) (a b : Rat)
    (h : ledger a steps b) : product steps * a <= b + totalLoss steps := by
  induction steps generalizing a with
  | nil =>
    simp [ledger] at h
    simp [product,totalLoss]
    grind
  | cons x xs ih =>
    rcases x with ⟨q,j⟩
    simp [ledger] at h
    obtain ⟨hq0,hq1,hj,v,hav,hvb⟩ := h
    have hi := ih v hvb
    obtain ⟨hp0,hp1⟩ := product_bounds xs v b hvb
    have h1 := Rat.mul_nonneg hp0 (show 0 <= v - (q*a-j) by grind)
    have h2 := Rat.mul_nonneg hj (show 0 <= 1-product xs by grind)
    simp [product,totalLoss]
    grind

/-- The factor 1-cv is uniformly bounded in [1-cA,1]. -/
theorem height_factor (c v A : Rat) (hc : 0 <= c) (hv : 0 <= v)
    (hva : v <= A) : 1-c*A <= 1-c*v ∧ 1-c*v <= 1 := by
  have h1 := Rat.mul_nonneg hc (show 0 <= A-v by grind)
  have h2 := Rat.mul_nonneg hc hv
  grind

/-- If y² ≥ 0 and R² > 0, the scaled rational weight lies in [0,1]
    and satisfies the exact deficit identity after clearing denominator. -/
theorem weight_deficit (r2 y2 w : Rat) (hr : 0 < r2) (hy : 0 <= y2)
    (hw : (r2+y2)*w = r2) :
    0 < w ∧ w <= 1 ∧ (r2+y2)*(1-w)=y2 := by
  have hpos : 0 < r2+y2 := by grind
  constructor
  · by_cases h : 0 < w
    · exact h
    · have h0 := Rat.mul_nonneg (show 0 <= r2+y2 by grind) (show 0 <= -w by grind)
      grind
  constructor
  · by_cases h : w <= 1
    · exact h
    · have h0 := Rat.mul_pos hpos (show 0 < w-1 by grind)
      grind
  · grind

/-- Exact anchor subtraction is valid even when the linear coefficient
    of the finite canonical approximation itself diverges. -/
theorem anchor_cancel (b a self near far oldNear oldFar : Rat)
    (ha : a = b+self+oldNear+oldFar) :
    b+near+far = a-self+near+(far-oldFar)-oldNear := by grind

/-- Denominator identity for the conjugate-paired canonical factor on iY. -/
theorem imaginary_pair (u v Y : Rat) :
    (u*u+(Y-v)*(Y-v))*(u*u+(Y+v)*(Y+v))-(u*u+v*v)*(u*u+v*v)
      = Y*Y*(2*u*u+Y*Y-2*v*v) := by grind

/-- Exact denominator cancellation for the near-weight derivative,
    after expanding w(u)=1/(R²+u²). -/
theorem weight_diff (r2 u v wu wv : Rat)
    (hu : (r2+u*u)*wu=1) (hv : (r2+v*v)*wv=1) :
    wu-wv=(v-u)*(v+u)*wu*wv := by
  calc
    wu-wv = wu*((r2+v*v)*wv)-wv*((r2+u*u)*wu) := by rw [hu,hv]; grind
    _ = (v-u)*(v+u)*wu*wv := by grind

#print axioms loss_nonneg
#print axioms product_bounds
#print axioms collision_ledger
#print axioms height_factor
#print axioms weight_deficit
#print axioms anchor_cancel
#print axioms imaginary_pair
#print axioms weight_diff
end HeatAccounting74
