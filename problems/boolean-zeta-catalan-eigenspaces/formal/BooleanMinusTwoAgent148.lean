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

/-- Counts of subset sizes modulo three. Adding a coordinate either leaves
    a subset unchanged or increments its size, giving this cyclic recurrence. -/
structure ResidueCounts where
  a : Nat
  b : Nat
  c : Nat
  deriving DecidableEq, Repr

def residueTotal (x : ResidueCounts) : Nat := x.a + x.b + x.c
def residueStep (x : ResidueCounts) : ResidueCounts :=
  ⟨x.a + x.c, x.b + x.a, x.c + x.b⟩
def residueCounts : Nat → ResidueCounts
  | 0 => ⟨1,0,0⟩
  | n+1 => residueStep (residueCounts n)
def residueStep6 (x : ResidueCounts) : ResidueCounts :=
  residueStep (residueStep (residueStep (residueStep (residueStep (residueStep x)))))

theorem residueStep6_formula (x : ResidueCounts) :
    residueStep6 x =
      ⟨x.a + 21 * residueTotal x,
       x.b + 21 * residueTotal x,
       x.c + 21 * residueTotal x⟩ := by
  cases x <;> simp [residueStep6, residueStep, residueTotal] <;> omega

theorem residueCounts_add_six (n : Nat) :
    residueCounts (n+6) = residueStep6 (residueCounts n) := by
  simp [residueCounts, residueStep6, residueStep]

theorem residueTotal_step (x : ResidueCounts) :
    residueTotal (residueStep x) = 2 * residueTotal x := by
  cases x <;> simp [residueTotal, residueStep] <;> omega

theorem residueTotal_counts (n : Nat) :
    residueTotal (residueCounts n) = 2^n := by
  induction n with
  | zero => rfl
  | succ n ih =>
      rw [residueCounts, residueTotal_step, ih, Nat.pow_succ]
      omega

theorem residueCounts_add_six_a (n : Nat) :
    (residueCounts (n+6)).a = (residueCounts n).a + 21 * 2^n := by
  rw [residueCounts_add_six, residueStep6_formula, residueTotal_counts]

theorem residueCounts_add_six_b (n : Nat) :
    (residueCounts (n+6)).b = (residueCounts n).b + 21 * 2^n := by
  rw [residueCounts_add_six, residueStep6_formula, residueTotal_counts]

theorem residueCounts_add_six_c (n : Nat) :
    (residueCounts (n+6)).c = (residueCounts n).c + 21 * 2^n := by
  rw [residueCounts_add_six, residueStep6_formula, residueTotal_counts]

/-- For k = 6m+1, the size residue 2 class has 3T+2 = 2^k. -/
theorem residueCount_6m1 (m : Nat) :
    3 * (residueCounts (6*m+1)).c + 2 = 2^(6*m+1) := by
  induction m with
  | zero => decide
  | succ m ih =>
      have h := residueCounts_add_six_c (6*m+1)
      rw [show 6*(m+1)+1 = (6*m+1)+6 by omega]
      rw [h]
      have hp : 2^((6*m+1)+6) = 64 * 2^(6*m+1) := by
        rw [Nat.pow_add]
        rw [show 2^6 = 64 by decide]
        rw [Nat.mul_comm]
      rw [hp]
      omega

/-- For k = 6m+3, the size residue 0 class has 3T+2 = 2^k. -/
theorem residueCount_6m3 (m : Nat) :
    3 * (residueCounts (6*m+3)).a + 2 = 2^(6*m+3) := by
  induction m with
  | zero => decide
  | succ m ih =>
      have h := residueCounts_add_six_a (6*m+3)
      rw [show 6*(m+1)+3 = (6*m+3)+6 by omega]
      rw [h]
      have hp : 2^((6*m+3)+6) = 64 * 2^(6*m+3) := by
        rw [Nat.pow_add]
        rw [show 2^6 = 64 by decide]
        rw [Nat.mul_comm]
      rw [hp]
      omega

/-- For k = 6m+5, the size residue 1 class has 3T+2 = 2^k. -/
theorem residueCount_6m5 (m : Nat) :
    3 * (residueCounts (6*m+5)).b + 2 = 2^(6*m+5) := by
  induction m with
  | zero => decide
  | succ m ih =>
      have h := residueCounts_add_six_b (6*m+5)
      rw [show 6*(m+1)+5 = (6*m+5)+6 by omega]
      rw [h]
      have hp : 2^((6*m+5)+6) = 64 * 2^(6*m+5) := by
        rw [Nat.pow_add]
        rw [show 2^6 = 64 by decide]
        rw [Nat.mul_comm]
      rw [hp]
      omega
