import Std.Tactic
set_option linter.unusedVariables false

namespace BiroFourteenth9

-- All quantities are ordinary integer degrees, not field representatives.
theorem setup (w e s t h : Int) (hw : 1000 <= w)
    (hs : -2 <= s) (hs' : 16*s <= w) (he : e = 2*w-s)
    (ht : t = 14*w-9*s) (hh : h = 3*w-2*s) :
    e > w+2 ∧ h > 2*w ∧ t > 11 ∧
    5*h > t+1 ∧ 6*h+e-1 < 2*t ∧
    9*h > t+1 ∧ 9*h+e-1 < 3*t ∧
    11*h > 2*t+2 ∧ 11*h+w-1 < 3*t ∧
    14*h > 2*t+2 ∧ 14*h+w-1 < 4*t := by omega

theorem linear_diagonal (w e s t h i P : Int) (hw : 1000 <= w)
    (hs : -2 <= s) (hs' : 16*s <= w) (he : e = 2*w-s)
    (ht : t = 14*w-9*s) (hh : h = 3*w-2*s)
    (hi : 0 <= i) (hi' : i < P) (hP : P <= w) (hP' : P <= w-s) :
    t+1 < 5*h+3*e-7*i ∧ 5*h+3*e-7*i < 2*t := by omega

theorem high_preliminary (w e s qA qR j d9 ell P t : Int)
    (hw : 1000 <= w) (hs : -2 <= s) (hs' : 16*s <= w)
    (he : e = 2*w-s) (ht : t = 14*w-9*s)
    (hj : 0 <= j) (ha : 2*qA = e+w-3*j) (hr : 2*qR = e+w-j)
    (hd : d9 <= w+2) (hnot : e <= qA+d9) (hl : 2*ell = w+s-j)
    (hP : P = min w (w-s)) :
    3*j <= w+s+4 ∧ j+ell < P ∧ 11*j < t+1 ∧ 9*qA < t+1 := by
  omega

theorem high_after (w e s j : Int) (hw : 1000 <= w)
    (hs : -2 <= s) (hs' : s <= 0) (he : e = 2*w-s)
    (hj : 0 <= j) (hj' : 23*j <= w+s) :
    9*j < w ∧ e-w+5*j < 2*w ∧ 2*(w+2) < e+w-3*j := by omega

theorem small_branch_degrees (w e s k D t : Int) (hw : 1000 <= w)
    (hs : -2 <= s) (hs' : 16*s <= w) (he : e = 2*w-s)
    (ht : t = 14*w-9*s) (hD : D = s+3) (hk : 0 <= k)
    (hk' : k+D < w) : 14*k < t+1 ∧ 5*D < t+1 ∧ 2*e+k-w < 2*e := by omega

theorem low_degree_interval (w e s k j D P sigma : Int) (hw : 1000 <= w)
    (hs : -2 <= s) (hs' : 16*s <= w) (he : e = 2*w-s)
    (hj : 2*j = 2*e+w-3*k) (hD : D = s+3) (hP : P = min w (w-s))
    (hsi : sigma = max s 0) (hk : w-D <= k) (hj' : P <= j+D) :
    w-sigma-3 <= k ∧ 3*k <= 3*w+2*sigma+6 ∧ D <= sigma+3 := by omega

theorem low_characteristics (w e s k D d9 A t sigma : Int) (hw : 1000 <= w)
    (hs : -2 <= s) (hs' : 16*s <= w) (he : e = 2*w-s)
    (ht : t = 14*w-9*s) (hsi : sigma = max s 0)
    (hk : w-sigma-3 <= k) (hk' : 3*k <= 3*w+2*sigma+6)
    (hd : d9 <= w+2) (hD : D <= sigma+3) (hA : 3*A <= 5*sigma+12) :
    9*k < t+1 ∧ 5*d9 < 9*k ∧ 14*(A+1) < t+1 ∧ 9*D < t+1 ∧
    5*D < 14*k := by omega

theorem rational_degree (w sigma J P v B C D : Int) (hw : 1000 <= w)
    (hsi : 0 <= sigma) (hsi' : 16*sigma <= w) (hJ : J = w-sigma)
    (hP : P = J) (hv : 0 <= v) (hb : 3*B <= 5*sigma+15)
    (hc : C <= sigma+5) (hd : D <= sigma+3) :
    7*(C-v) < P-v ∧ 7*(B-v)+2*D < P-v := by omega

theorem square_degree (w e s k rho H : Int) (hw : 1000 <= w)
    (hs : 3 <= s) (hs' : 16*s <= w) (he : e = 2*w-s)
    (hk : 3*k <= 3*w+2*s+6) (hr : 2*rho = 2*e+k-w)
    (hh : 7*H <= s+3) : rho-w+H < w := by omega

theorem final_wronskian (w e s k H Z : Int) (hw : 1000 <= w)
    (hs : 2 <= s) (hs' : 16*s <= w) (he : e = 2*w-s)
    (hk : 3*k <= 3*w+2*s+6) (hh : 7*H <= s+3)
    (hz : 3*w-2*s <= 2*Z) (hz' : 2*Z <= 3*w-2*s+1) :
    k+H < Z ∧ Z <= e := by omega

theorem small_s_parity (w s k j : Int) (hw : 1000 <= w)
    (hs : -2 <= s) (hs' : s <= 1) (hk : w <= k) (hk' : k <= w+2)
    (hj : 2*j = 5*w-2*s-3*k) : k=w ∨ k=w+2 := by omega

theorem ratio (w e t d : Int) (ht : t=9*e-4*w) (hd : d=7*e-3*w)
    (hbound : 16*e < 31*w) : 215*d > 169*t := by omega

theorem finite_correction (w e t d : Int) (hw : 0 <= w) (hw' : w < 1000)
    (he : e <= 2*w+2) (ht : t=9*e-4*w) (hd : d=7*e-3*w) :
    215*d >= 169*t-1031 := by omega

#print axioms setup
#print axioms linear_diagonal
#print axioms high_preliminary
#print axioms high_after
#print axioms small_branch_degrees
#print axioms low_degree_interval
#print axioms low_characteristics
#print axioms rational_degree
#print axioms square_degree
#print axioms final_wronskian
#print axioms small_s_parity
#print axioms ratio
#print axioms finite_correction
end BiroFourteenth9
