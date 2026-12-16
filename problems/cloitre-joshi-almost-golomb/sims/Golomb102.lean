import Std

namespace Golomb102

-- A finite sliding window with zero extension encoded by a 0 at index 0.
def win (a : Nat → Nat) (m : Nat) : Nat → Nat
  | 0 => 0
  | r+1 => a (m-r) + win a m r

theorem win_congr (a b : Nat → Nat) (m r : Nat)
    (h : ∀ i, i ≤ m → a i = b i) : win a m r = win b m r := by
  induction r with
  | zero => rfl
  | succ r ih => simp only [win, h (m-r) (Nat.sub_le _ _), ih]

-- A verified one-step decoder. Source facts: monotonicity, no skipped values,
-- and the first occurrence of m≥3 is at the window sum win a m r.
theorem source_next (a : Nat → Nat) (r n : Nat)
    (hn : 1 ≤ n) (hm : 2 ≤ a (n-1))
    (hmono : ∀ i j, i ≤ j → a i ≤ a j)
    (hstep : ∀ i, a (i+1) ≤ a i+1)
    (hfirst : ∀ m i, 3 ≤ m → (m ≤ a i ↔ win a m r ≤ i)) :
    a n = if win a (a (n-1)+1) r ≤ n then a (n-1)+1 else a (n-1) := by
  have h₁ := hmono (n-1) n (by omega)
  have h₂ := hstep (n-1)
  have he : n-1+1=n := by omega
  rw [he] at h₂
  have h₃ := hfirst (a (n-1)+1) n (by omega)
  split <;> rename_i h <;> omega

-- General finite prefix computation: after the given correct initial block,
-- the run law determines one new entry using only previously known indices.
def entry (xs : Array Nat) (i : Nat) : Nat := xs[i]?.getD 0

def next (r : Nat) (xs : Array Nat) : Array Nat :=
  let n := xs.size
  let m := entry xs (n-1)
  xs.push (if win (entry xs) (m+1) r ≤ n then m+1 else m)

def extend (r : Nat) : Nat → Array Nat → Array Nat
  | 0, xs => xs
  | k+1, xs => extend r k (next r xs)

theorem next_size (r : Nat) (xs : Array Nat) : (next r xs).size = xs.size+1 := by
  simp [next]

theorem next_correct (r : Nat) (a : Nat → Nat) (xs : Array Nat)
    (hn : 1 ≤ xs.size) (hm : 2 ≤ a (xs.size-1))
    (hgap : a (xs.size-1)+1 < xs.size)
    (hprefix : ∀ i, i < xs.size → entry xs i = a i)
    (hmono : ∀ i j, i ≤ j → a i ≤ a j)
    (hstep : ∀ i, a (i+1) ≤ a i+1)
    (hfirst : ∀ m i, 3 ≤ m → (m ≤ a i ↔ win a m r ≤ i)) :
    ∀ i, i < (next r xs).size → entry (next r xs) i = a i := by
  intro i hi
  have hp := hprefix (xs.size-1) (by omega)
  have hw : win (entry xs) (a (xs.size-1)+1) r = win a (a (xs.size-1)+1) r :=
    win_congr _ _ _ _ (by intro j hj; apply hprefix; omega)
  rw [next_size] at hi
  by_cases h : i < xs.size
  · have hne : i ≠ xs.size := by omega
    simpa [next, entry, Array.getElem?_push, h, hne] using hprefix i h
  · have hi' : i=xs.size := by omega
    subst i
    simp only [next, entry, Array.getElem?_push, ↓reduceIte, Option.getD_some]
    change (if win (entry xs) (entry xs (xs.size-1)+1) r ≤ xs.size then entry xs (xs.size-1)+1 else entry xs (xs.size-1)) = a xs.size
    rw [hp, hw, source_next a r xs.size hn hm hmono hstep hfirst]

-- If the start has two or more unused index positions, the decoder never
-- loses that property because source increments are at most one.
theorem extend_correct (r k : Nat) (a : Nat → Nat) (xs : Array Nat)
    (hn : 1 ≤ xs.size) (hm : 2 ≤ a (xs.size-1))
    (hgap : a (xs.size-1)+1 < xs.size)
    (hprefix : ∀ i, i < xs.size → entry xs i = a i)
    (hmono : ∀ i j, i ≤ j → a i ≤ a j)
    (hstep : ∀ i, a (i+1) ≤ a i+1)
    (hfirst : ∀ m i, 3 ≤ m → (m ≤ a i ↔ win a m r ≤ i)) :
    (extend r k xs).size = xs.size+k ∧
    ∀ i, i < (extend r k xs).size → entry (extend r k xs) i = a i := by
  induction k generalizing xs with
  | zero => exact ⟨by simp [extend], hprefix⟩
  | succ k ih =>
    have hs := next_size r xs
    have hh := next_correct r a xs hn hm hgap hprefix hmono hstep hfirst
    have hmono' := hmono (xs.size-1) xs.size (by omega)
    have hstep' := hstep (xs.size-1)
    have he : xs.size-1+1=xs.size := by omega
    rw [he] at hstep'
    have hn' : 1 ≤ (next r xs).size := by omega
    have hm' : 2 ≤ a ((next r xs).size-1) := by rw [hs]; simpa using Nat.le_trans hm hmono'
    have hg' : a ((next r xs).size-1)+1 < (next r xs).size := by rw [hs]; simp only [Nat.add_sub_cancel]; omega
    obtain ⟨sz, hp⟩ := ih (next r xs) hn' hm' hg' hh
    constructor
    · simp only [extend]; omega
    · exact hp

-- Positive lower-bound margin, with denominators cleared and no floating point.
def good (r n M v : Nat) : Bool :=
  let D := (r-1)*v - (r+1)*M
  decide (0 < D ∧ (r-1)^2*n^2 < r*D^2)

def smallStart (r : Nat) : Array Nat :=
  if r=2 then #[0,1,2,2,3,4,4] else #[0,1,2,2,2]

def smallN : Array Nat := #[239,173,666,484,205,311,438,611,145,139,145,169,187,209,232,264,289,318,341,381,413,446,476,520,556]

def smallPrefix (r : Nat) : Array Nat :=
  extend r (entry smallN (r-2)+1-(smallStart r).size) (smallStart r)

def smallCheck (r : Nat) : Bool :=
  let n := entry smallN (r-2)
  let xs := smallPrefix r
  let M := if r≤4 then r else entry xs r
  good r n M (entry xs n)

-- Executable replay (Lean VM, not a proof by reduction).
#eval (List.range 25).all (fun i => smallCheck (i+2))

#print axioms source_next
#print axioms extend_correct


-- A second decoder for the classical self-describing Golomb sequence.
def gNext (xs : Array Nat) : Array Nat :=
  let n := xs.size
  let m := entry xs (n-1)
  xs.push (if win (entry xs) m (m+1) < n then m+1 else m)

def gExtend : Nat → Array Nat → Array Nat
  | 0, xs => xs
  | k+1, xs => gExtend k (gNext xs)

def gPrefix := gExtend 1020 #[0,1,2,2]

def middleCheck (r : Nat) : Bool :=
  let T := win (entry gPrefix) (r-1) r
  let D := (r-1)*(2+T) - (r+1)*entry gPrefix (r-1)
  decide (0 < D ∧ r^3*(r-1)^2 < D^2)

#eval (List.range 997).all (fun i => middleCheck (i+27))
#eval (List.range 10).all (fun i => (win (entry gPrefix) (i+1) (i+2))^3 ≤ (i+2)^5)

-- The 25 reported scalar witnesses also pass reduction in the kernel.
def smallVals : Array Nat := #[175,106,340,221,88,123,160,209,52,48,48,54,57,61,65,72,76,81,84,92,97,102,106,114,119]
def smallMs : Array Nat := #[2,3,4,3,3,4,4,4,5,5,5,6,6,6,6,7,7,7,7,8,8,8,8,9,9]
theorem small_scalar : (List.range 25).all (fun i => good (i+2) (entry smallN i) (entry smallMs i) (entry smallVals i)) = true := by decide

theorem cutoff_scalar : 1024 < 1125 - 96 := by decide
#print axioms small_scalar
#print axioms cutoff_scalar

end Golomb102
