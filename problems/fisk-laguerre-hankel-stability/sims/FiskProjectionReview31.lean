import Std

/-! Independent algebraic kernel for the ordinary reflected Laguerre Hankel
normalization and the paired-Schur two-column shift. All integer coefficients
are factorial-cleared; this is not a formalization of Haar integration, LR
or complex Hurwitz stability. -/
namespace FiskProjectionReview31

def chooseZ : Nat → Nat → Int
  | 0, 0 => 1
  | 0, _ + 1 => 0
  | _ + 1, 0 => 1
  | n + 1, k + 1 => chooseZ n k + chooseZ n (k + 1)

-- k! times the coefficient of x^k in x^s a_s(x).
def shifted (s n k : Nat) : Int :=
  if s ≤ k then chooseZ n (k - s) else 0

theorem shifted_step (s n k : Nat) :
    shifted s (n+1) k - shifted s n k = shifted (s+1) n k := by
  by_cases h : s ≤ k
  · by_cases he : s = k
    · subst k
      have hn : chooseZ n 0 = 1 := by cases n <;> rfl
      simp [shifted, chooseZ, hn]
    · have hlt : s < k := by omega
      have hs : s+1 ≤ k := by omega
      have hh : k-s = (k-(s+1))+1 := by omega
      simp only [shifted, ite_eq_left h, ite_eq_left hs, hh, chooseZ]
      omega
  · have hs : ¬ s+1 ≤ k := by omega
    simp [shifted, h, hs]

def diffIter (f : Nat → Nat → Int) : Nat → Nat → Nat → Int
  | 0, n, k => f n k
  | s+1, n, k => diffIter f s (n+1) k - diffIter f s n k

theorem diff_shifted (r s n k : Nat) :
    diffIter (shifted s) r n k = shifted (s+r) n k := by
  induction r generalizing n with
  | zero => simp [diffIter]
  | succ r ih =>
    rw [diffIter, ih, ih, shifted_step]
    rfl

theorem literal_laguerre_differences (s n k : Nat) :
    diffIter chooseZ s n k = shifted s n k := by
  have h : chooseZ = shifted 0 := by
    funext a b
    simp [shifted]
  rw [h, diff_shifted]
  simp

theorem mixed_hankel_differences (r c n k : Nat) :
    diffIter (diffIter chooseZ r) c n k = shifted (r+c) n k := by
  have h : diffIter chooseZ r = shifted r := by
    funext a b
    exact literal_laguerre_differences r a b
  rw [h, diff_shifted]

-- Generalized rising-factorial product of a row and of a Young diagram.
def rising (b : Int) : Nat → Int
  | 0 => 1
  | k+1 => b * rising (b+1) k

def poch (b : Int) : List Nat → Int
  | [] => 1
  | k :: ks => rising b k * poch (b-1) ks

def twoCols (b : Int) : Nat → Int
  | 0 => 1
  | m+1 => b*(b+1)*twoCols (b-1) m

theorem rising_two (b : Int) (k : Nat) :
    rising b (k+2) = b*(b+1)*rising (b+2) k := by
  simp only [rising, Int.mul_assoc]
  have h : b+1+1=b+2 := by omega
  rw [h]

theorem poch_two_full_columns (b : Int) (rows : List Nat) :
    poch b (rows.map (·+2)) = twoCols b rows.length * poch (b+2) rows := by
  induction rows generalizing b with
  | nil => simp [poch, twoCols]
  | cons k ks ih =>
    simp only [List.map_cons, List.length_cons, poch, twoCols, rising_two, ih]
    have he : b-1+2=b+2-1 := by omega
    rw [he]
    ac_rfl

-- Hook-content negative-rank cancellation, on a list of actual cells.
def cellPoch (b : Int) : List (Int × Int) → Int
  | [] => 1
  | (i,j)::cs => (b+j-i)*cellPoch b cs

theorem negative_cell_rank (b i j : Int) :
    -b+j-i = -(b+i-j) := by omega

theorem negative_rank_transpose (b : Int) (cs : List (Int × Int)) :
    cellPoch (-b) cs = (-1 : Int)^cs.length * cellPoch b (cs.map Prod.swap) := by
  induction cs with
  | nil => simp [cellPoch]
  | cons c cs ih =>
    rcases c with ⟨i,j⟩
    simp only [cellPoch, List.map_cons, Prod.swap, List.length_cons, Int.pow_succ, ih, negative_cell_rank]
    simp only [Int.neg_mul, Int.mul_neg, Int.mul_one]
    ac_rfl

-- Positivity of every hook-content denominator in the literal integer range.
theorem positive_cell (b i j m : Int) (hb : b ≥ m) (hi : i ≤ m) (hj : j ≥ 1) :
    b+j-i > 0 := by omega

-- Parity-sort inversions count odd-before-even pairs.
def evens : List Nat → Nat
  | [] => 0
  | x::xs => (if x%2=0 then 1 else 0)+evens xs

def odds : List Nat → Nat
  | [] => 0
  | x::xs => (if x%2=1 then 1 else 0)+odds xs

def parityInv : List Nat → Nat
  | [] => 0
  | x::xs => (if x%2=1 then evens xs else 0)+parityInv xs

theorem mod_two_shift (x : Nat) : (x+2)%2=x%2 := by omega

theorem evens_shift (xs : List Nat) : evens (xs.map (·+2))=evens xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [evens, mod_two_shift, ih]

theorem odds_shift (xs : List Nat) : odds (xs.map (·+2))=odds xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [odds, mod_two_shift, ih]

theorem parity_shift (xs : List Nat) : parityInv (xs.map (·+2))=parityInv xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [parityInv, evens_shift, mod_two_shift, ih]

theorem evens_pad_zero (xs : List Nat) : evens (xs++[0])=evens xs+1 := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [evens, ih, Nat.add_assoc]

theorem parity_pad_zero (xs : List Nat) : parityInv (xs++[0])=parityInv xs+odds xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [List.cons_append, parityInv, odds, evens_pad_zero, ih]
    split <;> omega

theorem parity_odd_rank_two_columns (xs : List Nat) :
    parityInv (xs.map (·+2)++[0])=parityInv (xs++[0]) := by
  rw [parity_pad_zero, parity_pad_zero, parity_shift, odds_shift]

#print axioms shifted_step
#print axioms literal_laguerre_differences
#print axioms mixed_hankel_differences
#print axioms poch_two_full_columns
#print axioms negative_rank_transpose
#print axioms positive_cell
#print axioms parity_shift
#print axioms parity_odd_rank_two_columns
end FiskProjectionReview31
