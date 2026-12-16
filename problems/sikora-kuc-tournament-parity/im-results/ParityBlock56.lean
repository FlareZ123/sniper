import Std

namespace ParityBlock56

-- All-order coefficient identity behind the mixed continuous/discrete moment
-- representation. No analytic integral is built into this standalone core.
def fac : Nat → Rat
  | 0 => 1
  | k+1 => (k+1 : Nat) * fac k

def countTerm (p : Rat) (k : Nat) (marked : Bool) : Rat :=
  p ^ (k + (if marked then 1 else 0)) / fac (k + (if marked then 1 else 0))

def momentTerm (p : Rat) (k : Nat) (marked : Bool) : Rat :=
  (p ^ k / fac k) * (if marked then p / (k+1 : Nat) else 1)

theorem coordinate_identity (p : Rat) (k : Nat) (marked : Bool) :
    countTerm p k marked = momentTerm p k marked := by
  cases marked
  · simp [countTerm, momentTerm]
  · simp [countTerm, momentTerm, fac, Rat.pow_succ, Rat.div_def, Rat.inv_mul_rev]
    grind

structure Term where
  p : Rat
  k : Nat
  marked : Bool

theorem all_coordinate_identity (ts : List Term) :
    (ts.map (fun t => countTerm t.p t.k t.marked)).prod =
      (ts.map (fun t => momentTerm t.p t.k t.marked)).prod := by
  induction ts with
  | nil => rfl
  | cons t ts ih => simp [coordinate_identity]

-- A two-point Cauchy gap; algebra used in moment log-convexity.
theorem cauchy_pair_gap (x y a b : Rat) :
    (a*a)*(y*y)+(b*b)*(x*x)-2*(a*x)*(b*y) = (a*y-b*x)*(a*y-b*x) := by
  grind

-- Central stride-four falling-factor identity, at each coordinate.
theorem centered_factor (x : Rat) : (x-4)*(x+4) = x*x-16 := by
  grind

-- The all-block centered inequality is preserved under products.
theorem multiply_curvature (a b c d e f h k : Rat)
    (hd : 0 ≤ d*d) (hb : 0 ≤ b*c*h)
    (h1 : a*a ≤ b*c*h) (h2 : d*d ≤ e*f*k) :
    (a*d)*(a*d) ≤ (b*e)*(c*f)*(h*k) := by
  have t1 := Rat.mul_le_mul_of_nonneg_right h1 hd
  have t2 := Rat.mul_le_mul_of_nonneg_left h2 hb
  have t3 := Rat.le_trans t1 t2
  grind

-- XOR commutes with the independent-factor decomposition, even when
-- factors overlap in the same coordinate space. This is the one-coordinate
-- identity; it applies independently to every binary profile coordinate.
def parity : List Bool → Bool
  | [] => false
  | x :: xs => xor x (parity xs)

theorem parity_pairwise (xs : List (Bool × Bool)) :
    parity (xs.map (fun x => xor x.1 x.2)) =
      xor (parity (xs.map Prod.fst)) (parity (xs.map Prod.snd)) := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [List.map_cons, parity, ih]
    cases x.1 <;> cases x.2 <;> cases parity (xs.map Prod.fst) <;>
      cases parity (xs.map Prod.snd) <;> decide

-- The denominator of the two-stride falling-factor quotient telescopes.
theorem ratio_crossmultiply (r k a b : Rat)
    (hr : r = k+a) (h1 : b = (k+2)*(k+1)) :
    (r+2)*(r+1) - b = a*(2*k+a+3) := by
  grind

#print axioms parity_pairwise
#print axioms ratio_crossmultiply
#print axioms coordinate_identity
#print axioms all_coordinate_identity
#print axioms cauchy_pair_gap
#print axioms centered_factor
#print axioms multiply_curvature
end ParityBlock56
