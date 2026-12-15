import Std

namespace WidthEightOdd138

theorem triangle_rounding_identity (d g j J k s m : Int)
    (hj : j = k * (s - m*d))
    (h : d*d*J - 2*s*k*g*d = g*g*(j-2*s*k)) :
    d*d*J = k*g*(2*s*d-(s+m*d)*g) := by
  subst j
  grind

theorem triangle_resultant (r d g m U s t v : Int) (hs : s*s = 1) :
    d*d*(r+d)*(U*(s-m*g)^2-v) -
      (r+g)*(U*(s-m*d)-t)*g*(2*s*d-(s+m*d)*g) =
    U*(d-g)*(d*d*g*g*m*m-2*s*d*d*g*m+d*d+d*g-g*g+r*(d-g)) +
      t*(r+g)*g*(2*s*d-(s+m*d)*g)-v*d*d*(r+d) := by
  grind

theorem square_transfer (r x m B s t D j : Int)
    (hs : s*s = 1) (hj : j*(r+x) = B*(s-m*x)^2-t*D) :
    2*B*s*m*x = B*m*m*x*x-j*(r+x)+B-t*D := by
  grind

theorem three_CCA (L E M target A C1 C2 : Int)
    (hE : 0 <= E) (hM : M < 3*L-10*E)
    (ht : 2*L-E <= target) (htM : target <= M)
    (_ha : -E <= A) (ha' : A <= E)
    (hc1 : 2*L-E <= C1) (hc2 : 2*L-E <= C2)
    (h1 : C1 <= M) (h2 : C2 <= M) :
    target ≠ C1+C2-A ∧ target ≠ C1+A-C2 ∧ target ≠ C2+A-C1 := by
  omega

theorem three_AAB (L E target A1 A2 B : Int)
    (hL : 4*E < L) (_hE : 0 <= E) (ht : 2*L-E <= target)
    (ha1 : -E <= A1) (ha1' : A1 <= E)
    (_ha2 : -E <= A2) (ha2' : A2 <= E) (hb : 0 <= B) :
    target ≠ A1+A2-B := by omega

theorem three_CCB (L E M target B C1 C2 : Int)
    (ht : 2*L-E <= target) (htM : target <= M)
    (hc1 : 2*L-E <= C1) (hc2 : 2*L-E <= C2)
    (h1 : C1 <= M) (h2 : C2 <= M)
    (h : target = C1+C2-B ∨ target = C1+B-C2 ∨ target = C2+B-C1) :
    4*L-M-2*E <= B := by omega

#print axioms triangle_rounding_identity
#print axioms triangle_resultant
#print axioms square_transfer
#print axioms three_CCA
#print axioms three_AAB
#print axioms three_CCB

end WidthEightOdd138
