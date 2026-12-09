import Std

namespace HermiteStrongAgent20

def sum : Nat → (Nat → Rat) → Rat
  | 0, _ => 0
  | n+1, f => sum n f + f n

theorem sum_congr (n : Nat) (f g : Nat → Rat)
    (h : ∀ i, i < n → f i = g i) : sum n f = sum n g := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [sum]
    rw [ih (fun i hi => h i (by omega)), h n (by omega)]

theorem sum_add (n : Nat) (f g : Nat → Rat) :
    sum n (fun i => f i + g i) = sum n f + sum n g := by
  induction n with
  | zero => simp [sum] <;> grind
  | succ n ih => simp only [sum, ih]; grind

theorem sum_mul (n : Nat) (a : Rat) (f : Nat → Rat) :
    sum n (fun i => a * f i) = a * sum n f := by
  induction n with
  | zero => simp [sum] <;> grind
  | succ n ih => simp only [sum, ih]; grind

theorem sum_nonneg (n : Nat) (f : Nat → Rat)
    (h : ∀ i, i < n → 0 ≤ f i) : 0 ≤ sum n f := by
  induction n with
  | zero => simp [sum]
  | succ n ih =>
    simp only [sum]
    exact Rat.add_nonneg (ih (fun i hi => h i (by omega))) (h n (by omega))

theorem sum_le (n : Nat) (f g : Nat → Rat)
    (h : ∀ i, i < n → f i ≤ g i) : sum n f ≤ sum n g := by
  induction n with
  | zero => simp [sum]
  | succ n ih =>
    simp only [sum]
    have h1 := ih (fun i hi => h i (by omega))
    have h2 := h n (by omega)
    grind

abbrev Vec := Nat → Rat

def normSq (n : Nat) (u : Vec) : Rat := sum n (fun i => u i * u i)

def qform (n : Nat) (A : Nat → Nat → Rat) (u : Vec) : Rat :=
  sum n (fun i => sum n (fun j => u i * A i j * u j))

-- A curvature lower bound on each quadratic form yields a lower bound
-- for every weighted spectral contraction, in arbitrary finite dimension.
theorem strongSpectral (n m : Nat) (A : Nat → Nat → Rat) (w : Vec)
    (u : Nat → Vec) (lam : Rat)
    (hA : ∀ v, lam * normSq n v ≤ qform n A v)
    (hw : ∀ k, k < m → 0 ≤ w k) :
    lam * sum m (fun k => w k * normSq n (u k)) ≤
      sum m (fun k => w k * qform n A (u k)) := by
  rw [← sum_mul]
  apply sum_le
  intro k hk
  have h := Rat.mul_le_mul_of_nonneg_left (hA (u k)) (hw k hk)
  grind

-- Use any proved trace lower bound and nonnegative integration weight.
theorem weightedCurvature (q lower tr lam w : Rat)
    (h : lam * tr ≤ q) (ht : lower ≤ tr) (hl : 0 ≤ lam)
    (hw : 0 ≤ w) : w * (lam * lower) ≤ w * q := by
  have h1 := Rat.mul_le_mul_of_nonneg_left ht hl
  exact Rat.mul_le_mul_of_nonneg_left (Rat.le_trans h1 h) hw

-- The exact identity behind sharpness for a ball and a quadratic test.
-- The ball volume/surface and second-moment formulas are separate analytic inputs.
theorem ballMomentDeficit (n V R lam c I P : Rat)
    (hI : (n+2)*I = (n+2)*V*c + lam*n*V*R*R/2)
    (hP : R*P = n*V*(c+lam*R*R/2)) :
    (n+2)*R*P - (n+2)*n*I = lam*n*V*R*R := by
  calc
    _ = (n+2)*(R*P) - n*((n+2)*I) := by grind
    _ = _ := by rw [hP,hI]; grind

-- Exact strong convexity remainder in finite outer expansion: the
-- first-order transport moment and second-order Taylor term add.
theorem expansionRemainder (j second t lam m R : Rat)
    (hj : lam*m*R ≤ j) (hs : lam*m ≤ second)
    (ht : 0 ≤ t) :
    lam*m*(t*R + t*t/2) ≤ t*j + (t*t/2)*second := by
  have h1 := Rat.mul_le_mul_of_nonneg_left hj ht
  have ht2 : 0 ≤ t*t/2 := by
    have := Rat.mul_nonneg ht ht
    grind
  have h2 := Rat.mul_le_mul_of_nonneg_left hs ht2
  grind

#print axioms strongSpectral
#print axioms weightedCurvature
#print axioms ballMomentDeficit
#print axioms expansionRemainder
end HermiteStrongAgent20
