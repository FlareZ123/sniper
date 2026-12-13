import Std

/- All-order algebraic degree-discrepancy core of the weighted Callan-tree lemma.
   Integer specialization at arbitrary b,c; the proof uses only ring identities.
   The combinatorial interpretation of each row is justified in the review. -/
namespace CallanCutoff

def addRows : List Int -> List Int -> List Int
  | x :: xs, y :: ys => (x+y) :: addRows xs ys
  | _, _ => []

def scale (s : Int) (xs : List Int) : List Int := xs.map (s * .)

def tailStep (b d : Int) : List Int -> List Int
  | [] => []
  | x :: xs => d * (x + b * xs.sum) :: tailStep b (d+1) xs

theorem scale_length (s : Int) (xs : List Int) : (scale s xs).length = xs.length := by
  simp [scale]

theorem tail_length (b d : Int) (xs : List Int) : (tailStep b d xs).length = xs.length := by
  induction xs generalizing d with
  | nil => rfl
  | cons x xs ih => simp [tailStep, ih]

theorem sum_scale (s : Int) (xs : List Int) : (scale s xs).sum = s*xs.sum := by
  induction xs with
  | nil => simp [scale]
  | cons x xs ih =>
    change s*x + (scale s xs).sum = s * (x + xs.sum)
    rw [ih]
    grind

theorem sum_addRows (xs ys : List Int) (h : xs.length = ys.length) :
    (addRows xs ys).sum = xs.sum + ys.sum := by
  induction xs generalizing ys with
  | nil =>
    cases ys with
    | nil => rfl
    | cons y ys => simp at h
  | cons x xs ih =>
    cases ys with
    | nil => simp at h
    | cons y ys =>
      have h' : xs.length = ys.length := by simpa using h
      change x+y + (addRows xs ys).sum = (x+xs.sum)+(y+ys.sum)
      rw [ih ys h']
      grind

theorem tail_add (b d : Int) (xs ys : List Int) (h : xs.length = ys.length) :
    tailStep b d (addRows xs ys) = addRows (tailStep b d xs) (tailStep b d ys) := by
  induction xs generalizing ys d with
  | nil => cases ys <;> simp_all [tailStep, addRows]
  | cons x xs ih =>
    cases ys with
    | nil => simp at h
    | cons y ys =>
      have h' : xs.length = ys.length := by simpa using h
      simp only [addRows, tailStep]
      rw [sum_addRows xs ys h', ih (d+1) ys h']
      congr 1
      grind

theorem tail_scale (b d s : Int) (xs : List Int) :
    tailStep b d (scale s xs) = scale s (tailStep b d xs) := by
  induction xs generalizing d with
  | nil => rfl
  | cons x xs ih =>
    change d*(s*x+b*(scale s xs).sum) :: tailStep b (d+1) (scale s xs) =
      s*(d*(x+b*xs.sum)) :: scale s (tailStep b (d+1) xs)
    rw [sum_scale, ih]
    congr 1
    grind

structure Row where
  one : Int
  rest : List Int
  deriving DecidableEq

def Row.total (r : Row) : Int := r.one + r.rest.sum

def mStep (b : Int) (r : Row) : Row :=
  { one := r.one + b*r.rest.sum, rest := tailStep b 2 r.rest }

def jStep (b : Int) (r : Row) : Row :=
  { one := r.total, rest := tailStep b 2 r.rest }

def correction (b : Int) (m prev : Row) : Row :=
  { one := m.one + (1-b)*prev.rest.sum,
    rest := addRows m.rest (scale (b-1) prev.rest) }

theorem correction_total (b : Int) (m prev : Row) (h : m.rest.length = prev.rest.length) :
    (correction b m prev).total = m.total := by
  have h' : m.rest.length = (scale (b-1) prev.rest).length := by simpa [scale] using h
  simp only [correction, Row.total]
  rw [sum_addRows _ _ h', sum_scale]
  grind

theorem discrepancy_step (b : Int) (prev : Row) :
    jStep b (correction b (mStep b prev) prev) =
    correction b (mStep b (mStep b prev)) (mStep b prev) := by
  have h : (mStep b prev).rest.length = prev.rest.length := by simp [mStep, tail_length]
  have h' : (mStep b prev).rest.length = (scale (b-1) prev.rest).length := by simpa [scale] using h
  have ht := correction_total b (mStep b prev) prev h
  unfold jStep correction mStep at *
  simp only at *
  rw [tail_add _ _ _ _ h', tail_scale]
  congr 1
  simp only [Row.total] at ht |-
  rw [ht]
  grind

def jBaseTail (b d : Int) : List Int -> List Int
  | [] => []
  | x :: xs => ((b+d-1)*x+b*d*xs.sum) :: jBaseTail b (d+1) xs

theorem base_tail (b d : Int) (xs : List Int) :
    jBaseTail b d xs = addRows (tailStep b d xs) (scale (b-1) xs) := by
  induction xs generalizing d with
  | nil => rfl
  | cons x xs ih =>
    change ((b+d-1)*x+b*d*xs.sum) :: jBaseTail b (d+1) xs =
      (d*(x+b*xs.sum)+(b-1)*x) :: addRows (tailStep b (d+1) xs) (scale (b-1) xs)
    rw [ih]
    congr 1
    grind

def jBase (b : Int) (r : Row) : Row :=
  { one := r.total, rest := jBaseTail b 2 r.rest }

theorem base_discrepancy (b : Int) (r : Row) :
    jBase b r = correction b (mStep b r) r := by
  simp only [jBase, correction, mStep, Row.total, base_tail]
  congr 1
  grind

def mIter (b : Int) : Nat -> Row -> Row
  | 0, r => r
  | n+1, r => mStep b (mIter b n r)

def jIter (b : Int) : Nat -> Row -> Row
  | 0, r => r
  | n+1, r => jStep b (jIter b n r)

theorem all_discrepancies (b : Int) (n : Nat) (r : Row) :
    jIter b n (correction b (mStep b r) r) =
    correction b (mStep b (mIter b n r)) (mIter b n r) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [jIter, mIter, ih]
    exact discrepancy_step b (mIter b n r)

theorem all_cutoff_totals (b : Int) (n : Nat) (r : Row) :
    (jIter b n (correction b (mStep b r) r)).total = (mIter b (n+1) r).total := by
  rw [all_discrepancies]
  exact correction_total b _ _ (by simp [mStep, tail_length])

theorem weighted_tree_cutoff (b : Int) (t : Nat) (r : Row) :
    (jIter b t (jBase b r)).total = (mIter b (t+1) r).total := by
  rw [base_discrepancy]
  exact all_cutoff_totals b t r

#print axioms weighted_tree_cutoff
#print axioms all_discrepancies
end CallanCutoff
