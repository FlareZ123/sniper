import Std

/-! Rational finite-sum algebra for the weighted localization theorem.
    No matrix or simplicial-complex API is assumed. The mathematical manuscript
    supplies the indexing by oriented faces and spectral/Rayleigh interpretation. -/
namespace WeightedLocalization17

set_option autoImplicit false

def ssum {α : Type} (l : List α) (f : α → Rat) : Rat := (l.map f).sum

def psum {α : Type} (l : List α) (f : α → α → Rat) : Rat :=
  match l with
  | [] => 0
  | x :: xs => ssum xs (f x) + psum xs f

theorem ssum_add {α : Type} (l : List α) (f g : α → Rat) :
    ssum l (fun x => f x + g x) = ssum l f + ssum l g := by
  induction l with
  | nil => simp [ssum] <;> grind
  | cons x xs ih => simp only [ssum, List.map_cons, List.sum_cons] at *; grind

theorem ssum_mul {α : Type} (l : List α) (f : α → Rat) (r : Rat) :
    ssum l (fun x => r * f x) = r * ssum l f := by
  induction l with
  | nil => simp [ssum] <;> grind
  | cons x xs ih => simp only [ssum, List.map_cons, List.sum_cons] at *; grind

theorem ssum_const {α : Type} (l : List α) (r : Rat) :
    ssum l (fun _ => r) = (l.length : Rat) * r := by
  induction l with
  | nil => simp [ssum] <;> grind
  | cons x xs ih => simp only [ssum, List.map_cons, List.sum_cons, List.length_cons, Rat.natCast_add] at *; grind

theorem ssum_congr {α : Type} (l : List α) (f g : α → Rat) (h : ∀ x, f x = g x) :
    ssum l f = ssum l g := by
  unfold ssum
  rw [List.map_congr_left (fun x _ => h x)]

theorem ssum_nonneg {α : Type} (l : List α) (f : α → Rat) (h : ∀ x ∈ l, 0 ≤ f x) :
    0 ≤ ssum l f := by
  induction l with
  | nil => simp [ssum] <;> grind
  | cons x xs ih =>
    have hx : 0 ≤ f x := h x (by simp)
    have hs : 0 ≤ ssum xs f := ih (fun y hy => h y (by simp [hy]))
    simpa [ssum] using Rat.add_nonneg hx hs

theorem psum_add {α : Type} (l : List α) (f g : α → α → Rat) :
    psum l (fun x y => f x y + g x y) = psum l f + psum l g := by
  induction l with
  | nil => simp [psum] <;> grind
  | cons x xs ih => simp only [psum, ssum_add, ih]; grind

theorem psum_mul {α : Type} (l : List α) (f : α → α → Rat) (r : Rat) :
    psum l (fun x y => r * f x y) = r * psum l f := by
  induction l with
  | nil => simp [psum] <;> grind
  | cons x xs ih => simp only [psum, ssum_mul, ih]; grind

theorem psum_congr {α : Type} (l : List α) (f g : α → α → Rat)
    (h : ∀ x y, f x y = g x y) : psum l f = psum l g := by
  induction l with
  | nil => simp [psum] <;> grind
  | cons x xs ih => simp only [psum, ih, ssum_congr xs (f x) (g x) (h x)]

theorem psum_nonneg {α : Type} (l : List α) (f : α → α → Rat)
    (h : ∀ x ∈ l, ∀ y ∈ l, 0 ≤ f x y) : 0 ≤ psum l f := by
  induction l with
  | nil => simp [psum] <;> grind
  | cons x xs ih =>
    have hx : 0 ≤ ssum xs (f x) := ssum_nonneg xs (f x) (fun y hy => h x (by simp) y (by simp [hy]))
    have hs : 0 ≤ psum xs f := ih (fun y hy z hz => h y (by simp [hy]) z (by simp [hz]))
    simpa [psum] using Rat.add_nonneg hx hs

def Q {α : Type} (l : List α) (a : α → Rat) : Rat := ssum l (fun x => a x ^ 2)
def S {α : Type} (l : List α) (a : α → Rat) : Rat := ssum l a
def C {α : Type} (l : List α) (a : α → Rat) : Rat := psum l (fun x y => a x * a y)
def P {α : Type} (l : List α) (a : α → Rat) : Rat := psum l (fun x y => (a x + a y)^2)

/-- The diagonal/cross-term expansion for arbitrary finite indexed coordinates. -/
theorem sum_square {α : Type} (l : List α) (a : α → Rat) :
    S l a ^ 2 = Q l a + 2 * C l a := by
  induction l with
  | nil => simp [S,Q,C,ssum,psum]; grind
  | cons x xs ih =>
    simp only [S,Q,C,ssum,List.map_cons,List.sum_cons,psum] at *
    have hx := ssum_mul xs a (a x)
    simp only [ssum] at hx
    rw [hx]
    grind

theorem row_pair_square {α : Type} (l : List α) (a : α → Rat) (r : Rat) :
    ssum l (fun y => (r + a y)^2) = (l.length : Rat) * r^2 + 2*r*S l a + Q l a := by
  have h := ssum_congr l (fun y => (r+a y)^2) (fun y => r^2+2*r*a y+a y^2) (by intro y; grind)
  rw [h, ssum_add, ssum_add, ssum_const, ssum_mul]
  rfl

/-- Each square coordinate occurs exactly n-1 times among unordered pairs. -/
theorem pair_square {α : Type} (l : List α) (a : α → Rat) :
    P l a = ((l.length : Rat)-1) * Q l a + 2 * C l a := by
  induction l with
  | nil => simp [P,Q,C,ssum,psum]; grind
  | cons x xs ih =>
    simp only [P,psum] at *
    rw [row_pair_square xs a (a x), ih]
    simp only [Q,C, S, ssum, psum, List.map_cons,List.sum_cons,List.length_cons,Rat.natCast_add]
    have hx := ssum_mul xs a (a x)
    simp only [ssum] at hx
    rw [hx]
    grind

/-- Arbitrary-size unweighted signless pair identity. No cardinality assumption. -/
theorem complete_pair_identity {α : Type} (l : List α) (a : α → Rat) :
    P l a + 2*((l.length : Rat)-2)*C l a = ((l.length : Rat)-1)*S l a^2 := by
  rw [pair_square, sum_square]
  grind

/-- Exact local identity used in the coverage-mass theorem. The weights M are
    arbitrary; the positivity hypothesis is needed only for the next theorem. -/
theorem weighted_local_identity {α : Type} (l : List α) (a : α → Rat)
    (M : α → α → Rat) (m : Rat) :
    psum l (fun i j => M i j * (a i + a j)^2) +
      2*((l.length : Rat)-2)*m*C l a =
      ((l.length : Rat)-1)*m*S l a^2 +
      psum l (fun i j => (M i j-m)*(a i+a j)^2) := by
  have h := psum_congr l (fun i j => M i j * (a i+a j)^2)
    (fun i j => m*(a i+a j)^2 + (M i j-m)*(a i+a j)^2) (by intro i j; grind)
  rw [h, psum_add, psum_mul]
  change m*P l a + _ + _ = _
  have he := complete_pair_identity l a
  grind

theorem square_nonneg (x : Rat) : 0 ≤ x^2 := by
  by_cases hx : 0 ≤ x
  · exact Rat.pow_nonneg hx
  · have hn : 0 ≤ -x := by grind
    have h := Rat.pow_nonneg (n:=2) hn
    grind

/-- All excess pair weights are nonnegative if the diamond inequalities hold. -/
theorem weighted_local_bound {α : Type} (l : List α) (a : α → Rat)
    (M : α → α → Rat) (m : Rat) (hM : ∀ i ∈ l, ∀ j ∈ l, m ≤ M i j) :
    ((l.length : Rat)-1)*m*S l a^2 ≤
      psum l (fun i j => M i j * (a i + a j)^2) +
      2*((l.length : Rat)-2)*m*C l a := by
  rw [weighted_local_identity]
  have h := psum_nonneg l (fun i j => (M i j-m)*(a i+a j)^2) (by
    intro i hi j hj
    have hd : 0 ≤ M i j-m := by have := hM i hi j hj; grind
    exact Rat.mul_nonneg hd (square_nonneg _))
  grind

/-- Two-edge threshold graph on three vertices: A^2+A is PSD. -/
theorem path3_nonneg (a b c : Rat) :
    0 ≤ 2*b^2 + (a+c)^2 + 2*b*(a+c) := by
  have h1 := square_nonneg b
  have h2 := square_nonneg (a+b+c)
  grind

/-- P4 gives a genuine obstruction to the naive threshold-graph PSD argument,
    not a counterexample to norm monotonicity. Coordinates (-2,1,1,-2). -/
theorem path4_negative :
    let a : Rat := -2
    let b : Rat := 1
    let c : Rat := 1
    let d : Rat := -2
    b^2+(a+c)^2+(b+d)^2+c^2+2*(a*b+b*c+c*d) = -2 := by grind

end WeightedLocalization17

#print axioms WeightedLocalization17.sum_square
#print axioms WeightedLocalization17.pair_square
#print axioms WeightedLocalization17.complete_pair_identity
#print axioms WeightedLocalization17.weighted_local_identity
#print axioms WeightedLocalization17.weighted_local_bound
#print axioms WeightedLocalization17.path3_nonneg
#print axioms WeightedLocalization17.path4_negative
