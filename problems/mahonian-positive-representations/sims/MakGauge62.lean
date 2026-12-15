import Std

namespace MakGauge62

/-- Integer finite sum over 0,...,n-1. -/
def sumN (f : Nat → Int) : Nat → Int
  | 0 => 0
  | n+1 => sumN f n + f n

theorem sumN_sub (f g : Nat → Int) (n : Nat) :
    sumN (fun i => f i - g i) n = sumN f n - sumN g n := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [sumN, ih]; omega

theorem sumN_congr (f g : Nat → Int) (n : Nat)
    (h : ∀ i, i < n → f i = g i) : sumN f n = sumN g n := by
  induction n with
  | zero => rfl
  | succ n ih =>
      simp only [sumN]
      rw [ih (fun i hi => h i (by omega)), h n (by omega)]

theorem telescope (f : Nat → Int) (n : Nat) :
    sumN (fun i => f i - f (i+1)) n = f 0 - f n := by
  induction n with
  | zero => simp [sumN]
  | succ n ih => simp only [sumN, ih]; omega

/-- The left gauge sum over every ordered pair of disjoint consecutive
    two-letter windows in a word of length n+3. -/
def leftDiff (w : Nat → Int) (ell : Int → Int → Int → Int) (n : Nat) : Int :=
  sumN (fun j => sumN (fun i =>
    ell (w i) (w (j+2)) (w (j+3)) -
    ell (w (i+1)) (w (j+2)) (w (j+3))) (j+1)) n

theorem leftGauge (w : Nat → Int) (ell : Int → Int → Int → Int) (n : Nat) :
    leftDiff w ell n =
      sumN (fun j => ell (w 0) (w (j+2)) (w (j+3))) n -
      sumN (fun j => ell (w (j+1)) (w (j+2)) (w (j+3))) n := by
  unfold leftDiff
  rw [← sumN_sub]
  apply sumN_congr
  intro j hj
  exact telescope (fun i => ell (w i) (w (j+2)) (w (j+3))) (j+1)

/-- The right gauge sum on the same pair domain, indexing by the left window. -/
def rightDiff (w : Nat → Int) (rho : Int → Int → Int → Int) (n : Nat) : Int :=
  sumN (fun i => sumN (fun j =>
    rho (w i) (w (i+1)) (w (i+2+j)) -
    rho (w i) (w (i+1)) (w (i+3+j))) (n-i)) n

theorem rightGauge (w : Nat → Int) (rho : Int → Int → Int → Int) (n : Nat) :
    rightDiff w rho n =
      sumN (fun i => rho (w i) (w (i+1)) (w (i+2))) n -
      sumN (fun i => rho (w i) (w (i+1)) (w (n+2))) n := by
  unfold rightDiff
  rw [← sumN_sub]
  apply sumN_congr
  intro i hi
  have h := telescope (fun j => rho (w i) (w (i+1)) (w (i+2+j))) (n-i)
  simp only [Nat.add_zero] at h
  have he : i+2+(n-i) = n+2 := by omega
  rw [he] at h
  rw [← h]
  apply sumN_congr
  intro j hj
  have he2 : i+2+(j+1) = i+3+j := by omega
  rw [he2]

/-- Indicator for an integer comparison. -/
def bit (p : Prop) [Decidable p] : Int := if p then 1 else 0

def q0 (x a b y : Int) : Int := bit (x>a ∧ x>y) + bit (b>y ∧ x<y)
def ell (x b y : Int) : Int := bit (x<y ∧ b<y)
def qstar (x a b y : Int) : Int := q0 x a b y + ell x b y - ell a b y

theorem qstar_formula (x a b y : Int) (xy : x ≠ y) (ay : a ≠ y) (byy : b ≠ y) :
    qstar x a b y =
      if b > y then bit (x > a ∨ x < y)
      else bit (a > y ∧ (x > a ∨ x < y)) := by
  simp only [qstar, q0, ell, bit]
  split <;> split <;> split <;> split <;> split <;> omega

theorem qstar_range (x a b y : Int) (xy : x ≠ y) (ay : a ≠ y) (byy : b ≠ y) :
    0 ≤ qstar x a b y ∧ qstar x a b y ≤ 1 := by
  rw [qstar_formula x a b y xy ay byy]
  unfold bit
  split <;> split <;> omega

#print axioms telescope
#print axioms leftGauge
#print axioms rightGauge
#print axioms qstar_formula
#print axioms qstar_range

end MakGauge62
