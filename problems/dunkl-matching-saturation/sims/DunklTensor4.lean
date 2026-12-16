import Std

namespace DunklTensor4
structure Mat where
  a : Int
  b : Int
  c : Int
  d : Int
  deriving DecidableEq, Repr

def add (x y : Mat) : Mat := ⟨x.a+y.a,x.b+y.b,x.c+y.c,x.d+y.d⟩
def sub (x y : Mat) : Mat := ⟨x.a-y.a,x.b-y.b,x.c-y.c,x.d-y.d⟩
def smul (s : Int) (x : Mat) : Mat := ⟨s*x.a,s*x.b,s*x.c,s*x.d⟩
def mul (x y : Mat) : Mat := ⟨x.a*y.a+x.b*y.c,x.a*y.b+x.b*y.d,x.c*y.a+x.d*y.c,x.c*y.b+x.d*y.d⟩
def tr (x : Mat) : Int := x.a+x.d
def one : Mat := ⟨1,0,0,1⟩
def basis (i : Fin 3) : Mat := if i=0 then ⟨1,0,0,-1⟩ else if i=1 then ⟨0,1,0,0⟩ else ⟨0,0,1,0⟩
def B (x y : Mat) : Int := tr (mul x y)
def D (x y z : Mat) : Int := tr (mul (mul x y) z)

def det3 (a b c d e f g h i : Int) : Int := a*(e*i-f*h)-b*(d*i-f*g)+c*(d*h-e*g)
def det4 (w x y z : Mat) : Int :=
  w.a * det3 x.b x.c x.d y.b y.c y.d z.b z.c z.d
  - w.b * det3 x.a x.c x.d y.a y.c y.d z.a z.c z.d
  + w.c * det3 x.a x.b x.d y.a y.b y.d z.a z.b z.d
  - w.d * det3 x.a x.b x.c y.a y.b y.c z.a z.b z.c

def br (i j : Fin 2) : Int := if i=j then 0 else if i=0 then 1 else -1
def outer (i j : Fin 2) : Mat :=
  ⟨if i=0 ∧ j=0 then 1 else 0, if i=0 ∧ j=1 then 1 else 0,
   if i=1 ∧ j=0 then 1 else 0, if i=1 ∧ j=1 then 1 else 0⟩

-- All identities are multilinear; these integral coordinate-basis checks
-- therefore establish the corresponding polynomial identities over fields.
theorem tripleProduct : ∀ i j k : Fin 3,
  let x := basis i; let y := basis j; let z := basis k
  smul 2 (mul (mul x y) z) =
  add (add (sub (smul (B x y) z) (smul (B x z) y)) (smul (B y z) x)) (smul (D x y z) one) := by decide

theorem gramPair : ∀ i j k l m n : Fin 3,
  let x := basis i; let y := basis j; let z := basis k
  let u := basis l; let v := basis m; let w := basis n
  2 * D x y z * D u v w = -det3 (B x u) (B x v) (B x w) (B y u) (B y v) (B y w) (B z u) (B z v) (B z w) := by decide

theorem pairTransfer : ∀ i j k l m : Fin 3,
  let x := basis i; let y := basis j; let z := basis k; let u := basis l; let v := basis m
  B u v * D x y z = B x v * D u y z - B y v * D u x z + B z v * D u x y := by decide

theorem prismFourVolume : ∀ a b c d e f g h : Fin 2,
  det4 (outer a e) (outer b f) (outer c g) (outer d h) =
  br a c * br b d * br e f * br g h - br a b * br c d * br e g * br f h := by decide

theorem scalarVolume : det4 one (basis 0) (basis 1) (basis 2) = -2 := by decide
theorem trTriple : D (basis 0) (basis 1) (basis 2) = 1 := by decide

#print axioms tripleProduct
#print axioms gramPair
#print axioms pairTransfer
#print axioms prismFourVolume
#print axioms scalarVolume
#print axioms trTriple
end DunklTensor4
