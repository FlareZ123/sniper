import Lean

namespace AsymmetricConstantA58

-- Arithmetic side conditions for the two-block extension argument.
theorem upper_upper_exists (t c q r d ell h P Q : Int)
    (ht : 1000 ≤ t) (hc : t + 80 ≤ 4*c)
    (hr : r = 2*t+c) (hq : q=t-c)
    (hd : d=ell+h) (hh : h≤ell) (he : ell≤h+1)
    (hdmax : d≤t+1) (hp : 2*P≤q+h) (hQ : 2*Q≤q+h) :
    r-2*ell+1-P-Q > t-d+1 := by omega

theorem other_windows (t c q r s d ell h P H S : Int)
    (ht : 1000 ≤ t) (hc : t+80≤4*c) (hc' : c<t)
    (hr : r=2*t+c) (hq : q=t-c) (hs : s=t+2*c)
    (hd : d=ell+h) (hh : h≤ell) (he : ell≤h+1)
    (hd0 : 1≤d) (hdmax : d≤t+1)
    (hp : 0≤P) (hp' : 2*P≤q+h)
    (hH : 1-ell≤H) (hS : s+1-d≤S) :
    s-ell+1 > t-d+1+P ∧
    H+r-ell+1 > t-d+1+P ∧
    r+S+1 > t-d+1+P := by omega

theorem negative_gap (t c q s d h P H S e : Int)
    (ht : 1000≤t) (hc : t+80≤4*c) (hq : q=t-c) (hs : s=t+2*c)
    (hdmax : d≤t+1) (hh : 2*h≤d) (hp : 2*P≤q+h)
    (hS : s+1-d≤S) (hH : H≥S+s-(t-d+1)-P+1)
    (he : e≤t+1) : H>e := by omega

theorem refined_sum (t c q d h e f P Q : Int)
    (hq : q=t-c) (he : e≥2*c-1) (hf : f≥2*c-1)
    (hp : 2*P≤q+h-e+1+d) (hQ : 2*Q≤q+h-f+1+d) :
    P+Q≤t-3*c+h+d+2 := by omega

theorem forced_extension (t c s d h P Q H J T : Int)
    (ht : 1000≤t) (hc : t+80≤4*c) (hs : s=t+2*c)
    (hh : h≤d) (hp : P+Q≤t-3*c+h+d+2)
    (hH : H≥2*s-t+d-Q) (hJ : J≥2*s-t+d-P)
    (hT : T=H+J-2*t-2) : T≥11*c-t-4 ∧ T>s := by omega

theorem window_contradiction_at_x (t c s d p x R p' e f : Int)
    (ht : 1000≤t) (hc : t+80≤4*c) (hs : s=t+2*c)
    (hp : p≥s+1) (hx : x=p-d) (hR : R=x) (hp' : p'=p)
    (cover : 2*(R+s)-e-f-p'+3≤2*(t-d+1)+(t-e+1)+(t-f+1)) : False := by omega

theorem window_contradiction_at_T (t c r s d R p' e f : Int)
    (ht : 1000≤t) (hc : t+80≤4*c) (hr : r=2*t+c) (hs : s=t+2*c)
    (hd : 1≤d) (hR : R≥11*c-t-4) (hp : p'≤r)
    (cover : 2*(R+s)-e-f-p'+3≤2*(t-d+1)+(t-e+1)+(t-f+1)) : False := by omega

theorem remaining_minimum_gap (t c d e : Int)
    (he : 2*c-1≤e) (hbudget : (d-1)+(e-1)≤t) : d≤t-2*c+3 := by omega

end AsymmetricConstantA58
