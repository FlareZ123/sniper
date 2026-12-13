import Std.Tactic
set_option linter.unusedVariables false
namespace BiroLogFourteenth9

theorem setup (w e s t h : Int) (hw : 1000 <= w)
    (hs : -2 <= s) (hs' : 5*s+64 < w) (he : e = 2*w-s)
    (ht : t = 14*w-9*s) (hh : h = 3*w-2*s) :
    e > w+2 ∧ h > 2*w ∧ t > 11 ∧
    5*h > t+1 ∧ 6*h+e-1 < 2*t ∧
    9*h > t+1 ∧ 9*h+e-1 < 3*t ∧
    11*h > 2*t+2 ∧ 11*h+w-1 < 3*t ∧
    14*h > 2*t+2 ∧ 14*h+w-1 < 4*t := by omega

theorem high_fail (w e s t j qA ell P d9 : Int) (hw : 1000 <= w)
    (hs : -2 <= s) (hs' : 5*s+64 < w) (he : e=2*w-s)
    (ht : t=14*w-9*s) (ha : 2*qA=e+w-3*j)
    (ha' : 0<=qA) (hl : 2*ell=w+s-j) (hP : P=min w (w-s))
    (hbad : P <= j+ell) (hd : d9<=w+2) :
    0 <= s ∧ qA <= 4*s ∧ qA+d9 < e ∧ 9*qA < t+1 := by omega

theorem high_factor_impossible (w e s j : Int) (hw : 1000 <= w)
    (hs : -2<=s) (hs' : 5*s+64<w) (he : e=2*w-s)
    (h : 13*j=e+w) (hj : 9*j<=w+2) : False := by omega

theorem high_char (w s t j ell P : Int) (hw : 1000<=w)
    (hs : -2<=s) (hs' : 5*s+64<w) (ht : t=14*w-9*s)
    (hP : P=min w (w-s)) (hj : 0<=j) (hl : 0<=ell) (h : j+ell<P) :
    11*j<t+1 ∧ ell<t+1 := by omega

theorem low_small (w e s t k D : Int) (hw : 1000<=w)
    (hs : -2<=s) (hs' : 5*s+64<w) (he : e=2*w-s) (ht : t=14*w-9*s)
    (hD : D=s+3) (hk : k+D<w) : 14*k<t+1 ∧ 5*D<t+1 := by omega

theorem low_characteristics (w e s k D d9 A t sigma : Int) (hw : 1000<=w)
    (hs : -2<=s) (hs' : 5*s+64<w) (he : e=2*w-s) (ht : t=14*w-9*s)
    (hsi : sigma=max s 0) (hk : w-sigma-3<=k) (hk' : 3*k<=3*w+2*sigma+6)
    (hd : d9<=w+2) (hD : D<=sigma+3) (hA : 3*A<=5*sigma+12) :
    9*k<t+1 ∧ 5*d9<9*k ∧ 14*(A+1)<t+1 ∧ 9*D<t+1 ∧ 5*D<14*k := by omega

theorem low_zero_C (w e s k D d9 sigma : Int) (hw : 1000<=w)
    (hs : -2<=s) (hs' : 5*s+64<w) (he : e=2*w-s)
    (hsi : sigma=max s 0) (hk : 3*k<=3*w+2*sigma+6)
    (hD : D<=sigma+3) (hd : 14*d9<=9*D) : k+d9<e := by omega

theorem residual_degrees (w s sigma P B C : Int) (hw : 1000<=w)
    (hs : -2<=s) (hs' : 5*s+64<w) (hsi : sigma=max s 0)
    (hP : P=w-sigma) (hb : 3*B<=5*sigma+15) (hc : C<=sigma+5) :
    B<P ∧ C<P := by omega

theorem logarithmic_degree (w sigma P v B C D : Int) (hw : 1000<=w)
    (hsi : 0<=sigma) (hsi' : 5*sigma+64<w) (hP : P=w-sigma)
    (hv : 0<=v) (hb : 3*B<=5*sigma+15) (hc : C<=sigma+5) (hd : D<=sigma+3) :
    B+C+D-2*v<P-v := by omega

theorem local_lift (w s sigma t D B C R V : Int) (hw : 1000<=w)
    (hs : -2<=s) (hs' : 5*s+64<w) (ht : t=14*w-9*s) (hsi : sigma=max s 0)
    (hb : 3*B<=5*sigma+15) (hc : C<=sigma+5) (hd : D<=sigma+3)
    (hr : -B<=R) (hr' : R<=C) (hv : 0<=V) (hv' : V<=D) :
    -(t+1)<7*R-2*V ∧ 7*R-2*V<t+1 := by omega

theorem final_wronskian (w e s k H Z t : Int) (hw : 1000<=w)
    (hs : 2<=s) (hs' : 5*s+64<w) (he : e=2*w-s) (ht : t=14*w-9*s)
    (hk : 3*k<=3*w+2*s+6) (hk' : w-s-3<=k) (hh : 7*H<=s+3)
    (hz : 3*w-2*s<=2*Z) (hz' : 2*Z<=3*w-2*s+1) :
    k+H<Z ∧ Z<=e ∧ 2*k<t+1 ∧ 5*H<2*k := by omega

theorem finite_correction (w e t d : Int) (hw : 1<=w) (hw' : w<1000)
    (he : e<=2*w+2) (ht : t=9*e-4*w) (hd : d=7*e-3*w) :
    61*d>=48*t-1009 := by omega

theorem ratio (w e s t d : Int) (he : e=2*w-s) (hs : w<=5*s+64)
    (ht : t=9*e-4*w) (hd : d=7*e-3*w) : 61*d>=48*t-64 := by omega

#print axioms setup
#print axioms high_fail
#print axioms high_factor_impossible
#print axioms high_char
#print axioms low_small
#print axioms low_characteristics
#print axioms low_zero_C
#print axioms residual_degrees
#print axioms logarithmic_degree
#print axioms local_lift
#print axioms final_wronskian
#print axioms finite_correction
#print axioms ratio
end BiroLogFourteenth9
