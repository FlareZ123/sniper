import Std

namespace AllDoubleSpectral62

-- The pair (a,b) represents a+b X in (Z/8Z)[X]/(X^2-2X-1).
abbrev R := Fin 8 × Fin 8
def zero : R := (0,0)
def one : R := (1,0)
def x : R := (0,1)
def add (p q : R) : R := (p.1+q.1,p.2+q.2)
def sub (p q : R) : R := (p.1-q.1,p.2-q.2)
def scale (c : Fin 8) (p : R) : R := (c*p.1,c*p.2)
def mul (p q : R) : R := (p.1*q.1+p.2*q.2,p.1*q.2+p.2*q.1+2*p.2*q.2)
def xmul (p : R) : R := (p.2,p.1+2*p.2)
def step (p q : R) : R := sub (xmul p) (scale 2 q)

def f : Nat → R
| 0 => one
| 1 => x
| n+2 => step (f (n+1)) (f n)

def b : Nat → R
| 0 => one
| 1 => x
| 2 => sub (mul x x) (3,0)
| n+3 => step (b (n+2)) (b (n+1))

-- n indexes r-3. This is the exact polynomial of the analytic
-- spectral argument, evaluated in the finite quotient ring.
def p (n : Nat) : R :=
  add (sub (mul (add (mul x x) one) (add (f (n+5)) (f n)))
           (scale 2 (mul (sub (mul x x) one) (b (n+3)))))
      (scale 4 (mul x (b (n+2))))

theorem f_period_pair (n : Nat) : f (n+10)=f (n+2) ∧ f (n+11)=f (n+3) := by
  induction n with
  | zero => decide
  | succ n ih =>
    constructor
    · exact ih.2
    · change step (f (n+11)) (f (n+10)) = step (f (n+3)) (f (n+2))
      rw [ih.1, ih.2]

theorem b_period_pair (n : Nat) : b (n+8)=b (n+4) ∧ b (n+9)=b (n+5) := by
  induction n with
  | zero => decide
  | succ n ih =>
    constructor
    · exact ih.2
    · change step (b (n+9)) (b (n+8)) = step (b (n+5)) (b (n+4))
      rw [ih.1, ih.2]

theorem b_period_eight (n : Nat) : b (n+12)=b (n+4) := by
  calc
    b (n+12) = b (n+8) := (b_period_pair (n+4)).1
    _ = b (n+4) := (b_period_pair n).1

theorem p_period (n : Nat) : p (n+10)=p (n+2) := by
  unfold p
  rw [show n+10+5=n+5+10 by omega, (f_period_pair (n+5)).1, (f_period_pair n).1]
  rw [show n+10+3=n+1+12 by omega, b_period_eight (n+1)]
  rw [show n+10+2=n+12 by omega, b_period_eight n]

theorem p_base : p 0 = (4,0) ∧ p 1 = (4,0) := by decide

theorem p_period_nonzero : ∀ i : Fin 8, p (i.val+2) ≠ zero := by decide

theorem p_nonzero (n : Nat) : p n ≠ zero := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases h : n < 2
    · have h' : n=0 ∨ n=1 := by omega
      rcases h' with h0 | h1
      · subst n; decide
      · subst n; decide
    · by_cases h' : n < 10
      · let i : Fin 8 := ⟨n-2, by omega⟩
        have e : i.val+2=n := by dsimp [i]; omega
        simpa [e] using p_period_nonzero i
      · have e : n-10+10=n := by omega
        rw [←e, p_period]
        exact ih (n-10+2) (by omega)

end AllDoubleSpectral62
