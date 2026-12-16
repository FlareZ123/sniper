import Std
namespace PhaseCLT94
set_option maxHeartbeats 0

def N (xs : List Int) : Int := xs.length
def S (xs : List Int) : Int := xs.sum
def Q (xs : List Int) : Int := (xs.map fun x => x*x).sum
def V (xs : List Int) : Int := N xs * Q xs - S xs * S xs
def shift (x : Int) (xs : List Int) := xs.map (fun y => x+y)
def combine (xs ys : List Int) : List Int := xs.flatMap (fun x => shift x ys)

theorem N_append (xs ys : List Int) : N (xs ++ ys) = N xs + N ys := by simp [N]
theorem S_append (xs ys : List Int) : S (xs ++ ys) = S xs + S ys := by simp [S]
theorem Q_append (xs ys : List Int) : Q (xs ++ ys) = Q xs + Q ys := by simp [Q]
theorem N_shift (x : Int) (ys : List Int) : N (shift x ys) = N ys := by simp [N,shift]
theorem S_shift (x : Int) (ys : List Int) : S (shift x ys) = N ys*x + S ys := by
  induction ys with
  | nil => simp [N,S,shift]
  | cons y ys ih =>
    simp [shift,S,N] at *
    grind

theorem Q_shift (x : Int) (ys : List Int) :
    Q (shift x ys) = N ys*x*x + 2*x*S ys + Q ys := by
  induction ys with
  | nil => simp [N,S,Q,shift]
  | cons y ys ih =>
    simp [Q,S,N,shift] at *
    grind

theorem N_combine (xs ys : List Int) : N (combine xs ys) = N xs * N ys := by
  induction xs with
  | nil => simp [combine,N]
  | cons x xs ih =>
    change N (shift x ys ++ combine xs ys) = _
    rw [N_append,N_shift,ih]
    simp [N]
    grind

theorem S_combine (xs ys : List Int) :
    S (combine xs ys) = N ys*S xs + N xs*S ys := by
  induction xs with
  | nil => simp [combine,N,S]
  | cons x xs ih =>
    change S (shift x ys ++ combine xs ys) = _
    rw [S_append,S_shift,ih]
    simp [N,S]
    grind

theorem Q_combine (xs ys : List Int) :
    Q (combine xs ys) = N ys*Q xs + 2*S xs*S ys + N xs*Q ys := by
  induction xs with
  | nil => simp [combine,N,S,Q]
  | cons x xs ih =>
    change Q (shift x ys ++ combine xs ys) = _
    rw [Q_append,Q_shift,ih]
    simp [N,S,Q]
    grind

-- Exactly additivity of normalized variance for a Cartesian product of
-- independent uniform finite samples (integer multiplicities allowed).
theorem independent_variance (xs ys : List Int) :
    V (combine xs ys) = N ys*N ys*V xs + N xs*N xs*V ys := by
  simp only [V,N_combine,S_combine,Q_combine]
  grind

theorem shift_variance (x : Int) (ys : List Int) : V (shift x ys) = V ys := by
  simp only [V,N_shift,S_shift,Q_shift]
  grind

theorem Q_bound (xs : List Int) (K : Int) (hb : ∀ x ∈ xs, x*x ≤ K*K) :
    Q xs ≤ N xs*K*K := by
  induction xs with
  | nil => simp [Q,N]
  | cons x xs ih =>
    have hx := hb x (by simp)
    have ht := ih (fun y hy => hb y (by simp [hy]))
    simp [Q,N] at *
    grind

-- Deterministic bounded-support tail bound: average second moment <=
-- a^2 + K^2 * fraction of samples with x^2 >= a^2.
def tailCount (xs : List Int) (a : Int) : Int :=
  (xs.filter (fun x => decide (a*a ≤ x*x))).length

theorem tailCount_cons (x : Int) (xs : List Int) (a : Int) :
    tailCount (x::xs) a = (if a*a ≤ x*x then 1 else 0) + tailCount xs a := by
  by_cases h : a*a ≤ x*x <;> simp [tailCount,h] <;> omega

theorem bounded_tail_second_moment (xs : List Int) (a K : Int)
    (hb : ∀ x ∈ xs, x*x ≤ K*K) :
    Q xs ≤ N xs*a*a + tailCount xs a*K*K := by
  induction xs with
  | nil => simp [Q,N,tailCount]
  | cons x xs ih =>
    have hx := hb x (by simp)
    have ht := ih (fun y hy => hb y (by simp [hy]))
    have haa : 0 ≤ a*a := by
      by_cases h : 0 ≤ a
      · exact Int.mul_nonneg h h
      · have h2 : a ≤ 0 := by omega
        exact Int.mul_nonneg_of_nonpos_of_nonpos h2 h2
    rw [tailCount_cons]
    simp [Q,N] at *
    by_cases h : a*a ≤ x*x
    · simp [h]; grind
    · simp [h]; grind

-- Cross-multiplied Chebyshev bound with no division or analytic assumptions.
theorem lower_tail_second_moment (xs : List Int) (a : Int) :
    tailCount xs a*a*a ≤ Q xs := by
  induction xs with
  | nil => simp [Q,tailCount]
  | cons x xs ih =>
    rw [tailCount_cons]
    change (ite (a*a ≤ x*x) 1 0 + tailCount xs a)*a*a ≤ x*x + Q xs
    have hx : 0 ≤ x*x := by
      by_cases h : 0 ≤ x
      · exact Int.mul_nonneg h h
      · have h2 : x ≤ 0 := by omega
        exact Int.mul_nonneg_of_nonpos_of_nonpos h2 h2
    by_cases h : a*a ≤ x*x
    · simp [h]; grind
    · simp [h]; grind

#print axioms Q_combine
#print axioms independent_variance
#print axioms shift_variance
#print axioms Q_bound
#print axioms bounded_tail_second_moment
#print axioms lower_tail_second_moment
end PhaseCLT94
