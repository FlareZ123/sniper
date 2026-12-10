import Std

namespace MedialPaletteCover65

variable {A : Type}

-- A cross-collision in two fibers of u transports the entire row palette.
theorem crossFiberLift (m : A -> A -> A)
    (med : forall a b c d, m (m a b) (m c d) = m (m a c) (m b d))
    (a x y u : A) (h : m a x = m a y) :
    forall s, m (m a s) (m x u) = m (m a s) (m y u) := by
  intro s
  calc
    m (m a s) (m x u) = m (m a x) (m s u) := med a s x u
    _ = m (m a y) (m s u) := by rw [h]
    _ = m (m a s) (m y u) := (med a s y u).symm

-- The entire composition factors through either endpoint of a product.
theorem compositionFactor (m : A -> A -> A)
    (comm : forall a b, m a b = m b a)
    (med : forall a b c d, m (m a b) (m c d) = m (m a c) (m b d))
    (a b u x : A) :
    m (m a b) (m u x) = m (m b u) (m a x) := by
  calc
    m (m a b) (m u x) = m (m a b) (m x u) := by rw [comm u x]
    _ = m (m a x) (m b u) := med a b x u
    _ = m (m b u) (m a x) := comm _ _

-- If three row maps agree via a common row, agreement is transitive.
theorem commonNeighborAgreement (f g h : A -> A) (x : A)
    (hf : f x = h x) (hg : g x = h x) : f x = g x := hf.trans hg.symm

-- Splitting input columns never decreases the sum of separate overlaps.
theorem minSplit (a b c d : Nat) :
    min a b + min c d <= min (a+c) (b+d) := by
  omega

theorem splitBudget (inside outside total R : Nat)
    (h : inside + outside <= total) (ht : total <= R) : outside <= R - inside := by
  omega

theorem heavyOwner (a b k : Nat) (h : min a b <= k) (ha : k < a) : b <= k := by
  omega

theorem twoMulLeSquares (a b : Nat) : 2*a*b <= a*a+b*b := by
  rcases Nat.le_total a b with hab | hba
  · obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hab
    simp only [Nat.mul_add, Nat.add_mul]
    rw [Nat.mul_comm d a]
    simp only [Nat.mul_assoc]
    omega
  · obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hba
    simp only [Nat.mul_add, Nat.add_mul]
    simp only [Nat.mul_assoc]
    rw [Nat.mul_comm d b]
    omega

-- A scalar list form of Cauchy's inequality, including zero support.
theorem crossTermSum (a : Nat) (xs : List Nat) :
    2*a*xs.sum <= xs.length*(a*a) + (xs.map (fun x => x*x)).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := twoMulLeSquares a x
    simp only [List.sum_cons, List.length_cons, List.map_cons, Nat.mul_add, Nat.add_mul,
      Nat.one_mul]
    omega

theorem listCauchy (xs : List Nat) :
    xs.sum*xs.sum <= xs.length*(xs.map (fun x => x*x)).sum := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have hc := crossTermSum a xs
    simp only [List.sum_cons, List.length_cons, List.map_cons, Nat.mul_add, Nat.add_mul,
      Nat.one_mul] at *
    rw [Nat.mul_comm xs.sum a]
    rw [Nat.mul_assoc] at hc
    omega

-- Removing zeros preserves both sums, so only nonzero matrix entries count.
theorem sumFilterPos (xs : List Nat) : (xs.filter (fun x => x > 0)).sum = xs.sum := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    by_cases h : a > 0
    · simp [h, ih]
    · have ha : a = 0 := by omega
      simp [ha, ih]

theorem squareSumFilterPos (xs : List Nat) :
    ((xs.filter (fun x => x > 0)).map (fun x => x*x)).sum = (xs.map (fun x => x*x)).sum := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    by_cases h : a > 0
    · simp [h, ih]
    · have ha : a = 0 := by omega
      simp [ha, ih]

theorem supportCauchy (xs : List Nat) :
    xs.sum*xs.sum <= (xs.filter (fun x => x > 0)).length * (xs.map (fun x => x*x)).sum := by
  have h := listCauchy (xs.filter (fun x => x > 0))
  rw [sumFilterPos, squareSumFilterPos] at h
  exact h

-- For a Gram matrix, the input htrace follows by entrywise dot Cauchy.
theorem gramSupportBound (entries : List Nat) (trace : Nat)
    (htrace : (entries.map (fun x => x*x)).sum <= trace*trace) :
    entries.sum*entries.sum <= (entries.filter (fun x => x > 0)).length*(trace*trace) := by
  exact Nat.le_trans (supportCauchy entries) (Nat.mul_le_mul_left _ htrace)

-- Entrywise Gram Cauchy for arbitrary lists of paired natural entries.
def dot (xs : List (Nat × Nat)) : Nat := (xs.map (fun p => p.1*p.2)).sum

def leftSq (xs : List (Nat × Nat)) : Nat := (xs.map (fun p => p.1*p.1)).sum

def rightSq (xs : List (Nat × Nat)) : Nat := (xs.map (fun p => p.2*p.2)).sum

theorem crossDotSum (a b : Nat) (xs : List (Nat × Nat)) :
    2*a*b*dot xs <= a*a*rightSq xs + b*b*leftSq xs := by
  induction xs with
  | nil => simp [dot, leftSq, rightSq]
  | cons p xs ih =>
    have hp := twoMulLeSquares (a*p.2) (b*p.1)
    simp only [dot, leftSq, rightSq, List.map_cons, List.sum_cons,
      Nat.mul_add, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] at *
    omega

theorem dotCauchy (xs : List (Nat × Nat)) :
    dot xs*dot xs <= leftSq xs*rightSq xs := by
  induction xs with
  | nil => simp [dot, leftSq, rightSq]
  | cons p xs ih =>
    have hc := crossDotSum p.1 p.2 xs
    have heq : 2*p.1*p.2*dot xs = p.1*p.2*dot xs + p.1*p.2*dot xs := by
      rw [show (2 : Nat) = 1+1 by decide, Nat.add_mul, Nat.add_mul, Nat.add_mul, Nat.one_mul]
    rw [heq] at hc
    simp only [dot, leftSq, rightSq, List.map_cons, List.sum_cons,
      Nat.mul_add, Nat.add_mul, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] at *
    omega

#print axioms crossFiberLift
#print axioms compositionFactor
#print axioms commonNeighborAgreement
#print axioms minSplit
#print axioms splitBudget
#print axioms heavyOwner
#print axioms twoMulLeSquares
#print axioms crossTermSum
#print axioms listCauchy
#print axioms sumFilterPos
#print axioms squareSumFilterPos
#print axioms supportCauchy
#print axioms gramSupportBound
#print axioms crossDotSum
#print axioms dotCauchy

end MedialPaletteCover65
