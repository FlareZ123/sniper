import Std

namespace GapEven86

def S (a : Int → Int) (s n : Int) : Int := a n+a (n-s)
def d (a : Int → Int) (n : Int) : Int := a (n+1)-a n

theorem anchor_step (a : Int → Int) (s n : Int) :
    S a s (n+1)-S a s n=d a n+d a (n-s) := by
  unfold S d
  rw [show n+1-s=n-s+1 by omega]
  omega

theorem anchor_margin (a : Int → Int) (s v p : Int)
    (hp : p=S a s v) (ha : a p=v)
    (hstep : a p-a v<=p-v) (hlag : a v-a (v-s)<=s) :
    4*v-s<=3*p := by
  unfold S at hp
  omega

theorem prefix_margin (x v p s : Int)
    (hp : 4*v-s<=3*p) (h : p<=x+1) : 4*v<=3*x+s+3 := by omega

theorem window_fit (s R i k u v : Int)
    (hR : R=4*s+12) (_hs : 0<=s)
    (hi : 0<=i ∧ i<=1) (hk : -R<=k ∧ k<=R)
    (hu : i+k=2*u+v) (hv : 0<=v ∧ v<=1) :
    -R<=u-2*s-4 ∧ u+s+3<=R := by omega

theorem first_failure_margins (s R T D m c B p : Int)
    (_hs : 0<=s) (hR : R=4*s+12) (hT : T=R+2*s+10) (hD : D=s+4)
    (hm : 100*(R+s+10)<=m) (hp : 4*m-s<=3*p)
    (hc1 : 2*T-R-2<=2*c) (hc2 : 2*c<=m+R+2)
    (hB : c+1<=B ∧ 2*B<=3*c+s+3) :
    m+R<p ∧ s+1<=c-D ∧ c+D<=m ∧ s+1<=B ∧ B+s+3<m := by omega

/-- The first inverse is exact even at a length-two midpoint. -/
theorem local_midpoint (a : Int → Int) (s c B j P x z : Int)
    (hB : B=S a s c) (hP : P=S a s (c+j)-B)
    (hz : a (S a s (c+j)+1)=c+j+z) (hx : x=P+1) :
    a (B+x)-c=j+z := by
  have he : B+x=S a s (c+j)+1 := by omega
  rw [he,hz]
  omega

theorem local_anchor (a : Int → Int) (s c B j P : Int)
    (hP : P=S a s (c+j)-B) (ha : a (S a s (c+j))=c+j) :
    a (B+P)-c=j := by
  have he : B+P=S a s (c+j) := by omega
  rw [he,ha];omega

theorem second_inverse (a : Int → Int) (s c B j : Int) :
    S a s (B+j)-2*c = (a (B+j)-c)+(a (B+(j-s))-c) := by
  unfold S
  rw [show B+j-s=B+(j-s) by omega]
  omega

theorem second_inverse_bound (a : Int → Int) (s c B : Int)
    (ha : a B=c) (hlag : 0<=a B-a (B-s) ∧ a B-a (B-s)<=s) :
    -s<=S a s B-2*c ∧ S a s B-2*c<=0 := by
  unfold S
  omega

theorem child_bit (a : Int → Int) (s n i : Int) :
    d a (2*n+i) = (a (2*n+i+1)-S a s n)-(a (2*n+i)-S a s n) := by
  unfold d
  omega

theorem child_anchor (a : Int → Int) (s n i u v : Int)
    (h : i-s=2*u+v) :
    S a s (2*n+i) =
       (S a s n+(a (2*n+i)-S a s n))+
       (S a s (n+u)+(a (2*(n+u)+v)-S a s (n+u))) := by
  unfold S
  have he : 2*n+i-s=2*(n+u)+v := by omega
  rw [he]
  omega

#print axioms anchor_step
#print axioms anchor_margin
#print axioms prefix_margin
#print axioms window_fit
#print axioms first_failure_margins
#print axioms local_midpoint
#print axioms local_anchor
#print axioms second_inverse
#print axioms second_inverse_bound
#print axioms child_bit
#print axioms child_anchor

end GapEven86
