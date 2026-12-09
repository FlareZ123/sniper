import Std

namespace ClusterRecovery

abbrev sumOn (xs : List ι) (f : ι → Rat) : Rat := (xs.map f).sum

@[simp] theorem sumOn_nil (f : ι → Rat) : sumOn [] f = 0 := rfl
@[simp] theorem sumOn_cons (x : ι) (xs : List ι) (f : ι → Rat) :
    sumOn (x :: xs) f = f x + sumOn xs f := rfl

theorem sumOn_nonneg (xs : List ι) (f : ι → Rat)
    (h : ∀ i ∈ xs, 0 ≤ f i) : 0 ≤ sumOn xs f := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun i hi => h i (by simp [hi]))
    simp only [sumOn_cons]
    grind

theorem sumOn_le (xs : List ι) (f g : ι → Rat)
    (h : ∀ i ∈ xs, f i ≤ g i) : sumOn xs f ≤ sumOn xs g := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun i hi => h i (by simp [hi]))
    simp only [sumOn_cons]
    grind

theorem sumOn_add (xs : List ι) (f g : ι → Rat) :
    sumOn xs (fun i => f i + g i) = sumOn xs f + sumOn xs g := by
  induction xs with
  | nil => simp only [sumOn_nil]; grind
  | cons x xs ih =>
    simp only [sumOn_cons, ih]
    grind

theorem sumOn_mul (xs : List ι) (f : ι → Rat) (c : Rat) :
    sumOn xs (fun i => c * f i) = c * sumOn xs f := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [sumOn_cons, ih]
    grind

theorem sumOn_swap (xs : List ι) (ys : List κ) (f : ι → κ → Rat) :
    sumOn xs (fun i => sumOn ys (f i)) = sumOn ys (fun j => sumOn xs (fun i => f i j)) := by
  induction xs with
  | nil =>
    simp only [sumOn_nil]
    induction ys with
    | nil => simp
    | cons y ys ih => rw [sumOn_cons, ih]; grind
  | cons x xs ih =>
    simp only [sumOn_cons, ih]
    rw [sumOn_add]

theorem square_nonneg (a : Rat) : 0 ≤ a*a := by
  rcases (Rat.le_total : 0 ≤ a ∨ a ≤ 0) with h | h
  · exact Rat.mul_nonneg h h
  · have hh : 0 ≤ -a := by grind
    have H := Rat.mul_nonneg hh hh
    grind

theorem square_mono (a b : Rat) (ha : 0 ≤ a) (hab : a ≤ b) : a*a ≤ b*b := by
  have h1 : 0 ≤ b-a := by grind
  have h2 : 0 ≤ b+a := by grind
  have H := Rat.mul_nonneg h1 h2
  grind

-- A finite weighted Cauchy-Schwarz inequality, including zero total weight.
theorem weightedCS (xs : List ι) (w a : ι → Rat)
    (hw : ∀ i ∈ xs, 0 ≤ w i) :
    (sumOn xs (fun i => w i * a i)) * (sumOn xs (fun i => w i * a i)) ≤
      (sumOn xs w) * (sumOn xs (fun i => w i * (a i * a i))) := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := hw x (by simp)
    have ht : ∀ i ∈ xs, 0 ≤ w i := fun i hi => hw i (by simp [hi])
    have H := ih ht
    have V : 0 ≤ sumOn xs (fun i => w i * ((a i - a x)*(a i - a x))) :=
      sumOn_nonneg xs _ (fun i hi => Rat.mul_nonneg (ht i hi) (square_nonneg _))
    have V' : 0 ≤ sumOn xs (fun i => w i * (a i*a i)) +
          ((-2 * a x) * sumOn xs (fun i => w i * a i) + (a x*a x) * sumOn xs w) := by
      have eq : (fun i => w i * ((a i - a x)*(a i - a x))) =
          (fun i => w i * (a i*a i) + ((-2 * a x)*(w i*a i) + (a x*a x)*w i)) := by
        funext i; grind
      rw [eq, sumOn_add, sumOn_add, sumOn_mul, sumOn_mul] at V
      exact V
    have V'' := Rat.mul_nonneg hx V'
    simp only [sumOn_cons]
    grind

-- Finite Schur estimate with explicit row and column sums. Index occurrences
-- are counted with multiplicity; the theorem does not require NoDup.
theorem schurHalf (xs : List ι) (w : ι → ι → Rat) (a : ι → Rat)
    (hw : ∀ i ∈ xs, ∀ j ∈ xs, 0 ≤ w i j)
    (hr : ∀ i ∈ xs, sumOn xs (w i) ≤ 1/2)
    (hc : ∀ j ∈ xs, sumOn xs (fun i => w i j) ≤ 1/2) :
    sumOn xs (fun i => (sumOn xs (fun j => w i j*a j)) *
                        (sumOn xs (fun j => w i j*a j))) ≤
    (1/4) * sumOn xs (fun j => a j*a j) := by
  have Hrow : ∀ i ∈ xs,
      (sumOn xs (fun j => w i j*a j))*(sumOn xs (fun j => w i j*a j)) ≤
      (1/2) * sumOn xs (fun j => w i j*(a j*a j)) := by
    intro i hi
    have H := weightedCS xs (w i) a (hw i hi)
    have hn := sumOn_nonneg xs (fun j => w i j*(a j*a j))
      (fun j hj => Rat.mul_nonneg (hw i hi j hj) (square_nonneg _))
    have H2 := Rat.mul_le_mul_of_nonneg_left (hr i hi) hn
    grind
  have H1 := sumOn_le xs _ _ Hrow
  rw [sumOn_mul, sumOn_swap xs xs (fun i j => w i j*(a j*a j))] at H1
  have Hcol : ∀ j ∈ xs, sumOn xs (fun i => w i j*(a j*a j)) ≤ (1/2)*(a j*a j) := by
    intro j hj
    have eq : (fun i => w i j*(a j*a j)) = (fun i => (a j*a j)*w i j) := by
      funext i; grind
    rw [eq, sumOn_mul]
    have H := Rat.mul_le_mul_of_nonneg_left (hc j hj) (square_nonneg (a j))
    grind
  have H2 := sumOn_le xs _ _ Hcol
  rw [sumOn_mul] at H2
  have H3 := Rat.mul_le_mul_of_nonneg_left H2 (by grind : (0:Rat) ≤ 1/2)
  grind

-- If A <= B + W A with W a nonnegative Schur-half matrix, then ||A||_2 <= 2||B||_2.
theorem recoveryL2 (xs : List ι) (w : ι → ι → Rat) (a b : ι → Rat)
    (ha : ∀ i ∈ xs, 0 ≤ a i) (_hb : ∀ i ∈ xs, 0 ≤ b i)
    (hw : ∀ i ∈ xs, ∀ j ∈ xs, 0 ≤ w i j)
    (hr : ∀ i ∈ xs, sumOn xs (w i) ≤ 1/2)
    (hc : ∀ j ∈ xs, sumOn xs (fun i => w i j) ≤ 1/2)
    (h : ∀ i ∈ xs, a i ≤ b i + sumOn xs (fun j => w i j*a j)) :
    sumOn xs (fun i => a i*a i) ≤ 4 * sumOn xs (fun i => b i*b i) := by
  let e : ι → Rat := fun i => sumOn xs (fun j => w i j*a j)
  have he : ∀ i ∈ xs, 0 ≤ e i := by
    intro i hi
    exact sumOn_nonneg xs _ (fun j hj => Rat.mul_nonneg (hw i hi j hj) (ha j hj))
  have Hpoint : ∀ i ∈ xs, a i*a i ≤ 2*(b i*b i) + 2*(e i*e i) := by
    intro i hi
    have H := square_mono (a i) (b i+e i) (ha i hi) (h i hi)
    have H2 := square_nonneg (b i-e i)
    grind
  have H1 := sumOn_le xs _ _ Hpoint
  rw [sumOn_add, sumOn_mul, sumOn_mul] at H1
  have H2 : sumOn xs (fun i => e i*e i) ≤ (1/4)*sumOn xs (fun i => a i*a i) :=
    schurHalf xs w a hw hr hc
  grind

#print axioms weightedCS
#print axioms schurHalf
#print axioms recoveryL2
end ClusterRecovery
