import Std

/-! Exact finite arithmetic checks for the cubic Laplace-envelope argument.
The real-variable inequalities and the log-interval certificate are separate. -/
namespace LaplaceGap26

def clo : Rat := 438905609893 / 100000000000
def chi : Rat := 438905609894 / 100000000000
def eps : Rat := 9 / 2000

def fact : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fact n

def expPartial : Nat → Rat
  | 0 => 1
  | n+1 => expPartial n + (2 : Rat)^(n+1) / (fact (n+1) : Rat)

def expTail : Rat := (2 : Rat)^23 / (fact 23 : Rat) / (1 - 2/24)

theorem exp_enclosure : clo < expPartial 22 - 3 ∧ expPartial 22 + expTail - 3 < chi := by
  decide +kernel

theorem dual_budgets : 2*21177 + 21*2744 ≤ 100000 ∧ 11544 + 6*13942 ≤ 100000 := by decide +kernel

theorem q_range : (141/1000 : Rat)^2 > eps * chi := by decide +kernel

def qmax : Rat := 141/1000

def dlo (q : Rat) : Rat := (1-q)^2 * (clo+2-2*q) / chi^3
def dhi (q : Rat) : Rat := (1+q)^2 * (chi+2+2*q) / clo^3

theorem rectangle : (223/1000 : Rat) < (1-qmax^2)/chi ∧ 1/clo < (228/1000 : Rat) ∧
  (52/1000 : Rat) < dlo qmax ∧ dhi qmax < (104/1000 : Rat) := by decide +kernel

-- A positive integer multiple of the degree-21 Bernstein coefficients
-- of Q(a/64 + (b-a)x/64).
def choose (n k : Nat) : Nat := if k ≤ n then fact n / (fact k * fact (n-k)) else 0

def coeff : Nat → Int
  | 0 => 1582
  | 1 => -11544
  | 2 => 21177
  | 6 => -13942
  | 21 => 2744
  | _ => 0

def powerCoeff (a b j : Nat) : Int :=
  ((List.range 22).map (fun m => coeff m * (64 : Int)^(21-m) * (choose m j : Int) *
    (a : Int)^(m-j) * ((b-a : Nat) : Int)^j)).sum

def bernNum (a b k : Nat) : Int :=
  ((List.range (k+1)).map (fun j => powerCoeff a b j * (choose k j : Int) *
    (fact j : Int) * (fact (21-j) : Int))).sum

def intervals : List (Nat × Nat) := [(0,16),(16,24),(24,32),(32,48),(48,56),(56,60),(60,62),(62,63),(63,64)]

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem bernstein_positive : intervals.all (fun (a,b) => (List.range 22).all (fun k => bernNum a b k > 0)) = true := by
  decide +kernel

end LaplaceGap26
