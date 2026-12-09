import Std
open Lean.Grind Std
namespace SymmetricRankDirector
variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

-- If the principal cosines are s,c with 0<s<1 and |c|<=s,
-- the two adjacent unit norm identities and Cauchy-Schwarz force
-- the reverse of this strict inequality. No Euclidean bridge assumed here.
theorem principal_gap (s c : R) (hs : 0 < s) (hs1 : s < 1) :
    (1+s)*(s*s-c*c) < 2*s*s*(1-c*c) := by
  have hss : 0 < s*s := OrderedRing.mul_pos hs hs
  have hcc : 0 <= c*c := by
    rcases (Std.le_total (a := (0 : R)) (b := c)) with h | h
    · exact OrderedRing.mul_nonneg h h
    · exact OrderedRing.mul_nonneg_of_nonpos_of_nonpos h h
  have ht : 0 < 1+2*s := by grind
  have hp : 0 <= c*c*(1+2*s) := OrderedRing.mul_nonneg hcc (by grind)
  have hq : 0 < s*s+c*c*(1+2*s) := by grind
  have hr : 0 < (1-s)*(s*s+c*c*(1+2*s)) := OrderedRing.mul_pos (by grind) hq
  have he : 2*s*s*(1-c*c)-(1+s)*(s*s-c*c) = (1-s)*(s*s+c*c*(1+2*s)) := by grind
  grind

-- A division-free form of the contradiction used in the proof.
theorem rank_five_impossible (s c z : R) (hs : 0 < s) (hs1 : s < 1)
    (hn : s*s*z = s*s-c*c)
    (hcs : 2*(1-c*c) <= (1+s)*z) : False := by
  have hss : 0 <= s*s := by
    exact OrderedRing.mul_nonneg (by grind) (by grind)
  have hm : 2*(1-c*c)*(s*s) <= (1+s)*z*(s*s) := OrderedRing.mul_le_mul_of_nonneg_right hcs hss
  have he : (1+s)*z*(s*s) = (1+s)*(s*s-c*c) := by grind
  have he2 : 2*(1-c*c)*(s*s) = 2*s*s*(1-c*c) := by grind
  rw [he, he2] at hm
  have hg := principal_gap s c hs hs1
  grind

-- The one-dimensional-complement obstruction (a rank-two quadratic
-- form cannot be the square of a scalar linear functional).
theorem scalar_plane_impossible (a b : R) (ha : 0 < a*a)
    (hb : 0 < b*b) (hab : a*b = 0) : False := by
  have h : (a*a)*(b*b) = 0 := by grind
  have hp := OrderedRing.mul_pos ha hb
  grind

-- Orthogonal projections onto the first principal two-plane: if
-- e,f are unit with cosine c and w is unit perpendicular to f,
-- the e-projection squared is exactly 1-c^2.
-- Here e=(1,0), f=(c,d), w=(a,b), with d>0.
theorem adjacent_projection (a b c d : R)
    (he : c*c+d*d=1) (hw : a*a+b*b=1) (ho : a*c+b*d=0) :
    a*a=1-c*c := by
  have h : (a*c+b*d)*(a*c+b*d)+(a*d-b*c)*(a*d-b*c)=
      (a*a+b*b)*(c*c+d*d) := by grind
  have h1 : (a*d-b*c)*(a*d-b*c)=1 := by grind
  have h2 : (a*d-b*c)*d=a := by grind
  have h3 : a*a=d*d := by grind
  grind

-- The sign in the Cauchy bound is legitimate: equal magnitudes imply
-- one of a+b and a-b has square 4*a^2.
theorem choose_sign (a b : R) (h : a*a=b*b) :
    (a+b)*(a+b)=4*a*a ∨ (a-b)*(a-b)=4*a*a := by
  have hh : (a-b)*(a+b)=0 := by grind
  rcases (show a-b=0 ∨ a+b=0 by grind) with h1 | h2
  · left; grind
  · right; grind

-- Explicit coordinate Cauchy-Schwarz, with both signs covered.
theorem principal_pair_cauchy (s d p q b : R) (hs : 0 <= s)
    (hu : s*s+d*d=1) (hb : b=s*p+d*q) (hm : p*p=b*b) :
    2*p*p <= (1+s)*(p*p+q*q) := by
  rcases choose_sign p b hm with hplus | hminus
  · have hsq : 0 <= ((1+s)*q-d*p)*((1+s)*q-d*p) := by
      rcases (Std.le_total (a := (0 : R)) (b := ((1+s)*q-d*p))) with h | h
      · exact OrderedRing.mul_nonneg h h
      · exact OrderedRing.mul_nonneg_of_nonpos_of_nonpos h h
    have he : ((1+s)*q-d*p)*((1+s)*q-d*p) =
        2*((1+s)*(p*p+q*q)-2*p*p) := by grind
    grind
  · have hsq : 0 <= ((1-s)*q+d*p)*((1-s)*q+d*p) := by
      rcases (Std.le_total (a := (0 : R)) (b := ((1-s)*q+d*p))) with h | h
      · exact OrderedRing.mul_nonneg h h
      · exact OrderedRing.mul_nonneg_of_nonpos_of_nonpos h h
    have he : ((1-s)*q+d*p)*((1-s)*q+d*p) =
        2*((1-s)*(p*p+q*q)-2*p*p) := by grind
    have hpp : 0 <= p*p := by
      rcases (Std.le_total (a := (0 : R)) (b := p)) with h | h
      · exact OrderedRing.mul_nonneg h h
      · exact OrderedRing.mul_nonneg_of_nonpos_of_nonpos h h
    have hqq : 0 <= q*q := by
      rcases (Std.le_total (a := (0 : R)) (b := q)) with h | h
      · exact OrderedRing.mul_nonneg h h
      · exact OrderedRing.mul_nonneg_of_nonpos_of_nonpos h h
    have hprod := OrderedRing.mul_nonneg hs (show 0 <= p*p+q*q by grind)
    grind

theorem principal_coordinates_impossible (s c d p q b : R)
    (hs : 0 < s) (hs1 : s < 1)
    (hu : s*s+d*d=1) (hb : b=s*p+d*q)
    (hp : p*p=1-c*c) (hq : b*b=1-c*c)
    (hn : s*s*(p*p+q*q)=s*s-c*c) : False := by
  have hcs := principal_pair_cauchy s d p q b (by grind) hu hb (by grind)
  exact rank_five_impossible s c (p*p+q*q) hs hs1 hn (by grind)

#print axioms principal_gap
#print axioms rank_five_impossible
#print axioms scalar_plane_impossible
#print axioms adjacent_projection
#print axioms choose_sign
#print axioms principal_pair_cauchy
#print axioms principal_coordinates_impossible
end SymmetricRankDirector
