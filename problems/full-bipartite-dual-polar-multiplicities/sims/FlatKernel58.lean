import Std

/-! Scalar and finite-sum core for the flat restriction and full kernel theorem.
Geometry, form classification and distance regularity are proved analytically.
-/
namespace FlatKernel58

/-- Cross-multiplied normalization after restriction of flat neighbors. -/
theorem normalized_flat (q e s t f g : Int) (h : (q-1)*s+1=t) :
    (q-1)*((e-1)*s*f+t*g)+(e-1)*f = t*((q-1)*g+(e-1)*f) := by
  calc
    _ = ((q-1)*s+1)*((e-1)*f)+t*((q-1)*g) := by
      simp only [Int.mul_add, Int.add_mul, Int.one_mul]
      ac_rfl
    _ = _ := by rw [h, Int.mul_add]; ac_rfl

/-- The projective-functional count decomposes into kernel and extension fibers. -/
theorem lines_split (q a b s t : Int)
    (hs : (q-1)*s+1=a) (ht : (q-1)*t+1=b) :
    (q-1)*(s+a*t)+1=a*b := by
  calc
    _ = ((q-1)*s+1)+a*((q-1)*t) := by
      simp only [Int.mul_add]; ac_rfl
    _ = a*(1+(q-1)*t) := by rw [hs, Int.mul_add, Int.mul_one]
    _ = _ := by rw [Int.add_comm 1, ht]

def tri : Nat → Nat
  | 0 => 0
  | n+1 => tri n+n

theorem tri_add (a b : Nat) : tri (a+b)=tri a+tri b+a*b := by
  induction b with
  | zero => simp [tri]
  | succ b ih => rw [Nat.add_succ,tri,tri,ih,Nat.mul_succ]; omega

def chartSize (q E n : Nat) : Nat := E^n*q^(tri n)

/-- Extension count with a prescribed b-dimensional chart on the complement. -/
theorem chart_extension (q E b c : Nat) :
    chartSize q E (b+c)=chartSize q E b*(E^c*q^(b*c+tri c)) := by
  unfold chartSize
  rw [tri_add, Nat.pow_add E b c]
  simp only [Nat.pow_add]
  ac_rfl

def iterate {V : Type} (A : V → V) (v : V) : Nat → V
  | 0 => v
  | n+1 => A (iterate A v n)

/-- The full-rank primitive support is invariant under both operators;
then replacing one by the other is valid in every power, not just traces. -/
theorem power_on_invariant {V : Type} (A B : V → V) (P : V → Prop)
    (same : ∀ v, P v → A v=B v) (stable : ∀ v, P v → P (B v))
    (v : V) (hv : P v) (n : Nat) :
    iterate A v n = iterate B v n := by
  have h : ∀ n : Nat, P (iterate B v n) := by
    intro n
    induction n with
    | zero => exact hv
    | succ n ih => exact stable _ ih
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [iterate]
    rw [ih]
    exact same _ (h n)

def sumOver {α : Type} (xs : List α) (f : α → Int) : Int := (xs.map f).sum

theorem sumOver_congr {α : Type} (xs : List α) (f g : α → Int)
    (h : ∀ x ∈ xs, f x=g x) : sumOver xs f=sumOver xs g := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [sumOver,List.map_cons,List.sum_cons]
    rw [h x (by simp)]
    exact congrArg (fun z => g x+z) (ih (fun y hy => h y (by simp [hy])))

theorem sumOver_zero {α : Type} (xs : List α) : sumOver xs (fun _ => 0)=0 := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [sumOver] at ih ⊢; exact ih

theorem sumOver_add {α : Type} (xs : List α) (f g : α → Int) :
    sumOver xs (fun x => f x+g x)=sumOver xs f+sumOver xs g := by
  induction xs with
  | nil => simp [sumOver]
  | cons x xs ih =>
    simp only [sumOver,List.map_cons,List.sum_cons] at ih ⊢
    rw [ih]; ac_rfl

theorem sumOver_left {α : Type} (xs : List α) (c : Int) (f : α → Int) :
    sumOver xs (fun x => c*f x)=c*sumOver xs f := by
  induction xs with
  | nil => simp [sumOver]
  | cons x xs ih =>
    simp only [sumOver,List.map_cons,List.sum_cons] at ih ⊢
    rw [ih,Int.mul_add]

theorem sumOver_right {α : Type} (xs : List α) (c : Int) (f : α → Int) :
    sumOver xs (fun x => f x*c)=sumOver xs f*c := by
  simpa only [Int.mul_comm] using sumOver_left xs c f

/-- Exchange finite summation over kernel flags. -/
theorem sumOver_swap {α β : Type} (xs : List α) (ys : List β) (f : α → β → Int) :
    sumOver xs (fun x => sumOver ys (f x))=
      sumOver ys (fun y => sumOver xs (fun x => f x y)) := by
  induction xs with
  | nil =>
    change 0 = sumOver ys (fun _ => 0)
    exact (sumOver_zero ys).symm
  | cons x xs ih =>
    change sumOver ys (f x)+sumOver xs (fun u => sumOver ys (f u)) =
      sumOver ys (fun y => f x y+sumOver xs (fun u => f u y))
    rw [ih,sumOver_add]

/-- Generic moment inversion. Once the Gaussian incidence coefficients
are shown to have the indicated inverse, this identity gives the exact
weighted histogram, including the signed Möbius cancellation. -/
theorem invert_moments {α β : Type} (xs : List α) (ys : List β)
    (A : β → α → Int) (B : β → Int) (v : α → Int) :
    sumOver ys (fun y => B y*sumOver xs (fun x => A y x*v x)) =
      sumOver xs (fun x => sumOver ys (fun y => B y*A y x)*v x) := by
  calc
    _ = sumOver ys (fun y => sumOver xs (fun x => (B y*A y x)*v x)) := by
      apply sumOver_congr
      intro y _
      rw [← sumOver_left]
      apply sumOver_congr
      intro x _
      exact (Int.mul_assoc _ _ _).symm
    _ = sumOver xs (fun x => sumOver ys (fun y => (B y*A y x)*v x)) :=
      sumOver_swap ys xs _
    _ = _ := by
      apply sumOver_congr
      intro x _
      exact sumOver_right ys (v x) _

end FlatKernel58

#print axioms FlatKernel58.normalized_flat
#print axioms FlatKernel58.lines_split
#print axioms FlatKernel58.chart_extension
#print axioms FlatKernel58.power_on_invariant
#print axioms FlatKernel58.invert_moments
