import Std

namespace QuadHulls31

-- Exact rational affine geometry. The real proof uses the same identities.
-- `Mix4` means an ordinary convex combination of four specified points.
structure P2 where
  x : Rat
  y : Rat

def Mix4 (X : P2) (A B C D : P2) : Prop :=
  exists a b c d : Rat,
    0 <= a /\ 0 <= b /\ 0 <= c /\ 0 <= d /\
    a+b+c+d=1 /\
    X.x=a*A.x+b*B.x+c*C.x+d*D.x /\
    X.y=a*A.y+b*B.y+c*C.y+d*D.y

def Wing (s t : Rat) (X : P2) : Prop :=
  0 <= X.y /\ s*(1-t) <= X.x /\ X.x+X.y <= 1 /\
  (1-t)*X.y <= t*X.x

def P (s t : Rat) : P2 := ⟨s*(1-t),0⟩
def U : P2 := ⟨1,0⟩
def R (t : Rat) : P2 := ⟨1-t,t⟩
def O (s t : Rat) : P2 := ⟨s*(1-t),s*t⟩

-- A convex combination of nonnegative affine inequalities remains nonnegative.
theorem weighted4_nonneg (a b c d x y z w : Rat)
    (ha : 0 <= a) (hb : 0 <= b) (hc : 0 <= c) (hd : 0 <= d)
    (hx : 0 <= x) (hy : 0 <= y) (hz : 0 <= z) (hw : 0 <= w) :
    0 <= a*x+b*y+c*z+d*w := by
  have h1 := Rat.mul_nonneg ha hx
  have h2 := Rat.mul_nonneg hb hy
  have h3 := Rat.mul_nonneg hc hz
  have h4 := Rat.mul_nonneg hd hw
  grind

theorem le_div_pos {a b c : Rat} (hc : 0 < c) : a ≤ b/c ↔ a*c ≤ b := by
  constructor
  · intro h
    by_cases hn : a*c ≤ b
    · exact hn
    · have hl : b < a*c := by grind
      have h' := (Rat.div_lt_iff hc).2 hl
      grind
  · intro h
    by_cases hn : a ≤ b/c
    · exact hn
    · have hl : b/c < a := by grind
      have h' := (Rat.div_lt_iff hc).1 hl
      grind

theorem div_le_pos {a b c : Rat} (hb : 0 < b) : a/b ≤ c ↔ a ≤ c*b := by
  constructor
  · intro h
    by_cases hn : a ≤ c*b
    · exact hn
    · have hl : c*b < a := by grind
      have h' := (Rat.lt_div_iff hb).2 hl
      grind
  · intro h
    by_cases hn : a/b ≤ c
    · exact hn
    · have hl : c < a/b := by grind
      have h' := (Rat.lt_div_iff hb).1 hl
      grind

-- From the literal four-vertex convex hull to the half-plane description.
theorem mix_to_wing (s t : Rat) (X : P2)
    (hs0 : 0 < s) (hs1 : s < 1) (ht0 : 0 < t) (ht1 : t < 1)
    (hm : Mix4 X (P s t) U (R t) (O s t)) : Wing s t X := by
  obtain ⟨a,b,c,d,ha,hb,hc,hd,hsum,hx,hy⟩ := hm
  simp [P,U,R,O] at hx hy
  have h1s : 0 <= 1-s := by grind
  have h1t : 0 <= 1-t := by grind
  have hst := Rat.mul_nonneg (Rat.le_of_lt hs0) (Rat.le_of_lt ht0)
  have hp := Rat.mul_nonneg (Rat.le_of_lt hs0) h1t
  have hsp := Rat.mul_nonneg h1s h1t
  have h1p : 0 <= 1-s*(1-t) := by grind
  have hy0 := weighted4_nonneg a b c d 0 0 t (s*t) ha hb hc hd (by decide) (by decide) (Rat.le_of_lt ht0) hst
  have hx0 := weighted4_nonneg a b c d 0 (1-s*(1-t)) ((1-s)*(1-t)) 0 ha hb hc hd (by decide) h1p hsp (by decide)
  have hz0 := weighted4_nonneg a b c d (1-s*(1-t)) 0 0 (1-s) ha hb hc hd h1p (by decide) (by decide) h1s
  have htp := Rat.mul_nonneg (Rat.le_of_lt ht0) hp
  have hrad := weighted4_nonneg a b c d (t*(s*(1-t))) t 0 0 ha hb hc hd htp (Rat.le_of_lt ht0) (by decide) (by decide)
  have hex : X.x-s*(1-t) = b*(1-s*(1-t))+c*((1-s)*(1-t)) := by grind
  have hez : 1-X.x-X.y = a*(1-s*(1-t))+d*(1-s) := by grind
  have her : t*X.x-(1-t)*X.y = a*(t*(s*(1-t)))+b*t := by grind
  unfold Wing
  grind

-- Independent inverse representation: divide the quadrilateral along the
-- horizontal level x+y=s, then interpolate from the side y=0 to the opposite
-- boundary. No limiting or degenerate final piece is used.
theorem wing_to_mix (s t : Rat) (X : P2)
    (hs0 : 0 < s) (hs1 : s < 1) (ht0 : 0 < t) (ht1 : t < 1)
    (hw : Wing s t X) : Mix4 X (P s t) U (R t) (O s t) := by
  rcases X with ⟨x,y⟩
  unfold Wing at hw
  dsimp at hw
  obtain ⟨hy,hx,hz,hr⟩ := hw
  let p := s*(1-t)
  let q := s*t
  let z := x+y
  have hp0 : 0 < p := Rat.mul_pos hs0 (by grind)
  have hq0 : 0 < q := Rat.mul_pos hs0 ht0
  have h1p : 0 < 1-p := by grind
  have hpq : p+q=s := by grind
  have hpz : p <= z := by grind
  have hzp : z-p <= 1-p := by grind
  have hn1 : 1-p ≠ 0 := by grind
  have hnq : q ≠ 0 := by grind
  -- First choose the point (z,0) on the base P--U.
  let b := (z-p)/(1-p)
  have hb0 : 0 <= b := by
    dsimp [b]
    apply (le_div_pos h1p).2
    grind
  have hb1 : b <= 1 := by
    dsimp [b]
    apply (div_le_pos h1p).2
    grind
  have hbEq : b*(1-p)=z-p := Rat.div_mul_cancel hn1
  by_cases hlo : z <= s
  · -- In this part y <= z-p; use the triangle P,(z,0),O.
    -- Instead of dividing by a possibly zero height, give weights directly
    -- on P,U,O: O supplies all y, and the remaining x is on PU.
    let d := y/q
    have hd0 : 0 <= d := by
      dsimp [d]
      apply (le_div_pos hq0).2
      grind
    have hd1 : d <= 1 := by
      dsimp [d]
      apply (div_le_pos hq0).2
      grind
    have hdEq : d*q=y := Rat.div_mul_cancel hnq
    let b' := (x-p)/(1-p)
    have hb'0 : 0 <= b' := by
      dsimp [b']
      apply (le_div_pos h1p).2
      grind
    have hb'Eq : b'*(1-p)=x-p := Rat.div_mul_cancel hn1
    -- x+y<=s implies x-p<=q-y; since q<=1-p, the weights sum <=1.
    have hqle : q <= 1-p := by grind
    have hnon : 0 <= 1-d := by grind
    have hprod := Rat.mul_le_mul_of_nonneg_left hqle hnon
    have hbound : x-p <= (1-d)*(1-p) := by grind
    have hbd : b' <= 1-d := by
      dsimp [b']
      apply (div_le_pos h1p).2
      exact hbound
    refine ⟨1-b'-d,b',0,d,by grind,hb'0,by decide,hd0,by grind,?_,?_⟩
    · simp [P,U,R,O]
      grind
    · simp [P,U,R,O]
      grind
  · -- z>s>0. The radial boundary point is ((1-t)z,tz), a
    -- convex combination of O and R. Interpolate vertically at level z.
    have hz0 : 0 < z := by grind
    have htz : 0 < t*z := Rat.mul_pos ht0 hz0
    have htzne : t*z ≠ 0 := by grind
    let l := y/(t*z)
    have hl0 : 0 <= l := by
      dsimp [l]
      apply (le_div_pos htz).2
      grind
    have hl1 : l <= 1 := by
      dsimp [l]
      apply (div_le_pos htz).2
      grind
    have hlEq : l*(t*z)=y := Rat.div_mul_cancel htzne
    let c := (z-s)/(1-s)
    have hsden : 0 < 1-s := by grind
    have hc0 : 0 <= c := by
      dsimp [c]
      apply (le_div_pos hsden).2
      grind
    have hc1 : c <= 1 := by
      dsimp [c]
      apply (div_le_pos hsden).2
      grind
    have hcEq : c*(1-s)=z-s := Rat.div_mul_cancel (by grind)
    have ha := Rat.mul_nonneg (show 0 <= 1-l by grind) (show 0 <= 1-b by grind)
    have hb' := Rat.mul_nonneg (show 0 <= 1-l by grind) hb0
    have hc' := Rat.mul_nonneg hl0 hc0
    have hd := Rat.mul_nonneg hl0 (show 0 <= 1-c by grind)
    refine ⟨(1-l)*(1-b),(1-l)*b,l*c,l*(1-c),ha,hb',hc',hd,by grind,?_,?_⟩
    · simp [P,U,R,O]
      grind
    · simp [P,U,R,O]
      grind

theorem wing_hull (s t : Rat) (X : P2)
    (hs0 : 0 < s) (hs1 : s < 1) (ht0 : 0 < t) (ht1 : t < 1) :
    Wing s t X <-> Mix4 X (P s t) U (R t) (O s t) :=
  ⟨wing_to_mix s t X hs0 hs1 ht0 ht1, mix_to_wing s t X hs0 hs1 ht0 ht1⟩

#print axioms weighted4_nonneg
#print axioms mix_to_wing
#print axioms wing_to_mix
#print axioms wing_hull
end QuadHulls31
