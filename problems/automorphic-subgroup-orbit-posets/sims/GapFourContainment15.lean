import Std

namespace GapFourContainment15

/-- Integer lifts of the four ambient coordinates.  The finite-group
interpretation additionally imposes p^7,p^7,p^3,p^3 on these coordinates. -/
structure V where
  a : Int
  b : Int
  c : Int
  d : Int
deriving DecidableEq

def add (x y : V) : V := ⟨x.a+y.a, x.b+y.b, x.c+y.c, x.d+y.d⟩
def sub (x y : V) : V := ⟨x.a-y.a, x.b-y.b, x.c-y.c, x.d-y.d⟩
def scale (k : Int) (x : V) : V := ⟨k*x.a,k*x.b,k*x.c,k*x.d⟩

def w (p : Int) : V := ⟨0,p^2,-p,1⟩
def j₂ (p : Int) : V := ⟨-(p^4),0,0,p⟩
def j₃ (p : Int) : V := ⟨0,0,0,p^2⟩
def f₃ (p : Int) : V := ⟨-(p^4),p^3,0,0⟩
def f₄ (p : Int) : V := ⟨0,0,0,p⟩
def lowRelation (p : Int) : V := ⟨0,0,p^3,0⟩

def transform (p : Int) (x : V) : V :=
  ⟨-x.a,2*x.b,x.c-p*x.d,2*x.d⟩

theorem transform_w (p : Int) :
    transform p (w p) = scale 2 (w p) := by
  unfold transform w scale
  congr 1 <;> simp <;> omega

theorem transform_j₂ (p : Int) :
    transform p (j₂ p) = add (sub (scale p (w p)) (f₃ p)) (f₄ p) := by
  have hp : p * p^2 = p^3 := (Int.pow_succ' p 2).symm
  unfold transform j₂ add sub scale w f₃ f₄
  congr 1 <;> simp [hp, Int.mul_neg] <;> omega

/-- The only discrepancy in the third generator identity is an ambient
relation, p^3 times the first low cyclic generator. -/
theorem transform_j₃ (p : Int) :
    transform p (j₃ p) = sub (scale 2 (j₃ p)) (lowRelation p) := by
  have hp : p * p^2 = p^3 := (Int.pow_succ' p 2).symm
  unfold transform j₃ sub scale lowRelation
  congr 1 <;> simp [hp]

/-- An explicit inverse of two modulo any odd integer. -/
def inverseTwo (modulus : Int) : Int := -(modulus / 2)

theorem inverseTwo_odd (modulus : Int) (hodd : modulus % 2 = 1) :
    (2 * inverseTwo modulus) % modulus = 1 % modulus := by
  have h : 2 * inverseTwo modulus = 1 - modulus := by
    unfold inverseTwo
    omega
  rw [h]
  simp

theorem odd_power (p : Int) (hodd : p % 2 = 1) (n : Nat) :
    p^n % 2 = 1 := by
  induction n with
  | zero => simp
  | succ n ih => simp [Int.pow_succ, Int.mul_emod, ih, hodd]

/-- The same explicit inverse works for each cyclic prime-power modulus.
Only oddness is needed, not primality. -/
theorem inverseTwo_power (p : Int) (hodd : p % 2 = 1) (n : Nat) :
    (2 * inverseTwo (p^n)) % (p^n) = 1 % (p^n) :=
  inverseTwo_odd _ (odd_power p hodd n)

/-- Exactly the generic parameter set used in the marked quotient proof. -/
theorem generic_parameter_exists (p : Nat) (hp : 2 ≤ p) :
    (∃ a : Nat, a < p ∧ a ≠ 0 ∧ a ≠ p-1) ↔ 2 < p := by
  constructor
  · intro h
    obtain ⟨a, ha, h0, h1⟩ := h
    omega
  · intro h
    exact ⟨1, by omega, by decide, by omega⟩

#print axioms transform_w
#print axioms transform_j₂
#print axioms transform_j₃
#print axioms inverseTwo_power
#print axioms generic_parameter_exists

end GapFourContainment15
