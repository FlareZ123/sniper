import Std

namespace Transfer39

structure Mat where
  a : Int
  b : Int
  c : Int
  d : Int
  deriving DecidableEq

def mul (X Y : Mat) : Mat :=
  ⟨X.a*Y.a+X.b*Y.c, X.a*Y.b+X.b*Y.d,
   X.c*Y.a+X.d*Y.c, X.c*Y.b+X.d*Y.d⟩
def one : Mat := ⟨1,0,0,1⟩
def tr (X : Mat) : Int := X.a+X.d
def det (X : Mat) : Int := X.a*X.d-X.b*X.c
def pow (X : Mat) : Nat → Mat
  | 0 => one
  | n+1 => mul (pow X n) X

theorem trace_recurrence (X Y : Mat) :
    tr (mul (mul Y X) X) = tr X * tr (mul Y X) - det X * tr Y := by
  cases X; cases Y
  simp [mul,tr,det]
  grind

theorem trace_pow_recurrence (X : Mat) (n : Nat) :
    tr (pow X (n+2)) = tr X * tr (pow X (n+1)) - det X * tr (pow X n) := by
  exact trace_recurrence X (pow X n)

def dickson (s d : Int) : Nat → Int
  | 0 => 2
  | 1 => s
  | n+2 => s*dickson s d (n+1)-d*dickson s d n

theorem trace_pow_dickson (X : Mat) (n : Nat) :
    tr (pow X n) = dickson (tr X) (det X) n := by
  have pair : ∀ j : Nat, tr (pow X j) = dickson (tr X) (det X) j ∧
      tr (pow X (j+1)) = dickson (tr X) (det X) (j+1) := by
    intro j
    induction j with
    | zero => simp [pow, one, mul, tr, dickson]
    | succ j ih =>
      constructor
      · exact ih.2
      · rw [trace_pow_recurrence, ih.1, ih.2]
        rfl
  exact (pair n).1

-- The exact zero-count bound from k completed/half-completed bands.
theorem band_count_lower (m k : Nat) (hm : 1 ≤ m) (hk : 1 ≤ k) :
    k ≤ m*(k-1)+(m+1)/2 := by
  have h : k-1 ≤ m*(k-1) := by
    have := Nat.mul_le_mul_right (k-1) hm
    simpa using this
  omega

theorem band_count_error (m k c : Nat) (_hm : 1 ≤ m)
    (hc : (m+1)/2 ≤ c) (hc' : c ≤ m) :
    m*k ≤ m*k+c ∧ m*k+c ≤ m*(k+1) ∧
    m*(k+1) ≤ m*k+c+m/2 := by
  rw [Nat.mul_succ]
  omega

-- Every Chebyshev level corresponds to one odd numerator in (0,2m).
-- These are exactly the roots at or before the central angular level.
theorem half_level_iff (m j : Nat) :
    2*j+1 ≤ m ↔ j < (m+1)/2 := by omega

theorem all_level_iff (m j : Nat) :
    2*j+1 < 2*m ↔ j < m := by omega

#print axioms trace_recurrence
#print axioms trace_pow_recurrence
#print axioms trace_pow_dickson
#print axioms band_count_lower
#print axioms band_count_error
#print axioms half_level_iff
#print axioms all_level_iff
end Transfer39
