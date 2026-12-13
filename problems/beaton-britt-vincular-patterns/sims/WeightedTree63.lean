import Std

/-! The finite-vector algebra behind the weighted Callan-tree cutoff lemma.
    Integer evaluations of the polynomial weights are arbitrary, not bounded.
    The combinatorial interpretation of the transitions is in the manuscript. -/
namespace WeightedCallan

structure DegreeWeights where
  one : Int
  higher : List Int  -- indices 2,3,... (trailing zero padding is allowed)
  deriving Repr, DecidableEq

def total (w : DegreeWeights) : Int := w.one + w.higher.sum

def addScaled (s : Int) (xs ys : List Int) : List Int :=
  List.zipWith (fun x y => x+s*y) xs ys

theorem sum_addScaled (s : Int) (xs ys : List Int) (h : xs.length = ys.length) :
    (addScaled s xs ys).sum = xs.sum + s*ys.sum := by
  induction xs generalizing ys with
  | nil =>
    cases ys with
    | nil => simp [addScaled]
    | cons y ys => simp at h
  | cons x xs ih =>
    cases ys with
    | nil => simp at h
    | cons y ys =>
      have h' : xs.length = ys.length := by simpa using h
      change (x+s*y)+(addScaled s xs ys).sum = (x+xs.sum)+s*(y+ys.sum)
      rw [ih ys h']
      grind only

-- The degree >= 2 transition: d (x_d + b sum_{k>d} x_k).
def highStep (b : Int) (d : Nat) : List Int → List Int
  | [] => []
  | x :: xs => (Int.ofNat d * (x + b*xs.sum)) :: highStep b (d+1) xs

-- The degree >= 2 row of J(n,1,d) from D(n-1,d).
def initialHigh (b : Int) (d : Nat) : List Int → List Int
  | [] => []
  | x :: xs => ((b+Int.ofNat d-1)*x + b*Int.ofNat d*xs.sum) :: initialHigh b (d+1) xs

@[simp] theorem highStep_length (b : Int) (d : Nat) (xs : List Int) :
    (highStep b d xs).length = xs.length := by
  induction xs generalizing d with
  | nil => rfl
  | cons x xs ih => simp [highStep, ih]

theorem highStep_addScaled (b s : Int) (d : Nat) (xs ys : List Int)
    (h : xs.length = ys.length) :
    highStep b d (addScaled s xs ys) =
      addScaled s (highStep b d xs) (highStep b d ys) := by
  induction xs generalizing ys d with
  | nil => cases ys with
    | nil => rfl
    | cons y ys => simp at h
  | cons x xs ih =>
    cases ys with
    | nil => simp at h
    | cons y ys =>
      have h' : xs.length = ys.length := by simpa using h
      have hs := sum_addScaled s xs ys h'
      -- The remaining tail is exactly the induction hypothesis.
      change (Int.ofNat d * (x+s*y+b*(addScaled s xs ys).sum) ::
          highStep b (d+1) (addScaled s xs ys)) =
        (Int.ofNat d * (x+b*xs.sum) + s*(Int.ofNat d*(y+b*ys.sum))) ::
          addScaled s (highStep b (d+1) xs) (highStep b (d+1) ys)
      rw [ih (d+1) ys h', hs]
      congr 1
      grind

theorem initialHigh_eq (b : Int) (d : Nat) (xs : List Int) :
    initialHigh b d xs = addScaled (b-1) (highStep b d xs) xs := by
  induction xs generalizing d with
  | nil => rfl
  | cons x xs ih =>
    change ((b+Int.ofNat d-1)*x+b*Int.ofNat d*xs.sum) :: initialHigh b (d+1) xs =
      (Int.ofNat d*(x+b*xs.sum)+(b-1)*x) :: addScaled (b-1) (highStep b (d+1) xs) xs
    rw [ih (d+1)]
    congr 1
    grind

def mStep (b : Int) (w : DegreeWeights) : DegreeWeights :=
  ⟨w.one+b*w.higher.sum, highStep b 2 w.higher⟩

def jStep (b : Int) (w : DegreeWeights) : DegreeWeights :=
  ⟨total w, highStep b 2 w.higher⟩

def jBase (b : Int) (w : DegreeWeights) : DegreeWeights :=
  ⟨total w, initialHigh b 2 w.higher⟩

-- J differs from M by these opposite degree-1 and higher-degree terms.
def corrected (b : Int) (m w : DegreeWeights) : DegreeWeights :=
  ⟨m.one+(1-b)*w.higher.sum, addScaled (b-1) m.higher w.higher⟩

theorem total_corrected (b : Int) (m w : DegreeWeights)
    (h : m.higher.length = w.higher.length) : total (corrected b m w) = total m := by
  simp only [total, corrected, sum_addScaled _ _ _ h]
  grind

theorem base_identity (b : Int) (w : DegreeWeights) :
    jBase b w = corrected b (mStep b w) w := by
  simp only [jBase, corrected, mStep, total, initialHigh_eq]
  congr 1
  grind

theorem step_identity (b : Int) (w : DegreeWeights) :
    jStep b (corrected b (mStep b w) w) =
      corrected b (mStep b (mStep b w)) (mStep b w) := by
  have h : (mStep b w).higher.length = w.higher.length := highStep_length b 2 w.higher
  have ht := total_corrected b (mStep b w) w h
  have hh := highStep_addScaled b (b-1) 2 (mStep b w).higher w.higher h
  unfold jStep
  rw [ht]
  change DegreeWeights.mk (total (mStep b w))
      (highStep b 2 (addScaled (b-1) (mStep b w).higher w.higher)) =
    DegreeWeights.mk ((mStep b (mStep b w)).one + (1-b)*(mStep b w).higher.sum)
      (addScaled (b-1) (mStep b (mStep b w)).higher (mStep b w).higher)
  rw [hh]
  congr 1
  simp only [total, mStep]
  grind only

-- t=1 is the base; t>1 applies these transitions t-1 times.
def iterate (step : DegreeWeights → DegreeWeights) : Nat → DegreeWeights → DegreeWeights
  | 0, w => w
  | t+1, w => step (iterate step t w)

theorem iterate_m_length (b : Int) (t : Nat) (w : DegreeWeights) :
    (iterate (mStep b) t w).higher.length = w.higher.length := by
  induction t with
  | zero => rfl
  | succ t ih => simpa [iterate, mStep] using ih

-- Exact degree-vector refinement of the all-cutoff discrepancy.
theorem all_cutoff_discrepancies (b : Int) (t : Nat) (w : DegreeWeights) :
    iterate (jStep b) t (jBase b w) =
      corrected b (mStep b (iterate (mStep b) t w)) (iterate (mStep b) t w) := by
  induction t with
  | zero => exact base_identity b w
  | succ t ih =>
    simp only [iterate, ih]
    exact step_identity b (iterate (mStep b) t w)

-- The all-order weighted tree equality, conditional only on the explicit
-- combinatorial base and transition descriptions, valid for arbitrary inputs.
theorem all_cutoff_totals (b : Int) (t : Nat) (w : DegreeWeights) :
    total (iterate (jStep b) t (jBase b w)) =
      total (iterate (mStep b) (t+1) w) := by
  rw [all_cutoff_discrepancies]
  exact total_corrected b _ _ (highStep_length b 2 _)

#print axioms all_cutoff_discrepancies
#print axioms all_cutoff_totals

end WeightedCallan
