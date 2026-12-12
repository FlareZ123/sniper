import Std

/-- An augmentation product with an additional hit and a removable generator
    positive on both hit rows cannot have maximum ordinary gain. -/
theorem double_hit_gain (gamma g delta : Int)
    (hg : g=gamma) (hdelta : delta>=2) : g-1+delta>gamma := by omega

/-- High-row cap orientation: theta=B-1 in unnormalized integer units,
    and the opposite arm is positive. Equality of the columns is excluded
    by the double-hit lemma. -/
theorem high_orientation (A B theta : Int)
    (ht : theta=B-1) (hpos : A-theta>0) (hne : A≠B) : A>B := by omega

/-- Odd high rows cannot spend a negative unit of the deficit budget:
    2*B=d+2*diff, diff>=1, so 2*B-1>=d. -/
theorem odd_high_nonnegative (d B diff : Int)
    (h : 2*B=d+2*diff) (hd : diff>=1) : 2*B-1>=d := by omega

/-- Integer parity and the row bounds force every deficit inequality tight. -/
theorem parity_budget (etaL etaW pL pW restEta restP : Int)
    (hL : etaL>=pL-1) (hW : etaW>=pW-1) (hr : restEta>=restP)
    (he : etaL+etaW+restEta=0) (hp : pL+pW+restP>=2) :
    pL+pW+restP=2 ∧ etaL=pL-1 ∧ etaW=pW-1 ∧ restEta=restP := by omega

/-- A list of nonnegative row-budget slacks with zero sum vanishes rowwise. -/
theorem zero_sum_nonnegative (xs : List Int)
    (hn : ∀ x ∈ xs, 0≤x) (hs : xs.sum=0) : ∀ x ∈ xs, x=0 := by
  have nonneg_sum : ∀ ys : List Int, (∀ y ∈ ys, 0≤y) → 0≤ys.sum := by
    intro ys
    induction ys with
    | nil => simp
    | cons y ys ih =>
      intro h
      have hy : 0≤y := h y (by simp)
      have hys : ∀ z ∈ ys, 0≤z := fun z hz => h z (by simp [hz])
      have ht := ih hys
      simp only [List.sum_cons]
      omega
  induction xs with
  | nil => simp
  | cons y ys ih =>
    have hy : 0≤y := hn y (by simp)
    have hys : ∀ z ∈ ys, 0≤z := fun z hz => hn z (by simp [hz])
    have ht := nonneg_sum ys hys
    simp only [List.sum_cons] at hs
    have hy0 : y=0 := by omega
    have hs0 : ys.sum=0 := by omega
    intro x hx
    rcases List.mem_cons.mp hx with hx | hx
    · simpa [hx] using hy0
    · exact ih hys hs0 x hx

/-- Ordinary v-dominant row at tight deficit. The variables Cscaled and
    Pscaled are d*C and d*p, and diff=v-u. The bound is the raw exponent
    inequality sufficient for the shifted cap to be <=V=C-p. -/
theorem ordinary_shift_bound (A B theta Cscaled Pscaled diff : Int)
    (hc : A+B=Cscaled) (hd : 2*diff=2*A-Pscaled)
    (ht : theta>=A) (hp : 2*A>=Pscaled) :
    B+diff-theta<=Cscaled-Pscaled := by omega

/-- Opposite high source w: theta=A-1, and its v-dominant row has
    A=Pscaled/2+diff. The cap at L' does not exceed V=C-p. -/
theorem opposite_high_shift_bound (A B theta Cscaled Pscaled diff : Int)
    (hc : A+B=Cscaled) (hd : 2*A=Pscaled+2*diff)
    (ht : theta=A-1) (hpos : diff>=1) :
    B+diff-theta<=Cscaled-Pscaled := by omega

/-- Shifted L' drops its own source cap by a full unit. -/
theorem own_high_shift_bound (B theta diff : Int)
    (ht : theta=B-1) (hpos : diff>=1) : B-diff-theta<=0 := by omega

/-- A same-length ordinary fitting count with one less total cap has
    strictly larger gain. -/
theorem shift_gain (length caps capsNew gamma : Int)
    (h : length-caps=gamma) (hn : capsNew<=caps-1) :
    length-capsNew>gamma := by omega

#print axioms double_hit_gain
#print axioms high_orientation
#print axioms odd_high_nonnegative
#print axioms parity_budget
#print axioms zero_sum_nonnegative
#print axioms ordinary_shift_bound
#print axioms opposite_high_shift_bound
#print axioms own_high_shift_bound
#print axioms shift_gain
