import Std
namespace ChungSpectrum111

def out (x y : Nat) (b : Bool) : Bool := decide (x < y+b.toNat)
def top (q : Nat) : List (Nat × Nat) → Nat
| [] => 0
| (x,_)::xs => x+q*top q xs
def bottom (q : Nat) : List (Nat × Nat) → Nat
| [] => 0
| (_,y)::xs => y+q*bottom q xs
def finalBorrow : List (Nat × Nat) → Bool → Bool
| [], b => b
| (x,y)::xs, b => finalBorrow xs (out x y b)

/-- Compare the two digit streams by passing the outgoing borrow to their tails. -/
theorem borrowCompare (q x y a b : Nat) (_hq : 0 < q)
    (hx : x < q) (hy : y ≤ q) :
    x+q*a < y+q*b ↔ a < b + (decide (x<y)).toNat := by
  by_cases h : x<y
  · simp only [h, decide_true, Bool.toNat_true]
    constructor
    · intro hab
      apply Nat.lt_of_not_ge
      intro hle
      have hm := Nat.mul_le_mul_left q hle
      rw [Nat.mul_add, Nat.mul_one] at hm
      omega
    · intro hab
      have hle : a ≤ b := by omega
      have hm := Nat.mul_le_mul_left q hle
      omega
  · simp only [h, decide_false, Bool.toNat_false, Nat.add_zero]
    constructor
    · intro hab
      apply Nat.lt_of_not_ge
      intro hle
      have hm := Nat.mul_le_mul_left q hle
      omega
    · intro hab
      have hle : a+1 ≤ b := by omega
      have hm := Nat.mul_le_mul_left q hle
      rw [Nat.mul_add, Nat.mul_one] at hm
      omega

/-- Arbitrary finite low-digit blocks clear their borrow exactly when their
    represented subtrahend plus initial borrow does not exceed the minuend. -/
theorem finalCompare (q : Nat) (hq : 0 < q) (xs : List (Nat × Nat))
    (h : ∀ z ∈ xs, z.1 < q ∧ z.2 < q) (b : Bool) :
    finalBorrow xs b = true ↔ top q xs < bottom q xs + b.toNat := by
  induction xs generalizing b with
  | nil => cases b <;> simp [finalBorrow, top, bottom]
  | cons z zs ih =>
    rcases z with ⟨x,y⟩
    have hxy := h (x,y) (by simp)
    have hzs : ∀ z ∈ zs, z.1 < q ∧ z.2 < q := by
      intro z hz
      exact h z (List.mem_cons_of_mem _ hz)
    have hbi : b.toNat ≤ 1 := by cases b <;> decide
    have hy : y+b.toNat ≤ q := by omega
    simp only [finalBorrow, top, bottom]
    rw [ih hzs]
    unfold out
    have hc := borrowCompare q x (y+b.toNat) (top q zs) (bottom q zs) hq hxy.1 hy
    rw [Nat.add_comm y b.toNat, Nat.add_assoc, Nat.add_comm b.toNat (y+q*bottom q zs), ← Nat.add_assoc] at * <;> try omega

/-- In particular, a borrow-free boundary after the low block forces its
    value to be no larger than the prescribed low minuend. -/
theorem clearedLowBlock (q : Nat) (hq : 0 < q) (xs : List (Nat × Nat))
    (h : ∀ z ∈ xs, z.1 < q ∧ z.2 < q)
    (hb : finalBorrow xs false = false) : bottom q xs ≤ top q xs := by
  have hc := finalCompare q hq xs h false
  simp [hb] at hc
  omega

/-- A run of zeros with incoming borrow cannot clear it, independent of digits. -/
theorem zeroRun (xs : List (Nat × Nat)) (hz : ∀ z ∈ xs, z.1 = 0) :
    finalBorrow xs true = true := by
  induction xs with
  | nil => rfl
  | cons z zs ih =>
    rcases z with ⟨x,y⟩
    have hx := hz (x,y) (by simp)
    have hb : out x y true = true := by
      unfold out
      simp only [Bool.toNat_true]
      apply decide_eq_true
      change x = 0 at hx
      omega
    rw [finalBorrow, hb]
    exact ih (fun z hz' => hz z (List.mem_cons_of_mem _ hz'))

def countBorrow : List (Nat × Nat) → Bool → Nat
| [], _ => 0
| (x,y)::xs, b => let b' := out x y b; b'.toNat + countBorrow xs b'

theorem borrowAppend (xs ys : List (Nat × Nat)) (b : Bool) :
    finalBorrow (xs++ys) b = finalBorrow ys (finalBorrow xs b) ∧
    countBorrow (xs++ys) b = countBorrow xs b + countBorrow ys (finalBorrow xs b) := by
  induction xs generalizing b with
  | nil => simp [finalBorrow, countBorrow]
  | cons z zs ih =>
    rcases z with ⟨x,y⟩
    simp only [List.cons_append, finalBorrow, countBorrow]
    rw [(ih (out x y b)).1, (ih (out x y b)).2, Nat.add_assoc]
    exact ⟨rfl,rfl⟩

theorem zeroRunCount (xs : List (Nat × Nat)) (hz : ∀ z ∈ xs, z.1 = 0) :
    countBorrow xs true = xs.length := by
  induction xs with
  | nil => rfl
  | cons z zs ih =>
    rcases z with ⟨x,y⟩
    have hx := hz (x,y) (by simp)
    have hb : out x y true = true := by
      unfold out
      simp only [Bool.toNat_true]
      apply decide_eq_true
      change x = 0 at hx
      omega
    rw [countBorrow, hb, ih (fun z hz' => hz z (List.mem_cons_of_mem _ hz'))]
    simp [Nat.add_comm]

/-- A low block separated from the upper digits by more than B zeros must clear
    the borrow at its boundary whenever the complete subtraction uses <= B. -/
theorem isolatedLowClears (low gap rest : List (Nat × Nat)) (B : Nat)
    (hz : ∀ z ∈ gap, z.1 = 0) (hlen : B < gap.length)
    (hcount : countBorrow (low++gap++rest) false ≤ B) :
    finalBorrow low false = false := by
  have ha := (borrowAppend (low++gap) rest false).2
  have hb := (borrowAppend low gap false).2
  rw [ha,hb] at hcount
  cases h : finalBorrow low false
  · rfl
  · rw [h,zeroRunCount gap hz] at hcount
    omega

/-- A nonzero digit below a long zero run forces more than B outgoing borrows. -/
theorem isolatedNonzeroImpossible (y : Nat) (gap rest : List (Nat × Nat))
    (B : Nat) (b : Bool) (hy : 0<y) (hz : ∀ z ∈ gap, z.1=0)
    (hlen : B ≤ gap.length) :
    B < countBorrow ((0,y)::(gap++rest)) b := by
  have ho : out 0 y b = true := by
    unfold out
    apply decide_eq_true
    omega
  rw [countBorrow,ho,(borrowAppend gap rest true).2,zeroRunCount gap hz]
  simp only [Bool.toNat_true]
  omega

#print axioms borrowAppend
#print axioms zeroRunCount
#print axioms isolatedLowClears
#print axioms isolatedNonzeroImpossible
#print axioms borrowCompare
#print axioms finalCompare
#print axioms clearedLowBlock
#print axioms zeroRun
end ChungSpectrum111
