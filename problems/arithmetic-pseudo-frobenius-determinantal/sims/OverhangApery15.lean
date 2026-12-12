import Std
namespace OverhangApery15

theorem overhangOneCount (t K A n : Nat) (hK : K≤t+1) (hA : K≤A) (hn : n=1+(t+1-K)+(A-1)) : n≥t+1 := by omega

theorem overhangTwoCount (t K A n : Nat) (hK : K+1≤t+2) (hA : K≤A) (hpos : 0<K) (hn : n=1+(t+2-(K+1))+(A-1)) : n≥t+1 := by omega

theorem shortWrapOverlap (k d1 d2 dL dPrev C : Int) (h1 : d1=k) (h2 : d2=2*k) (hL : d1+dL=C) (hP : d2+dPrev=C) : dL=dPrev+k := by omega

theorem shortMonotoneWrap (a p q d C B : Int) (ha : a≤p) (hp : p≤q) (hd : 0<d) (hC : C=a+q) (hD : 2*d=C+B) : d≠p+q+B ∧ d≠2*q+B := by omega

theorem descendingFour (a u r p q C : Int) (hu : u<a) (hpu : p≤u) (hpr : p≤r) (hC : C=p+u) (hR : C=r+min u r) (hq : C=a+q) : q<p ∧ p≤r ∧ r≤u := by omega

theorem profileF (a b r p q : Int) (h1 : a≤b) (h2 : b≤2*a) (h3 : r<b) (h4 : p=2*r-b) (h5 : q=2*r-a) : p<r ∧ q<a+b ∧ r+b>q := by omega

theorem shortDescendingWrap (a r p q d C B : Int) (ha : 0<a) (hp : p≤r) (hq : q=p+r-a) (hd : d=a-r) (hC : C=p+r) (hD : 2*d=C+B) : a≠2*q+B := by omega

theorem monotoneWrapOne (a b c r p q C B : Int) (hab : a≤b) (hC : C=a+q) (h2 : C=b+p) (h3 : C=c+r) (h4 : a=r+q+B) (h5 : C+B≥1) : r<2*a ∧ p<c+a ∧ q<c+a := by omega

theorem monotoneWrapTwo (a b p q C B : Int) (hC : C=a+q) (h2 : C=b+p) (h3 : a=2*p+B ∨ b=p+q+B) (h4 : C+B≥1) : p<a+b ∧ q<2*b := by omega

theorem saturatedProfile (a b c d u r p q C : Int) (hb : b=2*a) (hp : p=3*a) (_hbc : b≤c) (hr : r≥b+a) (hrp : r≤p) (hdu : d≤u) (_hud : c≤d) (hur : u≤r) (hdm : d=2*a ∨ d=3*a) (hC : C=b+p) (h1 : C=a+q) (h2 : C=c+r) (h3 : C=d+u) : r=3*a ∧ c=2*a ∧ q=4*a ∧ u=3*a ∧ d=2*a := by omega

theorem frontierContradiction (P : Nat) (hP : 3≤P) : P+2<2*P+1 := by omega

theorem actualWrapBounds (a b c d u r p q C B : Int) (_hu : u≥2*a) (_hr : r≥b+a) (hp : p≥c+a) (hp2 : p≥2*b) (hq : q≥d+a) (h1 : C=a+q) (h2 : C=b+p) (h3 : C=c+r) (h4 : C=d+u) (hB : C+B≥1) : u+q+B>C-1-q ∧ r+p+B>C-1-q ∧ r+q+B>C-1-p ∧ 2*p+B>C-1-p ∧ p+q+B>C-1-r ∧ 2*q+B>C-1-u := by omega

#print axioms overhangOneCount
#print axioms overhangTwoCount
#print axioms shortWrapOverlap
#print axioms shortMonotoneWrap
#print axioms descendingFour
#print axioms profileF
#print axioms shortDescendingWrap
#print axioms monotoneWrapOne
#print axioms monotoneWrapTwo
#print axioms saturatedProfile
#print axioms frontierContradiction
#print axioms actualWrapBounds
end OverhangApery15
