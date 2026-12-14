/-- Core-only certificate for the local 2x2 algebra behind the squarefree
    divisor-graph minus-two multiplicity calculation. This does not claim
    to formalize tensor diagonalization or the root-of-unity multiplicity. -/
structure M2 where
  a : Int
  b : Int
  c : Int
  d : Int
  deriving DecidableEq, Repr

def mul (x y : M2) : M2 :=
  ⟨x.a*y.a + x.b*y.c, x.a*y.b + x.b*y.d,
   x.c*y.a + x.d*y.c, x.c*y.b + x.d*y.d⟩

def one : M2 := ⟨1,0,0,1⟩
def neg (x : M2) : M2 := ⟨-x.a,-x.b,-x.c,-x.d⟩
def transpose (x : M2) : M2 := ⟨x.a,x.c,x.b,x.d⟩
def u : M2 := ⟨1,1,0,1⟩
def uInv : M2 := ⟨1,-1,0,1⟩
def t : M2 := ⟨0,-1,1,1⟩

theorem uInv_mul_u : mul uInv u = one := by decide
theorem u_mul_uInv : mul u uInv = one := by decide
theorem u_mul_t : mul u t = transpose u := by decide
theorem t_sq : mul t t = ⟨-1,-1,1,0⟩ := by decide
theorem t_cube : mul (mul t t) t = neg one := by decide
theorem t_sixth :
    mul (mul (mul (mul (mul t t) t) t) t) t = one := by decide

/-- The order-six relation is the exact algebraic source of the sixth-root
    congruence used after diagonalizing tensor powers over C. -/
theorem t_cube_plus_identity :
    (mul (mul t t) t).a + one.a = 0 ∧
    (mul (mul t t) t).b + one.b = 0 ∧
    (mul (mul t t) t).c + one.c = 0 ∧
    (mul (mul t t) t).d + one.d = 0 := by decide
