import Lean
set_option linter.unusedVariables false
namespace AsymmetricTwoGap58

theorem common_upper (t c q r s d ell h E v P S : Int)
    (ht : 1000≤t) (hc : t+80≤4*c) (hc' : c<t)
    (hr : r=2*t+c) (hs : s=t+2*c) (hq : q=t-c)
    (hd : d=ell+h) (hh : h≤ell) (he : ell≤h+1) (hd0 : 1≤d)
    (hE : E≥2*c-1) (hV : v=t-E-d+2) (hv0 : 0≤v)
    (hp : 0≤P) (hp' : 2*P≤q+h) (hS : S≥s+1-d) :
    S≥ell ∧ S+s≥r ∧ r-2*ell+1-v-P>t ∧
    S-ell+1>v ∧ s-ell+1>P := by omega

theorem far_gap_positive_windows (t c q r s d ell h E v P S L : Int)
    (ht : 1000≤t) (hc : t+80≤4*c) (hc' : c<t)
    (hr : r=2*t+c) (hs : s=t+2*c) (hq : q=t-c)
    (hd : d=ell+h) (hh : h≤ell) (he : ell≤h+1) (hd0 : 1≤d)
    (hE : E≥2*c-1) (hV : v=t-E-d+2) (hv0 : 0≤v)
    (hp : 0≤P) (hp' : 2*P≤q+h) (hS : S≥s+1-d) (hL : L≥4*c-E) :
    S+L+1>v+P ∧ s-ell+1>v+P ∧ L>0 := by omega

theorem small_other_endpoint (t c q r s d ell h E v P S L H : Int)
    (ht : 1000≤t) (hc : t+80≤4*c) (hc' : c<t)
    (hr : r=2*t+c) (hs : s=t+2*c) (hq : q=t-c)
    (hd : d=ell+h) (hh : h≤ell) (he : ell≤h+1) (hd0 : 1≤d)
    (hE : E≥2*c-1) (hV : v=t-E-d+2) (hv0 : 0≤v)
    (hp : 0≤P) (hp' : 2*P≤q+h) (hS : S≥s+1-d) (hL : L≥4*c-E)
    (hH : H≥1-ell) (hsmall : H≤v+P-L+ell-1) :
    S+L+1>v+t-P ∧ r+1>v+t-P ∧ H+r+L+1>v+t-P ∧ S-H+1>v+t-P := by omega

theorem large_other_endpoint (t c q r s d ell h E F v P S H : Int)
    (ht : 1000≤t) (hc : t+80≤4*c) (hc' : c<t)
    (hr : r=2*t+c) (hs : s=t+2*c) (hq : q=t-c)
    (hd : d=ell+h) (hh : h≤ell) (he : ell≤h+1) (hd0 : 1≤d)
    (hE : E≥2*c-1) (hF : F≤t+1) (hV : v=t-E-d+2) (hv0 : 0≤v)
    (hp : 0≤P) (hp' : 2*P≤q+h) (hS : S≥s+1-d)
    (hlarge : H≥S+s-v-P+1) : H>F ∧ H>s ∧ H-S≥ell := by omega

theorem disjoint_budget (t c r s d E F v u S p x pp : Int)
    (ht : 1000≤t) (hc : t+80≤4*c) (hr : r=2*t+c) (hs : s=t+2*c)
    (hd : 1≤d) (hE : E≥2*c-1) (hv : v=t-E-d+2) (hu : u=t-F+1)
    (hpx : p=x+d) (hpp : pp≤r) (cases : (S=x ∧ pp=p) ∨ S=s)
    (hcover : S+s+r-pp-F+2≤v+u+t) : False := by omega

theorem other_gap_central (t c r s d E F H L u : Int)
    (ht : 1000≤t) (hc : t+80≤4*c) (hr : r=2*t+c) (hs : s=t+2*c)
    (hd : 1≤d) (hE : E≤t-d+2) (hF : 2*c-1≤F) (hFE : F≤E)
    (hH : H≥4*c) (hL : L=H-F) (hu : u=t-F+1) :
    L>0 ∧ s+L+1>u+t ∧ r+s+1>u+t := by omega

theorem positive_gap_impossible (t c q r s d ell h E v P H a b : Int)
    (ht : 1000≤t) (hc : t+80≤4*c) (hc' : c<t)
    (hr : r=2*t+c) (hs : s=t+2*c) (hq : q=t-c)
    (hd : d=ell+h) (hh : h≤ell) (he : ell≤h+1) (hd0 : 1≤d)
    (hE : E≥2*c-1) (hv : v=t-E-d+2) (hv0 : 0≤v)
    (hP : 0≤P) (hP' : 2*P≤q+h) (hH : H≥4*c)
    (hab : b=a+E) (hb : b≤s) (hpos : b≥H+c) :
    a>0 ∧ a≤H+c-1 ∧ s-ell+1>v+P ∧ r+a+1>v+P ∧
    H+r-ell+1>v+P ∧ a+s-H+1>v+P := by omega

end AsymmetricTwoGap58
