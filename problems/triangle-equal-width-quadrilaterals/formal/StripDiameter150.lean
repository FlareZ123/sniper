import Std

namespace StripDiameter150

set_option autoImplicit false

-- The central parallelogram is the affine image of [0,1]^2.  k+1 is
-- the number of strips; k>=1.  c is the forward-diagonal coefficient.
def bottom (k : Nat) (w : Rat) (i : Nat) : Rat :=
  if i ≤ k then (i : Rat)*w else 1

def top (w c : Rat) (i : Nat) : Rat :=
  if i = 0 then 0 else ((i-1 : Nat) : Rat)*w+c

def cut (x y t : Rat) : Rat := (1-t)*x+t*y

def sqGram (A B C x y : Rat) : Rat := A*x*x+2*C*x*y+B*y*y

def cell (k : Nat) (w c : Rat) (i : Nat) (x y : Rat) : Prop :=
  0 ≤ y ∧ y ≤ 1 ∧
  cut (bottom k w i) (top w c i) y ≤ x ∧
  x ≤ cut (bottom k w (i+1)) (top w c (i+1)) y

def interiorCell (k : Nat) (w c : Rat) (i : Nat) (x y : Rat) : Prop :=
  0 < y ∧ y < 1 ∧
  cut (bottom k w i) (top w c i) y < x ∧
  x < cut (bottom k w (i+1)) (top w c (i+1)) y

theorem cast_pred (i : Nat) (hi : 0 < i) :
    ((i-1 : Nat) : Rat)+1 = (i : Rat) := by
  have h : i-1+1=i := by omega
  have hh := congrArg (fun n : Nat => (n : Rat)) h
  rw [Rat.natCast_add] at hh
  exact hh

theorem step_exists (k : Nat) (hk : 0 < k) (c : Rat)
    (_hc : 0 < c) (hc1 : c < 1) (hm : 1 ≤ ((k : Rat)+1)*c) :
    ∃ w : Rat, 0 < w ∧ w ≤ c ∧ (k : Rat)*w+c=1 := by
  let w := (1-c)/(k : Rat)
  have hkq : (0 : Rat) < (k : Rat) := by exact Rat.natCast_lt_natCast.mpr hk
  have hk0 : (k : Rat) ≠ 0 := by grind
  have hw0 : 0 < w := by
    dsimp [w]
    apply (Rat.lt_div_iff hkq).mpr
    grind
  have hmul : w*(k : Rat)=1-c := Rat.div_mul_cancel hk0
  have hbal : (k : Rat)*w+c=1 := by grind
  have hle : w ≤ c := by
    by_cases hn : w ≤ c
    · exact hn
    · have hlt : c < w := by grind
      have hh := Rat.mul_pos hkq (show 0 < w-c by grind)
      grind
  exact ⟨w, hw0, hle, hbal⟩

theorem endpoints (k : Nat) (w c : Rat) (hbal : (k : Rat)*w+c=1) :
    bottom k w 0=0 ∧ top w c 0=0 ∧
    bottom k w (k+1)=1 ∧ top w c (k+1)=1 := by
  have hn : ¬k+1≤k := by omega
  have hp : k+1-1=k := by omega
  simp [bottom, top, hn, hp, hbal]

theorem forward (k i : Nat) (w c : Rat) (hi : i≤k) :
    top w c (i+1)-bottom k w i=c := by
  have hp : i+1-1=i := by omega
  simp [top, bottom, hi, hp]
  grind

theorem bottom_step (k i : Nat) (w c : Rat) (hi : i≤k)
    (hw : 0<w) (hwc : w≤c) (hbal : (k : Rat)*w+c=1) :
    0 < bottom k w (i+1)-bottom k w i ∧
    bottom k w (i+1)-bottom k w i ≤ c := by
  by_cases h : i=k
  · subst i
    have hn : ¬k+1≤k := by omega
    simp [bottom, hn]
    grind
  · have hh : i+1≤k := by omega
    simp [bottom, hi, hh, Rat.natCast_add]
    grind

theorem top_step (i : Nat) (w c : Rat) (hw : 0<w) (hwc : w≤c) :
    0 < top w c (i+1)-top w c i ∧
    top w c (i+1)-top w c i ≤ c := by
  by_cases h : i=0
  · subst i
    simp [top]
    grind
  · have hp : i+1-1=i := by omega
    have hh := cast_pred i (by omega)
    simp [top, h, hp]
    grind

theorem bottom_le_top (k i : Nat) (w c : Rat) (hi : i≤k+1)
    (hwc : w≤c) (hbal : (k : Rat)*w+c=1) :
    bottom k w i ≤ top w c i := by
  by_cases hz : i=0
  · subst i
    simp [bottom, top]
  · by_cases h : i≤k
    · have hp := cast_pred i (by omega)
      simp [bottom, top, h, hz]
      rw [← hp]
      grind
    · have he : i=k+1 := by omega
      subst i
      have he := endpoints k w c hbal
      grind

theorem cut_bounds (x y t : Rat) (hxy : x≤y) (ht0 : 0≤t) (ht1 : t≤1) :
    x≤cut x y t ∧ cut x y t≤y := by
  have h1 := Rat.mul_nonneg ht0 (show 0≤y-x by grind)
  have h2 := Rat.mul_nonneg (show 0≤1-t by grind) (show 0≤y-x by grind)
  unfold cut
  grind

theorem cut_strict (x0 x1 y0 y1 t : Rat) (hx : x0<x1) (hy : y0<y1)
    (ht0 : 0≤t) (ht1 : t≤1) : cut x0 y0 t < cut x1 y1 t := by
  have h1 := Rat.mul_nonneg ht0 (show 0≤y1-y0 by grind)
  have h2 := Rat.mul_nonneg (show 0≤1-t by grind) (show 0≤x1-x0 by grind)
  by_cases h : t=0
  · subst t
    unfold cut
    grind
  · have hh := Rat.mul_pos (show 0<t by grind) (show 0<y1-y0 by grind)
    unfold cut
    grind

theorem square_bound (x c : Rat) (_hc : 0≤c) (hl : -c≤x) (hr : x≤c) :
    x*x≤c*c := by
  have hh := Rat.mul_nonneg (show 0≤c-x by grind) (show 0≤c+x by grind)
  grind

theorem cross_bound (x y c : Rat) (_hc : 0≤c)
    (hxl : -c≤x) (hxr : x≤c) (hyl : -1≤y) (hyr : y≤1) : x*y≤c := by
  by_cases hx : 0≤x
  · have hh := Rat.mul_le_mul_of_nonneg_left hyr hx
    grind
  · have hnx : 0≤ -x := by grind
    have hy : -y≤1 := by grind
    have hh := Rat.mul_le_mul_of_nonneg_left hy hnx
    grind

theorem gram_bound (A B C x y c : Rat) (hA : 0≤A) (hB : 0≤B) (hC : 0≤C)
    (hc : 0≤c) (hxl : -c≤x) (hxr : x≤c) (hyl : -1≤y) (hyr : y≤1) :
    sqGram A B C x y ≤ sqGram A B C c 1 := by
  have hx := square_bound x c hc hxl hxr
  have hy := square_bound y 1 (by decide) hyl hyr
  have hxy := cross_bound x y c hc hxl hxr hyl hyr
  have ha := Rat.mul_le_mul_of_nonneg_left hx hA
  have hb := Rat.mul_le_mul_of_nonneg_left hy hB
  have hc2 : 0≤2*C := Rat.mul_nonneg (by decide) hC
  have hh := Rat.mul_le_mul_of_nonneg_left hxy hc2
  unfold sqGram
  grind

theorem gram_increases (A B C x y : Rat) (hA : 0<A) (hC : 0≤C)
    (hx : 0≤x) (hxy : x<y) : sqGram A B C x 1 < sqGram A B C y 1 := by
  have hpos := Rat.mul_pos (show 0<y-x by grind) (show 0<y+x by grind)
  have hmul := Rat.mul_pos hA hpos
  have hnon := Rat.mul_nonneg (show 0≤2*C by grind) (show 0≤y-x by grind)
  unfold sqGram
  grind

theorem cell_diameter_upper (k i : Nat) (w c A B C x y x' y' : Rat)
    (hi : i≤k) (hw : 0<w) (hwc : w≤c) (hbal : (k : Rat)*w+c=1)
    (hA : 0≤A) (hB : 0≤B) (hC : 0≤C)
    (hp : cell k w c i x y) (hq : cell k w c i x' y') :
    sqGram A B C (x'-x) (y'-y) ≤ sqGram A B C c 1 := by
  have hil : i≤k+1 := by omega
  have hir : i+1≤k+1 := by omega
  have hlow := bottom_le_top k i w c hil hwc hbal
  have hhigh := bottom_le_top k (i+1) w c hir hwc hbal
  have hgap := forward k i w c hi
  rcases hp with ⟨hy0,hy1,hx0,hx1⟩
  rcases hq with ⟨hy'0,hy'1,hx'0,hx'1⟩
  have h1 := cut_bounds _ _ _ hlow hy0 hy1
  have h2 := cut_bounds _ _ _ hhigh hy0 hy1
  have h3 := cut_bounds _ _ _ hlow hy'0 hy'1
  have h4 := cut_bounds _ _ _ hhigh hy'0 hy'1
  apply gram_bound A B C (x'-x) (y'-y) c hA hB hC <;> grind

theorem cell_diameter_attained (k i : Nat) (w c A B C : Rat)
    (hi : i≤k) (hw : 0<w) (hwc : w≤c) (hbal : (k : Rat)*w+c=1) :
    cell k w c i (bottom k w i) 0 ∧
    cell k w c i (top w c (i+1)) 1 ∧
    sqGram A B C (top w c (i+1)-bottom k w i) 1=sqGram A B C c 1 := by
  have hb := bottom_step k i w c hi hw hwc hbal
  have ht := top_step i w c hw hwc
  have hf := forward k i w c hi
  simp [cell, cut, hf]
  grind

-- Strict consecutive determinants of the four corner points, in affine
-- coordinates (x0,0),(x1,0),(y1,1),(y0,1).
def det (ax ay bx byy cx cy : Rat) : Rat := (bx-ax)*(cy-byy)-(byy-ay)*(cx-bx)

theorem strict_turns (x0 x1 y0 y1 : Rat) (hx : x0<x1) (hy : y0<y1) :
    0<det x0 0 x1 0 y1 1 ∧ 0<det x1 0 y1 1 y0 1 ∧
    0<det y1 1 y0 1 x0 0 ∧ 0<det y0 1 x0 0 x1 0 := by
  unfold det
  grind

theorem sequence_mono (f : Nat→Rat) (m : Nat) (hs : ∀ i<m, f i < f (i+1)) :
    ∀ j≤m, ∀ i≤j, f i≤f j := by
  intro j
  induction j with
  | zero =>
    intro hj i hi
    have h : i=0 := by omega
    subst i
    grind
  | succ j ih =>
    intro hj i hi
    by_cases h : i=j+1
    · subst i; grind
    · have h1 := ih (by omega) i (by omega)
      have h2 := hs j (by omega)
      grind

theorem sequence_cover (f : Nat→Rat) (m : Nat) (x : Rat) (hm : 0<m)
    (hl : f 0≤x) (hr : x≤f m) : ∃ i<m, f i≤x ∧ x≤f (i+1) := by
  induction m with
  | zero => omega
  | succ m ih =>
    by_cases h : x≤f m
    · by_cases hz : m=0
      · subst m
        exact ⟨0, by omega, hl, hr⟩
      · rcases ih (by omega) h with ⟨i,hi,h1,h2⟩
        exact ⟨i, by omega, h1, h2⟩
    · exact ⟨m, by omega, by grind, hr⟩

theorem strict_sequence (k : Nat) (w c t : Rat)
    (hw : 0<w) (hwc : w≤c) (hbal : (k : Rat)*w+c=1) (ht0 : 0≤t) (ht1 : t≤1) :
    ∀ i<k+1, cut (bottom k w i) (top w c i) t <
      cut (bottom k w (i+1)) (top w c (i+1)) t := by
  intro i hi
  have hb := bottom_step k i w c (by omega) hw hwc hbal
  have ht := top_step i w c hw hwc
  apply cut_strict <;> grind

theorem full_cover (k : Nat) (w c x y : Rat) (hbal : (k : Rat)*w+c=1)
    (hx0 : 0≤x) (hx1 : x≤1) (hy0 : 0≤y) (hy1 : y≤1) :
    ∃ i<k+1, cell k w c i x y := by
  let f := fun i => cut (bottom k w i) (top w c i) y
  have he := endpoints k w c hbal
  have h0 : f 0=0 := by simp [f,cut,he.1,he.2.1]; grind
  have h1 : f (k+1)=1 := by simp [f,cut,he.2.2.1,he.2.2.2]; grind
  rcases sequence_cover f (k+1) x (by omega) (by grind) (by grind) with ⟨i,hi,hl,hr⟩
  exact ⟨i,hi,hy0,hy1,hl,hr⟩

theorem contained (k i : Nat) (w c x y : Rat) (hi : i<k+1)
    (hw : 0<w) (hwc : w≤c) (hbal : (k : Rat)*w+c=1)
    (h : cell k w c i x y) : 0≤x ∧ x≤1 := by
  rcases h with ⟨hy0,hy1,hl,hr⟩
  let f := fun i => cut (bottom k w i) (top w c i) y
  have hs := strict_sequence k w c y hw hwc hbal hy0 hy1
  have hm := sequence_mono f (k+1) hs
  have he := endpoints k w c hbal
  have h0 : f 0=0 := by simp [f,cut,he.1,he.2.1]; grind
  have h1 : f (k+1)=1 := by simp [f,cut,he.2.2.1,he.2.2.2]; grind
  have hlow := hm i (by omega) 0 (by omega)
  have hhigh := hm (k+1) (by omega) (i+1) (by omega)
  change f i≤x at hl
  change x≤f (i+1) at hr
  grind

theorem disjoint_interiors (k i j : Nat) (w c x y : Rat)
    (hi : i<j) (hj : j<k+1) (hw : 0<w) (hwc : w≤c) (hbal : (k : Rat)*w+c=1) :
    ¬(interiorCell k w c i x y ∧ interiorCell k w c j x y) := by
  intro h
  rcases h with ⟨⟨hy0,hy1,hil,hir⟩,⟨_,_,hjl,_⟩⟩
  let f := fun i => cut (bottom k w i) (top w c i) y
  have hs := strict_sequence k w c y hw hwc hbal (by grind) (by grind)
  have hm := sequence_mono f (k+1) hs j (by omega) (i+1) (by omega)
  change x < f (i+1) at hir
  change f j < x at hjl
  grind

-- End-to-end rational Gram model: all literal rational points are covered,
-- cells lie inside the square, have disjoint interiors, strictly positive
-- turns, and attain exactly the asserted squared diameter.
theorem strip_partition (k : Nat) (hk : 0<k) (c A B C : Rat)
    (hc : 0<c) (hc1 : c<1) (hm : 1≤((k : Rat)+1)*c)
    (hA : 0<A) (hB : 0<B) (hC : 0≤C) :
    ∃ w : Rat, 0<w ∧ w≤c ∧ (k : Rat)*w+c=1 ∧
      (∀ x y : Rat, 0≤x → x≤1 → 0≤y → y≤1 → ∃ i<k+1, cell k w c i x y) ∧
      (∀ i<k+1, ∀ x y, cell k w c i x y → 0≤x ∧ x≤1 ∧ 0≤y ∧ y≤1) ∧
      (∀ i j : Nat, i<j → j<k+1 → ∀ x y : Rat,
        ¬(interiorCell k w c i x y ∧ interiorCell k w c j x y)) ∧
      (∀ i<k+1,
        0<det (bottom k w i) 0 (bottom k w (i+1)) 0 (top w c (i+1)) 1 ∧
        0<det (bottom k w (i+1)) 0 (top w c (i+1)) 1 (top w c i) 1 ∧
        0<det (top w c (i+1)) 1 (top w c i) 1 (bottom k w i) 0 ∧
        0<det (top w c i) 1 (bottom k w i) 0 (bottom k w (i+1)) 0) ∧
      (∀ i<k+1, ∀ x y x' y', cell k w c i x y → cell k w c i x' y' →
        sqGram A B C (x'-x) (y'-y)≤sqGram A B C c 1) ∧
      (∀ i<k+1, ∃ x y x' y' : Rat, cell k w c i x y ∧ cell k w c i x' y' ∧
        sqGram A B C (x'-x) (y'-y)=sqGram A B C c 1) := by
  rcases step_exists k hk c hc hc1 hm with ⟨w,hw,hwc,hbal⟩
  refine ⟨w,hw,hwc,hbal,?_,?_,?_,?_,?_,?_⟩
  · intro x y hx0 hx1 hy0 hy1
    exact full_cover k w c x y hbal hx0 hx1 hy0 hy1
  · intro i hi x y hp
    exact ⟨(contained k i w c x y hi hw hwc hbal hp).1,
      (contained k i w c x y hi hw hwc hbal hp).2,hp.1,hp.2.1⟩
  · intro i j hi hj x y
    exact disjoint_interiors k i j w c x y hi hj hw hwc hbal
  · intro i hi
    have hb := bottom_step k i w c (by omega) hw hwc hbal
    have ht := top_step i w c hw hwc
    apply strict_turns <;> grind
  · intro i hi x y x' y' hp hq
    exact cell_diameter_upper k i w c A B C x y x' y' (by omega) hw hwc hbal
      (by grind) (by grind) hC hp hq
  · intro i hi
    rcases cell_diameter_attained k i w c A B C (by omega) hw hwc hbal with ⟨h1,h2,h3⟩
    refine ⟨bottom k w i,0,top w c (i+1),1,h1,h2,?_⟩
    have he : (1:Rat)-0=1 := by grind
    rw [he]
    exact h3

#print axioms step_exists
#print axioms gram_bound
#print axioms gram_increases
#print axioms strip_partition

end StripDiameter150
