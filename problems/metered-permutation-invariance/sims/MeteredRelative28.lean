import Std

namespace MeteredRelative28

-- A nonnegative row functional, with arbitrary finite state type.
def row {S : Type} (r : List (Nat × S)) (f : S → Nat) : Nat :=
  (r.map (fun x => x.1 * f x.2)).sum

theorem row_mono {S : Type} (r : List (Nat × S)) (f g : S → Nat)
    (h : ∀ x, f x ≤ g x) : row r f ≤ row r g := by
  induction r with
  | nil => simp [row]
  | cons a r ih =>
    simp only [row, List.map_cons, List.sum_cons] at *
    exact Nat.add_le_add (Nat.mul_le_mul_left _ (h a.2)) ih

theorem row_scale {S : Type} (r : List (Nat × S)) (f : S → Nat) (a : Nat) :
    row r (fun x => a * f x) = a * row r f := by
  induction r with
  | nil => simp [row]
  | cons p r ih =>
    simp only [row, List.map_cons, List.sum_cons] at *
    rw [ih, Nat.mul_add]
    rw [Nat.mul_left_comm p.1 a]

def step {S : Type} (T : S → List (Nat × S)) (f : S → Nat) (x : S) := row (T x) f

theorem step_scaled {S : Type} (T : S → List (Nat × S)) (f g : S → Nat)
    (a b : Nat) (h : ∀ x, a * f x ≤ b * g x) (x : S) :
    a * step T f x ≤ b * step T g x := by
  unfold step
  rw [← row_scale, ← row_scale]
  exact row_mono _ _ _ h

-- Floor rounding gives a multiplicative upper enclosure using only
-- the minimum of the newly stored positive vector.
theorem rounded_relative (v d z M : Nat) (hd : 0 < d)
    (hz : z = v / d) (hm : M ≤ z) :
    d * z ≤ v ∧ M * v ≤ d * (M+1) * z := by
  have hdiv : v / d * d ≤ v := Nat.div_mul_le_self v d
  have hrem : v % d < d := Nat.mod_lt v hd
  have heq : v % d + d * (v / d) = v := Nat.mod_add_div v d
  rw [← hz] at hdiv heq
  have h1 : d * z ≤ v := by rw [Nat.mul_comm]; exact hdiv
  have h2 : v ≤ d * z + d := by omega
  constructor
  · exact h1
  · calc
      M*v ≤ M*(d*z+d) := Nat.mul_le_mul_left _ h2
      _ = d*(M*z+M) := by simp only [Nat.mul_add]; ac_rfl
      _ ≤ d*(M*z+z) := Nat.mul_le_mul_left _ (Nat.add_le_add_left hm _)
      _ = d*(M+1)*z := by simp [Nat.add_mul, Nat.mul_add, Nat.mul_assoc]

-- All-length propagation: a pointwise ratio certificate at one layer
-- persists under any number of further applications of a nonnegative T.
theorem ratio_step {S : Type} (T : S → List (Nat × S)) (f : S → Nat)
    (a b : Nat) (h : ∀ x, a * f x ≤ b * step T f x) :
    ∀ x, a * step T f x ≤ b * step T (step T f) x :=
  step_scaled T f (step T f) a b h

def iterate {S : Type} (T : S → List (Nat × S)) (f : S → Nat) : Nat → S → Nat
  | 0 => f
  | k+1 => step T (iterate T f k)

theorem ratio_all {S : Type} (T : S → List (Nat × S)) (f : S → Nat)
    (a b : Nat) (h : ∀ x, a * f x ≤ b * step T f x) (k : Nat) :
    ∀ x, a * iterate T f k x ≤ b * iterate T f (k+1) x := by
  induction k with
  | zero => exact h
  | succ k ih => exact ratio_step T (iterate T f k) a b ih

-- Cross multiplication for the exact ratio comparison from a single
-- rounded vector, where a/b and c/d are its lower/upper scales.
theorem ratio_lower (a b c d f u tf tu : Nat)
    (h1 : a*tf ≤ b*tu) (h2 : d*u ≤ c*f) :
    a*d*tf*u ≤ b*c*tu*f := by
  calc
    a*d*tf*u = (a*tf)*(d*u) := by ac_rfl
    _ ≤ (b*tu)*(c*f) := Nat.mul_le_mul h1 h2
    _ = b*c*tu*f := by ac_rfl

theorem ratio_upper (a b c d f u tf tu : Nat)
    (h1 : d*tu ≤ c*tf) (h2 : a*f ≤ b*u) :
    a*d*tu*f ≤ b*c*tf*u := by
  calc
    a*d*tu*f = (d*tu)*(a*f) := by ac_rfl
    _ ≤ (c*tf)*(b*u) := Nat.mul_le_mul h1 h2
    _ = b*c*tf*u := by ac_rfl

#print axioms row_mono
#print axioms row_scale
#print axioms rounded_relative
#print axioms ratio_all
#print axioms ratio_lower
#print axioms ratio_upper
end MeteredRelative28
