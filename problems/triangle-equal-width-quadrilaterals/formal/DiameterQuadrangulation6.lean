import Std

namespace DiameterQuadrangulation6

-- All affine-coordinate obligations are exact over the rationals. The
-- manuscript uses the identical ordered-field identities over the reals.
def Tri (x y : Rat) : Prop := 0 ≤ x ∧ 0 ≤ y ∧ x+y ≤ 1

def Central (s t x y : Rat) : Prop :=
  0 ≤ x ∧ x ≤ s*(1-t) ∧ 0 ≤ y ∧ y ≤ s*t

def OuterA (s t x y : Rat) : Prop :=
  Tri x y ∧ s*(1-t) ≤ x ∧ (1-t)*y ≤ t*x

def OuterB (s t x y : Rat) : Prop :=
  Tri x y ∧ s*t ≤ y ∧ t*x ≤ (1-t)*y

theorem centralInTriangle (s t x y : Rat) (hs : s ≤ 1)
    (hc : Central s t x y) : Tri x y := by
  unfold Central at hc
  unfold Tri
  grind

theorem coverage (s t x y : Rat)
    (ht0 : 0 < t) (ht1 : t < 1) (hx : Tri x y) :
    Central s t x y ∨ OuterA s t x y ∨ OuterB s t x y := by
  unfold Central OuterA OuterB Tri at *
  by_cases h1 : x ≤ s*(1-t)
  · by_cases h2 : y ≤ s*t
    · exact Or.inl ⟨hx.1,h1,hx.2.1,h2⟩
    · have hlt : s*t < y := by grind
      have hm1 := Rat.mul_le_mul_of_nonneg_left h1 (Rat.le_of_lt ht0)
      have hm2 := Rat.mul_lt_mul_of_pos_left hlt (show 0 < 1-t by grind)
      exact Or.inr (Or.inr ⟨hx,by grind,by grind⟩)
  · by_cases h2 : y ≤ s*t
    · have hlt : s*(1-t) < x := by grind
      have hm1 := Rat.mul_le_mul_of_nonneg_left h2 (show 0 ≤ 1-t by grind)
      have hm2 := Rat.mul_lt_mul_of_pos_left hlt ht0
      exact Or.inr (Or.inl ⟨hx,by grind,by grind⟩)
    · by_cases hh : (1-t)*y ≤ t*x
      · exact Or.inr (Or.inl ⟨hx,by grind,hh⟩)
      · exact Or.inr (Or.inr ⟨hx,by grind,by grind⟩)

theorem intersectionCA (s t x y : Rat) (hc : Central s t x y)
    (ha : OuterA s t x y) : x = s*(1-t) := by
  unfold Central OuterA at *
  grind

theorem intersectionCB (s t x y : Rat) (hc : Central s t x y)
    (hb : OuterB s t x y) : y = s*t := by
  unfold Central OuterB at *
  grind

theorem intersectionAB (s t x y : Rat) (ha : OuterA s t x y)
    (hb : OuterB s t x y) : t*x = (1-t)*y := by
  unfold OuterA OuterB at *
  grind

theorem outerANestedT (s t1 t2 x y : Rat) (hs : 0 ≤ s) (ht : t1 ≤ t2)
    (ha : OuterA s t1 x y) : OuterA s t2 x y := by
  unfold OuterA Tri at *
  have hxy : 0 ≤ x+y := by grind
  have hmul := Rat.mul_le_mul_of_nonneg_right ht hxy
  have hmul2 := Rat.mul_le_mul_of_nonneg_left ht hs
  grind

theorem outerBNestedT (s t1 t2 x y : Rat) (hs : 0 ≤ s) (ht : t1 ≤ t2)
    (hb : OuterB s t2 x y) : OuterB s t1 x y := by
  unfold OuterB Tri at *
  have hxy : 0 ≤ x+y := by grind
  have hmul := Rat.mul_le_mul_of_nonneg_right ht hxy
  have hmul2 := Rat.mul_le_mul_of_nonneg_left ht hs
  grind

theorem outerANestedS (s1 s2 t x y : Rat) (ht : t ≤ 1) (hs : s1 ≤ s2)
    (ha : OuterA s2 t x y) : OuterA s1 t x y := by
  unfold OuterA at *
  have hm := Rat.mul_le_mul_of_nonneg_right hs (show 0 ≤ 1-t by grind)
  grind

theorem outerBNestedS (s1 s2 t x y : Rat) (ht : 0 ≤ t) (hs : s1 ≤ s2)
    (hb : OuterB s2 t x y) : OuterB s1 t x y := by
  unfold OuterB at *
  have hm := Rat.mul_le_mul_of_nonneg_right hs ht
  grind

-- Oriented edge determinant for the vertex chain A,R,O,P.
def det (x1 y1 x2 y2 : Rat) : Rat := x1*y2-y1*x2

theorem strictTurns (s t : Rat) (hs0 : 0 < s) (hs1 : s < 1)
    (ht0 : 0 < t) (ht1 : t < 1) :
    let p := s*(1-t)
    let q := s*t
    0 < det (-t) t (p-(1-t)) (q-t) ∧
    0 < det (p-(1-t)) (q-t) 0 (-q) ∧
    0 < det 0 (-q) (1-p) 0 ∧
    0 < det (1-p) 0 (-t) t := by
  dsimp [det]
  have h1s : 0 < 1-s := by grind
  have h1t : 0 < 1-t := by grind
  have hq := Rat.mul_pos hs0 ht0
  have hp := Rat.mul_lt_mul_of_pos_left (show 1-t < 1 by grind) hs0
  have h1p : 0 < 1-s*(1-t) := by grind
  have h01 := Rat.mul_pos ht0 h1s
  have h02 := Rat.mul_pos (Rat.mul_pos h1s h1t) hq
  have h03 := Rat.mul_pos hq h1p
  have h04 := Rat.mul_pos h1p ht0
  grind

-- The strict tilt comparison and parallelogram diagonal estimate use only
-- these exact Euclidean quadratic identities in coordinates.
def normSq (x y : Rat) : Rat := x*x+y*y

theorem normSqNonneg (x y : Rat) : 0 ≤ normSq x y := by
  unfold normSq
  have hx : 0 ≤ x*x := by
    by_cases h : 0 ≤ x
    · exact Rat.mul_nonneg h h
    · have hn := Rat.mul_nonneg (show 0 ≤ -x by grind) (show 0 ≤ -x by grind)
      grind
  have hy : 0 ≤ y*y := by
    by_cases h : 0 ≤ y
    · exact Rat.mul_nonneg h h
    · have hn := Rat.mul_nonneg (show 0 ≤ -y by grind) (show 0 ≤ -y by grind)
      grind
  grind

theorem parallelogramIdentity (ux uy vx vy : Rat) :
    normSq (ux+vx) (uy+vy) + normSq (ux-vx) (uy-vy) =
    2*(normSq ux uy+normSq vx vy) := by
  unfold normSq
  grind

theorem largerDiagonal (ux uy vx vy : Rat) :
    normSq ux uy+normSq vx vy ≤ normSq (ux+vx) (uy+vy) ∨
    normSq ux uy+normSq vx vy ≤ normSq (ux-vx) (uy-vy) := by
  have h := parallelogramIdentity ux uy vx vy
  grind

theorem squaredNormConvexIdentity (ax ay bx byy t : Rat) :
    (1-t)*normSq ax ay+t*normSq bx byy-
      normSq ((1-t)*ax+t*bx) ((1-t)*ay+t*byy) =
      t*(1-t)*normSq (ax-bx) (ay-byy) := by
  unfold normSq
  grind

theorem strictSquaredNormConvex (ax ay bx byy t : Rat)
    (ht0 : 0 < t) (ht1 : t < 1)
    (hd : 0 < normSq (ax-bx) (ay-byy)) :
    normSq ((1-t)*ax+t*bx) ((1-t)*ay+t*byy) <
      (1-t)*normSq ax ay+t*normSq bx byy := by
  have hh := squaredNormConvexIdentity ax ay bx byy t
  have hp := Rat.mul_pos (Rat.mul_pos ht0 (show 0 < 1-t by grind)) hd
  grind

theorem acuteEndpoint (ux uy vx vy : Rat)
    (hu : 0 < normSq ux uy)
    (hl : normSq (ux-vx) (uy-vy) ≤ normSq vx vy) :
    0 < ux*vx+uy*vy := by
  unfold normSq at *
  grind

theorem tiltIdentity (ax ay bx byy r h : Rat) :
    normSq (r*ax+bx) (r*ay+byy) - normSq (h*ax+bx) (h*ay+byy) =
    (r-h)*((r+h)*normSq ax ay+2*(ax*bx+ay*byy)) := by
  unfold normSq
  grind

theorem strictTilt (ax ay bx byy r h : Rat) (hr : h < r) (hh : 0 ≤ h)
    (ha : 0 < normSq ax ay) (hdot : 0 ≤ ax*bx+ay*byy) :
    normSq (h*ax+bx) (h*ay+byy) < normSq (r*ax+bx) (r*ay+byy) := by
  have hi := tiltIdentity ax ay bx byy r h
  have hsum : 0 < r+h := by grind
  have h1 := Rat.mul_pos hsum ha
  have h2 := Rat.mul_nonneg (show (0:Rat) ≤ 2 by decide) hdot
  have h3 := Rat.mul_pos (show 0 < r-h by grind)
    (show 0 < (r+h)*normSq ax ay+2*(ax*bx+ay*byy) by grind)
  grind

#print axioms coverage
#print axioms centralInTriangle
#print axioms intersectionCA
#print axioms intersectionCB
#print axioms intersectionAB
#print axioms outerANestedT
#print axioms outerBNestedT
#print axioms outerANestedS
#print axioms outerBNestedS
#print axioms strictTurns
#print axioms normSqNonneg
#print axioms parallelogramIdentity
#print axioms largerDiagonal
#print axioms squaredNormConvexIdentity
#print axioms strictSquaredNormConvex
#print axioms acuteEndpoint
#print axioms tiltIdentity
#print axioms strictTilt

end DiameterQuadrangulation6
