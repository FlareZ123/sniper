import Std
namespace MinPlusBalance29

-- The three aggregate quadratic sums in the reflection identity.
def sumA : List (Rat × Rat) → Rat
  | [] => 0
  | (a,_)::t => a*a+sumA t
def sumB : List (Rat × Rat) → Rat
  | [] => 0
  | (_,b)::t => b*b+sumB t
def sumAB : List (Rat × Rat) → Rat
  | [] => 0
  | (a,b)::t => a*b+sumAB t
def sumDiff : List (Rat × Rat) → Rat
  | [] => 0
  | (a,b)::t => (a-b)*(a-b)+sumDiff t

theorem sqNonneg (x : Rat) : 0 ≤ x*x := by
  rcases (Rat.le_total (a := 0) (b := x)) with h | h
  · exact Rat.mul_nonneg h h
  · have hn : 0 ≤ -x := by grind
    have hs := Rat.mul_nonneg hn hn
    grind

theorem sumANonneg (xs : List (Rat × Rat)) : 0 ≤ sumA xs := by
  induction xs with
  | nil => simp [sumA]
  | cons x xs ih =>
    rcases x with ⟨a,b⟩
    have h := sqNonneg a
    simp only [sumA]
    grind

theorem sumDiffNonneg (xs : List (Rat × Rat)) : 0 ≤ sumDiff xs := by
  induction xs with
  | nil => simp [sumDiff]
  | cons x xs ih =>
    rcases x with ⟨a,b⟩
    have h := sqNonneg (a-b)
    simp only [sumDiff]
    grind

theorem squareIdentity (xs : List (Rat × Rat)) :
    sumDiff xs = sumA xs + sumB xs - 2*sumAB xs := by
  induction xs with
  | nil => simp [sumA,sumB,sumAB,sumDiff] <;> grind
  | cons x xs ih =>
    rcases x with ⟨a,b⟩
    simp only [sumA,sumB,sumAB,sumDiff]
    grind

-- In the application b_i=a_(K+1-i); equal square sums follow from reversal.
theorem reflectionPSD (p : Rat) (hp : 0 ≤ p) (hhalf : 2*p ≤ 1)
    (xs : List (Rat × Rat)) (heq : sumA xs = sumB xs) :
    0 ≤ (1-p)*sumA xs-p*sumAB xs := by
  have hA := sumANonneg xs
  have hD := sumDiffNonneg xs
  have hi := squareIdentity xs
  have hnon : 0 ≤ 1-2*p := by grind
  have hmul := Rat.mul_nonneg hnon hA
  have hmul2 := Rat.mul_nonneg hp hD
  have he : 2*((1-p)*sumA xs-p*sumAB xs) = 2*((1-2*p)*sumA xs)+p*sumDiff xs := by grind
  grind

-- Convexity of the diagonal follows from the reflection gap for two laws.
theorem diagonalMixture (a b c t : Rat) (ht : 0 ≤ t) (ht1 : t ≤ 1)
    (h : 2*c ≤ a+b) :
    t*t*a+2*t*(1-t)*c+(1-t)*(1-t)*b ≤ t*a+(1-t)*b := by
  have h0 : 0 ≤ 1-t := by grind
  have h1 : 0 ≤ t*(1-t) := Rat.mul_nonneg ht h0
  have h2 : 0 ≤ a+b-2*c := by grind
  have h3 := Rat.mul_nonneg h1 h2
  grind

-- A change of one input changes either capped gate by at most the capped
-- change of that input. Use an arbitrary nonnegative sibling mass z.
theorem capSumChange (a b z k : Rat) (hab : b ≤ a) (hz : 0 ≤ z) :
    min (a+z) k-min (b+z) k ≤ min a k-min b k := by
  simp only [Rat.min_def]
  split <;> split <;> split <;> split <;> grind

theorem capMinChange (a b z k : Rat) (hab : b ≤ a) :
    min (min a z) k-min (min b z) k ≤ min a k-min b k := by
  simp only [Rat.min_def]
  repeat' split <;> grind

theorem tailSquareChange (a b : Rat) (hb : 0 ≤ b) (hab : b ≤ a) (ha : a ≤ 1) :
    0 ≤ a*a-b*b ∧ a*a-b*b ≤ 2*(a-b) := by
  have h1 : 0 ≤ a-b := by grind
  have h2 : 0 ≤ a+b := by grind
  have h3 : 0 ≤ 2-a-b := by grind
  have h4 := Rat.mul_nonneg h1 h2
  have h5 := Rat.mul_nonneg h1 h3
  constructor <;> grind

theorem strictTailSquareChange (a b : Rat) (hab : b < a) (ha : a ≤ 1) :
    a*a-b*b < 2*(a-b) := by
  have h1 : 0 < a-b := by grind
  have h2 : 0 < 2-a-b := by grind
  have h3 := Rat.mul_pos h1 h2
  grind

inductive Tree where
  | leaf
  | fork (left right : Tree)

def leaves : Tree → Nat
  | .leaf => 1
  | .fork a b => leaves a+leaves b

-- The depth mixture starts at level h, each fork splitting its weight 1/2.
def avg (f : Nat → Rat) : Tree → Nat → Rat
  | .leaf, h => f h
  | .fork a b, h => (avg f a (h+1)+avg f b (h+1))/2

theorem avgOne (t : Tree) (h : Nat) : avg (fun _ => 1) t h = 1 := by
  induction t generalizing h with
  | leaf => simp [avg]
  | fork a b ihA ihB => simp [avg,ihA,ihB] <;> grind

theorem avgPower (t : Tree) (h : Nat) :
    avg (fun n => (2 : Rat)^n) t h = (leaves t : Rat)*(2 : Rat)^h := by
  induction t generalizing h with
  | leaf => simp [avg,leaves]
  | fork a b ihA ihB =>
    simp only [avg,ihA,ihB,leaves,Rat.natCast_add,Rat.pow_succ]
    grind

theorem avgMono (f g : Nat → Rat) (hle : ∀ i, f i ≤ g i) (t : Tree) (h : Nat) :
    avg f t h ≤ avg g t h := by
  induction t generalizing h with
  | leaf => exact hle h
  | fork a b ihA ihB =>
    simp only [avg]
    have h1 := ihA (h+1)
    have h2 := ihB (h+1)
    grind

theorem avgAffine (a b : Rat) (t : Tree) (h : Nat) :
    avg (fun n => a+b*(2 : Rat)^n) t h = a+b*(leaves t : Rat)*(2 : Rat)^h := by
  induction t generalizing h with
  | leaf => simp [avg,leaves]
  | fork l r ihL ihR =>
    simp only [avg,ihL,ihR,leaves,Rat.natCast_add,Rat.pow_succ]
    grind

-- The dyadic Jensen step: a supporting affine line bounds every depth law.
theorem dyadicJensen (f : Nat → Rat) (a b : Rat) (t : Tree)
    (hs : ∀ n, f n ≤ a+b*(2 : Rat)^n) :
    avg f t 0 ≤ a+b*(leaves t : Rat) := by
  have h := avgMono f (fun n => a+b*(2 : Rat)^n) hs t 0
  rw [avgAffine] at h
  simpa using h

#print axioms sqNonneg
#print axioms sumANonneg
#print axioms sumDiffNonneg
#print axioms squareIdentity
#print axioms reflectionPSD
#print axioms diagonalMixture
#print axioms capSumChange
#print axioms capMinChange
#print axioms tailSquareChange
#print axioms strictTailSquareChange
#print axioms avgOne
#print axioms avgPower
#print axioms avgMono
#print axioms avgAffine
#print axioms dyadicJensen
end MinPlusBalance29
