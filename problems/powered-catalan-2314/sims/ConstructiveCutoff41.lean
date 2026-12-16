import Std

/-! The local block-history algebra for a constructive weighted Callan-tree
cutoff bijection. Zero-based block start, positive block length. `N` marks
branching and leftmost singleton; `M` marks only branching. -/
namespace ConstructiveCutoff41

structure Op where
  start : Nat
  len : Nat
  deriving DecidableEq, Repr

def S : Op := ⟨0, 1⟩
def full (k : Nat) : Op := ⟨0,k⟩
def Valid (k : Nat) (o : Op) : Prop := 1 ≤ o.len ∧ o.start + o.len ≤ k
def next (k : Nat) (o : Op) : Nat := k - o.len + 1

def m (o : Op) : Nat := if 1 < o.len then 1 else 0
def n (o : Op) : Nat := m o + if o = S then 1 else 0

theorem valid_pos {k : Nat} {o : Op} (h : Valid k o) : 0 < k := by
  unfold Valid at h; omega

theorem next_pos (k : Nat) (o : Op) : 0 < next k o := by
  unfold next; omega

theorem special_valid (k : Nat) (h : 0 < k) : Valid k S := by
  simp [Valid,S]; omega

theorem special_next (k : Nat) (h : 0 < k) : next k S = k := by
  simp [next,S]; omega

-- Swap the N and M *roles*. Swap actual operations exactly when one
-- and only one of them is the leftmost singleton, which preserves degree.
def slide (a b : Op) : Op × Op :=
  if (a = S ∧ b ≠ S) ∨ (a ≠ S ∧ b = S) then (b,a) else (a,b)

theorem slide_involution (a b : Op) : slide (slide a b).1 (slide a b).2 = (a,b) := by
  by_cases ha : a=S <;> by_cases hb : b=S <;> simp [slide,ha,hb]

theorem slide_weight (a b : Op) : m (slide a b).1 + n (slide a b).2 = n a + m b := by
  by_cases ha : a=S <;> by_cases hb : b=S <;> simp [slide,ha,hb,n] <;> omega

theorem slide_valid (k : Nat) (a b : Op) (ha : Valid k a) (hb : Valid (next k a) b) :
    Valid k (slide a b).1 ∧ Valid (next k (slide a b).1) (slide a b).2 ∧
      next (next k (slide a b).1) (slide a b).2 = next (next k a) b := by
  have hk : 0 < k := valid_pos ha
  by_cases h1 : a=S <;> by_cases h2 : b=S
  · subst a; subst b; simpa [slide] using And.intro ha hb
  · subst a
    have hb' : Valid k b := by simpa [special_next k hk] using hb
    simp [slide,h2,special_next k hk,special_next (next k b) (next_pos k b)]
    exact ⟨hb',special_valid _ (next_pos k b)⟩
  · subst b
    simp [slide,h1,special_next k hk,special_next (next k a) (next_pos k a)]
    exact ⟨special_valid k hk,ha⟩
  · simp [slide,h1,h2]; exact ⟨ha,hb⟩

-- The root-discounted N step is matched to an M step by exchanging
-- the full block and the first singleton. The exchange may change degree.
def rowSwap (k : Nat) (o : Op) : Op :=
  if k = 1 then o else if o=S then full k else if o=full k then S else o

theorem full_valid (k : Nat) (hk : 0 < k) : Valid k (full k) := by
  simp [Valid,full]; omega

theorem full_next (k : Nat) : next k (full k) = 1 := by simp [next,full]

theorem full_ne (k : Nat) (hk : k ≠ 1) : full k ≠ S := by
  intro h; have h' := congrArg Op.len h; exact hk h'

theorem row_involution (k : Nat) (o : Op) : rowSwap k (rowSwap k o) = o := by
  by_cases hk : k=1
  · simp [rowSwap,hk]
  · have hf := full_ne k hk
    by_cases hS : o=S
    · subst o; simp [rowSwap,hk,hf]
    · by_cases hF : o=full k
      · subst o; simp [rowSwap,hk,hf]
      · simp [rowSwap,hk,hS,hF]

theorem row_valid (k : Nat) (o : Op) (ho : Valid k o) : Valid k (rowSwap k o) := by
  have hk := valid_pos ho
  by_cases h1 : k=1
  · simpa [rowSwap,h1] using ho
  · by_cases hS : o=S
    · simp [rowSwap,h1,hS]; exact full_valid k hk
    · by_cases hF : o=full k
      · subst o; simpa [rowSwap,h1,full_ne k h1] using special_valid k hk
      · simpa [rowSwap,h1,hS,hF] using ho

theorem next_eq_one_iff_full (k : Nat) (o : Op) (ho : Valid k o) :
    next k o = 1 ↔ o = full k := by
  rcases o with ⟨a,b⟩
  simp [Valid] at ho
  simp [next,full]
  omega

theorem row_weight (k : Nat) (o : Op) (ho : Valid k o) :
    n o = m (rowSwap k o) + (if next k o=1 then 1 else 0) := by
  have hk := valid_pos ho
  by_cases h1 : k=1
  · subst k
    have hf : next 1 o=1 := by unfold next; unfold Valid at ho; omega
    have hs : o=S := (next_eq_one_iff_full 1 o ho).mp hf
    subst o; simp [n,m,rowSwap,S,next]
  · have hgt : 1 < k := by omega
    by_cases hS : o=S
    · subst o; simp [rowSwap,h1,n,m,full,S,hgt,next]; omega
    · by_cases hF : o=full k
      · subst o; simp [rowSwap,h1,n,m,full,S,hgt,next]
      · have hn : next k o ≠ 1 := fun h => hF ((next_eq_one_iff_full k o ho).mp h)
        simp [rowSwap,h1,hS,hF,n,hn]

-- Moving a distinguished N through an arbitrary list of M steps.
def TraceValid (k : Nat) : List Op → Prop
  | [] => True
  | a::xs => Valid k a ∧ TraceValid (next k a) xs

def finish (k : Nat) : List Op → Nat
  | [] => k
  | a::xs => finish (next k a) xs

def weightM : List Op → Nat
  | [] => 0
  | a::xs => m a + weightM xs

def weightFirst (a : Op) (xs : List Op) : Nat := n a + weightM xs

def weightLast : List Op → Nat
  | [] => 0
  | [a] => n a
  | a::b::xs => m a + weightLast (b::xs)

def moveN (a : Op) : List Op → List Op
  | [] => [a]
  | b::xs => (slide a b).1 :: moveN (slide a b).2 xs

theorem moveN_nonempty (a : Op) (xs : List Op) : moveN a xs ≠ [] := by
  cases xs <;> simp [moveN]

theorem weightLast_cons (a : Op) (xs : List Op) (hx : xs ≠ []) :
    weightLast (a::xs) = m a + weightLast xs := by
  cases xs with
  | nil => contradiction
  | cons b ys => rfl

theorem moveN_weight (a : Op) (xs : List Op) : weightLast (moveN a xs) = weightFirst a xs := by
  induction xs generalizing a with
  | nil => simp [moveN,weightLast,weightFirst,weightM]
  | cons b xs ih =>
    simp only [moveN]
    rw [weightLast_cons _ _ (moveN_nonempty _ _), ih]
    have h := slide_weight a b
    change m (slide a b).1 + (n (slide a b).2 + weightM xs) = n a + (m b + weightM xs)
    omega

theorem moveN_valid (k : Nat) (a : Op) (xs : List Op) (h : TraceValid k (a::xs)) :
    TraceValid k (moveN a xs) ∧ finish k (moveN a xs) = finish k (a::xs) := by
  induction xs generalizing k a with
  | nil => simpa [moveN] using And.intro h (rfl : finish k [a] = finish k [a])
  | cons b xs ih =>
    rcases h with ⟨ha,hb,ht⟩
    obtain ⟨h1,h2,h3⟩ := slide_valid k a b ha hb
    have htail : TraceValid (next k (slide a b).1) ((slide a b).2::xs) := by
      exact ⟨h2,h3 ▸ ht⟩
    obtain ⟨hv,he⟩ := ih _ _ htail
    constructor
    · exact ⟨h1,hv⟩
    · simp only [moveN,finish] at *
      rw [he,h3]

-- Explicit inverse: move the N role back to the first step.
def pullN (a : Op) : List Op → List Op
  | [] => [a]
  | b::xs =>
    match pullN b xs with
    | [] => []
    | c::cs => (slide a c).1 :: (slide a c).2 :: cs

theorem pull_move (a : Op) (xs : List Op) :
    match moveN a xs with
    | [] => False
    | b::ys => pullN b ys = a::xs := by
  induction xs generalizing a with
  | nil => simp [moveN,pullN]
  | cons b xs ih =>
    simp only [moveN]
    -- `moveN` always has a head. The recursive inverse recovers the
    -- distinguished operation and the unchanged original tail.
    have h := ih (slide a b).2
    generalize he : moveN (slide a b).2 xs = ys at *
    cases ys with
    | nil => exact False.elim (moveN_nonempty _ _ he)
    | cons c cs =>
      change pullN (slide a b).1 (c::cs) = a::b::xs
      rw [pullN,h]
      simp [slide_involution]

def swapLast (k : Nat) : List Op → List Op
  | [] => []
  | [a] => [rowSwap k a]
  | a::b::xs => a :: swapLast (next k a) (b::xs)

theorem swapLast_valid (k : Nat) (xs : List Op) (h : TraceValid k xs) :
    TraceValid k (swapLast k xs) := by
  induction xs generalizing k with
  | nil => trivial
  | cons a xs ih =>
    cases xs with
    | nil => exact ⟨row_valid k a h.1, trivial⟩
    | cons b ys => exact ⟨h.1, ih _ h.2⟩

theorem swapLast_weight (k : Nat) (xs : List Op) (h : TraceValid k xs) (hne : xs ≠ []) :
    weightLast xs = weightM (swapLast k xs) + (if finish k xs=1 then 1 else 0) := by
  induction xs generalizing k with
  | nil => contradiction
  | cons a xs ih =>
    cases xs with
    | nil =>
      change n a = m (rowSwap k a) + 0 + (if next k a=1 then 1 else 0)
      simpa using row_weight k a h.1
    | cons b ys =>
      have hi := ih (next k a) h.2 (by simp)
      change m a + weightLast (b::ys) = (m a + weightM (swapLast (next k a) (b::ys))) + (if finish (next k a) (b::ys)=1 then 1 else 0)
      rw [hi]
      omega

theorem constructive_cutoff (k : Nat) (a : Op) (xs : List Op) (h : TraceValid k (a::xs)) :
    TraceValid k (swapLast k (moveN a xs)) ∧
    weightFirst a xs = weightM (swapLast k (moveN a xs)) + (if finish k (a::xs)=1 then 1 else 0) := by
  obtain ⟨hv,he⟩ := moveN_valid k a xs h
  have hw := swapLast_weight k (moveN a xs) hv (moveN_nonempty a xs)
  rw [moveN_weight,he] at hw
  exact ⟨swapLast_valid k _ hv,hw⟩

-- The first-leaf shift is a bijection from an arbitrary block on degree k
-- to a block on degree k+1 not ending at the last child. It is the same
-- pair of start/length parameters, rather than the same physical children.
theorem shift_nonlast (k : Nat) (o : Op) : Valid k o ↔
    Valid (k+1) o ∧ o.start + o.len < k+1 := by
  unfold Valid; omega

-- Reverse the block-start index to select the distinguished old zero.
-- The source child degree j is positive and the distinguished index c is
-- zero-based among its first j old zeros. The two endpoint flags give
-- exactly the maximum and strict RTL minimum increments.
def selected (k : Nat) (o : Op) := next k o - 1 - o.start

theorem block_mask (k : Nat) (o : Op) (h : Valid k o) :
    selected k o < next k o ∧
    (selected k o = 0 ↔ o.start + o.len = k) ∧
    (selected k o = k-1 ∨ next k o < k ↔ n o = 1) ∧
    next k o - 1 - selected k o = o.start := by
  rcases o with ⟨a,b⟩
  simp only [Valid] at h
  simp only [selected,next,n,m,S,Op.mk.injEq]
  by_cases hb : 1 < b <;> by_cases ha : a=0 <;> simp [hb,ha] <;> omega

#print axioms slide_involution
#print axioms slide_valid
#print axioms slide_weight
#print axioms row_involution
#print axioms row_valid
#print axioms row_weight
#print axioms moveN_weight
#print axioms moveN_valid
#print axioms pull_move
#print axioms swapLast_valid
#print axioms swapLast_weight
#print axioms constructive_cutoff
#print axioms shift_nonlast
#print axioms block_mask

end ConstructiveCutoff41
