import Std

/-! The finite-dimensional algebraic core of the transport proof.
    Checked over exact rationals with arbitrary dimensions.  The analytic
    Brenier/Caffarelli, differentiation and integration steps are not formalized. -/
namespace HermiteTransport

def s : Nat → (Nat → Rat) → Rat
  | 0, _ => 0
  | n+1, f => s n f + f n

theorem s_congr (n : Nat) (f g : Nat → Rat)
    (h : ∀ i, i < n → f i = g i) : s n f = s n g := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [s]
    rw [ih (fun i hi => h i (by omega)), h n (by omega)]

theorem s_add (n : Nat) (f g : Nat → Rat) :
    s n (fun i => f i + g i) = s n f + s n g := by
  induction n with
  | zero => simp [s] <;> grind
  | succ n ih => simp only [s, ih]; grind

theorem s_mul (n : Nat) (a : Rat) (f : Nat → Rat) :
    s n (fun i => a * f i) = a * s n f := by
  induction n with
  | zero => simp [s] <;> grind
  | succ n ih => simp only [s, ih]; grind

theorem s_zero (n : Nat) : s n (fun _ => 0) = 0 := by
  induction n with
  | zero => rfl
  | succ n ih => simp [s, ih] <;> grind

theorem s_swap (m n : Nat) (f : Nat → Nat → Rat) :
    s m (fun i => s n (fun j => f i j)) =
    s n (fun j => s m (fun i => f i j)) := by
  induction m with
  | zero => simp only [s]; rw [s_zero]
  | succ m ih =>
    simp only [s]
    rw [s_add, ih]

theorem s_nonneg (n : Nat) (f : Nat → Rat)
    (h : ∀ i, i < n → 0 ≤ f i) : 0 ≤ s n f := by
  induction n with
  | zero => simp only [s]; decide
  | succ n ih =>
    simp only [s]
    exact Rat.add_nonneg (ih (fun i hi => h i (by omega))) (h n (by omega))

abbrev Matrix := Nat → Nat → Rat
abbrev Vec := Nat → Rat

def qform (n : Nat) (A : Matrix) (v : Vec) : Rat :=
  s n (fun i => s n (fun j => v i * A i j * v j))

def PSD (n : Nat) (A : Matrix) : Prop := ∀ v : Vec, 0 ≤ qform n A v

def traceProduct (n : Nat) (A B : Matrix) : Rat :=
  s n (fun i => s n (fun j => A i j * B j i))

def weightedOuterSum (m : Nat) (w : Vec) (u : Nat → Vec) : Matrix :=
  fun i j => s m (fun k => w k * u k i * u k j)

/-- The finite-dimensional trace identity, without symmetry assumptions on A. -/
theorem trace_weightedOuter (n m : Nat) (A : Matrix) (w : Vec) (u : Nat → Vec) :
    traceProduct n A (weightedOuterSum m w u) =
      s m (fun k => w k * qform n A (u k)) := by
  unfold traceProduct weightedOuterSum qform
  calc
    _ = s n (fun i => s n (fun j => s m (fun k => A i j * (w k * u k j * u k i)))) := by
      apply s_congr; intro i _; apply s_congr; intro j _
      symm; exact s_mul m (A i j) _
    _ = s n (fun i => s m (fun k => s n (fun j => A i j * (w k * u k j * u k i)))) := by
      apply s_congr; intro i _; exact s_swap n m _
    _ = s m (fun k => s n (fun i => s n (fun j => A i j * (w k * u k j * u k i)))) := s_swap n m _
    _ = s m (fun k => s n (fun i => s n (fun j => w k * (u k i * A i j * u k j)))) := by
      apply s_congr; intro k _; apply s_congr; intro i _; apply s_congr; intro j _; grind
    _ = s m (fun k => s n (fun i => w k * s n (fun j => u k i * A i j * u k j))) := by
      apply s_congr; intro k _; apply s_congr; intro i _; exact s_mul n (w k) _
    _ = _ := by
      apply s_congr; intro k _; exact s_mul n (w k) _

/-- A PSD factor and a nonnegative weighted sum of rank-one PSD factors have
    a nonnegative trace product.  All dimensions are symbolic, not enumerated. -/
theorem trace_nonneg (n m : Nat) (A : Matrix) (w : Vec) (u : Nat → Vec)
    (hA : PSD n A) (hw : ∀ k, k < m → 0 ≤ w k) :
    0 ≤ traceProduct n A (weightedOuterSum m w u) := by
  rw [trace_weightedOuter]
  exact s_nonneg m _ (fun k hk => Rat.mul_nonneg (hw k hk) (hA (u k)))

#print axioms trace_weightedOuter
#print axioms trace_nonneg
end HermiteTransport
