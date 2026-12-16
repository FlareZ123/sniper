import Std.Tactic

set_option maxHeartbeats 0

def b20 (x : Rat) := (1-x)*(1-x)
def b21 (x : Rat) := 2*x*(1-x)
def b22 (x : Rat) := x*x
def b30 (x : Rat) := (1-x)*(1-x)*(1-x)
def b31 (x : Rat) := 3*x*(1-x)*(1-x)
def b32 (x : Rat) := 3*x*x*(1-x)
def b33 (x : Rat) := x*x*x

def gap (t x y h : Rat) :=
  let u := (1-2*t)*(t-h/2)+(x-t)*(y-t)
  let d := fun z => (1-t-z)*(z+t-h)
  (1-x-y)*u-d x*d y+u*u

def cert (T X Y Z : Rat) : Rat :=
  b30 T * b20 X * b20 Y * (924 * b20 Z + 1086 * b21 Z + 1248 * b22 Z) +
  b30 T * (b20 X * b21 Y + b21 X * b20 Y) * (438 * b20 Z + 519 * b21 Z + 600 * b22 Z) +
  b30 T * (b20 X * b22 Y + b22 X * b20 Y) * (168 * b20 Z + 204 * b21 Z + 240 * b22 Z) +
  b30 T * b21 X * b21 Y * (186 * b20 Z + 213 * b21 Z + 240 * b22 Z) +
  b30 T * (b21 X * b22 Y + b22 X * b21 Y) * (66 * b20 Z + 69 * b21 Z + 72 * b22 Z) +
  b30 T * b22 X * b22 Y * (12 * b20 Z + 6 * b21 Z) +
  b31 T * b20 X * b20 Y * (265 * b20 Z + 274 * b21 Z + 256 * b22 Z) +
  b31 T * (b20 X * b21 Y + b21 X * b20 Y) * (175 * b20 Z + 178 * b21 Z + 160 * b22 Z) +
  b31 T * (b20 X * b22 Y + b22 X * b20 Y) * (109 * b20 Z + 110 * b21 Z + 96 * b22 Z) +
  b31 T * b21 X * b21 Y * (102 * b20 Z + 99 * b21 Z + 80 * b22 Z) +
  b31 T * (b21 X * b22 Y + b22 X * b21 Y) * (53 * b20 Z + 48 * b21 Z + 32 * b22 Z) +
  b31 T * b22 X * b22 Y * (21 * b20 Z + 14 * b21 Z) +
  b32 T * b20 X * b20 Y * (74 * b20 Z + 62 * b21 Z + 32 * b22 Z) +
  b32 T * (b20 X * b21 Y + b21 X * b20 Y) * (62 * b20 Z + 51 * b21 Z + 24 * b22 Z) +
  b32 T * (b20 X * b22 Y + b22 X * b20 Y) * (50 * b20 Z + 40 * b21 Z + 16 * b22 Z) +
  b32 T * b21 X * b21 Y * (50 * b20 Z + 40 * b21 Z + 16 * b22 Z) +
  b32 T * (b21 X * b22 Y + b22 X * b21 Y) * (38 * b20 Z + 29 * b21 Z + 8 * b22 Z) +
  b32 T * b22 X * b22 Y * (26 * b20 Z + 18 * b21 Z) +
  b33 T * b20 X * b20 Y * (27 * b20 Z + 18 * b21 Z) +
  b33 T * (b20 X * b21 Y + b21 X * b20 Y) * (27 * b20 Z + 18 * b21 Z) +
  b33 T * (b20 X * b22 Y + b22 X * b20 Y) * (27 * b20 Z + 18 * b21 Z) +
  b33 T * b21 X * b21 Y * (27 * b20 Z + 18 * b21 Z) +
  b33 T * (b21 X * b22 Y + b22 X * b21 Y) * (27 * b20 Z + 18 * b21 Z) +
  b33 T * b22 X * b22 Y * (27 * b20 Z + 18 * b21 Z)

theorem gap_expansion (T X Y Z : Rat) :
    let t := T/3
    let x := t+(1-T)*X/3
    let y := t+(1-T)*Y/3
    let h := 2*t*(1-(3+Z)/4)
    1296 * gap t x y h = t * (cert T X Y Z + 48*(1-T)) := by
  simp only [gap, cert, b20,b21,b22,b30,b31,b32,b33]
  grind

#print axioms gap_expansion

theorem basis2_nonnegative (x : Rat) (h0 : 0 ≤ x) (h1 : x ≤ 1) :
    0 ≤ b20 x ∧ 0 ≤ b21 x ∧ 0 ≤ b22 x := by
  have h : 0 ≤ 1-x := by grind
  exact ⟨Rat.mul_nonneg h h, Rat.mul_nonneg (Rat.mul_nonneg (by decide) h0) h, Rat.mul_nonneg h0 h0⟩

theorem basis3_nonnegative (x : Rat) (h0 : 0 ≤ x) (h1 : x ≤ 1) :
    0 ≤ b30 x ∧ 0 ≤ b31 x ∧ 0 ≤ b32 x ∧ 0 ≤ b33 x := by
  have h : 0 ≤ 1-x := by grind
  exact ⟨Rat.mul_nonneg (Rat.mul_nonneg h h) h,
    Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (by decide) h0) h) h,
    Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (by decide) h0) h0) h,
    Rat.mul_nonneg (Rat.mul_nonneg h0 h0) h0⟩

theorem cert_nonnegative (T X Y Z : Rat)
    (hT0 : 0 ≤ T) (hT1 : T ≤ 1) (hX0 : 0 ≤ X) (hX1 : X ≤ 1)
    (hY0 : 0 ≤ Y) (hY1 : Y ≤ 1) (hZ0 : 0 ≤ Z) (hZ1 : Z ≤ 1) :
    0 ≤ cert T X Y Z := by
  obtain ⟨ht0,ht1,ht2,ht3⟩ := basis3_nonnegative T hT0 hT1
  obtain ⟨hx0,hx1,hx2⟩ := basis2_nonnegative X hX0 hX1
  obtain ⟨hy0,hy1,hy2⟩ := basis2_nonnegative Y hY0 hY1
  obtain ⟨hz0,hz1,hz2⟩ := basis2_nonnegative Z hZ0 hZ1
  exact Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (ht0) (hx0)) (hy0)) (Rat.add_nonneg (Rat.add_nonneg (Rat.mul_nonneg ((show 0 ≤ (924 : Rat) by decide)) (hz0)) (Rat.mul_nonneg ((show 0 ≤ (1086 : Rat) by decide)) (hz1))) (Rat.mul_nonneg ((show 0 ≤ (1248 : Rat) by decide)) (hz2)))) (Rat.mul_nonneg (Rat.mul_nonneg (ht0) (Rat.add_nonneg (Rat.mul_nonneg (hx0) (hy1)) (Rat.mul_nonneg (hx1) (hy0)))) (Rat.add_nonneg (Rat.add_nonneg (Rat.mul_nonneg ((show 0 ≤ (438 : Rat) by decide)) (hz0)) (Rat.mul_nonneg ((show 0 ≤ (519 : Rat) by decide)) (hz1))) (Rat.mul_nonneg ((show 0 ≤ (600 : Rat) by decide)) (hz2))))) (Rat.mul_nonneg (Rat.mul_nonneg (ht0) (Rat.add_nonneg (Rat.mul_nonneg (hx0) (hy2)) (Rat.mul_nonneg (hx2) (hy0)))) (Rat.add_nonneg (Rat.add_nonneg (Rat.mul_nonneg ((show 0 ≤ (168 : Rat) by decide)) (hz0)) (Rat.mul_nonneg ((show 0 ≤ (204 : Rat) by decide)) (hz1))) (Rat.mul_nonneg ((show 0 ≤ (240 : Rat) by decide)) (hz2))))) (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (ht0) (hx1)) (hy1)) (Rat.add_nonneg (Rat.add_nonneg (Rat.mul_nonneg ((show 0 ≤ (186 : Rat) by decide)) (hz0)) (Rat.mul_nonneg ((show 0 ≤ (213 : Rat) by decide)) (hz1))) (Rat.mul_nonneg ((show 0 ≤ (240 : Rat) by decide)) (hz2))))) (Rat.mul_nonneg (Rat.mul_nonneg (ht0) (Rat.add_nonneg (Rat.mul_nonneg (hx1) (hy2)) (Rat.mul_nonneg (hx2) (hy1)))) (Rat.add_nonneg (Rat.add_nonneg (Rat.mul_nonneg ((show 0 ≤ (66 : Rat) by decide)) (hz0)) (Rat.mul_nonneg ((show 0 ≤ (69 : Rat) by decide)) (hz1))) (Rat.mul_nonneg ((show 0 ≤ (72 : Rat) by decide)) (hz2))))) (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (ht0) (hx2)) (hy2)) (Rat.add_nonneg (Rat.mul_nonneg ((show 0 ≤ (12 : Rat) by decide)) (hz0)) (Rat.mul_nonneg ((show 0 ≤ (6 : Rat) by decide)) (hz1))))) (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (ht1) (hx0)) (hy0)) (Rat.add_nonneg (Rat.add_nonneg (Rat.mul_nonneg ((show 0 ≤ (265 : Rat) by decide)) (hz0)) (Rat.mul_nonneg ((show 0 ≤ (274 : Rat) by decide)) (hz1))) (Rat.mul_nonneg ((show 0 ≤ (256 : Rat) by decide)) (hz2))))) (Rat.mul_nonneg (Rat.mul_nonneg (ht1) (Rat.add_nonneg (Rat.mul_nonneg (hx0) (hy1)) (Rat.mul_nonneg (hx1) (hy0)))) (Rat.add_nonneg (Rat.add_nonneg (Rat.mul_nonneg ((show 0 ≤ (175 : Rat) by decide)) (hz0)) (Rat.mul_nonneg ((show 0 ≤ (178 : Rat) by decide)) (hz1))) (Rat.mul_nonneg ((show 0 ≤ (160 : Rat) by decide)) (hz2))))) (Rat.mul_nonneg (Rat.mul_nonneg (ht1) (Rat.add_nonneg (Rat.mul_nonneg (hx0) (hy2)) (Rat.mul_nonneg (hx2) (hy0)))) (Rat.add_nonneg (Rat.add_nonneg (Rat.mul_nonneg ((show 0 ≤ (109 : Rat) by decide)) (hz0)) (Rat.mul_nonneg ((show 0 ≤ (110 : Rat) by decide)) (hz1))) (Rat.mul_nonneg ((show 0 ≤ (96 : Rat) by decide)) (hz2))))) (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (ht1) (hx1)) (hy1)) (Rat.add_nonneg (Rat.add_nonneg (Rat.mul_nonneg ((show 0 ≤ (102 : Rat) by decide)) (hz0)) (Rat.mul_nonneg ((show 0 ≤ (99 : Rat) by decide)) (hz1))) (Rat.mul_nonneg ((show 0 ≤ (80 : Rat) by decide)) (hz2))))) (Rat.mul_nonneg (Rat.mul_nonneg (ht1) (Rat.add_nonneg (Rat.mul_nonneg (hx1) (hy2)) (Rat.mul_nonneg (hx2) (hy1)))) (Rat.add_nonneg (Rat.add_nonneg (Rat.mul_nonneg ((show 0 ≤ (53 : Rat) by decide)) (hz0)) (Rat.mul_nonneg ((show 0 ≤ (48 : Rat) by decide)) (hz1))) (Rat.mul_nonneg ((show 0 ≤ (32 : Rat) by decide)) (hz2))))) (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (ht1) (hx2)) (hy2)) (Rat.add_nonneg (Rat.mul_nonneg ((show 0 ≤ (21 : Rat) by decide)) (hz0)) (Rat.mul_nonneg ((show 0 ≤ (14 : Rat) by decide)) (hz1))))) (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (ht2) (hx0)) (hy0)) (Rat.add_nonneg (Rat.add_nonneg (Rat.mul_nonneg ((show 0 ≤ (74 : Rat) by decide)) (hz0)) (Rat.mul_nonneg ((show 0 ≤ (62 : Rat) by decide)) (hz1))) (Rat.mul_nonneg ((show 0 ≤ (32 : Rat) by decide)) (hz2))))) (Rat.mul_nonneg (Rat.mul_nonneg (ht2) (Rat.add_nonneg (Rat.mul_nonneg (hx0) (hy1)) (Rat.mul_nonneg (hx1) (hy0)))) (Rat.add_nonneg (Rat.add_nonneg (Rat.mul_nonneg ((show 0 ≤ (62 : Rat) by decide)) (hz0)) (Rat.mul_nonneg ((show 0 ≤ (51 : Rat) by decide)) (hz1))) (Rat.mul_nonneg ((show 0 ≤ (24 : Rat) by decide)) (hz2))))) (Rat.mul_nonneg (Rat.mul_nonneg (ht2) (Rat.add_nonneg (Rat.mul_nonneg (hx0) (hy2)) (Rat.mul_nonneg (hx2) (hy0)))) (Rat.add_nonneg (Rat.add_nonneg (Rat.mul_nonneg ((show 0 ≤ (50 : Rat) by decide)) (hz0)) (Rat.mul_nonneg ((show 0 ≤ (40 : Rat) by decide)) (hz1))) (Rat.mul_nonneg ((show 0 ≤ (16 : Rat) by decide)) (hz2))))) (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (ht2) (hx1)) (hy1)) (Rat.add_nonneg (Rat.add_nonneg (Rat.mul_nonneg ((show 0 ≤ (50 : Rat) by decide)) (hz0)) (Rat.mul_nonneg ((show 0 ≤ (40 : Rat) by decide)) (hz1))) (Rat.mul_nonneg ((show 0 ≤ (16 : Rat) by decide)) (hz2))))) (Rat.mul_nonneg (Rat.mul_nonneg (ht2) (Rat.add_nonneg (Rat.mul_nonneg (hx1) (hy2)) (Rat.mul_nonneg (hx2) (hy1)))) (Rat.add_nonneg (Rat.add_nonneg (Rat.mul_nonneg ((show 0 ≤ (38 : Rat) by decide)) (hz0)) (Rat.mul_nonneg ((show 0 ≤ (29 : Rat) by decide)) (hz1))) (Rat.mul_nonneg ((show 0 ≤ (8 : Rat) by decide)) (hz2))))) (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (ht2) (hx2)) (hy2)) (Rat.add_nonneg (Rat.mul_nonneg ((show 0 ≤ (26 : Rat) by decide)) (hz0)) (Rat.mul_nonneg ((show 0 ≤ (18 : Rat) by decide)) (hz1))))) (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (ht3) (hx0)) (hy0)) (Rat.add_nonneg (Rat.mul_nonneg ((show 0 ≤ (27 : Rat) by decide)) (hz0)) (Rat.mul_nonneg ((show 0 ≤ (18 : Rat) by decide)) (hz1))))) (Rat.mul_nonneg (Rat.mul_nonneg (ht3) (Rat.add_nonneg (Rat.mul_nonneg (hx0) (hy1)) (Rat.mul_nonneg (hx1) (hy0)))) (Rat.add_nonneg (Rat.mul_nonneg ((show 0 ≤ (27 : Rat) by decide)) (hz0)) (Rat.mul_nonneg ((show 0 ≤ (18 : Rat) by decide)) (hz1))))) (Rat.mul_nonneg (Rat.mul_nonneg (ht3) (Rat.add_nonneg (Rat.mul_nonneg (hx0) (hy2)) (Rat.mul_nonneg (hx2) (hy0)))) (Rat.add_nonneg (Rat.mul_nonneg ((show 0 ≤ (27 : Rat) by decide)) (hz0)) (Rat.mul_nonneg ((show 0 ≤ (18 : Rat) by decide)) (hz1))))) (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (ht3) (hx1)) (hy1)) (Rat.add_nonneg (Rat.mul_nonneg ((show 0 ≤ (27 : Rat) by decide)) (hz0)) (Rat.mul_nonneg ((show 0 ≤ (18 : Rat) by decide)) (hz1))))) (Rat.mul_nonneg (Rat.mul_nonneg (ht3) (Rat.add_nonneg (Rat.mul_nonneg (hx1) (hy2)) (Rat.mul_nonneg (hx2) (hy1)))) (Rat.add_nonneg (Rat.mul_nonneg ((show 0 ≤ (27 : Rat) by decide)) (hz0)) (Rat.mul_nonneg ((show 0 ≤ (18 : Rat) by decide)) (hz1))))) (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (ht3) (hx2)) (hy2)) (Rat.add_nonneg (Rat.mul_nonneg ((show 0 ≤ (27 : Rat) by decide)) (hz0)) (Rat.mul_nonneg ((show 0 ≤ (18 : Rat) by decide)) (hz1))))

theorem scale_lower (g c t T : Rat) (he : 1296*g=t*(c+48*(1-T)))
    (hc : 0 ≤ c) (ht : 0 ≤ t) : t*(1-T)/27 ≤ g := by
  have hm := Rat.mul_nonneg ht hc
  grind

theorem gap_lower_bound (T X Y Z : Rat)
    (hT0 : 0 ≤ T) (hT1 : T ≤ 1) (hX0 : 0 ≤ X) (hX1 : X ≤ 1)
    (hY0 : 0 ≤ Y) (hY1 : Y ≤ 1) (hZ0 : 0 ≤ Z) (hZ1 : Z ≤ 1) :
    let t := T/3
    let x := t+(1-T)*X/3
    let y := t+(1-T)*Y/3
    let h := 2*t*(1-(3+Z)/4)
    t*(1-T)/27 ≤ gap t x y h := by
  have hc := cert_nonnegative T X Y Z hT0 hT1 hX0 hX1 hY0 hY1 hZ0 hZ1
  have ht : 0 ≤ T/3 := by grind
  exact scale_lower _ _ _ _ (gap_expansion T X Y Z) hc ht

#print axioms cert_nonnegative
#print axioms gap_lower_bound
