import Std
open Lean.Grind Std
namespace ForestShortForkExtension74
variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R] [DecidableLE R]

-- Exact real-variable comparison of the last two terms of the two-source
-- transfer when the compared inner run has one edge.
theorem comparison_identity (X Y C : R) :
  X*(Y-1)*(C-1)-(C*X-Y)*(X-1)=(Y-X)*(C*X-1) := by grind

theorem comparison_positive (X Y C : R) (hx : 1<X) (hxy : X<Y) (hc : 1<C) :
    (C*X-Y)*(X-1)<X*(Y-1)*(C-1) := by
  have hcx := OrderedRing.mul_pos (show 0<C-1 by grind) (show 0<X by grind)
  have h := OrderedRing.mul_pos (show 0<Y-X by grind) (show 0<C*X-1 by grind)
  have he := comparison_identity X Y C
  grind

theorem comparison_negative (X Y C : R) (hy : 1<Y) (hxy : Y<X) (hc : 1<C) :
    X*(Y-1)*(C-1)<(C*X-Y)*(X-1) := by
  have hcx := OrderedRing.mul_pos (show 0<C-1 by grind) (show 0<X by grind)
  have h := OrderedRing.mul_pos (show 0<X-Y by grind) (show 0<C*X-1 by grind)
  have he := comparison_identity X Y C
  grind

-- A factor with larger numerator and smaller positive denominator is
-- strictly greater than the target factor after clearing denominators.
theorem factor_dominates (a b c d : R) (hba : b<a) (hbd : 0<b)
    (hcd : c<d) (hc : 0<c) : b*c<a*d := by
  have h1 := OrderedRing.mul_pos (show 0<a-b by grind) (show 0<d by grind)
  have h2 := OrderedRing.mul_pos hbd (show 0<d-c by grind)
  grind

-- The three bounds in the sole critical binary case for two outer cuts,
-- after the exact substitution x^u=2.  Denominators are positive.
theorem half_factor (w : R) (hw : 1<w) :
    0<w-1 ∧ 0<2*w-1 ∧ 2*(w-1)<2*w-1 := by grind

theorem doubled_factor (w : R) (hw : 1<w) :
    0<2*(w-1) ∧ 2*(w-1)<2*w-1 := by grind

theorem exceptional_factor (z : R) (hz : 2<z) :
    0<z-1 ∧ 0<2*z-1 ∧ 2*z-1<3*(z-1) := by grind

theorem positive_product_bound (a b c d : R) (ha : 0<a) (hb : 0<b)
    (hc : 0<c) (hd : 0<d) (hab : a<b) (hcd : c<d) : a*c<b*d := by
  have h1 := OrderedRing.mul_pos (show 0<b-a by grind) hd
  have h2 := OrderedRing.mul_pos ha (show 0<d-c by grind)
  grind

-- Product domination 3 times (1/2)^2 < 1 is strict. Other factors <1
-- can only improve this bound. This is a cleared-denominator certificate.
theorem critical_ratio (a b c d e f : R)
    (ha : 0<a) (hb : 0<b) (hc : 0<c) (hd : 0<d) (he : 0<e) (hf : 0<f)
    (hab : a<3*b) (hcd : 2*c<d) (hef : 2*e<f) : a*c*e<b*d*f := by
  have h1 : a*(2*c)<(3*b)*d := positive_product_bound _ _ _ _ ha (by grind) (by grind) hd hab hcd
  have h2 := positive_product_bound (a*(2*c)) (3*b*d) (2*e) f
    (OrderedRing.mul_pos ha (show 0<2*c by grind))
    (OrderedRing.mul_pos (show 0<3*b by grind) hd) (by grind) hf h1 hef
  have h3 := OrderedRing.mul_pos (OrderedRing.mul_pos hb hd) hf
  grind

-- Strict exponent truncation in the short-fork tie r<a.
theorem light_source_high (a r b S c Lcut Pfirst Plast Aj Pk : Nat)
    (hr : r<a) (ha : a<=Aj) (haj : Aj<=Lcut)
    (hL : Lcut<Pfirst) (hP : Pfirst<=Pk) (hPk : Pk<=Plast)
    (hc : Plast<c) (hS : S=r+b) (hSp : Pfirst<=S) :
    let M:=c+r+b
    Lcut<S ∧ Lcut<M-b ∧ Lcut<M-r ∧ Lcut<M+r ∧
    Lcut<M-Aj ∧ Lcut<Aj+b ∧ Lcut<M+Aj ∧ Lcut<M+Aj-Pk ∧ Lcut<2*M := by
  dsimp; omega

theorem light_source_next_gap (r a A2 Lcut : Nat)
    (hr : r<a) (ha : a<A2) (hL : A2<=Lcut) :
    a-r < A2-r ∧ A2-r<=Lcut ∧ 0<A2-r := by omega

-- Heavy source tie S=D: every correction except the outer-gap moment
-- starts strictly beyond all outer gaps.
theorem heavy_source_high (a r b S c Lcut Pfirst Plast Aj Pk : Nat)
    (ha : a<r) (haj : a<=Aj) (hL : Aj<=Lcut)
    (hP : Lcut<Pfirst) (hPk1 : Pfirst<=Pk) (hPk : Pk<=Plast)
    (hc : Plast<c) (hS : S=a+b) (hSp : Pfirst<=S) :
    let M:=c+r+b
    Lcut-a < r+b ∧ Lcut-a<M-b ∧ Lcut-a<M-r ∧ Lcut-a<M+r ∧
    Lcut-a<M-Aj ∧ Lcut-a<Aj+b ∧ Lcut-a<M+Aj ∧ Lcut-a<M+Aj-Pk ∧ Lcut-a<2*M := by
  dsimp; omega

theorem exceptional_mass_gt_gap (a A2 P1 P2 S b r c : Nat)
    (ha : a<A2) (hP : A2<P1) (hP2 : P1<P2) (hS : P1+P2<=S)
    (hD : S=a+b) (hr : A2<r) (hc : P2<c) :
    A2-a<c+r+b-A2 := by omega

-- General four-run ties: both inner lengths >=2, and the left inner
-- length >=3 imply E=T-S>A2. All denominator corrections are high.
theorem left_gap_before_inner (a A1 A2 : Nat) (ha : a<A2) (hA : A2<A1) : A2-a<A1 := by omega

theorem inner_tie_gap (a b s d : Nat) (ha : a<s) (hb : b<s)
    (hD : s+d=a+b) : d<a ∧ d<b ∧ d<s := by omega

-- Bounds for the truncated symmetric transfer with arbitrary outer arms.
theorem four_run_high (a b aL bR A B c D : Nat)
    (ha : a<=aL) (hLa : aL<A) (hb : b<=bR) (hRb : bR<B)
    (hAb : A<b) (hc : 0<c) (hD : D=a+b) :
    let M:=A+B+c
    A<D ∧ A<M-aL ∧ A<M-bR ∧ A<M-A+a ∧ A<M-B+b := by
  dsimp; omega

theorem double_inner_high (a b aL bR s B B1 c d : Nat)
    (ha : a<=aL) (hLa : aL<s) (hb : b<=bR) (hRb : bR<B1)
    (hB1 : B1<=B) (hBs : B<=s) (hc : 0<c) (hd : 0<d)
    (hD : s+d=a+b) :
    let M:=s+B+c
    B1<M-aL ∧ B1<M-bR ∧ B1<M-s+a ∧ B1<M-B+b ∧ B1<a+b+d := by
  dsimp; omega

#print axioms comparison_identity
#print axioms comparison_positive
#print axioms comparison_negative
#print axioms factor_dominates
#print axioms half_factor
#print axioms doubled_factor
#print axioms exceptional_factor
#print axioms positive_product_bound
#print axioms critical_ratio
#print axioms light_source_high
#print axioms light_source_next_gap
#print axioms heavy_source_high
#print axioms exceptional_mass_gt_gap
#print axioms left_gap_before_inner
#print axioms inner_tie_gap
#print axioms four_run_high
#print axioms double_inner_high
end ForestShortForkExtension74
