import Std

/-
Independent scalar/coordinate formalization of the tangential dissection proofs.
All computations are over Rat; the manuscript gives the Euclidean continuity,
convexity, and topology arguments over R. No native_decide or custom axioms.
-/
namespace Tangential84

abbrev Pt := Rat × Rat

def sqdist (a b : Pt) : Rat := (a.1-b.1)*(a.1-b.1)+(a.2-b.2)*(a.2-b.2)
def powDist (z a : Pt) (s t : Rat) : Rat := sqdist z a-(s+t)*(s+t)

def bary (a b c : Pt) (u v w : Rat) : Pt :=
  (u*a.1+v*b.1+w*c.1, u*a.2+v*b.2+w*c.2)

theorem square_nonneg (x : Rat) : 0 ≤ x*x := by
  by_cases h : 0 ≤ x
  · exact Rat.mul_nonneg h h
  · have hn : 0 ≤ -x := by grind
    have hp := Rat.mul_nonneg hn hn
    have heq : (-x)*(-x)=x*x := by grind
    rw [heq] at hp
    exact hp

theorem sqdist_nonneg (a b : Pt) : 0 ≤ sqdist a b := by
  unfold sqdist
  have h1 := square_nonneg (a.1-b.1)
  have h2 := square_nonneg (a.2-b.2)
  grind

theorem sqdist_zero_eq (a b : Pt) (h : sqdist a b = 0) : a = b := by
  rcases a with ⟨ax,ay⟩
  rcases b with ⟨bx,byy⟩
  simp [sqdist] at h
  have hx := square_nonneg (ax-bx)
  have hy := square_nonneg (ay-byy)
  have hx0 : (ax-bx)*(ax-bx)=0 := by grind
  have hy0 : (ay-byy)*(ay-byy)=0 := by grind
  have hxe : ax=bx := by grind
  have hye : ay=byy := by grind
  simp [hxe,hye]

-- Translation and weighted power identity at an interior Apollonius center.
theorem bary_power_identity (a b c o z : Pt) (u v w ra rb rc r t : Rat)
    (hs : u+v+w=1) (ho : o=bary a b c u v w)
    (ha : powDist o a ra r=0) (hb : powDist o b rb r=0)
    (hc : powDist o c rc r=0) :
    u*powDist z a ra t + v*powDist z b rb t + w*powDist z c rc t =
      sqdist z o + (r-t)*(2*(u*ra+v*rb+w*rc)+r+t) := by
  rcases a with ⟨ax,ay⟩; rcases b with ⟨bx,byy⟩; rcases c with ⟨cx,cy⟩
  rcases o with ⟨ox,oy⟩; rcases z with ⟨zx,zy⟩
  simp [bary, powDist, sqdist] at ho ha hb hc ⊢
  obtain ⟨hx,hy⟩ := ho
  grind

-- At the pair midpoint, positivity at the third site is necessary for an
-- interior center with all three positive barycentric coordinates.
theorem third_power_positive (a b c o z : Pt) (u v w ra rb rc r t : Rat)
    (hu : 0 < u) (hv : 0 < v) (hw : 0 < w)
    (hra : 0 ≤ ra) (hrb : 0 ≤ rb) (hrc : 0 ≤ rc)
    (ht : 0 ≤ t) (hrt : t < r) (hs : u+v+w=1)
    (ho : o=bary a b c u v w)
    (ha : powDist o a ra r=0) (hb : powDist o b rb r=0)
    (hc : powDist o c rc r=0)
    (hza : powDist z a ra t=0) (hzb : powDist z b rb t=0) :
    0 < powDist z c rc t := by
  have H := bary_power_identity a b c o z u v w ra rb rc r t hs ho ha hb hc
  have h1 := sqdist_nonneg z o
  have hua := Rat.mul_nonneg (Rat.le_of_lt hu) hra
  have hvb := Rat.mul_nonneg (Rat.le_of_lt hv) hrb
  have hwc := Rat.mul_nonneg (Rat.le_of_lt hw) hrc
  have h2 : 0 < r-t := by grind
  have h3 : 0 < 2*(u*ra+v*rb+w*rc)+r+t := by grind
  have h4 := Rat.mul_pos h2 h3
  by_cases hp : 0 < powDist z c rc t
  · exact hp
  have h5 : 0 ≤ -powDist z c rc t := by grind
  have h6 := Rat.mul_nonneg (Rat.le_of_lt hw) h5
  have heq : w * (-powDist z c rc t) = -(w * powDist z c rc t) := by grind
  rw [heq] at h6
  rw [hza, hzb] at H
  simp at H
  grind

-- Two centers strictly inside a triangle cannot have different positive
-- radii.  This is the ordered algebraic core of uniqueness.
theorem radius_unique_oneway (a b c o z : Pt) (u v w ra rb rc r t : Rat)
    (hu : 0 < u) (hv : 0 < v) (hw : 0 < w)
    (hra : 0 ≤ ra) (hrb : 0 ≤ rb) (hrc : 0 ≤ rc)
    (ht : 0 ≤ t) (hr : 0 ≤ r) (hs : u+v+w=1)
    (ho : o=bary a b c u v w)
    (ha : powDist o a ra r=0) (hb : powDist o b rb r=0)
    (hc : powDist o c rc r=0)
    (hza : powDist z a ra t=0) (hzb : powDist z b rb t=0)
    (hzc : powDist z c rc t=0) : r ≤ t := by
  have H := bary_power_identity a b c o z u v w ra rb rc r t hs ho ha hb hc
  have h1 := sqdist_nonneg z o
  have hua := Rat.mul_nonneg (Rat.le_of_lt hu) hra
  have hvb := Rat.mul_nonneg (Rat.le_of_lt hv) hrb
  have hwc := Rat.mul_nonneg (Rat.le_of_lt hw) hrc
  by_cases hh : r ≤ t
  · exact hh
  have h2 : 0 < r-t := by grind
  have h3 : 0 < 2*(u*ra+v*rb+w*rc)+r+t := by grind
  have h4 := Rat.mul_pos h2 h3
  grind

theorem same_radius_center_unique (a b c o z : Pt) (u v w ra rb rc r : Rat)
    (hs : u+v+w=1) (ho : o=bary a b c u v w)
    (ha : powDist o a ra r=0) (hb : powDist o b rb r=0)
    (hc : powDist o c rc r=0)
    (hza : powDist z a ra r=0) (hzb : powDist z b rb r=0)
    (hzc : powDist z c rc r=0) : z=o := by
  have H := bary_power_identity a b c o z u v w ra rb rc r r hs ho ha hb hc
  have H0 : sqdist z o=0 := by grind
  exact sqdist_zero_eq z o H0

-- Positive signed vertex lengths follow from the five strict no-ear gaps.
theorem no_ear_positive (sa sb sc d : Rat) (hgap : sa+sc < d)
    (htri : d < (sa+sb)+(sb+sc)) : 0 < sb := by grind

-- If the midpoint disk on one non-adjacent pair meets the third disk,
-- the other diagonal gap is strictly smaller (strict triangle inequality).
theorem blocked_gap_smaller (sa sb sc t t' d am mc : Rat)
    (hd : d=sa+sc+2*t') (ha : am=sa+t)
    (hc : mc ≤ sc+t) (htri : d < am+mc) : t' < t := by grind

-- The cyclic signed lengths exist and are unique (arbitrary real field
-- algebra shadow, Rat version).
theorem five_signed_lengths (a b c d e : Rat) :
    let x := (a-b+c-d+e)/2
    let y := (b-c+d-e+a)/2
    let z := (c-d+e-a+b)/2
    let u := (d-e+a-b+c)/2
    let v := (e-a+b-c+d)/2
    x+y=a ∧ y+z=b ∧ z+u=c ∧ u+v=d ∧ v+x=e := by
  dsimp
  grind

theorem five_signed_unique (a b c d e x y z u v : Rat)
    (h1 : x+y=a) (h2 : y+z=b) (h3 : z+u=c) (h4 : u+v=d)
    (h5 : v+x=e) : x=(a-b+c-d+e)/2 := by grind

-- Two-piece pentagon seam from A to X on CD.
theorem two_pentagon (sa sb sc sd se x l : Rat)
    (h1 : (sa+sb)+x=(sb+sc)+l)
    (h2 : l+(sd+se)=(sc+sd-x)+(se+sa)) : x=sc ∧ l=sa := by grind

-- Three-star exact seam equations in the no-ear case, with X on DE.
theorem three_star (sa sb sc sd se x u v t : Rat)
    (h1 : (sa+sb)+v=(sb+sc)+u)
    (h2 : (sc+sd)+t=x+v)
    (h3 : (sd+se-x)+u=(se+sa)+t) :
    x=sd ∧ u=t+sa ∧ v=t+sc := by grind

-- Four-piece perturbation at Q on DE: two tangential tiles leave a
-- near-triangle with imbalance |x-sd|.
theorem near_triangle_star (sa sb sc sd se x r u v t : Rat)
    (ha : u=sa+r) (hc : v=sc+r) (hx : t=r+x-sd) :
    (sc+sd)+t=x+v ∧ (sa+sb)+v=(sb+sc)+u ∧
    (sd+se-x)+u-(se+sa)-t=2*(sd-x) := by grind

-- Exact clamped squared-distance minimizer.  For any vector z and direction
-- v, stationarity at p gives the complete square identity.  With p clamped
-- to an interval, the two nonnegative terms prove global minimality.
def quad (z v : Pt) (x : Rat) : Rat :=
  (z.1-x*v.1)*(z.1-x*v.1)+(z.2-x*v.2)*(z.2-x*v.2)
def normsq (v : Pt) : Rat := v.1*v.1+v.2*v.2
def dot (z v : Pt) : Rat := z.1*v.1+z.2*v.2

theorem complete_square (z v : Pt) (p x : Rat) :
    quad z v x-quad z v p = normsq v*((x-p)*(x-p))+
      2*(normsq v*p-dot z v)*(x-p) := by
  rcases z with ⟨zx,zy⟩; rcases v with ⟨vx,vy⟩
  simp [quad,normsq,dot]
  grind

theorem normsq_nonneg (v : Pt) : 0 ≤ normsq v := by
  unfold normsq
  have h1 := square_nonneg v.1
  have h2 := square_nonneg v.2
  grind

theorem clamped_min (z v : Pt) (p x lo hi : Rat)
    (hlo : lo ≤ x) (hhi : x ≤ hi)
    (hclamp : normsq v*p=dot z v ∨
      (p=lo ∧ dot z v ≤ normsq v*p) ∨
      (p=hi ∧ normsq v*p ≤ dot z v)) : quad z v p ≤ quad z v x := by
  have H := complete_square z v p x
  have hn := normsq_nonneg v
  have hx := square_nonneg (x-p)
  have hxx := Rat.mul_nonneg hn hx
  rcases hclamp with hh | hh | hh
  · grind
  · have h1 : 0 ≤ normsq v*p-dot z v := by grind
    have h2 : 0 ≤ x-p := by grind
    have h3 := Rat.mul_nonneg h1 h2
    grind
  · have h1 : 0 ≤ dot z v-normsq v*p := by grind
    have h2 : 0 ≤ p-x := by grind
    have h3 := Rat.mul_nonneg h1 h2
    grind

#print axioms bary_power_identity
#print axioms third_power_positive
#print axioms radius_unique_oneway
#print axioms same_radius_center_unique
#print axioms no_ear_positive
#print axioms blocked_gap_smaller
#print axioms five_signed_lengths
#print axioms five_signed_unique
#print axioms two_pentagon
#print axioms three_star
#print axioms near_triangle_star
#print axioms complete_square
#print axioms clamped_min
end Tangential84
