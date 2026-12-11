import Std

namespace CoinRectangles

def value (a b x y z : Int) : Int := x + a*y + b*z
def cost (x y z : Int) : Int := x+y+z

theorem divSplit (a b q r t u v : Int) (hb : b = a*q+r)
    (hr : t*r = a*u+v) : t*b = a*(t*q+u)+v := by
  grind

theorem normalized_unique (a x y X Y : Int) (ha : 0 < a)
    (hx : 0 <= x) (hxa : x < a) (hX : 0 <= X) (hXa : X < a)
    (he : x+a*y = X+a*Y) : x=X ∧ y=Y := by
  have hd : x-X = a*(Y-y) := by grind
  by_cases h : y=Y
  · subst Y
    omega
  · rcases Int.lt_or_gt_of_ne h with hlt | hgt
    · have h1 : 1 <= Y-y := by omega
      have hm := Int.mul_le_mul_of_nonneg_left h1 (by omega : 0 <= a)
      simp at hm
      omega
    · have h1 : Y-y <= -1 := by omega
      have hm := Int.mul_le_mul_of_nonneg_left h1 (by omega : 0 <= a)
      simp at hm
      omega

theorem forward_value (a b q r t u v x y z e : Int)
    (hb : b=a*q+r) (hr : t*r=a*u+v) :
    value a b (x-v+a*e) (y-t*q-u-e) (z+t) = value a b x y z := by
  unfold value
  have hh := divSplit a b q r t u v hb hr
  grind

theorem forward_cost (a q r t u v x y z e : Int)
    (hr : t*r=a*u+v) :
    cost (x-v+a*e) (y-t*q-u-e) (z+t) - cost x y z =
    (a-1)*e - (t*(q+r-1)-(a-1)*u) := by
  unfold cost
  grind

theorem backward_value (a b q r t u v x y z e : Int)
    (hb : b=a*q+r) (hr : t*r=a*u+v) :
    value a b (x+v-a*e) (y+t*q+u+e) (z-t) = value a b x y z := by
  unfold value
  have hh := divSplit a b q r t u v hb hr
  grind

theorem backward_cost (a q r t u v x y z e : Int)
    (hr : t*r=a*u+v) :
    cost (x+v-a*e) (y+t*q+u+e) (z-t) - cost x y z =
    (t*(q+r-1)-(a-1)*u) - (a-1)*e := by
  unfold cost
  grind

theorem positive_D (a b q r t u v : Int) (ha : 1<a) (hbgt : a<b)
    (ht : 0<t) (hv : 0<=v) (hb : b=a*q+r) (hr : t*r=a*u+v) :
    0 < t*(q+r-1)-(a-1)*u := by
  have he : a*(t*(q+r-1)-(a-1)*u) = t*(b-a)+(a-1)*v := by
    grind
  have hp := Int.mul_pos ht (by omega : 0 < b-a)
  have hn := Int.mul_nonneg (by omega : 0<=a-1) hv
  by_cases h : 0 < t*(q+r-1)-(a-1)*u
  · exact h
  · have h0 : t*(q+r-1)-(a-1)*u <= 0 := by omega
    have hm := Int.mul_le_mul_of_nonneg_left h0 (by omega : 0<=a)
    simp at hm
    omega

theorem forward_normalized (a x v : Int) (ha : 0<a)
    (hx : 0<=x) (hxa : x<a) (hv : 0<=v) (hva : v<a) :
    0 <= x-v+a*(if x<v then 1 else 0) ∧
    x-v+a*(if x<v then 1 else 0) < a := by
  split <;> simp_all <;> omega

theorem backward_normalized (a x v : Int) (ha : 0<a)
    (hx : 0<=x) (hxa : x<a) (hv : 0<=v) (hva : v<a) :
    0 <= x+v-a*(if a<=x+v then 1 else 0) ∧
    x+v-a*(if a<=x+v then 1 else 0) < a := by
  split <;> simp_all <;> omega

theorem forward_test (a x v D : Int) (ha : 1<a) (hD : 0<D) :
    ((a-1)*(if x<v then 1 else 0)-D <= 0) ↔ (v<=x ∨ a-1<=D) := by
  split <;> simp_all <;> omega

theorem backward_test (a x v D : Int) (ha : 1<a) (hD : 0<D) :
    (D-(a-1)*(if a<=x+v then 1 else 0) < 0) ↔ (a<=x+v ∧ D<a-1) := by
  split <;> simp_all <;> omega

theorem period_increment (a q r t u P g : Int) (h : P*r=a*g) :
    (t+P)*(q+r-1)-(a-1)*(u+g) =
    (t*(q+r-1)-(a-1)*u) + P*(q-1)+g := by
  grind

theorem forward_competitor_iff (a b q r t u v x y z : Int)
    (ha : 1<a) (hbgt : a<b) (hb : b=a*q+r) (hr : t*r=a*u+v)
    (ht : 0<t) (hx : 0<=x) (hxa : x<a) (hv : 0<=v) (hva : v<a)
    (hz : 0<=z) :
    (∃ X Y : Int, 0<=X ∧ X<a ∧ 0<=Y ∧
      value a b X Y (z+t) = value a b x y z ∧
      cost X Y (z+t) <= cost x y z) ↔
    (t*q+u+(if x<v then 1 else 0) <= y ∧
      (v<=x ∨ a-1<=t*(q+r-1)-(a-1)*u)) := by
  let e : Int := if x<v then 1 else 0
  let X0 := x-v+a*e
  let Y0 := y-t*q-u-e
  have hn : 0<=X0 ∧ X0<a := forward_normalized a x v (by omega) hx hxa hv hva
  have he : value a b X0 Y0 (z+t) = value a b x y z :=
    forward_value a b q r t u v x y z e hb hr
  have hc : cost X0 Y0 (z+t)-cost x y z = (a-1)*e-(t*(q+r-1)-(a-1)*u) :=
    forward_cost a q r t u v x y z e hr
  have hd := positive_D a b q r t u v ha hbgt ht hv hb hr
  have htest := forward_test a x v (t*(q+r-1)-(a-1)*u) ha hd
  constructor
  · rintro ⟨X,Y,hX,hXa,hY,hval,hcost⟩
    have he2 : X+a*Y=X0+a*Y0 := by
      unfold value at he hval
      omega
    obtain ⟨rfl,rfl⟩ := normalized_unique a X Y X0 Y0 (by omega) hX hXa hn.1 hn.2 he2
    constructor
    · dsimp [Y0,e] at hY
      omega
    · apply htest.mp
      change (a-1)*e-(t*(q+r-1)-(a-1)*u) <= 0
      omega
  · rintro ⟨hy,hcnd⟩
    refine ⟨X0,Y0,hn.1,hn.2,?_,he,?_⟩
    · dsimp [Y0,e]
      omega
    · have htest' := htest.mpr hcnd
      change (a-1)*e-(t*(q+r-1)-(a-1)*u) <= 0 at htest'
      omega

theorem backward_competitor_iff (a b q r t u v x y z : Int)
    (ha : 1<a) (hbgt : a<b) (hb : b=a*q+r) (hr : t*r=a*u+v)
    (ht : 0<t) (hx : 0<=x) (hxa : x<a) (hv : 0<=v) (hva : v<a)
    (hq : 0<=q) (hu : 0<=u) (hy : 0<=y) :
    (∃ X Y : Int, 0<=X ∧ X<a ∧ 0<=Y ∧ 0<=z-t ∧
      value a b X Y (z-t) = value a b x y z ∧
      cost X Y (z-t) < cost x y z) ↔
    (t<=z ∧ a<=x+v ∧ t*(q+r-1)-(a-1)*u<a-1) := by
  let e : Int := if a<=x+v then 1 else 0
  let X0 := x+v-a*e
  let Y0 := y+t*q+u+e
  have hn : 0<=X0 ∧ X0<a := backward_normalized a x v (by omega) hx hxa hv hva
  have he : value a b X0 Y0 (z-t) = value a b x y z :=
    backward_value a b q r t u v x y z e hb hr
  have hc : cost X0 Y0 (z-t)-cost x y z = (t*(q+r-1)-(a-1)*u)-(a-1)*e :=
    backward_cost a q r t u v x y z e hr
  have hd := positive_D a b q r t u v ha hbgt ht hv hb hr
  have htest := backward_test a x v (t*(q+r-1)-(a-1)*u) ha hd
  constructor
  · rintro ⟨X,Y,hX,hXa,hY,hzt,hval,hcost⟩
    have he2 : X+a*Y=X0+a*Y0 := by
      unfold value at he hval
      omega
    obtain ⟨rfl,rfl⟩ := normalized_unique a X Y X0 Y0 (by omega) hX hXa hn.1 hn.2 he2
    refine ⟨by omega,?_⟩
    apply htest.mp
    change (t*(q+r-1)-(a-1)*u)-(a-1)*e < 0
    omega
  · rintro ⟨hzt,hcnd⟩
    refine ⟨X0,Y0,hn.1,hn.2,?_,by omega,he,?_⟩
    · have h0 := Int.mul_nonneg (by omega : 0<=t) hq
      dsimp [Y0,e]
      split <;> omega
    · have htest' := htest.mpr hcnd
      change (t*(q+r-1)-(a-1)*u)-(a-1)*e < 0 at htest'
      omega

#print axioms forward_competitor_iff
#print axioms backward_competitor_iff
#print axioms period_increment
end CoinRectangles
