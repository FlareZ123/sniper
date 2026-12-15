import Std

namespace QuadDiameter41

-- Source-faithful barycentric region predicates; p and q are the
-- two cut intercepts, not arbitrary independently chosen labels.
def tri (x y : Rat) : Prop := 0 ≤ x ∧ 0 ≤ y ∧ x+y ≤ 1
def patch (p q x y : Rat) : Prop := 0 ≤ x ∧ x ≤ p ∧ 0 ≤ y ∧ y ≤ q
def outerA (p q x y : Rat) : Prop := tri x y ∧ p ≤ x ∧ p*y ≤ q*x
def outerB (p q x y : Rat) : Prop := tri x y ∧ q ≤ y ∧ q*x ≤ p*y

theorem coverage (p q x y : Rat) (hp : 0 < p) (hq : 0 < q)
    (h : tri x y) : patch p q x y ∨ outerA p q x y ∨ outerB p q x y := by
  rcases h with ⟨hx,hy,hxy⟩
  by_cases hxp : x ≤ p
  · by_cases hyq : y ≤ q
    · exact Or.inl ⟨hx,hxp,hy,hyq⟩
    · have h1 := Rat.mul_nonneg (show 0 ≤ p-x by grind) (show 0 ≤ q by grind)
      have h2 := Rat.mul_pos hp (show 0 < y-q by grind)
      exact Or.inr (Or.inr ⟨⟨hx,hy,hxy⟩,by grind,by grind⟩)
  · by_cases hline : p*y ≤ q*x
    · exact Or.inr (Or.inl ⟨⟨hx,hy,hxy⟩,by grind,hline⟩)
    · have h1 := Rat.mul_pos hq (show 0 < x-p by grind)
      by_cases hyq : y < q
      · have h2 := Rat.mul_pos hp (show 0 < q-y by grind)
        exfalso; grind
      · exact Or.inr (Or.inr ⟨⟨hx,hy,hxy⟩,by grind,by grind⟩)

theorem patch_contained (p q x y : Rat) (hs : p+q ≤ 1)
    (h : patch p q x y) : tri x y := by
  rcases h with ⟨hx,hxp,hy,hyq⟩; exact ⟨hx,hy,by grind⟩

theorem overlap_A (p q x y : Rat) (h1 : patch p q x y) (h2 : outerA p q x y) : x=p := by
  rcases h1 with ⟨_,hxp,_,_⟩; rcases h2 with ⟨_,hpx,_⟩; grind

theorem overlap_B (p q x y : Rat) (h1 : patch p q x y) (h2 : outerB p q x y) : y=q := by
  rcases h1 with ⟨_,_,_,hyq⟩; rcases h2 with ⟨_,hqy,_⟩; grind

theorem overlap_AB (p q x y : Rat) (h1 : outerA p q x y) (h2 : outerB p q x y) : p*y=q*x := by
  rcases h1 with ⟨_,_,h⟩; rcases h2 with ⟨_,_,h'⟩; grind

-- Strict signs of the corner-quadrilateral consecutive edge determinants.
theorem determinants (s t : Rat) (hs : 0 < s) (hs1 : s < 1)
    (ht : 0 < t) (ht1 : t < 1) :
    0 < t*(1-s) ∧ 0 < (1-s)*(1-t)*s*t ∧
    0 < s*t*(1-s*(1-t)) ∧ 0 < t*(1-s*(1-t)) := by
  have h1 : 0 < 1-s := by grind
  have h2 : 0 < 1-t := by grind
  have h3 := Rat.mul_pos hs ht
  have h4 : 0 < 1-s*(1-t) := by grind
  exact ⟨Rat.mul_pos ht h1, Rat.mul_pos (Rat.mul_pos (Rat.mul_pos h1 h2) hs) ht,
    Rat.mul_pos h3 h4, Rat.mul_pos ht h4⟩

-- Gram data normalized by the square of a longest side v:
-- a = |u|^2/|v|^2, b = <u,v>/|v|^2, |u-v|^2/|v|^2 = a+1-2*b.
theorem longest_side_dot (a b : Rat) (ha : 0 < a) (h : a+1-2*b ≤ 1) : 0 < b := by grind

def plusDiagSq (a b h p q : Rat) : Rat := h*h*p*p*a+q*q+2*h*p*q*b
def minusDiagSq (a b h p q : Rat) : Rat := h*h*p*p*a+q*q-2*h*p*q*b

theorem positive_diagonal (a b h p q : Rat) (hb : 0 < b) (hh : 0 < h)
    (hp : 0 < p) (hq : 0 < q) : minusDiagSq a b h p q < plusDiagSq a b h p q := by
  have H := Rat.mul_pos (Rat.mul_pos (Rat.mul_pos hh hp) hq) hb
  unfold minusDiagSq plusDiagSq; grind

-- Equal patch/outer-B squared diameter is exactly the rational equation.
theorem equal_diameter_equiv (a b h p q : Rat) :
    plusDiagSq a b h p q = (1-q)^2 ↔
    2*(1+h*p*b)*q = 1-h*h*p*p*a := by
  unfold plusDiagSq; grind

theorem q_bounds_from_equation (a b h p q : Rat) (ha : 0 < a) (ha1 : a ≤ 1)
    (hb : 0 < b) (hh : 0 < h) (hh1 : h ≤ 1) (hp : 0 < p) (hp1 : p ≤ 1/2)
    (heq : 2*(1+h*p*b)*q = 1-h*h*p*p*a) : 0 < q ∧ q < 1/2 := by
  have Hhp := Rat.mul_pos hh hp
  have Hhpb := Rat.mul_pos Hhp hb
  have Hbound := Rat.mul_nonneg (show 0 ≤ 1-h by grind) (show 0 ≤ p by grind)
  have Hle : h*p ≤ 1/2 := by grind
  have Hsq := Rat.mul_nonneg (show 0 ≤ 1/2-h*p by grind) (show 0 ≤ 1/2+h*p by grind)
  have Hsquare0 := Rat.mul_nonneg (show 0 ≤ h*p by grind) (show 0 ≤ h*p by grind)
  have Hgram := Rat.mul_nonneg (show 0 ≤ 1-a by grind) (show 0 ≤ h*p*h*p by grind)
  have Hnum : 0 < 1-h*h*p*p*a := by grind
  have Hden : 0 < 2*(1+h*p*b) := by grind
  have Hpositive : 0 < q := by
    by_cases hn : 0 < q
    · exact hn
    · have H := Rat.mul_nonneg (show 0 ≤ -q by grind) (show 0 ≤ 2*(1+h*p*b) by grind)
      grind
  have Hcross := Rat.mul_pos Hhpb Hpositive
  have Hsquare := Rat.mul_pos (Rat.mul_pos Hhp Hhp) ha
  exact ⟨Hpositive,by grind⟩

-- For p>0 and increasing p, the explicit equalizing q is decreasing.
-- Use a positive-denominator cross product; no division-by-zero convention.
theorem q_decreases (n1 n2 d1 d2 q1 q2 : Rat)
    (hn2 : 0 < n2) (hn : n2 < n1) (hd1 : 0 < d1) (hd : d1 < d2)
    (h1 : d1*q1=n1) (h2 : d2*q2=n2) : q2 < q1 := by
  have hq2 : 0 < q2 := by
    by_cases hnq : 0 < q2
    · exact hnq
    · have H := Rat.mul_nonneg (show 0 ≤ -q2 by grind) (show 0 ≤ d2 by grind)
      grind
  by_cases H : q2 < q1
  · exact H
  · have hA := Rat.mul_nonneg (show 0 ≤ q2-q1 by grind) (show 0 ≤ d1 by grind)
    have hB := Rat.mul_pos (show 0 < d2-d1 by grind) hq2
    grind

-- From q^2 ≤ (1-q)p and epsilon = 1/2-q we get the
-- quantitative intercept estimate 1/2-p ≤ 3 epsilon.
theorem intercept_bound (p q : Rat) (_hq : 0 < q) (hq1 : q < 1/2)
    (h : q*q ≤ (1-q)*p) : 1/2-p ≤ 3*(1/2-q) := by
  have H := Rat.mul_nonneg (show 0 ≤ 1/2-q by grind) (show 0 ≤ 1/2-q by grind)
  by_cases hn : 1/2-p ≤ 3*(1/2-q)
  · exact hn
  · have Hp := Rat.mul_pos (show 0 < 1-q by grind) (show 0 < (1/2-3*(1/2-q))-p by grind)
    grind

-- Exact identity behind the first-order diameter asymptotic.
theorem diameter_correction (a b h p q : Rat)
    (heq : 2*(1+h*p*b)*q = 1-h*h*p*p*a) :
    2*(1+h*p*b)*(1/2-q-h*p*b/2) = h*h*p*p*(a-b*b) := by grind

end QuadDiameter41

#print axioms QuadDiameter41.coverage
#print axioms QuadDiameter41.patch_contained
#print axioms QuadDiameter41.overlap_A
#print axioms QuadDiameter41.overlap_B
#print axioms QuadDiameter41.overlap_AB
#print axioms QuadDiameter41.determinants
#print axioms QuadDiameter41.longest_side_dot
#print axioms QuadDiameter41.positive_diagonal
#print axioms QuadDiameter41.equal_diameter_equiv
#print axioms QuadDiameter41.q_bounds_from_equation
#print axioms QuadDiameter41.q_decreases
#print axioms QuadDiameter41.intercept_bound
#print axioms QuadDiameter41.diameter_correction
