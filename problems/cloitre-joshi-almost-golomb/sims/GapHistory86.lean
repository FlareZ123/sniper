import Std

namespace GapHistory86

theorem window_fit (s H R i k u v : Int)
    (hR : R=4*s+4*H+12) (_hs : 0<=s) (_hH : 0<=H)
    (hi : 0<=i ∧ i<=1) (hk : -R<=k ∧ k<=R)
    (hu : i+k=2*u+v) (hv : 0<=v ∧ v<=1) :
    -R<=u-2*s-2*H-4 ∧ u+s+H+3<=R := by omega

theorem feature_fit (s H D j t e : Int)
    (hD : D=s+H+4) (_hs : 0<=s) (_hH : 0<=H)
    (hj : -D<=j ∧ j<D) (ht : 1<=t ∧ t<=H)
    (he : e=0 ∨ e=s) :
    -2*s-2*H-4<=j-t-e ∧ j-t-e<=s+H+3 := by omega

theorem second_feature_fit (s H j t e : Int)
    (_hs : 0<=s) (_hH : 0<=H) (hj : 0<=j ∧ j<s+3)
    (ht : 1<=t ∧ t<=H) (he : e=0 ∨ e=s) :
    -s-H<=j-t-e ∧ j-t-e+1<=s+3 := by omega

theorem feature_bit (a : Int → Int) (B c j : Int) :
    (a (B+(j+1))-c)-(a (B+j)-c)=a (B+j+1)-a (B+j) := by
  rw [show B+(j+1)=B+j+1 by omega]
  omega

theorem first_failure_margins (s H R T D m c B p : Int)
    (_hs : 0<=s) (_hH : 0<=H)
    (hR : R=4*s+4*H+12) (hT : T=R+2*s+2*H+10) (hD : D=s+H+4)
    (hm : 100*(R+s+H+10)<=m) (hp : 4*m-s<=3*p)
    (hc1 : 2*T-R-2<=2*c) (hc2 : 2*c<=m+R+2)
    (hB : c+1<=B ∧ 2*B<=3*c+s+3) :
    m+R<p ∧ s+1<=c-D ∧ c+D<=m ∧ 0<=c-D-s-H ∧ s+1<=B ∧ B+s+3<m := by omega

#print axioms window_fit
#print axioms feature_fit
#print axioms second_feature_fit
#print axioms feature_bit
#print axioms first_failure_margins
end GapHistory86
