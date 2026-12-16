import Std

namespace Reentrant69

-- A tree of unnormalised rational base vectors. Internal nodes record
-- ordinary vector addition (the straight-only geodesic case).
inductive Tree where
  | leaf (x y : Rat)
  | node (l r : Tree)

def X : Tree → Rat
  | .leaf x _ => x
  | .node l r => X l + X r

def Y : Tree → Rat
  | .leaf _ y => y
  | .node l r => Y l + Y r

def Pos : Tree → Prop
  | .leaf _ y => 0 ≤ y
  | .node l r => Pos l ∧ Pos r

def Neg : Tree → Prop
  | .leaf _ y => y ≤ 0
  | .node l r => Neg l ∧ Neg r

def scale (a : Rat) : Tree → Tree
  | .leaf x y => .leaf (a*x) (a*y)
  | .node l r => .node (scale a l) (scale a r)

theorem X_scale (a : Rat) (t : Tree) : X (scale a t) = a*X t := by
  induction t with
  | leaf x y => rfl
  | node l r hl hr => simp only [scale, X, hl, hr]; grind

theorem Y_scale (a : Rat) (t : Tree) : Y (scale a t) = a*Y t := by
  induction t with
  | leaf x y => rfl
  | node l r hl hr => simp only [scale, Y, hl, hr]; grind

theorem Pos_scale (a : Rat) (ha : 0 ≤ a) (t : Tree) (h : Pos t) : Pos (scale a t) := by
  induction t with
  | leaf x y => exact Rat.mul_nonneg ha h
  | node l r hl hr => exact ⟨hl h.1, hr h.2⟩

theorem Neg_scale (a : Rat) (ha : 0 ≤ a) (t : Tree) (h : Neg t) : Neg (scale a t) := by
  induction t with
  | leaf x y =>
    change a*y ≤ 0
    have hh := Rat.mul_le_mul_of_nonneg_left h ha
    simpa using hh
  | node l r hl hr => exact ⟨hl h.1, hr h.2⟩

theorem zero_signs (t : Tree) : Pos (scale 0 t) ∧ Neg (scale 0 t) := by
  induction t with
  | leaf x y => simp [scale, Pos, Neg]
  | node l r hl hr => exact ⟨⟨hl.1,hr.1⟩,⟨hl.2,hr.2⟩⟩

-- A literal leafwise split, with each original vector apportioned by a
-- fraction in [0,1]. It preserves the original leaves (not just totals).
inductive Split : Tree → Tree → Tree → Prop where
  | leaf (x y a : Rat) (h0 : 0 ≤ a) (h1 : a ≤ 1) :
      Split (.leaf x y) (.leaf (a*x) (a*y)) (.leaf ((1-a)*x) ((1-a)*y))
  | node {l lm lr r rm rr : Tree} :
      Split l lm lr → Split r rm rr → Split (.node l r) (.node lm rm) (.node lr rr)

theorem whole (t : Tree) : Split t t (scale 0 t) := by
  induction t with
  | leaf x y =>
    have h := Split.leaf x y 1 (by decide) (by decide)
    have h1 : (1:Rat)-1=0 := by grind
    simpa [scale,h1] using h
  | node l r hl hr => exact Split.node hl hr

theorem empty (t : Tree) : Split t (scale 0 t) t := by
  induction t with
  | leaf x y =>
    have h := Split.leaf x y 0 (by decide) (by decide)
    have h0 : (1:Rat)-0=1 := by grind
    simpa [scale,h0] using h
  | node l r hl hr => exact Split.node hl hr

-- Absorb the same fraction a of every original leaf into the matched
-- portion, in addition to the prior matched portion of the remainder.
theorem absorb {e m r : Tree} (h : Split e m r) (a : Rat) (ha0 : 0 ≤ a) (ha1 : a ≤ 1) :
    ∃ m', Split e m' (scale (1-a) r) ∧
      X m' = a*X e + (1-a)*X m ∧ Y m' = a*Y e + (1-a)*Y m := by
  induction h with
  | leaf x y b hb0 hb1 =>
    let c := a+(1-a)*b
    have ha : 0 ≤ 1-a := by grind
    have hba := Rat.mul_nonneg ha hb0
    have hbb := Rat.mul_le_mul_of_nonneg_left hb1 ha
    have hc0 : 0 ≤ c := by dsimp [c]; grind
    have hc1 : c ≤ 1 := by dsimp [c]; grind
    have hx : (1-c)*x = (1-a)*((1-b)*x) := by dsimp [c]; grind
    have hy : (1-c)*y = (1-a)*((1-b)*y) := by dsimp [c]; grind
    refine ⟨.leaf (c*x) (c*y), ?_, ?_, ?_⟩
    · have h' := Split.leaf x y c hc0 hc1
      rw [hx,hy] at h'
      exact h'
    · simp only [X]; dsimp [c]; grind
    · simp only [Y]; dsimp [c]; grind
  | node hl hr il ir =>
    obtain ⟨ml, sl, xl, yl⟩ := il
    obtain ⟨mr, sr, xr, yr⟩ := ir
    refine ⟨.node ml mr, Split.node sl sr, ?_, ?_⟩
    · simp only [X, xl, xr]; grind
    · simp only [Y, yl, yr]; grind

-- When opposite y signs occur, the straight chord avoids the missing
-- quadrant precisely only if this crossing numerator is nonpositive.
def Cross (l r : Tree) : Prop :=
  (0 < Y l → Y r < 0 → (-Y r)*X l + Y l*X r ≤ 0) ∧
  (0 < Y r → Y l < 0 → (-Y l)*X r + Y r*X l ≤ 0)

def Valid : Tree → Prop
  | .leaf _ _ => True
  | .node l r => Valid l ∧ Valid r ∧ Cross l r

-- The entire matched portion has y=0,x<=0. All remaining nonzero
-- y-leaves have the sign of the final total y. This is the exact
-- resource-matching necessity used in the reentrant-sector proof.
def Witness (e : Tree) : Prop :=
  ∃ m r, Split e m r ∧ Y m = 0 ∧ X m ≤ 0 ∧
    (0 ≤ Y e → Pos r) ∧ (Y e ≤ 0 → Neg r)

theorem ratio (x y u v : Rat) (hx : 0 < x) (hy : y < 0) (h : 0 ≤ x+y)
    (hc : (-y)*u+x*v ≤ 0) :
    0 ≤ -y/x ∧ -y/x ≤ 1 ∧ (-y/x)*x = -y ∧ (-y/x)*u+v ≤ 0 := by
  have hx0 : x ≠ 0 := by grind
  have he : (-y/x)*x = -y := Rat.div_mul_cancel hx0
  have h0 : 0 ≤ -y/x := Rat.le_of_mul_le_mul_right (by rw [Rat.zero_mul, he]; grind) hx
  have h1 : -y/x ≤ 1 := Rat.le_of_mul_le_mul_right (by rw [he, Rat.one_mul]; grind) hx
  have hf : ((-y/x)*u+v)*x = (-y)*u+x*v := by grind
  have h2 : (-y/x)*u+v ≤ 0 := Rat.le_of_mul_le_mul_right (by rw [hf, Rat.zero_mul]; exact hc) hx
  exact ⟨h0,h1,he,h2⟩

theorem ratio_eq_one (x y a : Rat) (hx : 0 < x) (he : a*x = -y) (hs : x+y=0) : a=1 := by
  apply Rat.le_antisymm
  · apply Rat.le_of_mul_le_mul_right (c := x) _ hx
    rw [he, Rat.one_mul]; grind
  · apply Rat.le_of_mul_le_mul_right (c := x) _ hx
    rw [he, Rat.one_mul]; grind

theorem witness_same (l r : Tree) (wl : Witness l) (wr : Witness r)
    (hs : (0 ≤ Y l ∧ 0 ≤ Y r) ∨ (Y l ≤ 0 ∧ Y r ≤ 0)) : Witness (.node l r) := by
  obtain ⟨ml,rl,sl,yl,xl,pl,nl⟩ := wl
  obtain ⟨mr,rr,sr,yr,xr,pr,nr⟩ := wr
  refine ⟨.node ml mr,.node rl rr, Split.node sl sr, ?_, ?_, ?_, ?_⟩
  · simp only [Y]; grind
  · simp only [X]; grind
  · intro h
    change 0 ≤ Y l+Y r at h
    exact ⟨pl (by grind),pr (by grind)⟩
  · intro h
    change Y l+Y r ≤ 0 at h
    exact ⟨nl (by grind),nr (by grind)⟩

theorem witness_opposite (l r : Tree) (wl : Witness l) (wr : Witness r)
    (hp : 0 < Y l) (hn : Y r < 0) (hc : (-Y r)*X l+Y l*X r ≤ 0) : Witness (.node l r) := by
  obtain ⟨ml,rl,sl,yl,xl,pl,nl⟩ := wl
  obtain ⟨mr,rr,sr,yr,xr,pr,nr⟩ := wr
  by_cases hs : 0 ≤ Y l+Y r
  · let a := -Y r / Y l
    obtain ⟨ha0,ha1,he,hc'⟩ := ratio (Y l) (Y r) (X l) (X r) hp hn hs hc
    change 0 ≤ a at ha0
    change a ≤ 1 at ha1
    change a*Y l = -Y r at he
    change a*X l+X r ≤ 0 at hc'
    obtain ⟨m',s',xm',ym'⟩ := absorb sl a ha0 ha1
    have hb : 0 ≤ 1-a := by grind
    have hneg : (1-a)*X ml ≤ 0 := by
      have hh := Rat.mul_le_mul_of_nonneg_left xl hb
      simpa using hh
    refine ⟨.node m' r, .node (scale (1-a) rl) (scale 0 r), Split.node s' (whole r), ?_, ?_, ?_, ?_⟩
    · simp only [Y,ym',yl]; grind
    · simp only [X,xm']; grind
    · intro _
      exact ⟨Pos_scale _ hb _ (pl (by grind)),(zero_signs r).1⟩
    · intro h
      change Y l+Y r ≤ 0 at h
      have ha : a=1 := ratio_eq_one _ _ _ hp he (by grind)
      have hz : 1-a=0 := by grind
      exact ⟨by rw [hz]; exact (zero_signs rl).2,(zero_signs r).2⟩
  · let a := Y l / (-Y r)
    have hp' : 0 < -Y r := by grind
    have hn' : -Y l < 0 := by grind
    have hs' : 0 ≤ -Y r + -Y l := by grind
    have hc0 : (-(-Y l))*X r+(-Y r)*X l ≤ 0 := by grind
    obtain ⟨ha0,ha1,he,hc'⟩ := ratio (-Y r) (-Y l) (X r) (X l) hp' hn' hs' hc0
    have ha0' : 0 ≤ a := by dsimp [a]; grind
    have ha1' : a ≤ 1 := by dsimp [a]; grind
    have he' : a*(-Y r)=Y l := by dsimp [a]; grind
    have hc'' : a*X r+X l ≤ 0 := by dsimp [a]; grind
    obtain ⟨m',s',xm',ym'⟩ := absorb sr a ha0' ha1'
    have hb : 0 ≤ 1-a := by grind
    have hneg : (1-a)*X mr ≤ 0 := by
      have hh := Rat.mul_le_mul_of_nonneg_left xr hb
      simpa using hh
    refine ⟨.node l m', .node (scale 0 l) (scale (1-a) rr), Split.node (whole l) s', ?_, ?_, ?_, ?_⟩
    · simp only [Y,ym',yr]; grind
    · simp only [X,xm']; grind
    · intro h
      change 0 ≤ Y l+Y r at h
      exact False.elim (hs h)
    · intro _
      exact ⟨(zero_signs l).2,Neg_scale _ hb _ (nr (by grind))⟩

theorem witness_swap (l r : Tree) (h : Witness (.node r l)) : Witness (.node l r) := by
  obtain ⟨m,s,sp,hy,hx,hp,hn⟩ := h
  cases sp with
  | node sl sr =>
    refine ⟨_,_,Split.node sr sl,?_,?_,?_,?_⟩
    · simp only [Y] at hy ⊢; grind
    · simp only [X] at hx ⊢; grind
    · intro h
      have h' : 0 ≤ Y (.node r l) := by simp only [Y] at h ⊢; grind
      exact ⟨(hp h').2,(hp h').1⟩
    · intro h
      have h' : Y (.node r l) ≤ 0 := by simp only [Y] at h ⊢; grind
      exact ⟨(hn h').2,(hn h').1⟩

theorem matchingNecessity (e : Tree) (h : Valid e) : Witness e := by
  induction e with
  | leaf x y =>
    refine ⟨scale 0 (.leaf x y), .leaf x y, empty _, ?_, ?_, ?_, ?_⟩
    · simp [scale,Y]
    · simp [scale,X]
    · exact fun h => h
    · exact fun h => h
  | node l r il ir =>
    obtain ⟨hl,hr,hc⟩ := h
    have wl := il hl
    have wr := ir hr
    by_cases hs : (0 ≤ Y l ∧ 0 ≤ Y r) ∨ (Y l ≤ 0 ∧ Y r ≤ 0)
    · exact witness_same l r wl wr hs
    · by_cases hp : 0 < Y l
      · have hn : Y r < 0 := by grind
        exact witness_opposite l r wl wr hp hn (hc.1 hp hn)
      · have hp' : 0 < Y r := by grind
        have hn' : Y l < 0 := by grind
        exact witness_swap l r (witness_opposite r l wr wl hp' hn' (hc.2 hp' hn'))

-- Recover the exact linear constraints on the original leaf resources.
theorem splitTotals {e m r : Tree} (h : Split e m r) :
    X e = X m + X r ∧ Y e = Y m + Y r := by
  induction h with
  | leaf x y a ha hb => simp only [X,Y]; constructor <;> grind
  | node hl hr il ir => simp only [X,Y]; constructor <;> grind

def NegativeMatched : Tree → Tree → Prop
  | .leaf x y, .leaf u v => y < 0 → x = u ∧ y = v
  | .node l r, .node ml mr => NegativeMatched l ml ∧ NegativeMatched r mr
  | _, _ => False

theorem negativeMatched {e m r : Tree} (h : Split e m r) (hp : Pos r) : NegativeMatched e m := by
  induction h with
  | leaf x y a ha hb =>
    change 0 ≤ (1-a)*y at hp
    intro hy
    have hna : 0 ≤ 1-a := by grind
    have hneg : 0 ≤ (1-a)*(-y) := Rat.mul_nonneg hna (by grind)
    have hz : (1-a)*(-y) = 0 := by grind
    have he : a=1 := by
      by_cases hn : a=1
      · exact hn
      · exfalso
        have hh : 0 < 1-a := by grind
        have hyy : 0 < -y := by grind
        have hh' := Rat.mul_pos hh hyy
        grind
    subst a
    constructor <;> simp
  | node hl hr il ir => exact ⟨il hp.1,ir hp.2⟩

theorem resourceCertificate (e : Tree) (h : Valid e) (hp : 0 ≤ Y e) :
    ∃ m r, Split e m r ∧ Y m = 0 ∧ X m ≤ 0 ∧ NegativeMatched e m := by
  obtain ⟨m,r,hs,hy,hx,hpos,_⟩ := matchingNecessity e h
  exact ⟨m,r,hs,hy,hx,negativeMatched hs (hpos hp)⟩

#print axioms splitTotals
#print axioms negativeMatched
#print axioms resourceCertificate

#print axioms matchingNecessity
#print axioms absorb
#print axioms ratio
#print axioms witness_opposite

end Reentrant69
