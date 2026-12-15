import Lean

namespace FanRectangle16

-- Exact rational interval propagation; the same endpoint inequalities hold
-- over the reals by ordered-field arithmetic. No floating-point tests.
def B (x l u : Rat) : Prop := l <= x /\ x <= u

theorem bc (x : Rat) : B x x x := ⟨Rat.le_refl, Rat.le_refl⟩

theorem bw {x l u l' u' : Rat} (h : B x l u) (hl : l' <= l) (hu : u <= u') : B x l' u' :=
  ⟨Rat.le_trans hl h.1, Rat.le_trans h.2 hu⟩

theorem ba {a b l u m n : Rat} (ha : B a l u) (hb : B b m n) : B (a+b) (l+m) (u+n) := by
  unfold B at *
  grind

theorem bs {a b l u m n : Rat} (ha : B a l u) (hb : B b m n) : B (a-b) (l-n) (u-m) := by
  unfold B at *
  grind

theorem bm {a b l u m n : Rat} (ha : B a l u) (hb : B b m n) (hl : 0 <= l) (hm : 0 <= m) :
    B (a*b) (l*m) (u*n) := by
  have ha0 := Rat.le_trans hl ha.1
  have hb0 := Rat.le_trans hm hb.1
  have hu0 := Rat.le_trans ha0 ha.2
  exact ⟨Rat.le_trans (Rat.mul_le_mul_of_nonneg_right ha.1 hm) (Rat.mul_le_mul_of_nonneg_left hb.1 ha0),
    Rat.le_trans (Rat.mul_le_mul_of_nonneg_right ha.2 hb0) (Rat.mul_le_mul_of_nonneg_left hb.2 hu0)⟩

theorem bd {a b l u m n : Rat} (ha : B a l u) (hb : B b m n) (hl : 0 <= l) (hm : 0 < m) :
    B (a/b) (l/n) (u/m) := by
  have hb0 : 0 < b := by unfold B at hb; grind
  have hn0 : 0 < n := by unfold B at hb; grind
  have hu0 := Rat.le_trans (Rat.le_trans hl ha.1) ha.2
  have hln : 0 <= l/n := by
    rw [Rat.div_def]
    exact Rat.mul_nonneg hl (Rat.le_of_lt (Rat.inv_pos.mpr hn0))
  have hum : 0 <= u/m := by
    rw [Rat.div_def]
    exact Rat.mul_nonneg hu0 (Rat.le_of_lt (Rat.inv_pos.mpr hm))
  constructor
  · apply Rat.le_of_mul_le_mul_right _ hb0
    calc
      (l/n)*b <= (l/n)*n := Rat.mul_le_mul_of_nonneg_left hb.2 hln
      _ = l := Rat.div_mul_cancel (Rat.ne_of_gt hn0)
      _ <= a := ha.1
      _ = (a/b)*b := (Rat.div_mul_cancel (Rat.ne_of_gt hb0)).symm
  · apply Rat.le_of_mul_le_mul_right _ hb0
    calc
      (a/b)*b = a := Rat.div_mul_cancel (Rat.ne_of_gt hb0)
      _ <= u := ha.2
      _ = (u/m)*m := (Rat.div_mul_cancel (Rat.ne_of_gt hm)).symm
      _ <= (u/m)*b := Rat.mul_le_mul_of_nonneg_left hb.1 hum

theorem lowerStrict {x l u k : Rat} (h : B x l u) (hk : k < l) : k < x := by
  unfold B at h
  grind

theorem upperStrict {x l u k : Rat} (h : B x l u) (hk : u < k) : x < k := by
  unfold B at h
  grind

theorem separated {x y l u m n : Rat} (hx : B x l u) (hy : B y m n) (h : u < m) : x < y := by
  unfold B at hx hy
  grind

def p (x y : Rat) : Rat := y*(x*x)/(1+x*x)
def q (x y : Rat) : Rat := x*(y*y)/(1+y*y)
def z (x y : Rat) : Rat := (1-x*y)/(x+y)
def a (x : Rat) : Rat := 1/x-x
def l2 (x y : Rat) : Rat := x*z x y-p x y*a x
def r2 (x y : Rat) : Rat := y*z x y-q x y*a y

-- The fixed cutoff 4 works on this entire box, not merely at the seed.
theorem uniform_box (x y : Rat) (hx : B x (53/200) (27/100)) (hy : B y (7/20) (9/25)) :
    0 < p x y /\ 0 < q x y /\ q x y < x /\ x < 4 /\ x*y < 1 /\
    0 < r2 x y /\ 0 < 1-r2 x y /\
    1 < l2 x y + p x y*(1/q x y-q x y) /\
    0 < l2 x y-p x y*(15/4) /\
    (1-r2 x y)*(1-r2 x y) < 4*q x y*(4-q x y) /\
    (1+x*x)*(1+y*y) < 4 := by
  have xx := bm hx hx (by grind) (by grind)
  have yy := bm hy hy (by grind) (by grind)
  have xy := bm hx hy (by grind) (by grind)
  have px := bd (bm hy xx (by grind) (by grind)) (ba (bc 1) xx) (by grind) (by grind)
  have qy := bd (bm hx yy (by grind) (by grind)) (ba (bc 1) yy) (by grind) (by grind)
  have zz := bd (bs (bc 1) xy) (ba hx hy) (by grind) (by grind)
  have ax := bs (bd (bc 1) hx (by grind) (by grind)) hx
  have ay := bs (bd (bc 1) hy (by grind) (by grind)) hy
  have hp : B (p x y) (229/10000) (246/10000) := by
    exact bw px (by grind) (by grind)
  have hq : B (q x y) (287/10000) (312/10000) := by
    exact bw qy (by grind) (by grind)
  have hz : B (z x y) (1433/1000) (1476/1000) := by
    exact bw zz (by grind) (by grind)
  have ha : B (a x) (3433/1000) (3509/1000) := by
    exact bw ax (by grind) (by grind)
  have hb : B (a y) (2417/1000) (2508/1000) := by
    exact bw ay (by grind) (by grind)
  have hl : B (l2 x y) (292/1000) (320/1000) := by
    exact bw (bs (bm hx hz (by grind) (by grind)) (bm hp ha (by grind) (by grind))) (by grind) (by grind)
  have hr : B (r2 x y) (422/1000) (462/1000) := by
    exact bw (bs (bm hy hz (by grind) (by grind)) (bm hq hb (by grind) (by grind))) (by grind) (by grind)
  have hsmall := ba hl (bm hp (bs (bd (bc 1) hq (by grind) (by grind)) hq) (by grind) (by grind))
  have hfour := bs hl (bm hp (bc (15/4)) (by grind) (by grind))
  have hdef := bs (bc 1) hr
  have hsq := bm hdef hdef (by grind) (by grind)
  have htail := bm (bm (bc 4) hq (by grind) (by grind)) (bs (bc 4) hq) (by grind) (by grind)
  have hstable := bm (ba (bc 1) xx) (ba (bc 1) yy) (by grind) (by grind)
  exact ⟨lowerStrict hp (by grind), lowerStrict hq (by grind), separated hq hx (by grind),
    upperStrict hx (by grind), upperStrict xy (by grind), lowerStrict hr (by grind),
    lowerStrict hdef (by grind), lowerStrict hsmall (by grind), lowerStrict hfour (by grind),
    separated hsq htail (by grind), upperStrict hstable (by grind)⟩

end FanRectangle16

#print axioms FanRectangle16.bm
#print axioms FanRectangle16.bd
#print axioms FanRectangle16.uniform_box
