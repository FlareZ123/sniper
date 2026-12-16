import Std

namespace AntipodalP4Transport93

def tri (a b c : Int) : Int := (a-b)*(b-c)*(c-a)
def dbl (a b : Int) : Int := (a-b)*(a-b)

-- Four vectors (1,y,y^2) in rank three; the last factor is a double.
theorem triangle_double_transport (a b c u w : Int) :
  tri a b c * dbl u w - tri a b u * dbl c w +
  tri a c u * dbl b w - tri b c u * dbl a w = 0 := by
  unfold tri dbl
  grind

-- The rank-three identity holds with any quadratic linear functional.
theorem triangle_quadratic_transport (a b c u A B C : Int) :
  tri a b c * (A+B*u+C*u*u) - tri a b u * (A+B*c+C*c*c) +
  tri a c u * (A+B*b+C*b*b) - tri b c u * (A+B*a+C*a*a) = 0 := by
  unfold tri
  grind

-- Traceless 2 by 2 matrix, encoded by three entries.
structure Mat where
  a : Int
  b : Int
  c : Int
  d : Int
  deriving DecidableEq

def trless (a b c : Int) : Mat := ⟨a,b,c,-a⟩
def mul (A B : Mat) : Mat :=
  ⟨A.a*B.a+A.b*B.c,A.a*B.b+A.b*B.d,
   A.c*B.a+A.d*B.c,A.c*B.b+A.d*B.d⟩
def add (A B : Mat) : Mat := ⟨A.a+B.a,A.b+B.b,A.c+B.c,A.d+B.d⟩
def sub (A B : Mat) : Mat := ⟨A.a-B.a,A.b-B.b,A.c-B.c,A.d-B.d⟩
def scale (t : Int) (A : Mat) : Mat := ⟨t*A.a,t*A.b,t*A.c,t*A.d⟩
def ident : Mat := ⟨1,0,0,1⟩
def trace (A : Mat) : Int := A.a+A.d

private theorem mat_ext (A B : Mat) (h1 : A.a = B.a) (h2 : A.b = B.b)
    (h3 : A.c = B.c) (h4 : A.d = B.d) : A = B := by
  cases A; cases B; simp_all

theorem anticommutator (a b c p q r : Int) :
    let X := trless a b c
    let Y := trless p q r
    add (mul X Y) (mul Y X) = scale (trace (mul X Y)) ident := by
  dsimp
  apply mat_ext <;> simp only [add,mul,scale,trace,trless,ident] <;> grind

theorem triple_product (a b c p q r x y z : Int) :
    let X := trless a b c
    let Y := trless p q r
    let Z := trless x y z
    scale 2 (mul (mul X Y) Z) =
      add (sub (scale (trace (mul X Y)) Z) (scale (trace (mul X Z)) Y))
        (add (scale (trace (mul Y Z)) X) (scale (trace (mul (mul X Y) Z)) ident)) := by
  dsimp
  apply mat_ext <;> simp only [add,sub,mul,scale,trace,trless,ident] <;> grind

#print axioms triangle_double_transport
#print axioms triangle_quadratic_transport
#print axioms anticommutator
#print axioms triple_product
end AntipodalP4Transport93
