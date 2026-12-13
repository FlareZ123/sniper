import Std

namespace RankBlockParity80

-- A value and its Euler derivative at a fixed evaluation point.  Products
-- obey the ordinary product rule.  This formalizes the orbit-factorization
-- algebra, independently of the analytic occurrence assignment.
structure Jet where
  v : Int
  d : Int
  deriving DecidableEq, Repr

def zero : Jet := ⟨0, 0⟩
def one : Jet := ⟨1, 0⟩
def add (a b : Jet) : Jet := ⟨a.v + b.v, a.d + b.d⟩
def mul (a b : Jet) : Jet := ⟨a.v * b.v, a.d * b.v + a.v * b.d⟩

def jsum : List Jet → Jet
  | [] => zero
  | a :: as => add a (jsum as)

def orbit : List (List Jet) → List Jet
  | [] => [one]
  | a :: as => a.flatMap (fun x => (orbit as).map (mul x))

def factors : List (List Jet) → Jet
  | [] => one
  | a :: as => mul (jsum a) (factors as)

theorem jet_ext (a b : Jet) (hv : a.v = b.v) (hd : a.d = b.d) : a = b := by
  cases a; cases b; simp_all

theorem sum_append (a b : List Jet) : jsum (a ++ b) = add (jsum a) (jsum b) := by
  induction a with
  | nil => apply jet_ext <;> simp [jsum, add, zero]
  | cons x xs ih => simp [jsum, ih, add, Int.add_assoc]

theorem sum_mul_left (x : Jet) (l : List Jet) :
    jsum (l.map (mul x)) = mul x (jsum l) := by
  induction l with
  | nil => apply jet_ext <;> simp [jsum, mul, zero]
  | cons a as ih =>
    simp only [List.map_cons, jsum, ih]
    apply jet_ext <;> simp [add, mul, Int.mul_add, Int.add_assoc, Int.add_left_comm]

theorem sum_mul_right (l : List Jet) (x : Jet) :
    jsum (l.map (fun a => mul a x)) = mul (jsum l) x := by
  induction l with
  | nil => apply jet_ext <;> simp [jsum, mul, zero]
  | cons a as ih =>
    simp only [List.map_cons, jsum, ih]
    apply jet_ext <;> simp [add, mul, Int.add_mul, Int.add_assoc, Int.add_left_comm]

theorem sum_flat_products (a b : List Jet) :
    jsum (a.flatMap (fun x => b.map (mul x))) = mul (jsum a) (jsum b) := by
  induction a with
  | nil => apply jet_ext <;> simp [jsum, mul, zero]
  | cons x xs ih =>
    simp only [List.flatMap_cons, sum_append, sum_mul_left, ih, jsum]
    apply jet_ext <;> simp [add, mul, Int.add_mul, Int.add_assoc, Int.add_left_comm]

theorem orbit_factorization (l : List (List Jet)) : jsum (orbit l) = factors l := by
  induction l with
  | nil => apply jet_ext <;> simp [orbit, factors, jsum, add, one, zero]
  | cons a as ih => simp [orbit, factors, sum_flat_products, ih]

-- If the sign of a swap is s = +1 or -1 and its exponent increment is
-- delta, its two choices contribute (1+s, s*delta).
def pair (odd : Bool) (delta : Int) : Jet :=
  if odd then ⟨0, -delta⟩ else ⟨2, delta⟩

def pairs : List (Bool × Int) → Jet
  | [] => one
  | a :: as => mul (pair a.1 a.2) (pairs as)

def evenDeltas : List Int → List (Bool × Int) := List.map (fun d => (false,d))

theorem even_value (l : List Int) : (pairs (evenDeltas l)).v = (2:Int)^l.length := by
  induction l with
  | nil => simp [pairs, evenDeltas, one]
  | cons a as ih =>
    change 2 * (pairs (evenDeltas as)).v = (2:Int)^(as.length+1)
    rw [ih, Int.pow_succ, Int.mul_comm]

theorem even_derivative_doubled (l : List Int) :
    2 * (pairs (evenDeltas l)).d = (2:Int)^l.length * l.sum := by
  induction l with
  | nil => simp [pairs, evenDeltas, one]
  | cons a as ih =>
    simp only [evenDeltas, List.map_cons, pairs, pair, Bool.false_eq_true, ite_false, mul,
      List.length_cons, List.sum_cons]
    change 2 * (a * (pairs (evenDeltas as)).v + 2 * (pairs (evenDeltas as)).d) =
      (2:Int)^(as.length+1) * (a + as.sum)
    rw [even_value, Int.mul_add, Int.pow_succ, Int.mul_add]
    have h : 2 * (2 * (pairs (evenDeltas as)).d) = 2 * ((2:Int)^as.length * as.sum) := congrArg (2*·) ih
    rw [h]
    simp [Int.mul_comm, Int.mul_left_comm]

theorem one_odd_value (a : Int) (l : List Int) :
    (pairs ((true,a)::evenDeltas l)).v = 0 := by simp [pairs, pair, mul]

theorem one_odd_derivative (a : Int) (l : List Int) :
    (pairs ((true,a)::evenDeltas l)).d = -a * (2:Int)^l.length := by
  simp [pairs, pair, mul, even_value]

theorem two_odd_zero (a b : Int) (l : List (Bool × Int)) :
    pairs ((true,a)::(true,b)::l) = zero := by
  apply jet_ext <;> simp [pairs, pair, mul, zero]

-- A primitive affine integer row at a fixed parity class has a necessary
-- binary lift equation.  The integer statement avoids any division by an
-- unverified gcd; the application supplies the checked primitive row.
theorem lift_equation (ar az b : Int) (h : ar + 2*az + b = 0) :
    (ar+b) % 2 = 0 ∧ az = -(ar+b)/2 := by omega

#print axioms orbit_factorization
#print axioms even_value
#print axioms even_derivative_doubled
#print axioms one_odd_value
#print axioms one_odd_derivative
#print axioms two_odd_zero
#print axioms lift_equation

end RankBlockParity80
