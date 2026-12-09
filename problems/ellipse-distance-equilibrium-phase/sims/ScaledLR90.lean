import Std

namespace ScaledLR90

/-- Exact rational boxes for the final determinant arithmetic. The analytic
    derivative enclosures are supplied separately by the obstacle checker. -/
structure Box where
  lo : Rat
  hi : Rat
  deriving Inhabited

def Box.mem (b : Box) (x : Rat) : Prop := b.lo ≤ x ∧ x ≤ b.hi

def Box.add (a b : Box) : Box := ⟨a.lo+b.lo,a.hi+b.hi⟩
def Box.sub (a b : Box) : Box := ⟨a.lo-b.hi,a.hi-b.lo⟩
def Box.mul (a b : Box) : Box :=
  ⟨min (min (a.lo*b.lo) (a.lo*b.hi)) (min (a.hi*b.lo) (a.hi*b.hi)),
   max (max (a.lo*b.lo) (a.lo*b.hi)) (max (a.hi*b.lo) (a.hi*b.hi))⟩

theorem min_bounds (a b : Rat) : min a b ≤ a ∧ min a b ≤ b := by
  rw [Rat.min_def]
  split <;> grind

theorem max_bounds (a b : Rat) : a ≤ max a b ∧ b ≤ max a b := by
  rw [Rat.max_def]
  split <;> grind

theorem min_lower (a b c : Rat) (ha : c ≤ a) (hb : c ≤ b) : c ≤ min a b := by
  rw [Rat.min_def]
  split <;> assumption

theorem max_upper (a b c : Rat) (ha : a ≤ c) (hb : b ≤ c) : max a b ≤ c := by
  rw [Rat.max_def]
  split <;> assumption

theorem line_mul (a b x y : Rat) (ha : a ≤ x) (hb : x ≤ b) :
    min (a*y) (b*y) ≤ x*y ∧ x*y ≤ max (a*y) (b*y) := by
  have hmin := min_bounds (a*y) (b*y)
  have hmax := max_bounds (a*y) (b*y)
  by_cases hy : 0 ≤ y
  · have h1 := Rat.mul_le_mul_of_nonneg_right ha hy
    have h2 := Rat.mul_le_mul_of_nonneg_right hb hy
    grind
  · have hy' : 0 ≤ -y := by grind
    have h1 := Rat.mul_le_mul_of_nonneg_right ha hy'
    have h2 := Rat.mul_le_mul_of_nonneg_right hb hy'
    rw [Rat.mul_neg,Rat.mul_neg] at h1 h2
    grind

theorem Box.add_mem {a b : Box} {x y : Rat} (hx : a.mem x) (hy : b.mem y) :
    (a.add b).mem (x+y) := by
  simp [Box.mem,Box.add] at *
  grind

theorem Box.sub_mem {a b : Box} {x y : Rat} (hx : a.mem x) (hy : b.mem y) :
    (a.sub b).mem (x-y) := by
  simp [Box.mem,Box.sub] at *
  grind

theorem Box.mul_mem {a b : Box} {x y : Rat} (hx : a.mem x) (hy : b.mem y) :
    (a.mul b).mem (x*y) := by
  have ax := line_mul a.lo a.hi x y hx.1 hx.2
  have bylo := line_mul b.lo b.hi y a.lo hy.1 hy.2
  have byhi := line_mul b.lo b.hi y a.hi hy.1 hy.2
  simp only [Rat.mul_comm b.lo a.lo,Rat.mul_comm b.hi a.lo,Rat.mul_comm y a.lo] at bylo
  simp only [Rat.mul_comm b.lo a.hi,Rat.mul_comm b.hi a.hi,Rat.mul_comm y a.hi] at byhi
  simp only [Box.mem,Box.mul]
  constructor
  · apply Rat.le_trans _ ax.1
    apply min_lower
    · exact Rat.le_trans (min_bounds _ _).1 bylo.1
    · exact Rat.le_trans (min_bounds _ _).2 byhi.1
  · apply Rat.le_trans ax.2
    apply max_upper
    · exact Rat.le_trans bylo.2 (max_bounds _ _).1
    · exact Rat.le_trans byhi.2 (max_bounds _ _).2

/-- Algebraic product identity in the mixed logarithmic derivative. -/
theorem determinant_identity (q qx qxx w wx d dx j : Rat) :
  q*wx - w*qx + d*(q*qxx-qx*qx)+dx*q*qx+j*q*q =
  q*(wx+d*qxx+dx*qx+j*q) - (w+d*qx)*qx := by grind

def det (q qx qxx w wx d dx j : Rat) : Rat :=
  q*wx - w*qx + d*(q*qxx-qx*qx)+dx*q*qx+j*q*q

def detBox (q qx qxx w wx d dx j : Box) : Box :=
  (((q.mul wx).sub (w.mul qx)).add (d.mul ((q.mul qxx).sub (qx.mul qx)))).add
    ((dx.mul q).mul qx) |>.add ((j.mul q).mul q)

theorem det_mem {q qx qxx w wx d dx j : Rat} {Q Qx Qxx W Wx D Dx J : Box}
  (hq : Q.mem q) (hqx : Qx.mem qx) (hqxx : Qxx.mem qxx)
  (hw : W.mem w) (hwx : Wx.mem wx) (hd : D.mem d) (hdx : Dx.mem dx) (hj : J.mem j) :
    (detBox Q Qx Qxx W Wx D Dx J).mem (det q qx qxx w wx d dx j) := by
  exact Box.add_mem (Box.add_mem
    (Box.add_mem (Box.sub_mem (Box.mul_mem hq hwx) (Box.mul_mem hw hqx))
      (Box.mul_mem hd (Box.sub_mem (Box.mul_mem hq hqxx) (Box.mul_mem hqx hqx))))
    (Box.mul_mem (Box.mul_mem hdx hq) hqx))
    (Box.mul_mem (Box.mul_mem hj hq) hq)

/-- Dyadic aspect slab and target radius satisfy the rational constants in
    the elementary chart displacement argument. -/
def h0 : Rat := 7/64
def delta : Rat := 1/16777216
def radius : Rat := 16*delta

theorem chart_arithmetic :
    1/10 < h0-delta ∧ h0+delta < 33/256 ∧
    (3/10 : Rat)*(3/10) < h0-delta ∧
    (h0+delta) < (16/15 : Rat)*(16/15)*h0 ∧
    2*(25/12 : Rat)*(5/3) < 7 ∧
    (7/(3/4 : Rat) + (5/3)/(3/10 : Rat)) < 16 := by decide +kernel

/-- Decimal outward rational hulls of BOTH half-boxes around x=1/4.
    These are intentionally wider than the binary64 diagnostic intervals. -/
def positiveInputs : List Box :=
 [⟨-621949/1000000,-621758/1000000⟩,
  ⟨5562406/1000000,5564953/1000000⟩,
  ⟨-45172121/1000000,-45122874/1000000⟩,
  ⟨-412743/1000000,-412177/1000000⟩,
  ⟨-53767/1000000,-44175/1000000⟩,
  ⟨128529/1000000,128532/1000000⟩,
  ⟨542130/1000000,542132/1000000⟩,
  ⟨332419/1000000,332423/1000000⟩]

/-- Decimal outward rational hulls of BOTH half-boxes around x=47/64. -/
def negativeInputs : List Box :=
 [⟨-4977797/1000000000,-4971759/1000000000⟩,
  ⟨60638580/1000000000,60697363/1000000000⟩,
  ⟨-588463903/1000000000,-587555382/1000000000⟩,
  ⟨-24456057/1000000000,-24420120/1000000000⟩,
  ⟨187840774/1000000000,188308299/1000000000⟩,
  ⟨451654743/1000000000,451657699/1000000000⟩,
  ⟨831325344/1000000000,831327812/1000000000⟩,
  ⟨817956954/1000000000,817960603/1000000000⟩]

def evalInputs (b : List Box) : Box :=
  detBox b[0]! b[1]! b[2]! b[3]! b[4]! b[5]! b[6]! b[7]!

theorem positive_final : 0 < (evalInputs positiveInputs).lo := by decide +kernel

theorem negative_final : (evalInputs negativeInputs).hi < 0 := by decide +kernel

theorem positive_sign (q qx qxx w wx d dx j : Rat)
    (hq : positiveInputs[0]!.mem q) (hqx : positiveInputs[1]!.mem qx)
    (hqxx : positiveInputs[2]!.mem qxx) (hw : positiveInputs[3]!.mem w)
    (hwx : positiveInputs[4]!.mem wx) (hd : positiveInputs[5]!.mem d)
    (hdx : positiveInputs[6]!.mem dx) (hj : positiveInputs[7]!.mem j) :
    0 < det q qx qxx w wx d dx j := by
  have h : (evalInputs positiveInputs).mem (det q qx qxx w wx d dx j) :=
    det_mem hq hqx hqxx hw hwx hd hdx hj
  have h0 := positive_final
  have h1 := h.1
  grind

theorem negative_sign (q qx qxx w wx d dx j : Rat)
    (hq : negativeInputs[0]!.mem q) (hqx : negativeInputs[1]!.mem qx)
    (hqx3 : negativeInputs[2]!.mem qxx) (hw : negativeInputs[3]!.mem w)
    (hwx : negativeInputs[4]!.mem wx) (hd : negativeInputs[5]!.mem d)
    (hdx : negativeInputs[6]!.mem dx) (hj : negativeInputs[7]!.mem j) :
    det q qx qxx w wx d dx j < 0 := by
  have h : (evalInputs negativeInputs).mem (det q qx qxx w wx d dx j) :=
    det_mem hq hqx hqx3 hw hwx hd hdx hj
  have h0 := negative_final
  have h1 := h.2
  grind

theorem normalized_sign (q N m : Rat) (hq : q < 0) (heq : N = (q*q)*m) :
    (0 < N ↔ 0 < m) ∧ (N < 0 ↔ m < 0) := by
  have hneg : 0 < -q := by grind
  have hp := Rat.mul_pos hneg hneg
  have hq2 : 0 < q*q := by simpa [Rat.neg_mul,Rat.mul_neg,Rat.neg_neg] using hp
  rw [heq]
  exact ⟨Rat.mul_pos_iff_of_pos_left hq2, Rat.mul_neg_iff_of_pos_left hq2⟩

-- The largest target z0 = sqrt(C0)*(47/64) is strictly below 5/8.
theorem target_square : (25/4 : Rat)*h0*(47/64)*(47/64) < (5/8 : Rat)*(5/8) := by decide +kernel

#print axioms determinant_identity
#print axioms det_mem
#print axioms chart_arithmetic
#print axioms positive_final
#print axioms negative_final
#print axioms positive_sign
#print axioms negative_sign
#print axioms normalized_sign
#print axioms target_square

end ScaledLR90
