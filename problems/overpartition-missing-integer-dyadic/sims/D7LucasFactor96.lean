import Std
namespace D7LucasFactor96

structure State where
  a0 : Int
  u0 : Int
  a1 : Int
  u1 : Int

def step (s : State) : State :=
  { a0 := s.a1, u0 := s.u1,
    a1 := s.a1 - 2*s.a0, u1 := s.u1 - 2*s.u0 }

def st : Nat → State
  | 0 => {a0 := 2, u0 := 0, a1 := 1, u1 := 1}
  | n+1 => step (st n)

def A (n : Nat) : Int := (st n).a0
def U (n : Nat) : Int := (st n).u0

theorem state_norms (n : Nat) :
    (st n).a0^2 + 7*(st n).u0^2 = (2:Int)^(n+2) ∧
    (st n).a1^2 + 7*(st n).u1^2 = (2:Int)^(n+3) ∧
    (st n).a1*(st n).a0 + 7*(st n).u1*(st n).u0 = (2:Int)^(n+1) := by
  induction n with
  | zero => decide
  | succ n ih =>
    rcases ih with ⟨h0,h1,hc⟩
    simp only [st, step]
    constructor
    · exact h1
    constructor
    · have hp : (2:Int)^(n+4) = 2 * (2:Int)^(n+3) := by rw [Int.pow_succ]; grind
      rw [hp]
      grind
    · have hp : (2:Int)^(n+2) = 2 * (2:Int)^(n+1) := by rw [Int.pow_succ]; grind
      rw [hp]
      grind

theorem norm_identity (n : Nat) : A n^2 + 7*U n^2 = (2:Int)^(n+2) := by
  exact (state_norms n).1

theorem state_u1_odd (n : Nat) : (st n).u1 % 2 = 1 := by
  induction n with
  | zero => decide
  | succ n ih =>
    simp only [st, step]
    omega

theorem state_a1_odd (n : Nat) : (st n).a1 % 2 = 1 := by
  induction n with
  | zero => decide
  | succ n ih =>
    simp only [st, step]
    omega

theorem U_succ_odd (n : Nat) : U (n+1) % 2 = 1 := by
  simpa [U, st, step] using state_u1_odd n

theorem A_succ_odd (n : Nat) : A (n+1) % 2 = 1 := by
  simpa [A, st, step] using state_a1_odd n

theorem U_recurrence (n : Nat) : U (n+2) = U (n+1) - 2*U n := by
  simp [U, st, step]

theorem A_recurrence (n : Nat) : A (n+2) = A (n+1) - 2*A n := by
  simp [A, st, step]

def fifthSymmetric (x y : Int) : Int :=
  x^4 + x^3*y + x^2*y^2 + x*y^3 + y^4

theorem fifth_power_difference (x y : Int) :
    x^5 - y^5 = (x-y) * fifthSymmetric x y := by
  unfold fifthSymmetric
  grind

theorem fifth_symmetric_in_sum_product (x y : Int) :
    fifthSymmetric x y =
      (x+y)^4 - 3*(x*y)*(x+y)^2 + (x*y)^2 := by
  unfold fifthSymmetric
  grind

theorem norm_substitution (a u p : Int) (h : a^2 + 7*u^2 = 4*p) :
    (a^4 - 3*p*a^2 + p^2) - 5*p^2 = -7*u^2*(a^2+p) := by
  have h' : a^2 - 4*p = -7*u^2 := by omega
  calc
    (a^4 - 3*p*a^2 + p^2) - 5*p^2
        = (a^2 - 4*p) * (a^2 + p) := by grind
    _ = -7*u^2*(a^2+p) := by rw [h']

theorem quotient_residue_identity (a p : Int) :
    (a^4 - 3*p*a^2 + p^2) - 5*p^2 =
      (a^2 - 4*p)*(a^2+p) := by grind

theorem fifth_factor_minus_fourth (a p : Int) :
    (a^4 - 3*p*a^2 + p^2) - a^4 = p * (-3*a^2+p) := by grind

#print axioms norm_identity
#print axioms fifth_power_difference
#print axioms fifth_symmetric_in_sum_product
#print axioms norm_substitution

end D7LucasFactor96
