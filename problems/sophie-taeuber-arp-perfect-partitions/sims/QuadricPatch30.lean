import Std

namespace QuadricPatch30

def Q (x y t : Int) : Int := 2*x*y-t*t

def B (x y t u v w : Int) : Int := y*u+x*v-t*w

theorem polarization (x y t u v w : Int) :
    Q (x+u) (y+v) (t+w) = Q x y t + 2*B x y t u v w + Q u v w := by
  unfold Q B
  grind

theorem equalArea (x y t u v w : Int)
    (h : Q (x+u) (y+v) (t+w) = Q x y t) :
    2*B x y t u v w = -Q u v w := by
  have h' := polarization x y t u v w
  omega

-- Cramer's identity for the first coordinate of the gradient.
theorem cramerFirst (a b c d e f g h i X Y Z : Int) :
    (a*X+b*Y+c*Z)*(e*i-f*h) -
      (d*X+e*Y+f*Z)*(b*i-c*h) +
      (g*X+h*Y+i*Z)*(b*f-c*e) =
    X*(a*(e*i-f*h)-d*(b*i-c*h)+g*(b*f-c*e)) := by
  grind

-- Cross-product identities with the gradient (y,x,-t).
theorem crossFirst (x y t u v w a b c : Int) :
    x*(u*b-v*a)+t*(w*a-u*c) =
      u*B x y t a b c-a*B x y t u v w := by
  unfold B
  grind

theorem crossSecond (x y t u v w a b c : Int) :
    -t*(v*c-w*b)-y*(u*b-v*a) =
      v*B x y t a b c-b*B x y t u v w := by
  unfold B
  grind

theorem crossThird (x y t u v w a b c : Int) :
    y*(w*a-u*c)-x*(v*c-w*b) =
      w*B x y t a b c-c*B x y t u v w := by
  unfold B
  grind

-- Restriction of the Lorentz form to a two-dimensional difference plane.
theorem restrictForm (u v w a b c j k : Int) :
    Q (j*u+k*a) (j*v+k*b) (j*w+k*c) =
      j*j*Q u v w + 2*j*k*B u v w a b c + k*k*Q a b c := by
  unfold Q B
  grind

-- Complete the square in the positive definite plane conic.
theorem normIdentity (a b c l i j : Int) :
    let delta := 4*a*c-b*b
    let U := 2*a*i+b*j-l*a
    let E := l*a*(b-2*c)
    let V := delta*j+E
    V*V+delta*U*U-(delta*l*l*a*a+E*E) =
      4*a*delta*(a*i*i+b*i*j+c*j*j-l*(a*i+c*j)) := by
  dsimp
  grind

theorem normPositive (a delta l E : Int) (ha : 0 < a) (hd : 0 < delta)
    (hl : l ≠ 0) : 0 < delta*l*l*a*a+E*E := by
  have hll : 0 < l*l := by
    rcases Int.lt_trichotomy l 0 with hn | hz | hp
    · exact Int.mul_pos_of_neg_of_neg hn hn
    · exact False.elim (hl hz)
    · exact Int.mul_pos hp hp
  have haa : 0 < a*a := Int.mul_pos ha ha
  have h1 := Int.mul_pos hd hll
  have h2 := Int.mul_pos h1 haa
  have h3 : 0 <= E*E := by simpa [Int.pow_succ] using Int.sq_nonneg E
  grind

theorem normInjective (a b delta l E i j i' j' : Int)
    (ha : 0 < a) (hd : 0 < delta)
    (hU : 2*a*i+b*j-l*a = 2*a*i'+b*j'-l*a)
    (hV : delta*j+E = delta*j'+E) : i=i' /\ j=j' := by
  have hd0 : delta ≠ 0 := by omega
  have h2a : 2*a ≠ 0 := by omega
  have hj : delta*j=delta*j' := by omega
  have hj' : j=j' := Int.eq_of_mul_eq_mul_left hd0 hj
  have hi : (2*a)*i=(2*a)*i' := by rw [hj'] at hU; omega
  exact ⟨Int.eq_of_mul_eq_mul_left h2a hi, hj'⟩

-- A dual timelike normal excludes any nonzero causal direction in its plane.
-- This is the exact discriminant after eliminating w when nt ≠ 0.
theorem dualIdentity (nx ny nt u v : Int) :
    (nx*u+ny*v)*(nx*u+ny*v)-2*nt*nt*u*v =
    (nx*u-ny*v)*(nx*u-ny*v)+2*(2*nx*ny-nt*nt)*u*v := by
  grind

#print axioms polarization
#print axioms equalArea
#print axioms cramerFirst
#print axioms crossFirst
#print axioms crossSecond
#print axioms crossThird
#print axioms restrictForm
#print axioms normIdentity
#print axioms normPositive
#print axioms normInjective
#print axioms dualIdentity
end QuadricPatch30
