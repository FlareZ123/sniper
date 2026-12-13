import Std
set_option linter.unusedVariables false
namespace KP84

theorem middle_gap (a b c d : Int) (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c) (hd : 0 ≤ d)
  (h1 : a*c ≤ b*b) (h2 : b*d ≤ c*c)
  (support : 0<a → 0<d → 0<b ∧ 0<c) : a*d ≤ b*c := by
  by_cases ha' : a=0
  · simp [ha', Int.mul_nonneg hb hc]
  by_cases hd' : d=0
  · simp [hd', Int.mul_nonneg hb hc]
  have ⟨hb',hc'⟩ := support (by omega) (by omega)
  have hbc : 0 < b*c := Int.mul_pos hb' hc'
  have h := Int.mul_le_mul_of_nonneg_right h1 (Int.mul_nonneg hb hd)
  have h' := Int.mul_le_mul_of_nonneg_left h2 (Int.mul_nonneg hb hb)
  have h'' : (a*d)*(b*c) ≤ (b*c)*(b*c) := by grind
  exact Int.le_of_mul_le_mul_right h'' hbc

theorem stirling_step (a b c d j : Int) (hj : 1 ≤ j) (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c) (hd : 0 ≤ d)
  (hl : b*d ≤ c*c) (hm : a*d ≤ b*c) (hr : a*c ≤ b*b) :
  ((j-1)*b+a)*((j+1)*d+c) ≤ (j*c+b)^2 := by
  have h1 : 0 ≤ j*j-1 := by
    have := Int.mul_le_mul_of_nonneg_right hj (by omega : 0 ≤ j)
    omega
  have h2 := Int.mul_nonneg h1 (by omega : 0 ≤ c*c-b*d)
  have h3 := Int.mul_nonneg (by omega : 0 ≤ j+1) (by omega : 0 ≤ b*c-a*d)
  have h4 := Int.mul_nonneg hc hc
  grind

theorem stirling_minor (a b c j : Int) (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c)
  (h : a*c ≤ b*b) : ((j+1)*c+b)*b ≥ c*(j*b+a) := by
  have := Int.mul_nonneg hc hb
  grind


-- The literal integer Stirling recurrence, not a row hypothesis.
def stir : Nat → Nat → Int
  | 0, 0 => 1
  | 0, _+1 => 0
  | _+1, 0 => 0
  | n+1, k+1 => ((k+1 : Nat) : Int) * stir n (k+1) + stir n k

theorem stir_nonneg (n k : Nat) : 0 ≤ stir n k := by
  induction n generalizing k with
  | zero => cases k <;> simp [stir]
  | succ n ih =>
    cases k with
    | zero => simp [stir]
    | succ k =>
      simp only [stir]
      exact Int.add_nonneg (Int.mul_nonneg (by omega) (ih _)) (ih _)

theorem stir_zero_above (n k : Nat) (h : n < k) : stir n k = 0 := by
  induction n generalizing k with
  | zero => cases k with
    | zero => omega
    | succ k => rfl
  | succ n ih => cases k with
    | zero => omega
    | succ k => simp [stir, ih (k+1) (by omega), ih k (by omega)]

theorem stir_diag (n : Nat) : stir n n = 1 := by
  induction n with
  | zero => rfl
  | succ n ih => simp [stir, stir_zero_above n (n+1) (by omega), ih]

theorem stir_pos (n k : Nat) (hk : 0 < k) (hkn : k ≤ n) : 0 < stir n k := by
  induction n generalizing k with
  | zero => omega
  | succ n ih =>
    by_cases h : k = n+1
    · subst k; rw [stir_diag]; decide
    cases k with
    | zero => omega
    | succ k =>
      simp only [stir]
      have hn : 0 < stir n (k+1) := ih _ (by omega) (by omega)
      have hx := Int.mul_pos (by omega : 0 < ((k+1 : Nat) : Int)) hn
      have hy := stir_nonneg n k
      omega

theorem stir_support (n k : Nat) (ha : 0 < stir n k) (hd : 0 < stir n (k+3)) :
  0 < stir n (k+1) ∧ 0 < stir n (k+2) := by
  have hn : k+3 ≤ n := by
    by_cases h : k+3 ≤ n
    · exact h
    · have hz := stir_zero_above n (k+3) (by omega)
      omega
  exact ⟨stir_pos n (k+1) (by omega) (by omega), stir_pos n (k+2) (by omega) (by omega)⟩

theorem stir_logconcave (n j : Nat) : stir n j * stir n (j+2) ≤ stir n (j+1) * stir n (j+1) := by
  induction n generalizing j with
  | zero => cases j <;> simp [stir]
  | succ n ih =>
    cases j with
    | zero =>
      simp only [stir, Int.zero_mul]
      exact Int.mul_nonneg (stir_nonneg (n+1) 1) (stir_nonneg (n+1) 1)
    | succ j =>
      have h := stirling_step (stir n j) (stir n (j+1)) (stir n (j+2)) (stir n (j+3))
        ((j+2 : Nat) : Int) (by omega) (stir_nonneg n j) (stir_nonneg n (j+1))
        (stir_nonneg n (j+2)) (stir_nonneg n (j+3)) (ih (j+1))
        (middle_gap _ _ _ _ (stir_nonneg n j) (stir_nonneg n (j+1))
          (stir_nonneg n (j+2)) (stir_nonneg n (j+3)) (ih j) (ih (j+1)) (stir_support n j)) (ih j)
      simp only [stir]
      -- Normalize the adjacent integer casts.
      have h1 : ((j+2 : Nat) : Int)-1 = ((j+1 : Nat) : Int) := by omega
      have h2 : ((j+2 : Nat) : Int)+1 = ((j+3 : Nat) : Int) := by omega
      rw [h1,h2] at h
      simpa [Int.pow_succ, Nat.add_assoc, Int.add_assoc] using h

theorem stir_adjacent_minor (n j : Nat) :
  stir (n+1) (j+1) * stir n j ≥ stir n (j+1) * stir (n+1) j := by
  cases j with
  | zero =>
    simp only [stir, Int.mul_zero]
    exact Int.mul_nonneg (stir_nonneg (n+1) 1) (stir_nonneg n 0)
  | succ j =>
    have h := stirling_minor (stir n j) (stir n (j+1)) (stir n (j+2))
      ((j+1 : Nat) : Int) (stir_nonneg n j) (stir_nonneg n (j+1)) (stir_nonneg n (j+2)) (stir_logconcave n j)
    have h1 : ((j+1 : Nat) : Int)+1 = ((j+2 : Nat) : Int) := by omega
    rw [h1] at h
    simpa [stir, Nat.add_assoc, Int.add_assoc] using h


theorem cross_trans (a b c d e f : Int) (hb : 0 ≤ b) (hd : 0 < d) (hf : 0 ≤ f)
  (h1 : a*d ≤ c*b) (h2 : c*f ≤ e*d) : a*f ≤ e*b := by
  have h3 := Int.mul_le_mul_of_nonneg_right h1 hf
  have h4 := Int.mul_le_mul_of_nonneg_right h2 hb
  have h5 : (a*f)*d ≤ (e*b)*d := by grind
  exact Int.le_of_mul_le_mul_right h5 hd

-- All row distances, not just the adjacent minor.
theorem stir_column_monotone (i delta j : Nat) (hj : 0<j) (hji : j≤i) :
  stir i (j+1) * stir (i+delta) j ≤ stir (i+delta) (j+1) * stir i j := by
  induction delta with
  | zero => simp [Int.mul_comm]
  | succ delta ih =>
    have hp := stir_pos (i+delta) j hj (by omega)
    have hm := stir_adjacent_minor (i+delta) j
    have h := cross_trans (stir i (j+1)) (stir i j) (stir (i+delta) (j+1))
      (stir (i+delta) j) (stir (i+delta+1) (j+1)) (stir (i+delta+1) j)
      (stir_nonneg i j) hp (stir_nonneg (i+delta+1) j) ih hm
    simpa [Nat.add_assoc] using h

-- Integer, denominator-free covariance. The four fields are arbitrary
-- integers; no unproved assertion about a particular distribution enters.
structure Entry where
  a : Int
  b : Int
  c : Int
  d : Int

def AC (x : Entry) := x.a*x.c
def BD (x : Entry) := x.b*x.d
def AD (x : Entry) := x.a*x.d
def BC (x : Entry) := x.b*x.c

def total (f : Entry → Int) (xs : List Entry) : Int := (xs.map f).sum

def good (x y : Entry) : Prop := 0 ≤ (x.a*y.b-y.a*x.b)*(x.c*y.d-y.c*x.d)

def cross (x : Entry) (xs : List Entry) : Int :=
  AC x*total BD xs + total AC xs*BD x - AD x*total BC xs - total AD xs*BC x

theorem cross_nonneg (x : Entry) (xs : List Entry) (h : ∀ y ∈ xs, good x y) : 0 ≤ cross x xs := by
  induction xs with
  | nil => simp [cross,total]
  | cons y ys ih =>
    have hg : good x y := h y (by simp)
    have hr := ih (fun z hz => h z (by simp [hz]))
    have hident : cross x (y::ys) = cross x ys + (x.a*y.b-y.a*x.b)*(x.c*y.d-y.c*x.d) := by
      simp [cross,total,AC,BD,AD,BC]
      grind
    rw [hident]
    exact Int.add_nonneg hr hg

theorem capped_covariance (xs : List Entry) (h : xs.Pairwise good) :
  total AD xs * total BC xs ≤ total AC xs * total BD xs := by
  induction xs with
  | nil => simp [total]
  | cons x ys ih =>
    have hpair := List.pairwise_cons.mp h
    have hc := cross_nonneg x ys hpair.1
    have hr := ih hpair.2
    have hident : total AC (x::ys)*total BD (x::ys)-total AD (x::ys)*total BC (x::ys) =
       total AC ys*total BD ys-total AD ys*total BC ys+cross x ys := by
      simp [cross,total,AC,BD,AD,BC]
      grind
    omega

#print axioms middle_gap
#print axioms stirling_step
#print axioms stirling_minor
#print axioms stir_logconcave
#print axioms stir_adjacent_minor
#print axioms stir_column_monotone
#print axioms capped_covariance
end KP84
