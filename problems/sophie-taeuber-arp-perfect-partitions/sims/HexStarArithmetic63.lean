import Lean
import Std

set_option maxHeartbeats 0
set_option maxRecDepth 10000
namespace HexStarArithmetic63

-- A shared radial side x gives an exact multiple of 2*x for the
-- difference of the two adjusted areas K+t^2.
theorem radial_difference (x y z t u K L : Int)
    (hK : K = 2*x*y-t*t) (hL : L = 2*x*z-u*u) :
    K+t*t-(L+u*u)=2*x*(y-z) := by grind

-- Equal adjusted areas of two tiles with sufficiently large positive
-- clips force the clips to agree, even when K,L are not equal.
theorem equal_product_clip (t u K L A D : Int)
    (ht : 0<t) (hu : 0<u) (hK : A≤K ∧ K≤A+D) (hL : A≤L ∧ L≤A+D)
    (h : K+t*t=L+u*u) : t=u ∨ 2*t+1≤D ∨ 2*u+1≤D := by
  by_cases he : t=u
  · exact Or.inl he
  · right
    by_cases hlt : t<u
    · left
      have h1 : t+1≤u := by omega
      have h2 : (t+1)*(t+1)≤u*u := Int.mul_le_mul h1 h1 (by omega) (by omega)
      grind
    · right
      have h1 : u+1≤t := by omega
      have h2 : (u+1)*(u+1)≤t*t := Int.mul_le_mul h1 h1 (by omega) (by omega)
      grind

-- Two distinct pentagons sharing their acute radial side cannot have
-- the same other radial length unless one clip is very small.
theorem radial_gap (x y z t u K L A D m W : Int)
    (hx : 0<x) (ht : 0<t) (hu : 0<u)
    (hK : A≤K ∧ K≤A+D) (hL : A≤L ∧ L≤A+D)
    (htb : m≤t*t ∧ t*t≤m+W) (hub : m≤u*u ∧ u*u≤m+W)
    (hKt : K=2*x*y-t*t) (hLu : L=2*x*z-u*u)
    (hnt : D<2*t+1) (hnu : D<2*u+1)
    (hnc : ¬(y=z ∧ t=u)) : 2*x≤D+W := by
  have hyz : y≠z := by
    intro h
    have heq : K+t*t=L+u*u := by grind
    rcases equal_product_clip t u K L A D ht hu hK hL heq with he|hs|hs
    · exact hnc ⟨h,he⟩
    · omega
    · omega
  have hd := radial_difference x y z t u K L hKt hLu
  have hh : 0≤2*x := by omega
  by_cases h : y>z
  · have h1 : 1≤y-z := by omega
    have hm := Int.mul_le_mul_of_nonneg_left h1 hh
    grind
  · have h1 : y-z≤-1 := by omega
    have hm := Int.mul_le_mul_of_nonneg_left h1 hh
    grind

-- Central tile in a consecutive triple at a six-way all-acute star.
-- The three pentagons have clips a,b,c; radials are w,x,y,z in cyclic
-- order. If clips are not tiny and consecutive shapes are distinct,
-- their squared-clip spread W must satisfy (D+W)^2 >= 2(A+b^2).
theorem triple_clip_spread (w x y z a b c K0 K1 K2 A D m W : Int)
    (hx : 0<x) (hy : 0<y) (ha : 0<a) (hb : 0<b) (hc : 0<c)
    (h0 : A≤K0 ∧ K0≤A+D) (h1 : A≤K1 ∧ K1≤A+D) (h2 : A≤K2 ∧ K2≤A+D)
    (haW : m≤a*a ∧ a*a≤m+W) (hbW : m≤b*b ∧ b*b≤m+W)
    (hcW : m≤c*c ∧ c*c≤m+W)
    (hK0 : K0=2*w*x-a*a) (hK1 : K1=2*x*y-b*b) (hK2 : K2=2*y*z-c*c)
    (haD : D<2*a+1) (hbD : D<2*b+1) (hcD : D<2*c+1)
    (hd01 : ¬(w=y ∧ a=b)) (hd12 : ¬(x=z ∧ b=c)) :
    2*(A+b*b)≤(D+W)*(D+W) := by
  have hK0' : K0=2*x*w-a*a := by grind
  have hK1' : K1=2*y*x-b*b := by grind
  have hxb := radial_gap x w y a b K0 K1 A D m W hx ha hb h0 h1 haW hbW hK0' hK1 haD hbD hd01
  have hyb := radial_gap y x z b c K1 K2 A D m W hy hb hc h1 h2 hbW hcW hK1' hK2 hbD hcD hd12
  have hmul := Int.mul_le_mul hxb hyb (by omega : 0≤2*y) (by omega : 0≤D+W)
  grind

-- At most three radial edges can be small in the precise sense that
-- every consecutive pair of edge gaps must have product >=2*A.
theorem pair_gap_product (x y K t A d e : Int)
    (hx : 0<x) (hy : 0<y) (hK : K=2*x*y-t*t) (hA : A≤K)
    (hd : 2*x≤d) (he : 2*y≤e) : 2*(A+t*t)≤d*e := by
  have hm := Int.mul_le_mul hd he (by omega : 0≤2*y) (by omega : 0≤d)
  grind

#print axioms radial_difference
#print axioms equal_product_clip
#print axioms radial_gap
#print axioms triple_clip_spread
#print axioms pair_gap_product
end HexStarArithmetic63
