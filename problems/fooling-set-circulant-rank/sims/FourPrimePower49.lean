import Std.Tactic

namespace Agent49FourPower

def target (P q : Int) : Int := min (P + 4*q - 1) (4*P + q - 1)

theorem liftA (P q h D : Int) (hd : h - 1 <= D) :
    target P q <= P-h+4*q+D := by
  unfold target
  omega

theorem liftAextra (P q h D : Int) (hh : 3 <= h) (hd : 0 <= D) :
    target P q <= P+h+4*q-3+D := by
  unfold target
  omega

theorem liftB (P q h D : Int)
    (hh : 3 <= h) (hp : 3*h <= P) (hd : 0 <= D)
    (h3 : q = 3 -> 5*h <= P)
    (h5 : q = 5 -> 8*h-12 <= 3*D)
    (h7 : q = 7 -> 12*h-18 <= 3*D)
    (hlarge : 11 <= q -> 20*h-30 <= 3*D)
    (hq : q = 3 ∨ q = 5 ∨ q = 7 ∨ 11 <= q) :
    target P q <= 4*(P-h)+q+3+D-(if q = 3 then 1 else 0) := by
  unfold target
  rcases hq with hq | hq | hq | hq
  · have := h3 hq
    omega
  · have := h5 hq
    omega
  · have := h7 hq
    omega
  · have := hlarge hq
    omega

theorem liftC (P q h D : Int)
    (hh : 3 <= h) (hp : 3*h <= P) (hd : 0 <= D)
    (h3 : q = 3 -> 5*h <= P)
    (h5 : q = 5 -> 8*h-12 <= 3*D)
    (h7 : q = 7 -> 12*h-18 <= 3*D)
    (hlarge : 11 <= q -> 20*h-30 <= 3*D)
    (hq : q = 3 ∨ q = 5 ∨ q = 7 ∨ 11 <= q)
    (_hsep : P+2 <= q ∨ q+2 <= P) :
    target P q <= 2*(P-h)+3*(q-1)+1+D := by
  unfold target
  rcases hq with hq | hq | hq | hq
  · have := h3 hq
    omega
  · have := h5 hq
    omega
  · have := h7 hq
    omega
  · have := hlarge hq
    omega

theorem liftD (P q h D : Int)
    (hh : 3 <= h) (hp : 3*h <= P) (hd : 0 <= D)
    (h3 : q = 3 -> 5*h <= P)
    (h5 : q = 5 -> 8*h-12 <= 3*D)
    (h7 : q = 7 -> 12*h-18 <= 3*D)
    (hlarge : 11 <= q -> 20*h-30 <= 3*D)
    (hq : q = 3 ∨ q = 5 ∨ q = 7 ∨ 11 <= q)
    (_hsep : P+2 <= q ∨ q+2 <= P) :
    target P q <= 3*(P-h)+2*(q-1)+1+D := by
  unfold target
  rcases hq with hq | hq | hq | hq
  · have := h3 hq
    omega
  · have := h5 hq
    omega
  · have := h7 hq
    omega
  · have := hlarge hq
    omega

theorem noMixed23 (U V m : Int) (hm : 1 <= m)
    (hsep : U+2 <= V ∨ V+2 <= U)
    (hclose : U=V+2 -> 2 <= m) :
    target U V <= 2*(U-1)+3*(V-1)+m := by
  unfold target
  omega

theorem noMixed14 (U V extra means : Int) (he : 2 <= extra) (hm : 1 <= means)
    (hsep : U+2 <= V ∨ V+2 <= U)
    (hsmall : extra < 4 -> V+2 <= U -> 3 <= means) :
    target U V <= U-1+4*(V-1)+extra+means := by
  unfold target
  omega

#print axioms liftA
#print axioms liftAextra
#print axioms liftB
#print axioms liftC
#print axioms liftD
#print axioms noMixed23
#print axioms noMixed14
end Agent49FourPower
