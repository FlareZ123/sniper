import Lean
import Std

namespace Checkerboard49

-- Child-sibling encoding of an arbitrary finite rooted ordered forest.
inductive Forest (α : Type) where
  | nil : Forest α
  | cons : α → Forest α → Forest α → Forest α

def mass [Add α] [Zero α] : Forest α → α
  | .nil => 0
  | .cons d children siblings => (d + mass children) + mass siblings

inductive FlowForest (α : Type) where
  | nil : FlowForest α
  | cons : α → α → FlowForest α → FlowForest α → FlowForest α

-- Incoming flow is the sum of all demands in the rooted subtree.
def annotate [Add α] [Zero α] : Forest α → FlowForest α
  | .nil => .nil
  | .cons d children siblings =>
    .cons d (d + mass children) (annotate children) (annotate siblings)

def rootSum [Add α] [Zero α] : FlowForest α → α
  | .nil => 0
  | .cons _ incoming _ siblings => incoming + rootSum siblings

def balanced [Add α] [Zero α] : FlowForest α → Prop
  | .nil => True
  | .cons d incoming children siblings =>
    incoming = d + rootSum children ∧ balanced children ∧ balanced siblings

theorem annotateMass [Add α] [Zero α] (f : Forest α) :
    rootSum (annotate f) = mass f := by
  induction f with
  | nil => rfl
  | cons d c s hc hs => simp [annotate, rootSum, mass, hs]

theorem annotateBalanced [Add α] [Zero α] (f : Forest α) : balanced (annotate f) := by
  induction f with
  | nil => trivial
  | cons d c s hc hs =>
    exact ⟨congrArg (d + ·) (annotateMass c).symm, hc, hs⟩

-- Root flow vanishes when the total integer demand is zero.
theorem zeroRoot (d : Int) (children : Forest Int)
    (h : mass (.cons d children .nil) = 0) :
    rootSum (annotate (.cons d children .nil)) = 0 ∧
    balanced (annotate (.cons d children .nil)) :=
  ⟨(annotateMass _).trans h, annotateBalanced _⟩

-- The two jump increments at a proper crossing are opposite.
theorem crossingJumps (w1 w2 w3 w4 : Int) :
    (w1-w4)-(w2-w3) = w1-w2+w3-w4 ∧
    (w2-w1)-(w3-w4) = -(w1-w2+w3-w4) := by omega

theorem prescribeCrossing (a b delta : Int) :
    (a+delta)-a=delta ∧ (b-delta)-b= -delta ∧
    ((a+delta)-a)+((b-delta)-b)=0 := by omega

-- Finite sums, indexed by initial segments of the natural numbers.
def sumQ : Nat → (Nat → Rat) → Rat
  | 0, _ => 0
  | n+1, f => sumQ n f + f n

def sumZ : Nat → (Nat → Int) → Int
  | 0, _ => 0
  | n+1, f => sumZ n f + f n

theorem sumQ_congr (n : Nat) (f g : Nat → Rat)
    (h : ∀ i, i < n → f i = g i) : sumQ n f = sumQ n g := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [sumQ, sumQ, ih (fun i hi => h i (by omega)), h n (by omega)]

theorem sumQ_add (n : Nat) (f g : Nat → Rat) :
    sumQ n (fun i => f i + g i) = sumQ n f + sumQ n g := by
  induction n with
  | zero => simp [sumQ, Rat.add_zero]
  | succ n ih =>
    simp only [sumQ, ih]
    rw [Rat.add_assoc, ← Rat.add_assoc (sumQ n g), Rat.add_comm (sumQ n g) (f n), Rat.add_assoc, ← Rat.add_assoc]

theorem sumQ_mul_left (n : Nat) (a : Rat) (f : Nat → Rat) :
    sumQ n (fun i => a * f i) = a * sumQ n f := by
  induction n with
  | zero => simp [sumQ, Rat.mul_zero]
  | succ n ih => simp only [sumQ, ih, Rat.mul_add]

theorem sumQ_mul_right (n : Nat) (a : Rat) (f : Nat → Rat) :
    sumQ n (fun i => f i * a) = sumQ n f * a := by
  calc
    _ = sumQ n (fun i => a * f i) := sumQ_congr _ _ _ (fun i _ => Rat.mul_comm _ _)
    _ = a * sumQ n f := sumQ_mul_left _ _ _
    _ = _ := Rat.mul_comm _ _

theorem sumQ_zero (n : Nat) : sumQ n (fun _ => 0) = 0 := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [sumQ, ih, Rat.add_zero]

theorem sumQ_swap (m n : Nat) (f : Nat → Nat → Rat) :
    sumQ m (fun i => sumQ n (fun j => f i j)) =
    sumQ n (fun j => sumQ m (fun i => f i j)) := by
  induction m with
  | zero => simp only [sumQ, sumQ_zero]
  | succ m ih =>
    simp only [sumQ, ih]
    exact (sumQ_add n _ _).symm

theorem sumQ_delta (n k : Nat) (f : Nat → Rat) (hk : k < n) :
    sumQ n (fun i => if k=i then f i else 0) = f k := by
  induction n with
  | zero => omega
  | succ n ih =>
    by_cases h : k=n
    · subst k
      rw [sumQ, ite_eq_left rfl]
      have hz : sumQ n (fun i => if n=i then f i else 0) = 0 := by
        rw [sumQ_congr n _ (fun _ => 0) (fun i hi => ite_eq_right (by omega)), sumQ_zero]
      rw [hz, Rat.zero_add]
    · rw [sumQ, ite_eq_right h, ih (by omega), Rat.add_zero]

theorem sumZ_cast (n : Nat) (f : Nat → Int) :
    (sumZ n f : Rat) = sumQ n (fun i => (f i : Rat)) := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [sumZ, sumQ, Rat.intCast_add, ih]

-- If integer dual rows are a left inverse of an integer column matrix,
-- any rational combination representing an integer vector has integer
-- coefficients. This is exactly the algebra of the checkerboard saturation.
theorem integralCoefficients (e c : Nat) (a w : Nat → Nat → Int)
    (z : Nat → Int) (x : Nat → Rat)
    (hz : ∀ i, i < e → (z i : Rat) = sumQ c (fun j => (a i j : Rat) * x j))
    (hw : ∀ k j, k < c → j < c →
      sumQ e (fun i => (w k i : Rat) * (a i j : Rat)) = if k=j then 1 else 0)
    (k : Nat) (hk : k < c) :
    x k = (sumZ e (fun i => w k i * z i) : Rat) := by
  rw [sumZ_cast]
  simp only [Rat.intCast_mul]
  symm
  calc
    sumQ e (fun i => (w k i : Rat) * (z i : Rat))
        = sumQ e (fun i => (w k i : Rat) * sumQ c (fun j => (a i j : Rat) * x j)) :=
          sumQ_congr _ _ _ (fun i hi => by rw [hz i hi])
    _ = sumQ e (fun i => sumQ c (fun j => ((w k i : Rat) * (a i j : Rat)) * x j)) := by
      apply sumQ_congr
      intro i _
      rw [← sumQ_mul_left]
      exact sumQ_congr _ _ _ (fun j _ => (Rat.mul_assoc _ _ _).symm)
    _ = sumQ c (fun j => sumQ e (fun i => ((w k i : Rat) * (a i j : Rat)) * x j)) := sumQ_swap _ _ _
    _ = sumQ c (fun j => (if k=j then 1 else 0) * x j) := by
      apply sumQ_congr
      intro j hj
      rw [sumQ_mul_right, hw k j hk hj]
    _ = sumQ c (fun j => if k=j then x j else 0) := by
      apply sumQ_congr
      intro j _
      split <;> simp [Rat.one_mul, Rat.zero_mul]
    _ = x k := sumQ_delta _ _ _ hk

#print axioms annotateBalanced
#print axioms zeroRoot
#print axioms crossingJumps
#print axioms integralCoefficients
end Checkerboard49
