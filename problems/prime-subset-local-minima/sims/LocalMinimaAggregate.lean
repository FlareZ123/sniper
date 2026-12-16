import Std

-- All labelled subsets represented by masks. firstBound is the first
-- present entry in the sorted bound list, with fallback 1 when absent.
def masks : Nat → List (List Bool)
  | 0 => [[]]
  | n+1 => (masks n).map (true :: ·) ++ (masks n).map (false :: ·)

def firstBound : List Nat → List Bool → Nat
  | b::bs, bit::bits => if bit then b else firstBound bs bits
  | _, _ => 1

def firstSum (bs : List Nat) : Nat :=
  ((masks bs.length).map (firstBound bs)).sum

def dyadicNumerator : List Nat → Nat
  | [] => 0
  | b::bs => b * 2^bs.length + dyadicNumerator bs

theorem masks_length (n : Nat) : (masks n).length = 2^n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [masks, ih, Nat.pow_succ]; omega

theorem sum_constant {α : Type} (xs : List α) (b : Nat) :
    (xs.map (fun _ => b)).sum = b * xs.length := by
  induction xs with
  | nil => simp
  | cons a xs ih => simp [ih, Nat.mul_succ, Nat.add_comm]

theorem firstSum_formula (bs : List Nat) :
    firstSum bs = 1 + dyadicNumerator bs := by
  induction bs with
  | nil => rfl
  | cons b bs ih =>
    simp [firstSum, masks, List.map_append, List.map_map, Function.comp_def,
      firstBound, List.sum_append, sum_constant, masks_length, dyadicNumerator]
    rw [show (List.map (fun x => firstBound bs x) (masks bs.length)).sum = 1 + dyadicNumerator bs from ih]
    omega

-- Replacing each odd weight p by ceil(p/2) means 2*b = p+1.
def oddWeights (bs : List Nat) : List Nat := bs.map (fun b => 2*b-1)

theorem odd_weighted (bs : List Nat) (h : ∀ b ∈ bs, 1 ≤ b) :
    dyadicNumerator (oddWeights bs) + 2^bs.length =
      2 * dyadicNumerator bs + 1 := by
  induction bs with
  | nil => rfl
  | cons b bs ih =>
    have hb : 1 ≤ b := h b (by simp)
    have hbs : ∀ a ∈ bs, 1 ≤ a := fun a ha => h a (by simp [ha])
    have hi := ih hbs
    simp [oddWeights, dyadicNumerator, Nat.pow_succ] at *
    have hsub : (2*b-1) * 2^bs.length + 2^bs.length = 2*(b * 2^bs.length) := by
      calc
        (2*b-1) * 2^bs.length + 2^bs.length = (2*b-1) * 2^bs.length + 1 * 2^bs.length := by simp
        _ = (2*b-1+1) * 2^bs.length := by rw [Nat.add_mul]
        _ = (2*b) * 2^bs.length := by congr 1; omega
        _ = 2*(b * 2^bs.length) := Nat.mul_assoc ..
    omega

theorem aggregate_odd (bs : List Nat) (h : ∀ b ∈ bs, 1 ≤ b) :
    2 * firstSum bs = dyadicNumerator (oddWeights bs) + 1 + 2^bs.length := by
  rw [firstSum_formula]
  have := odd_weighted bs h
  omega

#print axioms masks_length
#print axioms firstSum_formula
#print axioms odd_weighted
#print axioms aggregate_odd

def absentBound : List Nat → List Bool → Nat
  | b::bs, bit::bits => if bit then absentBound bs bits else b
  | _, _ => 1

def absentSum (bs : List Nat) : Nat :=
  ((masks bs.length).map (absentBound bs)).sum

theorem absentSum_formula (bs : List Nat) :
    absentSum bs = 1 + dyadicNumerator bs := by
  induction bs with
  | nil => rfl
  | cons b bs ih =>
    simp [absentSum, masks, List.map_append, List.map_map, Function.comp_def,
      absentBound, List.sum_append, sum_constant, masks_length, dyadicNumerator]
    rw [show (List.map (fun x => absentBound bs x) (masks bs.length)).sum = 1 + dyadicNumerator bs from ih]
    omega

theorem firstBound_pos (bs : List Nat) (bits : List Bool)
    (h : ∀ b ∈ bs, 1 ≤ b) : 1 ≤ firstBound bs bits := by
  induction bs generalizing bits with
  | nil => cases bits <;> simp [firstBound]
  | cons b bs ih =>
    have hb : 1 ≤ b := h b (by simp)
    have hbs : ∀ a ∈ bs, 1 ≤ a := fun a ha => h a (by simp [ha])
    cases bits with
    | nil => simp [firstBound]
    | cons bit bits => cases bit <;> simp [firstBound, hb, ih bits hbs]

def targetCount (bs : List Nat) (bits : List Bool) : Nat :=
  firstBound bs bits + absentBound bs bits - 1

theorem aggregate_aux (bs : List Nat) (ms : List (List Bool))
    (h : ∀ b ∈ bs, 1 ≤ b) :
    (ms.map (targetCount bs)).sum + ms.length =
      (ms.map (firstBound bs)).sum + (ms.map (absentBound bs)).sum := by
  induction ms with
  | nil => rfl
  | cons bits ms ih =>
    have hpos := firstBound_pos bs bits h
    simp [targetCount] at *
    omega

theorem aggregate_pairs (bs : List Nat) (h : ∀ b ∈ bs, 1 ≤ b) :
    ((masks bs.length).map (targetCount bs)).sum =
      1 + dyadicNumerator (oddWeights bs) := by
  have ha := aggregate_aux bs (masks bs.length) h
  have hf := firstSum_formula bs
  have hg := absentSum_formula bs
  have ho := odd_weighted bs h
  rw [masks_length] at ha
  change firstSum bs = _ at hf
  change absentSum bs = _ at hg
  change ((masks bs.length).map (targetCount bs)).sum + 2^bs.length = firstSum bs + absentSum bs at ha
  omega

-- Base coverage: every integer in [10,46] is a subset sum of the first
-- six odd primes, computed within the kernel by finite decidability.
def subsetSums : List Nat → List Nat
  | [] => [0]
  | p::ps => subsetSums ps ++ (subsetSums ps).map (p+·)

theorem base_coverage : (List.range 37).all (fun n => (subsetSums [3,5,7,11,13,17]).contains (10+n)) = true := by decide

#print axioms absentSum_formula
#print axioms aggregate_pairs
#print axioms base_coverage
