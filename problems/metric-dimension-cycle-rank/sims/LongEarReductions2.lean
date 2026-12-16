import Std

namespace LongEarReductions2

-- All declarations below are scalar cores; graph metric identities are in prose.
theorem proxy_bound (L D a b : Int) (hD : 1<=D) (_ha : 1 <= a) (_hb : 1 <= b)
    (haa : 2*a <= L-D) (hbb : 2*b <= L-D) (hs : L-D < 2*(a+b)) :
    L-a-b < D+a+b ∧ 0 < L-a-b := by omega

theorem proxy_depth_any (L D a A e : Int) (h : L-D=2*A+e)
    (he : 0<=e ∧ e<=1) (ha : 1<=a ∧ a<=A) : L-D < 2*(a+A) := by omega

theorem central_old_offset (a b k L U V delta : Int)
    (ha : 1<=a) (hb : 1<=b) (h1 : delta=k-2*a-U)
    (h2 : delta=L-k-2*b-V) : delta < min (k-U) (L-k-V) := by omega

theorem off_plateau (L D a b i k : Int)
    (ha : 2*a<=L-D) (_hb : 1<=b) (hs : L-D<2*(a+b))
    (hk : k>=a) (hi : i<a) (heq : 2*(k+i)=2*a+L-D-2*b) :
    k>=i ∧ L-D-k>=i ∧ k-2*a+i<0 := by omega

-- The circle comparison and exit-threshold equations for stretching.
theorem old_pair_shift (a b t : Int) : (a+t)-(b+t)=a-b := by omega

theorem left_wrap_interior_impossible (D t k delta L x y Delta : Int)
    (ht : 1<=t) (hk : 0<=k) (hd : Delta<=D)
    (h1 : delta=x+y-L-Delta) (h2 : delta=x+y-(L+D+2*t)-2*k) : False := by omega

theorem between_wrap_positive_impossible (D t L x y Delta delta : Int)
    (hd : -D<=Delta) (hy : y<L+t)
    (h1 : delta=x+y-L-Delta) (h2 : delta=L+D+2*t-(y-x)) : False := by omega

theorem between_wrap_negative_impossible (D t L x y Delta delta : Int)
    (hd : Delta<=D) (hx : -t<x)
    (h1 : delta=x+y-L-Delta) (h2 : delta=-(L+D+2*t-(y-x))) : False := by omega

theorem threshold_pair (k x y tau delta : Int)
    (h1 : 2*k-x-y=delta) (h2 : x+y-2*tau=delta) : k+tau=x+y := by omega

theorem old_shadow_left (L D t y k : Int)
    (hy : -t<y) (hk : k<=L) (h : 2*k>=2*y+L+D+2*t) :
    L-D>=2 ∧ 2*(k-1)>=L+D := by omega

theorem old_shadow_right (L D t x k : Int)
    (hx : x<L+t) (hk : 0<=k) (h : 2*(x-k)>=L+D+2*t) :
    L-D>=2 ∧ 2*(L-1-k)>=L+D := by omega

theorem mixed_wrong_exit (x L U V t : Int)
    (hx : x<L+t) (hUV : U<=L+V) (ht : 1<=t) :
    x-L-V < min (x-U) (L-x-V)+2*t := by omega

theorem mixed_left_side (x L U V t k : Int)
    (ht : 1<=t) (hk : 0<=k)
    (h : min (x-U) (L-x-V)+2*t<=x-2*k-U) : L-x-V < x-U := by omega

theorem mixed_affine_shift (x k L D U V t : Int)
    (_ht : 1<=t) (hk : 0<=k) (hx : x<L+t)
    (hD : D<=L) (hVU : V-U<=D)
    (h : L-x-V+2*t<=x-2*k-U)
    (hdir : 2*(x-k)<=L+D+2*t) :
    0<=x-t ∧ x-t<L ∧ k<=x-t ∧ 2*(x-t-k)<=L+D := by omega

theorem mixed_threshold_after_shift (x k L U t A B dz : Int)
    (hk : 0<=k) (htri : dz<=U+A)
    (heq : L-x+B-dz=x-2*k-U-2*t) : L+B-A<=2*(x-t) := by omega

theorem mixed_old_collision_shift (x k U t delta oldA : Int)
    (h1 : delta=x-2*k-U-t) (h2 : oldA=delta-t) :
    x-t-2*k-U=delta ∧ oldA+t=delta := by omega

end LongEarReductions2

#print axioms LongEarReductions2.proxy_bound
#print axioms LongEarReductions2.proxy_depth_any
#print axioms LongEarReductions2.central_old_offset
#print axioms LongEarReductions2.off_plateau
#print axioms LongEarReductions2.old_pair_shift
#print axioms LongEarReductions2.left_wrap_interior_impossible
#print axioms LongEarReductions2.between_wrap_positive_impossible
#print axioms LongEarReductions2.between_wrap_negative_impossible
#print axioms LongEarReductions2.threshold_pair
#print axioms LongEarReductions2.old_shadow_left
#print axioms LongEarReductions2.old_shadow_right
#print axioms LongEarReductions2.mixed_wrong_exit
#print axioms LongEarReductions2.mixed_left_side
#print axioms LongEarReductions2.mixed_affine_shift
#print axioms LongEarReductions2.mixed_threshold_after_shift
#print axioms LongEarReductions2.mixed_old_collision_shift
