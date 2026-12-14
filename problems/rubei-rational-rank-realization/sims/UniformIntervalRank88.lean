import Lean

/-! Uniform positive-width rational interval obstruction. The scalar lock
lemmas and all original factor equations are exact over Rat. The analytic
manuscript supplies the general rank factorization and real embedding. -/
namespace UniformIntervalRank88

def eps : Rat := 1/100

def Small (x : Rat) : Prop := 0 ≤ x ∧ x ≤ eps

theorem small_mul (x y : Rat) (hx : Small x) (hy : Small y) :
    x*y ≤ x/100 := by
  have h := Rat.mul_le_mul_of_nonneg_left hy.2 hx.1
  unfold eps at h
  grind

theorem small_triple (x y z : Rat) (hx : Small x) (hy : Small y) (hz : Small z) :
    x*y*z ≤ x/10000 := by
  have hxy := Rat.mul_nonneg hx.1 hy.1
  have h1 := small_mul x y hx hy
  have h2 := Rat.mul_le_mul_of_nonneg_left hz.2 hxy
  have h3 := Rat.mul_le_mul_of_nonneg_right h1 (show 0 ≤ (1/100 : Rat) by grind)
  unfold eps at h2
  grind

def detAnchor (a b c d e f g h i : Rat) : Rat :=
  (1+a)*((1+e)*(2+i)-(1-f)*(1-h)) -
  b*(d*(2+i)-(1-f)*(1-g)) +
  (1-c)*(d*(1-h)-(1+e)*(1-g))

-- All nine oriented deviations from the rank-two anchor are nonnegative.
-- The linear contribution dominates all potentially negative higher terms.
set_option maxHeartbeats 0 in
set_option maxRecDepth 4096 in
theorem anchor_lock (a b c d e f g h i : Rat)
    (ha : Small a) (hb : Small b) (hc : Small c)
    (hd : Small d) (he : Small e) (hf : Small f)
    (hg : Small g) (hh : Small h) (hi : Small i)
    (hz : detAnchor a b c d e f g h i = 0) :
    a=0 ∧ b=0 ∧ c=0 ∧ d=0 ∧ e=0 ∧ f=0 ∧ g=0 ∧ h=0 ∧ i=0 := by
  have n1 := small_triple a f h ha hf hh
  have n2 := small_triple b d i hb hd hi
  have n3 := small_mul b d hb hd
  have n4 := small_mul b f hb hf
  have n5 := small_mul b g hb hg
  have n6 := small_mul c d hc hd
  have n7 := small_triple c e g hc he hg
  have n8 := small_mul c g hc hg
  have n9 := small_mul d h hd hh
  have n10 := small_mul f h hf hh
  have p1 := Rat.mul_nonneg (Rat.mul_nonneg ha.1 he.1) hi.1
  have p2 := Rat.mul_nonneg ha.1 he.1
  have p3 := Rat.mul_nonneg ha.1 hf.1
  have p4 := Rat.mul_nonneg ha.1 hh.1
  have p5 := Rat.mul_nonneg ha.1 hi.1
  have p6 := Rat.mul_nonneg (Rat.mul_nonneg hb.1 hf.1) hg.1
  have p7 := Rat.mul_nonneg (Rat.mul_nonneg hc.1 hd.1) hh.1
  have p8 := Rat.mul_nonneg hc.1 he.1
  have p9 := Rat.mul_nonneg he.1 hg.1
  have p10 := Rat.mul_nonneg he.1 hi.1
  have hid : detAnchor a b c d e f g h i =
      a*e*i + 2*(a*e) - a*f*h + a*f + a*h + a*i + a - b*d*i - 2*(b*d) +
      b*f*g - b*f - b*g + b + c*d*h - c*d - c*e*g + c*e - c*g + c -
      d*h + d + e*g + e*i + e - f*h + f + g + h + i := by
    unfold detAnchor
    grind
  have lin : (1-1/10000)*a + (1-1/10000-4/100)*b +
      (1-2/100-1/10000)*c + (1-1/100)*d + e +
      (1-1/100)*f + g + h + i ≤ detAnchor a b c d e f g h i := by
    rw [hid]
    grind
  unfold Small eps at ha hb hc hd he hf hg hh hi
  grind

-- The fixed sum relation locks any extra row/column vector of the anchor.
theorem lock_pair (x y a b : Rat) (hx : a ≤ x) (hy : b ≤ y)
    (hs : x+y ≤ a+b) : x=a ∧ y=b := by grind

-- A directed comparison cycle forces copies of a variable to agree.
theorem copy_cycle (x1 x2 t1 t2 : Rat)
    (h1 : x1-t1 ≤ 0) (h2 : 0 ≤ x2-t1)
    (h3 : x2-t2 ≤ 0) (h4 : 0 ≤ x1-t2) :
    x1=x2 ∧ x1=t1 ∧ x1=t2 := by grind

theorem no_rat_sqrt_five (a : Rat) : a^2 ≠ 5 := by
  intro h
  have hn := congrArg Rat.num h
  simp at hn
  have hn2 : a.num * a.num = 5 := by simpa [Int.pow_succ] using hn
  have hm := congrArg (fun z : Int => z % 3) hn2
  rw [Int.mul_emod] at hm
  have hc : a.num % 3 = 0 ∨ a.num % 3 = 1 ∨ a.num % 3 = 2 := by omega
  rcases hc with h0 | h1 | h2 <;> simp_all

-- Two pairs of duplicate variable rows, plus opposite one-sided observation
-- intervals for each of the four original dot products.
theorem one_sided_obstruction (x1 x2 y1 y2 t1 t2 s1 s2 z w : Rat)
    (cx1 : x1-t1 ≤ 0) (cx2 : 0 ≤ x2-t1)
    (cx3 : x2-t2 ≤ 0) (cx4 : 0 ≤ x1-t2)
    (cy1 : y1-s1 ≤ 0) (cy2 : 0 ≤ y2-s1)
    (cy3 : y2-s2 ≤ 0) (cy4 : 0 ≤ y1-s2)
    (h1 : 0 ≤ x1*z+1) (h2 : x2*z+1 ≤ 0)
    (h3 : 1 ≤ x1+w) (h4 : x2+w ≤ 1)
    (h5 : 1 ≤ z+y1) (h6 : z+y2 ≤ 1)
    (h7 : 0 ≤ 1+y1*w) (h8 : 1+y2*w ≤ 0) : False := by
  have hx := (copy_cycle x1 x2 t1 t2 cx1 cx2 cx3 cx4).1
  have hy := (copy_cycle y1 y2 s1 s2 cy1 cy2 cy3 cy4).1
  have e1 : x1*z = -1 := by grind
  have e2 : x1+w = 1 := by grind
  have e3 : y1+z = 1 := by grind
  have e4 : y1*w = -1 := by grind
  have e5 : x1+z=1 := by grind
  have e6 : (2*x1-1)^2=5 := by grind
  exact no_rat_sqrt_five (2*x1-1) e6


-- Literal 9-by-11 box. Every interval is [lower,lower+1/100].
abbrev Mat := Fin 9 → Fin 11 → Rat

def approxU (i : Fin 9) : Rat × Rat :=
  match i.val with
  | 0 => (1,0) | 1 => (0,1) | 2 => (1,1)
  | 3 => (1,0) | 4 => (0,1)
  | 5 => (1618034/1000000,1) | 6 => (1618034/1000000,1)
  | 7 => (1,1618034/1000000) | _ => (1,1618034/1000000)

def approxV (j : Fin 11) : Rat × Rat :=
  match j.val with
  | 0 => (1,0) | 1 => (0,1) | 2 => (1,1)
  | 3 => (1,0) | 4 => (0,1)
  | 5 => (-618034/1000000,1) | 6 => (1,-618034/1000000)
  | 7 => (1,-1618034/1000000) | 8 => (1,-1618034/1000000)
  | 9 => (-1618034/1000000,1) | _ => (-1618034/1000000,1)

def lower (i : Fin 9) (j : Fin 11) : Rat :=
  match i.val,j.val with
  | 0, 0 => 1
  | 0, 1 => 0
  | 0, 2 => (99/100)
  | 0, 3 => 1
  | 0, 4 => 0
  | 0, 6 => 1
  | 0, 7 => 1
  | 0, 8 => 1
  | 1, 0 => 0
  | 1, 1 => 1
  | 1, 2 => (99/100)
  | 1, 3 => 0
  | 1, 4 => 1
  | 1, 5 => 1
  | 1, 9 => 1
  | 1, 10 => 1
  | 2, 0 => (99/100)
  | 2, 1 => (99/100)
  | 2, 2 => 2
  | 2, 3 => (99/100)
  | 2, 4 => (99/100)
  | 3, 0 => 1
  | 3, 1 => 0
  | 3, 2 => (99/100)
  | 3, 6 => (99/100)
  | 3, 7 => (99/100)
  | 3, 8 => (99/100)
  | 4, 0 => 0
  | 4, 1 => 1
  | 4, 2 => (99/100)
  | 4, 5 => (99/100)
  | 4, 9 => (99/100)
  | 4, 10 => (99/100)
  | 5, 1 => 1
  | 5, 4 => (99/100)
  | 5, 5 => 0
  | 5, 6 => 1
  | 5, 7 => (-1/100)
  | 5, 8 => 0
  | 6, 1 => 1
  | 6, 4 => (99/100)
  | 6, 5 => (-1/100)
  | 6, 6 => (99/100)
  | 6, 7 => 0
  | 6, 8 => (-1/100)
  | 7, 0 => 1
  | 7, 3 => (99/100)
  | 7, 5 => 1
  | 7, 6 => 0
  | 7, 9 => (-1/100)
  | 7, 10 => 0
  | 8, 0 => 1
  | 8, 3 => (99/100)
  | 8, 5 => (99/100)
  | 8, 6 => (-1/100)
  | 8, 9 => 0
  | 8, 10 => (-1/100)
  | _, _ => (approxU i).1*(approxV j).1 + (approxU i).2*(approxV j).2 - 1/200

def InBox (M : Mat) : Prop := ∀ i j, lower i j ≤ M i j ∧ M i j ≤ lower i j + eps

def det3 (M : Mat) (i j k : Fin 9) (a b c : Fin 11) : Rat :=
  M i a*(M j b*M k c-M j c*M k b)-
  M i b*(M j a*M k c-M j c*M k a)+
  M i c*(M j a*M k b-M j b*M k a)

def RankLE2 (M : Mat) : Prop := ∀ i j k a b c, det3 M i j k a b c=0

private theorem upper_0_0 : (1 : Rat)+1/100=(101/100) := by grind
private theorem upper_0_1 : (0 : Rat)+1/100=(1/100) := by grind
private theorem upper_0_2 : ((99/100) : Rat)+1/100=1 := by grind
private theorem upper_0_3 : (1 : Rat)+1/100=(101/100) := by grind
private theorem upper_0_4 : (0 : Rat)+1/100=(1/100) := by grind
private theorem upper_0_6 : (1 : Rat)+1/100=(101/100) := by grind
private theorem upper_0_7 : (1 : Rat)+1/100=(101/100) := by grind
private theorem upper_0_8 : (1 : Rat)+1/100=(101/100) := by grind
private theorem upper_1_0 : (0 : Rat)+1/100=(1/100) := by grind
private theorem upper_1_1 : (1 : Rat)+1/100=(101/100) := by grind
private theorem upper_1_2 : ((99/100) : Rat)+1/100=1 := by grind
private theorem upper_1_3 : (0 : Rat)+1/100=(1/100) := by grind
private theorem upper_1_4 : (1 : Rat)+1/100=(101/100) := by grind
private theorem upper_1_5 : (1 : Rat)+1/100=(101/100) := by grind
private theorem upper_1_9 : (1 : Rat)+1/100=(101/100) := by grind
private theorem upper_1_10 : (1 : Rat)+1/100=(101/100) := by grind
private theorem upper_2_0 : ((99/100) : Rat)+1/100=1 := by grind
private theorem upper_2_1 : ((99/100) : Rat)+1/100=1 := by grind
private theorem upper_2_2 : (2 : Rat)+1/100=(201/100) := by grind
private theorem upper_2_3 : ((99/100) : Rat)+1/100=1 := by grind
private theorem upper_2_4 : ((99/100) : Rat)+1/100=1 := by grind
private theorem upper_3_0 : (1 : Rat)+1/100=(101/100) := by grind
private theorem upper_3_1 : (0 : Rat)+1/100=(1/100) := by grind
private theorem upper_3_2 : ((99/100) : Rat)+1/100=1 := by grind
private theorem upper_3_6 : ((99/100) : Rat)+1/100=1 := by grind
private theorem upper_3_7 : ((99/100) : Rat)+1/100=1 := by grind
private theorem upper_3_8 : ((99/100) : Rat)+1/100=1 := by grind
private theorem upper_4_0 : (0 : Rat)+1/100=(1/100) := by grind
private theorem upper_4_1 : (1 : Rat)+1/100=(101/100) := by grind
private theorem upper_4_2 : ((99/100) : Rat)+1/100=1 := by grind
private theorem upper_4_5 : ((99/100) : Rat)+1/100=1 := by grind
private theorem upper_4_9 : ((99/100) : Rat)+1/100=1 := by grind
private theorem upper_4_10 : ((99/100) : Rat)+1/100=1 := by grind
private theorem upper_5_1 : (1 : Rat)+1/100=(101/100) := by grind
private theorem upper_5_4 : ((99/100) : Rat)+1/100=1 := by grind
private theorem upper_5_5 : (0 : Rat)+1/100=(1/100) := by grind
private theorem upper_5_6 : (1 : Rat)+1/100=(101/100) := by grind
private theorem upper_5_7 : ((-1/100) : Rat)+1/100=0 := by grind
private theorem upper_5_8 : (0 : Rat)+1/100=(1/100) := by grind
private theorem upper_6_1 : (1 : Rat)+1/100=(101/100) := by grind
private theorem upper_6_4 : ((99/100) : Rat)+1/100=1 := by grind
private theorem upper_6_5 : ((-1/100) : Rat)+1/100=0 := by grind
private theorem upper_6_6 : ((99/100) : Rat)+1/100=1 := by grind
private theorem upper_6_7 : (0 : Rat)+1/100=(1/100) := by grind
private theorem upper_6_8 : ((-1/100) : Rat)+1/100=0 := by grind
private theorem upper_7_0 : (1 : Rat)+1/100=(101/100) := by grind
private theorem upper_7_3 : ((99/100) : Rat)+1/100=1 := by grind
private theorem upper_7_5 : (1 : Rat)+1/100=(101/100) := by grind
private theorem upper_7_6 : (0 : Rat)+1/100=(1/100) := by grind
private theorem upper_7_9 : ((-1/100) : Rat)+1/100=0 := by grind
private theorem upper_7_10 : (0 : Rat)+1/100=(1/100) := by grind
private theorem upper_8_0 : (1 : Rat)+1/100=(101/100) := by grind
private theorem upper_8_3 : ((99/100) : Rat)+1/100=1 := by grind
private theorem upper_8_5 : ((99/100) : Rat)+1/100=1 := by grind
private theorem upper_8_6 : ((-1/100) : Rat)+1/100=0 := by grind
private theorem upper_8_9 : (0 : Rat)+1/100=(1/100) := by grind
private theorem upper_8_10 : ((-1/100) : Rat)+1/100=0 := by grind

set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem no_rational_uniform_completion (M : Mat) (hM : InBox M) (hR : RankLE2 M) : False := by
  have b0_0 : 1 ≤ M 0 0 ∧ M 0 0 ≤ (101/100) := by
    have h := hM 0 0
    change 1 ≤ M 0 0 ∧ M 0 0 ≤ (1 : Rat)+1/100 at h
    rw [upper_0_0] at h
    exact h
  have b0_1 : 0 ≤ M 0 1 ∧ M 0 1 ≤ (1/100) := by
    have h := hM 0 1
    change 0 ≤ M 0 1 ∧ M 0 1 ≤ (0 : Rat)+1/100 at h
    rw [upper_0_1] at h
    exact h
  have b0_2 : (99/100) ≤ M 0 2 ∧ M 0 2 ≤ 1 := by
    have h := hM 0 2
    change (99/100) ≤ M 0 2 ∧ M 0 2 ≤ ((99/100) : Rat)+1/100 at h
    rw [upper_0_2] at h
    exact h
  have b0_3 : 1 ≤ M 0 3 ∧ M 0 3 ≤ (101/100) := by
    have h := hM 0 3
    change 1 ≤ M 0 3 ∧ M 0 3 ≤ (1 : Rat)+1/100 at h
    rw [upper_0_3] at h
    exact h
  have b0_4 : 0 ≤ M 0 4 ∧ M 0 4 ≤ (1/100) := by
    have h := hM 0 4
    change 0 ≤ M 0 4 ∧ M 0 4 ≤ (0 : Rat)+1/100 at h
    rw [upper_0_4] at h
    exact h
  have b0_6 : 1 ≤ M 0 6 ∧ M 0 6 ≤ (101/100) := by
    have h := hM 0 6
    change 1 ≤ M 0 6 ∧ M 0 6 ≤ (1 : Rat)+1/100 at h
    rw [upper_0_6] at h
    exact h
  have b0_7 : 1 ≤ M 0 7 ∧ M 0 7 ≤ (101/100) := by
    have h := hM 0 7
    change 1 ≤ M 0 7 ∧ M 0 7 ≤ (1 : Rat)+1/100 at h
    rw [upper_0_7] at h
    exact h
  have b0_8 : 1 ≤ M 0 8 ∧ M 0 8 ≤ (101/100) := by
    have h := hM 0 8
    change 1 ≤ M 0 8 ∧ M 0 8 ≤ (1 : Rat)+1/100 at h
    rw [upper_0_8] at h
    exact h
  have b1_0 : 0 ≤ M 1 0 ∧ M 1 0 ≤ (1/100) := by
    have h := hM 1 0
    change 0 ≤ M 1 0 ∧ M 1 0 ≤ (0 : Rat)+1/100 at h
    rw [upper_1_0] at h
    exact h
  have b1_1 : 1 ≤ M 1 1 ∧ M 1 1 ≤ (101/100) := by
    have h := hM 1 1
    change 1 ≤ M 1 1 ∧ M 1 1 ≤ (1 : Rat)+1/100 at h
    rw [upper_1_1] at h
    exact h
  have b1_2 : (99/100) ≤ M 1 2 ∧ M 1 2 ≤ 1 := by
    have h := hM 1 2
    change (99/100) ≤ M 1 2 ∧ M 1 2 ≤ ((99/100) : Rat)+1/100 at h
    rw [upper_1_2] at h
    exact h
  have b1_3 : 0 ≤ M 1 3 ∧ M 1 3 ≤ (1/100) := by
    have h := hM 1 3
    change 0 ≤ M 1 3 ∧ M 1 3 ≤ (0 : Rat)+1/100 at h
    rw [upper_1_3] at h
    exact h
  have b1_4 : 1 ≤ M 1 4 ∧ M 1 4 ≤ (101/100) := by
    have h := hM 1 4
    change 1 ≤ M 1 4 ∧ M 1 4 ≤ (1 : Rat)+1/100 at h
    rw [upper_1_4] at h
    exact h
  have b1_5 : 1 ≤ M 1 5 ∧ M 1 5 ≤ (101/100) := by
    have h := hM 1 5
    change 1 ≤ M 1 5 ∧ M 1 5 ≤ (1 : Rat)+1/100 at h
    rw [upper_1_5] at h
    exact h
  have b1_9 : 1 ≤ M 1 9 ∧ M 1 9 ≤ (101/100) := by
    have h := hM 1 9
    change 1 ≤ M 1 9 ∧ M 1 9 ≤ (1 : Rat)+1/100 at h
    rw [upper_1_9] at h
    exact h
  have b1_10 : 1 ≤ M 1 10 ∧ M 1 10 ≤ (101/100) := by
    have h := hM 1 10
    change 1 ≤ M 1 10 ∧ M 1 10 ≤ (1 : Rat)+1/100 at h
    rw [upper_1_10] at h
    exact h
  have b2_0 : (99/100) ≤ M 2 0 ∧ M 2 0 ≤ 1 := by
    have h := hM 2 0
    change (99/100) ≤ M 2 0 ∧ M 2 0 ≤ ((99/100) : Rat)+1/100 at h
    rw [upper_2_0] at h
    exact h
  have b2_1 : (99/100) ≤ M 2 1 ∧ M 2 1 ≤ 1 := by
    have h := hM 2 1
    change (99/100) ≤ M 2 1 ∧ M 2 1 ≤ ((99/100) : Rat)+1/100 at h
    rw [upper_2_1] at h
    exact h
  have b2_2 : 2 ≤ M 2 2 ∧ M 2 2 ≤ (201/100) := by
    have h := hM 2 2
    change 2 ≤ M 2 2 ∧ M 2 2 ≤ (2 : Rat)+1/100 at h
    rw [upper_2_2] at h
    exact h
  have b2_3 : (99/100) ≤ M 2 3 ∧ M 2 3 ≤ 1 := by
    have h := hM 2 3
    change (99/100) ≤ M 2 3 ∧ M 2 3 ≤ ((99/100) : Rat)+1/100 at h
    rw [upper_2_3] at h
    exact h
  have b2_4 : (99/100) ≤ M 2 4 ∧ M 2 4 ≤ 1 := by
    have h := hM 2 4
    change (99/100) ≤ M 2 4 ∧ M 2 4 ≤ ((99/100) : Rat)+1/100 at h
    rw [upper_2_4] at h
    exact h
  have b3_0 : 1 ≤ M 3 0 ∧ M 3 0 ≤ (101/100) := by
    have h := hM 3 0
    change 1 ≤ M 3 0 ∧ M 3 0 ≤ (1 : Rat)+1/100 at h
    rw [upper_3_0] at h
    exact h
  have b3_1 : 0 ≤ M 3 1 ∧ M 3 1 ≤ (1/100) := by
    have h := hM 3 1
    change 0 ≤ M 3 1 ∧ M 3 1 ≤ (0 : Rat)+1/100 at h
    rw [upper_3_1] at h
    exact h
  have b3_2 : (99/100) ≤ M 3 2 ∧ M 3 2 ≤ 1 := by
    have h := hM 3 2
    change (99/100) ≤ M 3 2 ∧ M 3 2 ≤ ((99/100) : Rat)+1/100 at h
    rw [upper_3_2] at h
    exact h
  have b3_6 : (99/100) ≤ M 3 6 ∧ M 3 6 ≤ 1 := by
    have h := hM 3 6
    change (99/100) ≤ M 3 6 ∧ M 3 6 ≤ ((99/100) : Rat)+1/100 at h
    rw [upper_3_6] at h
    exact h
  have b3_7 : (99/100) ≤ M 3 7 ∧ M 3 7 ≤ 1 := by
    have h := hM 3 7
    change (99/100) ≤ M 3 7 ∧ M 3 7 ≤ ((99/100) : Rat)+1/100 at h
    rw [upper_3_7] at h
    exact h
  have b3_8 : (99/100) ≤ M 3 8 ∧ M 3 8 ≤ 1 := by
    have h := hM 3 8
    change (99/100) ≤ M 3 8 ∧ M 3 8 ≤ ((99/100) : Rat)+1/100 at h
    rw [upper_3_8] at h
    exact h
  have b4_0 : 0 ≤ M 4 0 ∧ M 4 0 ≤ (1/100) := by
    have h := hM 4 0
    change 0 ≤ M 4 0 ∧ M 4 0 ≤ (0 : Rat)+1/100 at h
    rw [upper_4_0] at h
    exact h
  have b4_1 : 1 ≤ M 4 1 ∧ M 4 1 ≤ (101/100) := by
    have h := hM 4 1
    change 1 ≤ M 4 1 ∧ M 4 1 ≤ (1 : Rat)+1/100 at h
    rw [upper_4_1] at h
    exact h
  have b4_2 : (99/100) ≤ M 4 2 ∧ M 4 2 ≤ 1 := by
    have h := hM 4 2
    change (99/100) ≤ M 4 2 ∧ M 4 2 ≤ ((99/100) : Rat)+1/100 at h
    rw [upper_4_2] at h
    exact h
  have b4_5 : (99/100) ≤ M 4 5 ∧ M 4 5 ≤ 1 := by
    have h := hM 4 5
    change (99/100) ≤ M 4 5 ∧ M 4 5 ≤ ((99/100) : Rat)+1/100 at h
    rw [upper_4_5] at h
    exact h
  have b4_9 : (99/100) ≤ M 4 9 ∧ M 4 9 ≤ 1 := by
    have h := hM 4 9
    change (99/100) ≤ M 4 9 ∧ M 4 9 ≤ ((99/100) : Rat)+1/100 at h
    rw [upper_4_9] at h
    exact h
  have b4_10 : (99/100) ≤ M 4 10 ∧ M 4 10 ≤ 1 := by
    have h := hM 4 10
    change (99/100) ≤ M 4 10 ∧ M 4 10 ≤ ((99/100) : Rat)+1/100 at h
    rw [upper_4_10] at h
    exact h
  have b5_1 : 1 ≤ M 5 1 ∧ M 5 1 ≤ (101/100) := by
    have h := hM 5 1
    change 1 ≤ M 5 1 ∧ M 5 1 ≤ (1 : Rat)+1/100 at h
    rw [upper_5_1] at h
    exact h
  have b5_4 : (99/100) ≤ M 5 4 ∧ M 5 4 ≤ 1 := by
    have h := hM 5 4
    change (99/100) ≤ M 5 4 ∧ M 5 4 ≤ ((99/100) : Rat)+1/100 at h
    rw [upper_5_4] at h
    exact h
  have b5_5 : 0 ≤ M 5 5 ∧ M 5 5 ≤ (1/100) := by
    have h := hM 5 5
    change 0 ≤ M 5 5 ∧ M 5 5 ≤ (0 : Rat)+1/100 at h
    rw [upper_5_5] at h
    exact h
  have b5_6 : 1 ≤ M 5 6 ∧ M 5 6 ≤ (101/100) := by
    have h := hM 5 6
    change 1 ≤ M 5 6 ∧ M 5 6 ≤ (1 : Rat)+1/100 at h
    rw [upper_5_6] at h
    exact h
  have b5_7 : (-1/100) ≤ M 5 7 ∧ M 5 7 ≤ 0 := by
    have h := hM 5 7
    change (-1/100) ≤ M 5 7 ∧ M 5 7 ≤ ((-1/100) : Rat)+1/100 at h
    rw [upper_5_7] at h
    exact h
  have b5_8 : 0 ≤ M 5 8 ∧ M 5 8 ≤ (1/100) := by
    have h := hM 5 8
    change 0 ≤ M 5 8 ∧ M 5 8 ≤ (0 : Rat)+1/100 at h
    rw [upper_5_8] at h
    exact h
  have b6_1 : 1 ≤ M 6 1 ∧ M 6 1 ≤ (101/100) := by
    have h := hM 6 1
    change 1 ≤ M 6 1 ∧ M 6 1 ≤ (1 : Rat)+1/100 at h
    rw [upper_6_1] at h
    exact h
  have b6_4 : (99/100) ≤ M 6 4 ∧ M 6 4 ≤ 1 := by
    have h := hM 6 4
    change (99/100) ≤ M 6 4 ∧ M 6 4 ≤ ((99/100) : Rat)+1/100 at h
    rw [upper_6_4] at h
    exact h
  have b6_5 : (-1/100) ≤ M 6 5 ∧ M 6 5 ≤ 0 := by
    have h := hM 6 5
    change (-1/100) ≤ M 6 5 ∧ M 6 5 ≤ ((-1/100) : Rat)+1/100 at h
    rw [upper_6_5] at h
    exact h
  have b6_6 : (99/100) ≤ M 6 6 ∧ M 6 6 ≤ 1 := by
    have h := hM 6 6
    change (99/100) ≤ M 6 6 ∧ M 6 6 ≤ ((99/100) : Rat)+1/100 at h
    rw [upper_6_6] at h
    exact h
  have b6_7 : 0 ≤ M 6 7 ∧ M 6 7 ≤ (1/100) := by
    have h := hM 6 7
    change 0 ≤ M 6 7 ∧ M 6 7 ≤ (0 : Rat)+1/100 at h
    rw [upper_6_7] at h
    exact h
  have b6_8 : (-1/100) ≤ M 6 8 ∧ M 6 8 ≤ 0 := by
    have h := hM 6 8
    change (-1/100) ≤ M 6 8 ∧ M 6 8 ≤ ((-1/100) : Rat)+1/100 at h
    rw [upper_6_8] at h
    exact h
  have b7_0 : 1 ≤ M 7 0 ∧ M 7 0 ≤ (101/100) := by
    have h := hM 7 0
    change 1 ≤ M 7 0 ∧ M 7 0 ≤ (1 : Rat)+1/100 at h
    rw [upper_7_0] at h
    exact h
  have b7_3 : (99/100) ≤ M 7 3 ∧ M 7 3 ≤ 1 := by
    have h := hM 7 3
    change (99/100) ≤ M 7 3 ∧ M 7 3 ≤ ((99/100) : Rat)+1/100 at h
    rw [upper_7_3] at h
    exact h
  have b7_5 : 1 ≤ M 7 5 ∧ M 7 5 ≤ (101/100) := by
    have h := hM 7 5
    change 1 ≤ M 7 5 ∧ M 7 5 ≤ (1 : Rat)+1/100 at h
    rw [upper_7_5] at h
    exact h
  have b7_6 : 0 ≤ M 7 6 ∧ M 7 6 ≤ (1/100) := by
    have h := hM 7 6
    change 0 ≤ M 7 6 ∧ M 7 6 ≤ (0 : Rat)+1/100 at h
    rw [upper_7_6] at h
    exact h
  have b7_9 : (-1/100) ≤ M 7 9 ∧ M 7 9 ≤ 0 := by
    have h := hM 7 9
    change (-1/100) ≤ M 7 9 ∧ M 7 9 ≤ ((-1/100) : Rat)+1/100 at h
    rw [upper_7_9] at h
    exact h
  have b7_10 : 0 ≤ M 7 10 ∧ M 7 10 ≤ (1/100) := by
    have h := hM 7 10
    change 0 ≤ M 7 10 ∧ M 7 10 ≤ (0 : Rat)+1/100 at h
    rw [upper_7_10] at h
    exact h
  have b8_0 : 1 ≤ M 8 0 ∧ M 8 0 ≤ (101/100) := by
    have h := hM 8 0
    change 1 ≤ M 8 0 ∧ M 8 0 ≤ (1 : Rat)+1/100 at h
    rw [upper_8_0] at h
    exact h
  have b8_3 : (99/100) ≤ M 8 3 ∧ M 8 3 ≤ 1 := by
    have h := hM 8 3
    change (99/100) ≤ M 8 3 ∧ M 8 3 ≤ ((99/100) : Rat)+1/100 at h
    rw [upper_8_3] at h
    exact h
  have b8_5 : (99/100) ≤ M 8 5 ∧ M 8 5 ≤ 1 := by
    have h := hM 8 5
    change (99/100) ≤ M 8 5 ∧ M 8 5 ≤ ((99/100) : Rat)+1/100 at h
    rw [upper_8_5] at h
    exact h
  have b8_6 : (-1/100) ≤ M 8 6 ∧ M 8 6 ≤ 0 := by
    have h := hM 8 6
    change (-1/100) ≤ M 8 6 ∧ M 8 6 ≤ ((-1/100) : Rat)+1/100 at h
    rw [upper_8_6] at h
    exact h
  have b8_9 : 0 ≤ M 8 9 ∧ M 8 9 ≤ (1/100) := by
    have h := hM 8 9
    change 0 ≤ M 8 9 ∧ M 8 9 ≤ (0 : Rat)+1/100 at h
    rw [upper_8_9] at h
    exact h
  have b8_10 : (-1/100) ≤ M 8 10 ∧ M 8 10 ≤ 0 := by
    have h := hM 8 10
    change (-1/100) ≤ M 8 10 ∧ M 8 10 ≤ ((-1/100) : Rat)+1/100 at h
    rw [upper_8_10] at h
    exact h
  have anchorDet := hR 0 1 2 0 1 2
  clear hM
  have s0_0 : Small (M 0 0-1) := by clear hR; unfold Small eps; grind only
  have s0_1 : Small (M 0 1-0) := by clear hR; unfold Small eps; grind only
  have s0_2 : Small (1-M 0 2) := by clear hR; unfold Small eps; grind only
  have s1_0 : Small (M 1 0-0) := by clear hR; unfold Small eps; grind only
  have s1_1 : Small (M 1 1-1) := by clear hR; unfold Small eps; grind only
  have s1_2 : Small (1-M 1 2) := by clear hR; unfold Small eps; grind only
  have s2_0 : Small (1-M 2 0) := by clear hR; unfold Small eps; grind only
  have s2_1 : Small (1-M 2 1) := by clear hR; unfold Small eps; grind only
  have s2_2 : Small (M 2 2-2) := by clear hR; unfold Small eps; grind only
  have hz : detAnchor (M 0 0-1) (M 0 1-0) (1-M 0 2) (M 1 0-0) (M 1 1-1) (1-M 1 2) (1-M 2 0) (1-M 2 1) (M 2 2-2)=0 := by
    clear hR
    have h := anchorDet
    unfold det3 at h
    unfold detAnchor
    grind
  have ha := anchor_lock (M 0 0-1) (M 0 1-0) (1-M 0 2) (M 1 0-0) (M 1 1-1) (1-M 1 2) (1-M 2 0) (1-M 2 1) (M 2 2-2) s0_0 s0_1 s0_2 s1_0 s1_1 s1_2 s2_0 s2_1 s2_2 hz
  have a0_0 : M 0 0=1 := by clear hR; grind only
  have a0_1 : M 0 1=0 := by clear hR; grind only
  have a0_2 : M 0 2=1 := by clear hR; grind only
  have a1_0 : M 1 0=0 := by clear hR; grind only
  have a1_1 : M 1 1=1 := by clear hR; grind only
  have a1_2 : M 1 2=1 := by clear hR; grind only
  have a2_0 : M 2 0=1 := by clear hR; grind only
  have a2_1 : M 2 1=1 := by clear hR; grind only
  have a2_2 : M 2 2=2 := by clear hR; grind only
  have fac : ∀ i j, M i j = M i 0 * M 0 j + M i 1 * M 1 j := by
    intro i j
    have h := hR 0 1 i 0 1 j
    clear hR
    simp [det3,a0_0,a0_1,a1_0,a1_1] at h
    grind
  clear hR
  have col3 : M 0 3=1 ∧ M 1 3=0 := by
    have hh := fac 2 3
    clear fac
    simp [a2_0,a2_1] at hh
    grind only
  have col4 : M 0 4=0 ∧ M 1 4=1 := by
    have hh := fac 2 4
    clear fac
    simp [a2_0,a2_1] at hh
    grind only
  have row3 : M 3 0=1 ∧ M 3 1=0 := by
    have hh := fac 3 2
    clear fac
    simp [a0_2,a1_2] at hh
    grind only
  have row4 : M 4 0=0 ∧ M 4 1=1 := by
    have hh := fac 4 2
    clear fac
    simp [a0_2,a1_2] at hh
    grind only
  have c5_1 : M 5 1=1 := by
    have hh := fac 5 4
    clear fac
    grind only
  have c6_1 : M 6 1=1 := by
    have hh := fac 6 4
    clear fac
    grind only
  have c7_0 : M 7 0=1 := by
    have hh := fac 7 3
    clear fac
    grind only
  have c8_0 : M 8 0=1 := by
    have hh := fac 8 3
    clear fac
    grind only
  have c1_5 : M 1 5=1 := by
    have hh := fac 4 5
    clear fac
    grind only
  have c0_6 : M 0 6=1 := by
    have hh := fac 3 6
    clear fac
    grind only
  have c0_7 : M 0 7=1 := by
    have hh := fac 3 7
    clear fac
    grind only
  have c0_8 : M 0 8=1 := by
    have hh := fac 3 8
    clear fac
    grind only
  have c1_9 : M 1 9=1 := by
    have hh := fac 4 9
    clear fac
    grind only
  have c1_10 : M 1 10=1 := by
    have hh := fac 4 10
    clear fac
    grind only
  apply one_sided_obstruction (M 5 0) (M 6 0) (M 7 1) (M 8 1) (-M 1 7) (-M 1 8) (-M 0 9) (-M 0 10) (M 0 5) (M 1 6)
  · have hh := fac 5 7
    clear fac
    grind only
  · have hh := fac 6 7
    clear fac
    grind only
  · have hh := fac 6 8
    clear fac
    grind only
  · have hh := fac 5 8
    clear fac
    grind only
  · have hh := fac 7 9
    clear fac
    grind only
  · have hh := fac 8 9
    clear fac
    grind only
  · have hh := fac 8 10
    clear fac
    grind only
  · have hh := fac 7 10
    clear fac
    grind only
  · have hh := fac 5 5
    clear fac
    grind only
  · have hh := fac 6 5
    clear fac
    grind only
  · have hh := fac 5 6
    clear fac
    grind only
  · have hh := fac 6 6
    clear fac
    grind only
  · have hh := fac 7 5
    clear fac
    grind only
  · have hh := fac 8 5
    clear fac
    grind only
  · have hh := fac 7 6
    clear fac
    grind only
  · have hh := fac 8 6
    clear fac
    grind only

-- Exact witness over Z[s]/(s^2-5), with all factor coordinates doubled.
-- A dot product pair represents four times the actual real entry.
abbrev Quad := Int × Int

def qadd (a b : Quad) : Quad := (a.1+b.1,a.2+b.2)
def qmul (a b : Quad) : Quad := (a.1*b.1+5*a.2*b.2,a.1*b.2+a.2*b.1)
def qzero : Quad := (0,0)
def qone : Quad := (2,0)
def qphi : Quad := (1,1)
def qpsi : Quad := (1,-1)
def qnegphi : Quad := (-1,-1)

def exactU (i : Fin 9) : Quad × Quad :=
  match i.val with
  | 0 => (qone,qzero) | 1 => (qzero,qone) | 2 => (qone,qone)
  | 3 => (qone,qzero) | 4 => (qzero,qone)
  | 5 => (qphi,qone) | 6 => (qphi,qone)
  | 7 => (qone,qphi) | _ => (qone,qphi)

def exactV (j : Fin 11) : Quad × Quad :=
  match j.val with
  | 0 => (qone,qzero) | 1 => (qzero,qone) | 2 => (qone,qone)
  | 3 => (qone,qzero) | 4 => (qzero,qone)
  | 5 => (qpsi,qone) | 6 => (qone,qpsi)
  | 7 => (qone,qnegphi) | 8 => (qone,qnegphi)
  | 9 => (qnegphi,qone) | _ => (qnegphi,qone)

def exactEntry (i : Fin 9) (j : Fin 11) : Quad :=
  qadd (qmul (exactU i).1 (exactV j).1) (qmul (exactU i).2 (exactV j).2)

def slo : Rat := 22360679/10000000
def shi : Rat := 22360681/10000000

def evalEntry (i : Fin 9) (j : Fin 11) (s : Rat) : Rat :=
  (((exactEntry i j).1 : Rat) + ((exactEntry i j).2 : Rat)*s)/4

theorem sqrt_bracket : 0 < slo ∧ slo^2 < 5 ∧ 5 < shi^2 := by decide +kernel

-- All 99 cells, both endpoints of the bracket. Since each entry is affine
-- in s after exact reduction s^2=5, these establish interval membership
-- under the real embedding s=sqrt(5) by linear interpolation.
set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
theorem exact_witness_bounds : ∀ i j,
    lower i j ≤ evalEntry i j slo ∧ evalEntry i j slo ≤ lower i j+eps ∧
    lower i j ≤ evalEntry i j shi ∧ evalEntry i j shi ≤ lower i j+eps := by
  decide +kernel

theorem exact_anchor : exactEntry 0 0 = (4,0) ∧ exactEntry 0 1 = (0,0) ∧
    exactEntry 1 0 = (0,0) ∧ exactEntry 1 1 = (4,0) := by decide

#print axioms small_mul
#print axioms small_triple
#print axioms anchor_lock
#print axioms lock_pair
#print axioms copy_cycle
#print axioms one_sided_obstruction
#print axioms no_rational_uniform_completion
#print axioms sqrt_bracket
#print axioms exact_witness_bounds
#print axioms exact_anchor
end UniformIntervalRank88
