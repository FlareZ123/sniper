import Std

/-! A finite obstruction to tiling by translations and half turns of
    {(0,0),(1,0),(2,0),(0,1),(-3,1)}.
    Local coverage of a 31-by-5 rectangle suffices. -/
namespace HalfturnObstruction84

structure Tile where
  x : Int
  y : Int
  up : Bool
  deriving DecidableEq

def px (t : Tile) : Int := if t.up then t.x - 3 else t.x + 2
def py (t : Tile) : Int := if t.up then t.y + 1 else t.y - 1
def T (t : Tile) (x y : Int) : Prop := t.y = y ∧ t.x ≤ x ∧ x ≤ t.x + 2
def P (t : Tile) (x y : Int) : Prop := py t = y ∧ (x = px t ∨ x = px t + 3)
def hit (t : Tile) (x y : Int) : Prop := T t x y ∨ P t x y

def apart (S : Tile → Prop) : Prop := ∀ t u, S t → S u → ∀ x y, hit t x y → hit u x y → t = u

def hasT (S : Tile → Prop) (x y : Int) : Prop := ∃ t, S t ∧ T t x y
def hasP (S : Tile → Prop) (x y : Int) : Prop := ∃ t, S t ∧ P t x y

theorem diff_rows (t : Tile) : py t ≠ t.y := by
  cases h : t.up <;> simp [py,h] <;> omega

theorem no_TP {S : Tile → Prop} (hd : apart S) {x y : Int}
    (ht : hasT S x y) (hp : hasP S x y) : False := by
  obtain ⟨t, hst, ht⟩ := ht
  obtain ⟨u, hsu, hu⟩ := hp
  have he := hd t u hst hsu x y (Or.inl ht) (Or.inr hu)
  subst u
  exact diff_rows t (hu.1.trans ht.1.symm)

-- A length-three interval hitting a length-four pair span hits an endpoint.
theorem span_noT {S : Tile → Prop} (hd : apart S) {t : Tile} (hst : S t)
    {x : Int} (hl : px t ≤ x) (hr : x ≤ px t + 3) : ¬ hasT S x (py t) := by
  intro ht
  obtain ⟨u, hsu, hu⟩ := ht
  have he : T u (px t) (py t) ∨ T u (px t + 3) (py t) := by
    unfold T at *
    by_cases h : u.x ≤ px t
    · left; omega
    · right; omega
  have eq : t = u := by
    rcases he with he | he
    · exact hd t u hst hsu _ _ (Or.inr ⟨rfl,Or.inl rfl⟩) (Or.inl he)
    · exact hd t u hst hsu _ _ (Or.inr ⟨rfl,Or.inr rfl⟩) (Or.inl he)
  subst u
  exact diff_rows t hu.1.symm

-- Two distinct pair starts within distance two on the same pair row cannot
-- have equal orientations, since their source triples would overlap.
theorem close_starts {S : Tile → Prop} (hd : apart S) {t u : Tile}
    (ht : S t) (hu : S u) (hy : py t = py u)
    (hl : px t < px u) (hr : px u ≤ px t + 2) : t.up ≠ u.up := by
  intro he
  have hx : t.x < u.x ∧ u.x ≤ t.x + 2 := by
    cases h : t.up <;> simp [h] at he <;> simp [px,h,he] at hl hr <;> omega
  have hrow : t.y = u.y := by
    cases h : t.up <;> simp [h] at he <;> simp [py,h,he] at hy <;> omega
  have eq := hd t u ht hu u.x u.y (Or.inl ⟨hrow,by omega,by omega⟩) (Or.inl ⟨rfl,by omega,by omega⟩)
  subst u; omega

theorem bool_three (a b c : Bool) : a = b ∨ a = c ∨ b = c := by cases a <;> cases b <;> cases c <;> decide

theorem three_starts {S : Tile → Prop} (hd : apart S) {a b c : Tile}
    (ha : S a) (hb : S b) (hc : S c)
    (hyb : py a = py b) (hyc : py a = py c)
    (hxb : px b = px a + 1) (hxc : px c = px a + 2) : False := by
  rcases bool_three a.up b.up c.up with h | h | h
  · exact close_starts hd ha hb hyb (by omega) (by omega) h
  · exact close_starts hd ha hc hyc (by omega) (by omega) h
  · exact close_starts hd hb hc (hyb.symm.trans hyc) (by omega) (by omega) h

-- A T cell to the left of three covered P-span cells forces three
-- consecutive pair starts, impossible by the preceding lemma.
theorem transition_right {S : Tile → Prop} (hd : apart S) {x y : Int}
    (ht : hasT S x y) (hp : hasP S (x+1) y)
    (h2 : hasT S (x+2) y ∨ hasP S (x+2) y)
    (h3 : hasT S (x+3) y ∨ hasP S (x+3) y) : False := by
  obtain ⟨a, ha, hpa⟩ := hp
  have ax : px a = x+1 := by
    rcases hpa.2 with h | h
    · omega
    · exact False.elim (span_noT hd ha (x:=x) (by omega) (by omega) (hpa.1.symm ▸ ht))
  have getP : ∀ z, x+1 ≤ z → z ≤ x+4 →
      (hasT S z y ∨ hasP S z y) → hasP S z y := by
    intro z hzl hzr hz
    rcases hz with hz | hz
    · exact False.elim (span_noT hd ha (x:=z) (by omega) (by omega) (hpa.1.symm ▸ hz))
    · exact hz
  obtain ⟨b,hb,hpb⟩ := getP (x+2) (by omega) (by omega) h2
  obtain ⟨c,hc,hpc⟩ := getP (x+3) (by omega) (by omega) h3
  have bx : px b = x+2 := by
    rcases hpb.2 with h | h
    · omega
    · exact False.elim (span_noT hd hb (x:=x) (by omega) (by omega) (hpb.1.symm ▸ ht))
  have cx : px c = x+3 := by
    rcases hpc.2 with h | h
    · omega
    · exact False.elim (span_noT hd hc (x:=x) (by omega) (by omega) (hpc.1.symm ▸ ht))
  exact three_starts hd ha hb hc (hpa.1.trans hpb.1.symm) (hpa.1.trans hpc.1.symm) (by omega) (by omega)

-- Reflected horizontal transition, proved directly with the right endpoints.
theorem transition_left {S : Tile → Prop} (hd : apart S) {x y : Int}
    (ht : hasT S x y) (hp : hasP S (x-1) y)
    (h2 : hasT S (x-2) y ∨ hasP S (x-2) y)
    (h3 : hasT S (x-3) y ∨ hasP S (x-3) y) : False := by
  obtain ⟨a, ha, hpa⟩ := hp
  have ax : px a = x-4 := by
    rcases hpa.2 with h | h
    · exact False.elim (span_noT hd ha (x:=x) (by omega) (by omega) (hpa.1.symm ▸ ht))
    · omega
  have getP : ∀ z, x-4 ≤ z → z ≤ x-1 →
      (hasT S z y ∨ hasP S z y) → hasP S z y := by
    intro z hzl hzr hz
    rcases hz with hz | hz
    · exact False.elim (span_noT hd ha (x:=z) (by omega) (by omega) (hpa.1.symm ▸ hz))
    · exact hz
  obtain ⟨b,hb,hpb⟩ := getP (x-2) (by omega) (by omega) h2
  obtain ⟨c,hc,hpc⟩ := getP (x-3) (by omega) (by omega) h3
  have bx : px b = x-5 := by
    rcases hpb.2 with h | h
    · exact False.elim (span_noT hd hb (x:=x) (by omega) (by omega) (hpb.1.symm ▸ ht))
    · omega
  have cx : px c = x-6 := by
    rcases hpc.2 with h | h
    · exact False.elim (span_noT hd hc (x:=x) (by omega) (by omega) (hpc.1.symm ▸ ht))
    · omega
  exact three_starts hd hc hb ha (hpc.1.trans hpb.1.symm) (hpc.1.trans hpa.1.symm) (by omega) (by omega)

-- Coverage and disjointness force the core of each row to have one type.
def window (S : Tile → Prop) : Prop :=
  ∀ x y : Int, -15 ≤ x → x ≤ 15 → -2 ≤ y → y ≤ 2 → hasT S x y ∨ hasP S x y

theorem adjacent_uniform {S : Tile → Prop} (hd : apart S) (hw : window S)
    {x y : Int} (hxl : -11 ≤ x) (hxr : x < 11) (hyl : -2 ≤ y) (hyr : y ≤ 2) :
    hasT S x y ↔ hasT S (x+1) y := by
  constructor
  · intro ht
    rcases hw (x+1) y (by omega) (by omega) hyl hyr with h | h
    · exact h
    · exact False.elim (transition_right hd ht h (hw (x+2) y (by omega) (by omega) hyl hyr) (hw (x+3) y (by omega) (by omega) hyl hyr))
  · intro ht
    rcases hw x y (by omega) (by omega) hyl hyr with h | h
    · exact h
    · exact False.elim (transition_left hd (x:=x+1) ht (by simpa using h)
        (hw (x+1-2) y (by omega) (by omega) hyl hyr) (hw (x+1-3) y (by omega) (by omega) hyl hyr))

theorem uniform {S : Tile → Prop} (hd : apart S) (hw : window S)
    {x y : Int} (hxl : -11 ≤ x) (hxr : x ≤ 11) (hyl : -2 ≤ y) (hyr : y ≤ 2) :
    hasT S x y ↔ hasT S (-11) y := by
  have hn : ∀ n : Nat, n ≤ 22 → (hasT S (-11 + (n:Int)) y ↔ hasT S (-11) y) := by
    intro n
    induction n with
    | zero => intro _; simp
    | succ n ih =>
      intro hn
      have hs := adjacent_uniform hd hw (x:=-11+(n:Int)) (y:=y) (by omega) (by omega) hyl hyr
      have he : -11 + ((n+1:Nat):Int) = -11 + (n:Int) + 1 := by omega
      rw [he]
      exact hs.symm.trans (ih (by omega))
  have he : x = -11 + ((x+11).toNat:Int) := by omega
  have hh := hn (x+11).toNat (by omega)
  rw [← he] at hh
  exact hh

theorem allT {S : Tile → Prop} (hd : apart S) (hw : window S)
    {x z y : Int} (hxl : -11 ≤ x) (hxr : x ≤ 11) (hzl : -11 ≤ z) (hzr : z ≤ 11)
    (hyl : -2 ≤ y) (hyr : y ≤ 2) (ht : hasT S x y) : hasT S z y :=
  (uniform hd hw hzl hzr hyl hyr).mpr ((uniform hd hw hxl hxr hyl hyr).mp ht)

theorem allP {S : Tile → Prop} (hd : apart S) (hw : window S)
    {x z y : Int} (hxl : -11 ≤ x) (hxr : x ≤ 11) (hzl : -11 ≤ z) (hzr : z ≤ 11)
    (hyl : -2 ≤ y) (hyr : y ≤ 2) (hp : hasP S x y) : hasP S z y := by
  rcases hw z y (by omega) (by omega) hyl hyr with ht | hp'
  · exact False.elim (no_TP hd (allT hd hw hzl hzr hxl hxr hyl hyr ht) hp)
  · exact hp'

-- A pair row within the central three rows cannot receive two pairs of
-- different mod-three classes from the same orientation when their starts
-- are within [-3,2]. The corresponding source triples would overlap or
-- have a gap of length 1 or 2, which a pure T row cannot fill.
theorem same_orientation_conflict {S : Tile → Prop} (hd : apart S) (hw : window S)
    {a b : Tile} (ha : S a) (hb : S b) (hy : py a = py b)
    (hyl : -1 ≤ py a) (hyr : py a ≤ 1)
    (hal : -3 ≤ px a) (har : px a ≤ 2) (hbl : -3 ≤ px b) (hbr : px b ≤ 2)
    (hne : px a % 3 ≠ px b % 3) (ho : a.up = b.up) : False := by
  have hgeom : a.y = b.y ∧ -2 ≤ a.y ∧ a.y ≤ 2 ∧
      -5 ≤ a.x ∧ a.x ≤ 5 ∧ -5 ≤ b.x ∧ b.x ≤ 5 ∧
      a.x - b.x = px a - px b := by
    cases h : a.up <;> simp [h] at ho <;> simp [px,py,h,ho] at * <;> omega
  obtain ⟨hy',hyl',hyr',haxl,haxr,hbxl,hbxr,hdelta⟩ := hgeom
  have hlt : a.x < b.x ∨ b.x < a.x := by omega
  -- A gap of at most two between disjoint triples is impossible in a T row.
  have gapImpossible : ∀ t u : Tile, S t → S u → t.y = u.y → t.y = a.y →
      -5 ≤ t.x → t.x ≤ 5 → -5 ≤ u.x → u.x ≤ 5 →
      0 < u.x-t.x → u.x-t.x ≤ 5 → (u.x-t.x)%3 ≠ 0 → False := by
    intro t u ht hu htu hty htl htr hul hur hlt hdiff hmod
    by_cases hc : u.x ≤ t.x+2
    · have eq := hd t u ht hu u.x u.y (Or.inl ⟨htu,by omega,by omega⟩) (Or.inl ⟨rfl,by omega,by omega⟩)
      subst u; omega
    · have hTt : hasT S t.x t.y := ⟨t,ht,⟨rfl,by omega,by omega⟩⟩
      have hTg := allT hd hw (x:=t.x) (z:=t.x+3) (y:=t.y) (by omega) (by omega) (by omega) (by omega) (by omega) (by omega) hTt
      obtain ⟨v,hv,hTv⟩ := hTg
      have hvx : v.x = t.x+3 := by
        by_cases hn : v.x = t.x+3
        · exact hn
        · have hov : T v (t.x+2) t.y := by unfold T at *; omega
          have eq := hd t v ht hv (t.x+2) t.y (Or.inl ⟨rfl,by omega,by omega⟩) (Or.inl hov)
          subst v; unfold T at hTv; omega
      have hov : T v u.x u.y := by unfold T at *; omega
      have eq := hd v u hv hu u.x u.y (Or.inl hov) (Or.inl ⟨rfl,by omega,by omega⟩)
      subst u; omega
  rcases hlt with h | h
  · exact gapImpossible a b ha hb hy' rfl haxl haxr hbxl hbxr (by omega) (by omega) (by omega)
  · exact gapImpossible b a hb ha hy'.symm hy'.symm hbxl hbxr haxl haxr (by omega) (by omega) (by omega)

theorem finite_obstruction (S : Tile → Prop) (hd : apart S) (hw : window S) : False := by
  have hP : ∃ x y : Int, -5 ≤ x ∧ x ≤ 5 ∧ -1 ≤ y ∧ y ≤ 1 ∧ hasP S x y := by
    rcases hw 0 0 (by omega) (by omega) (by omega) (by omega) with ht | hp
    · obtain ⟨a,ha,hta⟩ := ht
      refine ⟨px a,py a,?_,?_,?_,?_,⟨a,ha,⟨rfl,Or.inl rfl⟩⟩⟩ <;>
        cases h : a.up <;> simp [T,px,py,h] at * <;> omega
    · exact ⟨0,0,by omega,by omega,by omega,by omega,hp⟩
  obtain ⟨x,y,hxl,hxr,hyl,hyr,hp⟩ := hP
  obtain ⟨a,ha,hpa⟩ := allP hd hw (z:=0) (by omega) (by omega) (by omega) (by omega) (by omega) (by omega) hp
  obtain ⟨b,hb,hpb⟩ := allP hd hw (z:=1) (by omega) (by omega) (by omega) (by omega) (by omega) (by omega) hp
  obtain ⟨c,hc,hpc⟩ := allP hd hw (z:=2) (by omega) (by omega) (by omega) (by omega) (by omega) (by omega) hp
  have hay := hpa.1
  have hby := hpb.1
  have hcy := hpc.1
  have ax : -3 ≤ px a ∧ px a ≤ 2 ∧ px a % 3 = 0 := by rcases hpa.2 <;> omega
  have bx : -3 ≤ px b ∧ px b ≤ 2 ∧ px b % 3 = 1 := by rcases hpb.2 <;> omega
  have cx : -3 ≤ px c ∧ px c ≤ 2 ∧ px c % 3 = 2 := by rcases hpc.2 <;> omega
  rcases bool_three a.up b.up c.up with h | h | h
  · exact same_orientation_conflict hd hw ha hb (hpa.1.trans hpb.1.symm) (by omega) (by omega) ax.1 ax.2.1 bx.1 bx.2.1 (by omega) h
  · exact same_orientation_conflict hd hw ha hc (hpa.1.trans hpc.1.symm) (by omega) (by omega) ax.1 ax.2.1 cx.1 cx.2.1 (by omega) h
  · exact same_orientation_conflict hd hw hb hc (hpb.1.trans hpc.1.symm) (by omega) (by omega) bx.1 bx.2.1 cx.1 cx.2.1 (by omega) h

#print axioms finite_obstruction
end HalfturnObstruction84
