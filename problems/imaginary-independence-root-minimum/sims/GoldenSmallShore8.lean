import Std

namespace GoldenSmallShore8

/-- Integer coefficients of the residue in basis 1,x,x^2,x^3. -/
structure R where
  a : Int
  b : Int
  c : Int
  d : Int
  deriving DecidableEq, Repr

def zero : R := ⟨0,0,0,0⟩
def plus (u v : R) : R := ⟨u.a+v.a,u.b+v.b,u.c+v.c,u.d+v.d⟩
def scale (k : Int) (u : R) : R := ⟨k*u.a,k*u.b,k*u.c,k*u.d⟩
def X (u : R) : R := ⟨-u.d,u.a,u.b-3*u.d,u.c⟩
def Y (u : R) : R := plus u (X u)

/-- The actual multiplication-by-x recurrence obeys the required quartic. -/
theorem quartic_action (u : R) :
    plus (plus (X (X (X (X u)))) (scale 3 (X (X u)))) u = zero := by
  cases u
  simp [plus, X, scale, zero]
  omega

/-- Multiplication by x is additive, hence the recurrence is linear. -/
theorem X_add (u v : R) : X (plus u v) = plus (X u) (X v) := by
  cases u; cases v
  simp [X, plus]
  omega

/-- Twice the remainder's coefficients in 1,sqrt(5),i,i*sqrt(5)
    after substituting z=i*(sqrt(5)-1)/2. -/
def twiceEmbedding (u : R) : R := ⟨2*u.a-3*u.c,u.c,-u.b+4*u.d,u.b-2*u.d⟩

/-- The integer coefficient map has trivial kernel.  Its intended real/imaginary
    interpretation uses the irrationality of sqrt(5), proved in the manuscript. -/
theorem embedding_zero (u : R) (h : twiceEmbedding u = zero) : u = zero := by
  cases u with
  | mk a b c d =>
    simp [twiceEmbedding, zero] at h ⊢
    omega

/-- Uniform rooted allocation for every four-mark graph. The 15 arguments
    are clique contributions indexed by nonempty subsets; absent cliques have
    value zero. No assumptions on their sign are needed.  The four local upper
    bounds must be justified by the common-link computation. -/
theorem rootedFour
    (a b c d ab ac ad bc bd cd abc abd acd bcd abcd target U V W T : Int)
    (eq : target = a+b+c+d+ab+ac+ad+bc+bd+cd+abc+abd+acd+bcd+abcd)
    (ha : 12*a+6*(ab+ac+ad)+4*(abc+abd+acd)+3*abcd ≤ U)
    (hb : 12*b+6*(ab+bc+bd)+4*(abc+abd+bcd)+3*abcd ≤ V)
    (hc : 12*c+6*(ac+bc+cd)+4*(abc+acd+bcd)+3*abcd ≤ W)
    (hd : 12*d+6*(ad+bd+cd)+4*(abd+acd+bcd)+3*abcd ≤ T) :
    12*target ≤ U+V+W+T := by omega

/-- Corresponding allocation for any three-mark graph. -/
theorem rootedThree (a b c ab ac bc abc target U V W : Int)
    (eq : target = a+b+c+ab+ac+bc+abc)
    (ha : 6*a+3*(ab+ac)+2*abc ≤ U)
    (hb : 6*b+3*(ab+bc)+2*abc ≤ V)
    (hc : 6*c+3*(ac+bc)+2*abc ≤ W) :
    6*target ≤ U+V+W := by omega

#print axioms quartic_action
#print axioms X_add
#print axioms embedding_zero
#print axioms rootedFour
#print axioms rootedThree

end GoldenSmallShore8
