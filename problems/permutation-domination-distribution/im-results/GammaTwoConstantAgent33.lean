import Std

/- Algebraic certificates for the constant-order correction. The analytic
   convergence and uniform bounds are proved conventionally in the manuscript. -/
namespace GammaTwoConstant

def choose : Nat → Nat → Nat
  | 0, 0 => 1
  | 0, _ + 1 => 0
  | _ + 1, 0 => 1
  | n + 1, k + 1 => choose n k + choose n (k + 1)

@[simp] theorem choose_zero_right (n : Nat) : choose n 0 = 1 := by
  cases n <;> rfl

@[simp] theorem choose_zero_succ (k : Nat) : choose 0 (k+1) = 0 := rfl

theorem choose_pascal (n k : Nat) :
    choose (n+1) (k+1) = choose n k + choose n (k+1) := rfl

theorem choose_lt {n k : Nat} (h : n < k) : choose n k = 0 := by
  induction n generalizing k with
  | zero =>
    cases k with
    | zero => omega
    | succ k => rfl
  | succ n ih =>
    cases k with
    | zero => omega
    | succ k =>
      rw [choose_pascal, ih (by omega : n < k), ih (by omega : n < k+1)]

@[simp] theorem choose_diag (n : Nat) : choose n n = 1 := by
  induction n with
  | zero => rfl
  | succ n ih => rw [choose_pascal, ih, choose_lt (by omega : n < n+1)]

def row : Nat → Nat → Nat
  | m, 0 => choose m m
  | m, d+1 => row m d + choose (m+d+1) m

theorem row_closed (m d : Nat) : row m d = choose (m+d+1) (m+1) := by
  induction d with
  | zero => simp [row]
  | succ d ih =>
    rw [row, ih]
    have h : m+(d+1)+1=(m+d+1)+1 := by omega
    rw [h]
    have hp := choose_pascal (m+d+1) m
    omega

def weighted : Nat → Nat → Nat
  | _, 0 => 0
  | m, d+1 => weighted m d + row m d

theorem weighted_closed (m d : Nat) : weighted m d = choose (m+d+1) (m+2) := by
  induction d with
  | zero => simp [weighted, choose_lt (by omega : m+1 < m+2)]
  | succ d ih =>
    rw [weighted, ih, row_closed]
    have h : m+(d+1)+1=(m+d+1)+1 := by omega
    rw [h]
    have hp := choose_pascal (m+d+1) (m+1)
    rw [show m+1+1=m+2 by omega] at hp
    omega

theorem bottom_stationary (d b x s : Rat)
    (h1 : (d-1)*b = x+s) (h2 : (d-1)*x=b) :
    (d*d-2*d)*b=(d-1)*s := by
  grind

theorem live_stationary (g b t d e : Rat)
    (h1 : (g-1)*b-t=d) (h2 : g*t-b=e) :
    (g*(g-1)-1)*b=g*d+e ∧
    (g*(g-1)-1)*t=d+(g-1)*e := by
  grind

theorem union_stationary (g b t d e o R : Rat)
    (h1 : (g-1)*b-t=d) (h2 : g*t-b=e)
    (h3 : g*o=e) (h4 : R=b+t-o) :
    g*(g*(g-1)-1)*R=(g+1)*(g*d+e) := by
  grind

#print axioms row_closed
#print axioms weighted_closed
#print axioms bottom_stationary
#print axioms live_stationary
#print axioms union_stationary
end GammaTwoConstant
