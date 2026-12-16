import Std

set_option maxRecDepth 8192
set_option maxHeartbeats 2000000

/-!
Literal unit-width 4-by-8 obstruction: universal geometric forcing.
All hypotheses are the 32 displayed integer intervals and vanishing 3-minors.
The normal signs and the twelve cube entries are conclusions, not assumptions.
The elementary interval multiplication proof follows the already audited
PositiveWidthFiveBounds146.mulBounds_sound (blob 346fbe15043fb9e97884f8a58fafc92aaf8996cf).
-/

namespace FourByEight146

abbrev Mat := Fin 4 → Fin 8 → Rat

def lower (i : Fin 4) (j : Fin 8) : Rat :=
  match i.val, j.val with
  | 0,0 => 999 | 0,1 => 1000 | 0,2 => -1 | 0,3 => 0
  | 0,4 => -619 | 0,5 => -619 | 0,6 => 1000 | 0,7 => 999
  | 1,0 => -1 | 1,1 => 0 | 1,2 => 999 | 1,3 => 1000
  | 1,4 => 1000 | 1,5 => 999 | 1,6 => -619 | 1,7 => -619
  | 2,0 => 1618 | 2,1 => 1618 | 2,2 => 1000 | 2,3 => 999
  | 2,4 => 0 | 2,5 => -1 | 2,6 => 999 | 2,7 => 1000
  | 3,0 => 1000 | 3,1 => 999 | 3,2 => 1618 | 3,3 => 1618
  | 3,4 => 999 | 3,5 => 1000 | 3,6 => 0 | 3,7 => -1
  | _,_ => 0

def InBox (M : Mat) : Prop :=
  ∀ i j, lower i j ≤ M i j ∧ M i j ≤ lower i j + 1

def det3 (M : Mat) (i j k : Fin 4) (a b c : Fin 8) : Rat :=
  M i a * (M j b * M k c - M j c * M k b) -
  M i b * (M j a * M k c - M j c * M k a) +
  M i c * (M j a * M k b - M j b * M k a)

def RankLE2 (M : Mat) : Prop :=
  ∀ i j k a b c, det3 M i j k a b c = 0

def cross (M : Mat) (i j : Fin 4) : Rat :=
  M i 0 * M j 2 - M j 0 * M i 2

private def qlo (a b : Rat) : Rat := if a ≤ b then a else b
private def qhi (a b : Rat) : Rat := if a ≤ b then b else a

private theorem qlo_bounds (a b : Rat) : qlo a b ≤ a ∧ qlo a b ≤ b := by
  unfold qlo
  split <;> grind

private theorem qhi_bounds (a b : Rat) : a ≤ qhi a b ∧ b ≤ qhi a b := by
  unfold qhi
  split <;> grind

private def lo4 (a b c d : Rat) : Rat := qlo (qlo a b) (qlo c d)
private def hi4 (a b c d : Rat) : Rat := qhi (qhi a b) (qhi c d)

private theorem lo4_bounds (a b c d : Rat) :
    lo4 a b c d ≤ a ∧ lo4 a b c d ≤ b ∧
    lo4 a b c d ≤ c ∧ lo4 a b c d ≤ d := by
  have h := qlo_bounds (qlo a b) (qlo c d)
  have hab := qlo_bounds a b
  have hcd := qlo_bounds c d
  unfold lo4
  grind


private theorem hi4_bounds (a b c d : Rat) :
    a ≤ hi4 a b c d ∧ b ≤ hi4 a b c d ∧
    c ≤ hi4 a b c d ∧ d ≤ hi4 a b c d := by
  have h := qhi_bounds (qhi a b) (qhi c d)
  have hab := qhi_bounds a b
  have hcd := qhi_bounds c d
  unfold hi4
  grind

private theorem linear_mul_bounds (a b x y L H : Rat)
    (hx : a ≤ x ∧ x ≤ b)
    (hLa : L ≤ a*y) (hLb : L ≤ b*y)
    (haH : a*y ≤ H) (hbH : b*y ≤ H) :
    L ≤ x*y ∧ x*y ≤ H := by
  rcases Rat.le_total (a := 0) (b := y) with hy | hy
  · have hlo := Rat.mul_le_mul_of_nonneg_right hx.1 hy
    have hhi := Rat.mul_le_mul_of_nonneg_right hx.2 hy
    exact ⟨Rat.le_trans hLa hlo, Rat.le_trans hhi hbH⟩
  · have hy' : 0 ≤ -y := by grind
    have hlo := Rat.mul_le_mul_of_nonneg_right hx.1 hy'
    have hhi := Rat.mul_le_mul_of_nonneg_right hx.2 hy'
    constructor <;> grind

def mulBounds (I J : Rat × Rat) : Rat × Rat :=
  (lo4 (I.1*J.1) (I.1*J.2) (I.2*J.1) (I.2*J.2),
   hi4 (I.1*J.1) (I.1*J.2) (I.2*J.1) (I.2*J.2))

theorem mulBounds_sound (I J : Rat × Rat) (x y : Rat)
    (hx : I.1 ≤ x ∧ x ≤ I.2) (hy : J.1 ≤ y ∧ y ≤ J.2) :
    (mulBounds I J).1 ≤ x*y ∧ x*y ≤ (mulBounds I J).2 := by
  let L := lo4 (I.1*J.1) (I.1*J.2) (I.2*J.1) (I.2*J.2)
  let H := hi4 (I.1*J.1) (I.1*J.2) (I.2*J.1) (I.2*J.2)
  have hL := lo4_bounds (I.1*J.1) (I.1*J.2) (I.2*J.1) (I.2*J.2)
  have hH := hi4_bounds (I.1*J.1) (I.1*J.2) (I.2*J.1) (I.2*J.2)
  have h1 := linear_mul_bounds I.1 I.2 x J.1 L H hx hL.1 hL.2.2.1 hH.1 hH.2.2.1
  have h2 := linear_mul_bounds I.1 I.2 x J.2 L H hx hL.2.1 hL.2.2.2 hH.2.1 hH.2.2.2
  have h1' : L ≤ J.1*x ∧ J.1*x ≤ H := by simpa [Rat.mul_comm] using h1
  have h2' : L ≤ J.2*x ∧ J.2*x ≤ H := by simpa [Rat.mul_comm] using h2
  have h := linear_mul_bounds J.1 J.2 y x L H hy h1'.1 h2'.1 h1'.2 h2'.2
  simpa [Rat.mul_comm, mulBounds, L, H] using h

def interval (i : Fin 4) (j : Fin 8) : Rat × Rat :=
  (lower i j, lower i j+1)

def crossBounds (i j : Fin 4) : Rat × Rat :=
  let A := mulBounds (interval i 0) (interval j 2)
  let B := mulBounds (interval j 0) (interval i 2)
  (A.1-B.2,A.2-B.1)

theorem crossBounds_sound (M : Mat) (hM : InBox M) (i j : Fin 4) :
    (crossBounds i j).1 ≤ cross M i j ∧
      cross M i j ≤ (crossBounds i j).2 := by
  have ha := mulBounds_sound (interval i 0) (interval j 2)
    (M i 0) (M j 2) (hM i 0) (hM j 2)
  have hb := mulBounds_sound (interval j 0) (interval i 2)
    (M j 0) (M i 2) (hM j 0) (hM i 2)
  clear hM
  simp only [crossBounds,cross]
  constructor <;> grind

theorem literal_cross_bounds (M : Mat) (hM : InBox M) :
    998000 ≤ cross M 0 1 ∧
    999000 ≤ cross M 0 2 ∧
    1616382 ≤ cross M 0 3 ∧
    cross M 1 2 ≤ -1616382 ∧
    cross M 1 3 ≤ -999000 ∧
    1615923 ≤ cross M 2 3 := by
  have h01 := crossBounds_sound M hM 0 1
  have h02 := crossBounds_sound M hM 0 2
  have h03 := crossBounds_sound M hM 0 3
  have h12 := crossBounds_sound M hM 1 2
  have h13 := crossBounds_sound M hM 1 3
  have h23 := crossBounds_sound M hM 2 3
  have e01 : (crossBounds 0 1).1 = 998000 := by decide +kernel
  have e02 : (crossBounds 0 2).1 = 999000 := by decide +kernel
  have e03 : (crossBounds 0 3).1 = 1616382 := by decide +kernel
  have e12 : (crossBounds 1 2).2 = -1616382 := by decide +kernel
  have e13 : (crossBounds 1 3).2 = -999000 := by decide +kernel
  have e23 : (crossBounds 2 3).1 = 1615923 := by decide +kernel
  clear hM
  grind

theorem cross_normal_identity (M : Mat) (i j k : Fin 4) (c : Fin 8) :
    cross M j k * M i c - cross M i k * M j c +
      cross M i j * M k c = det3 M i j k 0 2 c := by
  simp only [cross,det3]
  grind

theorem rank_two_cross_normal (M : Mat) (hR : RankLE2 M)
    (i j k : Fin 4) (c : Fin 8) :
    cross M j k * M i c - cross M i k * M j c +
      cross M i j * M k c = 0 := by
  rw [cross_normal_identity]
  exact hR i j k 0 2 c

/-- A hyperplane with three strictly positive coefficients cannot meet the
two opposite closed coordinate orthants at their common corner except at
that corner. This conclusion fixes both projected points coordinatewise. -/
theorem opposite_orthants_force_corner
    (a b c u v w p q r x y z : Rat)
    (ha : 0<a) (hb : 0<b) (hc : 0<c)
    (hp : u≤p) (hq : v≤q) (hr : w≤r)
    (hx : x≤u) (hy : y≤v) (hz : z≤w)
    (hplus : a*p+b*q+c*r=0) (hminus : a*x+b*y+c*z=0) :
    p=u ∧ q=v ∧ r=w ∧ x=u ∧ y=v ∧ z=w := by
  have hd1 : 0≤p-x := by grind
  have hd2 : 0≤q-y := by grind
  have hd3 : 0≤r-z := by grind
  have hn1 := Rat.mul_le_mul_of_nonneg_left hd1 (show 0≤a by grind)
  have hn2 := Rat.mul_le_mul_of_nonneg_left hd2 (show 0≤b by grind)
  have hn3 := Rat.mul_le_mul_of_nonneg_left hd3 (show 0≤c by grind)
  have hsum : a*(p-x)+b*(q-y)+c*(r-z)=0 := by grind
  have he1 : a*(p-x)=0 := by grind
  have he2 : b*(q-y)=0 := by grind
  have he3 : c*(r-z)=0 := by grind
  have hnza : a≠0 := by grind
  have hnzb : b≠0 := by grind
  have hnzc : c≠0 := by grind
  have hd1z : p-x=0 :=
    (Lean.Grind.Field.of_mul_eq_zero he1).resolve_left hnza
  have hd2z : q-y=0 :=
    (Lean.Grind.Field.of_mul_eq_zero he2).resolve_left hnzb
  have hd3z : r-z=0 :=
    (Lean.Grind.Field.of_mul_eq_zero he3).resolve_left hnzc
  grind

theorem first_pair_forced (M : Mat) (hM : InBox M) (hR : RankLE2 M) :
    M 0 0=1000 ∧ M 1 0=0 ∧ M 3 0=1000 ∧
    M 0 1=1000 ∧ M 1 1=0 ∧ M 3 1=1000 := by
  have hs := literal_cross_bounds M hM
  have hn0 := rank_two_cross_normal M hR 0 1 3 0
  have hn1 := rank_two_cross_normal M hR 0 1 3 1
  have h00 := hM 0 0
  have h10 := hM 1 0
  have h30 := hM 3 0
  have h01 := hM 0 1
  have h11 := hM 1 1
  have h31 := hM 3 1
  simp [lower] at h00 h10 h30 h01 h11 h31
  clear hM hR
  have hf : -M 0 0 = -1000 ∧ -M 1 0 = 0 ∧ M 3 0 = 1000 ∧
      -M 0 1 = -1000 ∧ -M 1 1 = 0 ∧ M 3 1 = 1000 := by
    apply opposite_orthants_force_corner (-cross M 1 3)
      (cross M 0 3) (cross M 0 1)
      (-1000) 0 1000 (-M 0 0) (-M 1 0) (M 3 0)
      (-M 0 1) (-M 1 1) (M 3 1) <;> grind
  grind

theorem second_pair_forced (M : Mat) (hM : InBox M) (hR : RankLE2 M) :
    M 0 2=0 ∧ M 1 2=1000 ∧ M 2 2=1000 ∧
    M 0 3=0 ∧ M 1 3=1000 ∧ M 2 3=1000 := by
  have hs := literal_cross_bounds M hM
  have hn0 := rank_two_cross_normal M hR 0 1 2 2
  have hn1 := rank_two_cross_normal M hR 0 1 2 3
  have h02 := hM 0 2
  have h12 := hM 1 2
  have h22 := hM 2 2
  have h03 := hM 0 3
  have h13 := hM 1 3
  have h23 := hM 2 3
  simp [lower] at h02 h12 h22 h03 h13 h23
  clear hM hR
  have hf : -M 0 2 = 0 ∧ -M 1 2 = -1000 ∧ M 2 2 = 1000 ∧
      -M 0 3 = 0 ∧ -M 1 3 = -1000 ∧ M 2 3 = 1000 := by
    apply opposite_orthants_force_corner (-cross M 1 2)
      (cross M 0 2) (cross M 0 1)
      0 (-1000) 1000 (-M 0 2) (-M 1 2) (M 2 2)
      (-M 0 3) (-M 1 3) (M 2 3) <;> grind
  grind

theorem third_pair_forced (M : Mat) (hM : InBox M) (hR : RankLE2 M) :
    M 1 4=1000 ∧ M 2 4=0 ∧ M 3 4=1000 ∧
    M 1 5=1000 ∧ M 2 5=0 ∧ M 3 5=1000 := by
  have hs := literal_cross_bounds M hM
  have hn0 := rank_two_cross_normal M hR 1 2 3 4
  have hn1 := rank_two_cross_normal M hR 1 2 3 5
  have h14 := hM 1 4
  have h24 := hM 2 4
  have h34 := hM 3 4
  have h15 := hM 1 5
  have h25 := hM 2 5
  have h35 := hM 3 5
  simp [lower] at h14 h24 h34 h15 h25 h35
  clear hM hR
  have hf : M 1 4 = 1000 ∧ M 2 4 = 0 ∧ -M 3 4 = -1000 ∧
      M 1 5 = 1000 ∧ M 2 5 = 0 ∧ -M 3 5 = -1000 := by
    apply opposite_orthants_force_corner (cross M 2 3)
      (-cross M 1 3) (-cross M 1 2)
      1000 0 (-1000) (M 1 4) (M 2 4) (-M 3 4)
      (M 1 5) (M 2 5) (-M 3 5) <;> grind
  grind

theorem fourth_pair_forced (M : Mat) (hM : InBox M) (hR : RankLE2 M) :
    M 0 6=1000 ∧ M 2 6=1000 ∧ M 3 6=0 ∧
    M 0 7=1000 ∧ M 2 7=1000 ∧ M 3 7=0 := by
  have hs := literal_cross_bounds M hM
  have hn0 := rank_two_cross_normal M hR 0 2 3 6
  have hn1 := rank_two_cross_normal M hR 0 2 3 7
  have h06 := hM 0 6
  have h26 := hM 2 6
  have h36 := hM 3 6
  have h07 := hM 0 7
  have h27 := hM 2 7
  have h37 := hM 3 7
  simp [lower] at h06 h26 h36 h07 h27 h37
  clear hM hR
  have hf : M 0 6 = 1000 ∧ -M 2 6 = -1000 ∧ M 3 6 = 0 ∧
      M 0 7 = 1000 ∧ -M 2 7 = -1000 ∧ M 3 7 = 0 := by
    apply opposite_orthants_force_corner (cross M 2 3)
      (cross M 0 3) (cross M 0 2)
      1000 (-1000) 0 (M 0 6) (-M 2 6) (M 3 6)
      (M 0 7) (-M 2 7) (M 3 7) <;> grind
  grind

/-- The literal interval hypotheses alone, together with vanishing 3-minors,
force the twelve rational entries of the scaled four-star cube. -/
theorem rank_two_forces_cube_entries (M : Mat) (hM : InBox M)
    (hR : RankLE2 M) :
    M 0 0=1000 ∧ M 0 2=0 ∧ M 0 6=1000 ∧
    M 1 0=0 ∧ M 1 2=1000 ∧ M 1 4=1000 ∧
    M 2 2=1000 ∧ M 2 4=0 ∧ M 2 6=1000 ∧
    M 3 0=1000 ∧ M 3 4=1000 ∧ M 3 6=0 := by
  have h1 := first_pair_forced M hM hR
  have h2 := second_pair_forced M hM hR
  have h3 := third_pair_forced M hM hR
  have h4 := fourth_pair_forced M hM hR
  clear hM hR
  grind

#print axioms mulBounds_sound
#print axioms crossBounds_sound
#print axioms literal_cross_bounds
#print axioms cross_normal_identity
#print axioms rank_two_cross_normal
#print axioms opposite_orthants_force_corner
#print axioms first_pair_forced
#print axioms second_pair_forced
#print axioms third_pair_forced
#print axioms fourth_pair_forced
#print axioms rank_two_forces_cube_entries

end FourByEight146

