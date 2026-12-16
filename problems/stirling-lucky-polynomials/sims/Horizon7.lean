import Std

/-! Agent 7, P47: exact all-luck horizon compression. One-based high
positions, gaps indexed by the number of old positions preceding them.
The insertion lemmas use the same position convention as PrefixCount19. -/
namespace Horizon7

def insertPair (g : Nat) : List Nat → List Nat
  | [] => [g+1,g+2]
  | h :: t => if h ≤ g then h :: insertPair g t else
      (g+1) :: (g+2) :: (h :: t).map (· + 2)

def aStep (g : Nat) (hs : List Nat) : List Nat :=
  (g+2) :: hs.map (· + 2)

def bStep (g : Nat) (hs : List Nat) : List Nat := insertPair g hs.tail

def threshold (m : Nat) (hs : List Nat) : Nat := hs.headD (2*m+1)

theorem take_insertPair (r g : Nat) (hs : List Nat) :
    (insertPair g hs).take r = (insertPair g (hs.take r)).take r := by
  induction r generalizing hs with
  | zero => simp
  | succ r ih =>
    cases hs with
    | nil => simp
    | cons h t =>
      by_cases hg : h ≤ g
      · simp only [insertPair, ite_eq_left hg, List.take_succ_cons]
        rw [← ih]
      · cases r with
        | zero => simp [insertPair, hg]
        | succ r =>
          cases r with
          | zero => simp [insertPair, hg]
          | succ r => simp [insertPair, hg, ← List.map_take, List.take_take]

theorem take_aStep_horizon (r g : Nat) (hs : List Nat) :
    (aStep g hs).take r = (aStep g (hs.take (r+1))).take r := by
  cases r with
  | zero => simp
  | succ r => simp [aStep, ← List.map_take, List.take_take, Nat.min_eq_left (show r ≤ r+1+1 by omega)]

theorem take_bStep_horizon (r g : Nat) (hs : List Nat) :
    (bStep g hs).take r = (bStep g (hs.take (r+1))).take r := by
  cases hs with
  | nil => rfl
  | cons h t => simpa [bStep] using take_insertPair r g t

theorem threshold_take (m r : Nat) (hs : List Nat) :
    threshold m (hs.take (r+1)) = threshold m hs := by
  cases hs <;> simp [threshold]

-- All natural evaluations of the continuation polynomial, rather than a
-- prescribed defect, share one retained prefix of length equal to the horizon.
def fullEval (t m q : Nat) (hs : List Nat) : Nat :=
  match t with
  | 0 => 1
  | t+1 =>
    let h := threshold m hs
    q * ((List.range h).map (fun g => fullEval t (m+1) q (aStep g hs))).sum +
    ((List.range (2*m+1-h)).map (fun j =>
      fullEval t (m+1) q (bStep (h+j) hs))).sum

def horizonEval (t m q : Nat) (hs : List Nat) : Nat :=
  match t with
  | 0 => 1
  | t+1 =>
    let h := threshold m hs
    q * ((List.range h).map (fun g =>
      horizonEval t (m+1) q ((aStep g hs).take t))).sum +
    ((List.range (2*m+1-h)).map (fun j =>
      horizonEval t (m+1) q ((bStep (h+j) hs).take t))).sum

theorem horizon_compression (t m q : Nat) (hs : List Nat) :
    fullEval t m q hs = horizonEval t m q (hs.take t) := by
  induction t generalizing m hs with
  | zero => rfl
  | succ t ih =>
    rw [fullEval.eq_def, horizonEval.eq_def]
    simp only [threshold_take]
    have he : (List.range (threshold m hs)).map (fun g => fullEval t (m+1) q (aStep g hs)) =
        (List.range (threshold m hs)).map (fun g =>
          horizonEval t (m+1) q ((aStep g (hs.take (t+1))).take t)) := by
      apply List.map_congr_left
      intro g _
      rw [ih, take_aStep_horizon]
    have hb : (List.range (2*m+1-threshold m hs)).map (fun j =>
          fullEval t (m+1) q (bStep (threshold m hs+j) hs)) =
        (List.range (2*m+1-threshold m hs)).map (fun j =>
          horizonEval t (m+1) q ((bStep (threshold m hs+j) (hs.take (t+1))).take t)) := by
      apply List.map_congr_left
      intro j _
      rw [ih, take_bStep_horizon]
    rw [he,hb]

theorem equal_prefix_equal_eval (t m q : Nat) (hs js : List Nat)
    (h : hs.take t = js.take t) : fullEval t m q hs = fullEval t m q js := by
  rw [horizon_compression, horizon_compression, h]

-- For a tail gap beyond every retained high, inserting a pair appends it.
theorem insertPair_tail (g : Nat) (hs : List Nat) (h : ∀ x ∈ hs, x ≤ g) :
    insertPair g hs = hs ++ [g+1,g+2] := by
  induction hs with
  | nil => rfl
  | cons a t ih =>
    have ha := h a (by simp)
    simp [insertPair, ha, ih (fun x hx => h x (by simp [hx]))]

theorem tail_gap_collapse (r g : Nat) (hs : List Nat)
    (h : ∀ x ∈ hs, x ≤ g) (hlen : r ≤ hs.tail.length) :
    (bStep g hs).take r = hs.tail.take r := by
  unfold bStep
  rw [insertPair_tail g hs.tail (fun x hx => h x (List.mem_of_mem_tail hx))]
  rw [List.take_append_of_le_length hlen]

-- An end B step removes just the first high and appends the two new highs.
theorem end_b (m : Nat) (hs : List Nat) (h : ∀ x ∈ hs, x ≤ 2*m) :
    bStep (2*m) hs = hs.tail ++ [2*m+1,2*m+2] := by
  unfold bStep
  exact insertPair_tail _ _ (fun x hx => h x (List.mem_of_mem_tail hx))

-- Appending at the right cannot change any existing retained prefix.
theorem take_end_b (m r : Nat) (hs : List Nat) (h : ∀ x ∈ hs, x ≤ 2*m)
    (hlen : r ≤ hs.tail.length) : (bStep (2*m) hs).take r = hs.tail.take r :=
  tail_gap_collapse r (2*m) hs h hlen

-- Labelled gap traces also agree, not only their summed weights.
def trace (m : Nat) (hs : List Nat) : List Nat → List Bool
  | [] => []
  | g::gs => if g < threshold m hs then
      true :: trace (m+1) (aStep g hs) gs
    else false :: trace (m+1) (bStep g hs) gs

theorem equal_prefix_equal_trace (m : Nat) (hs js gs : List Nat)
    (h : hs.take gs.length = js.take gs.length) : trace m hs gs = trace m js gs := by
  induction gs generalizing m hs js with
  | nil => rfl
  | cons g gs ih =>
    simp only [List.length_cons] at h
    have ht : threshold m hs = threshold m js := by
      rw [← threshold_take m gs.length hs, ← threshold_take m gs.length js, h]
    have ha : (aStep g hs).take gs.length = (aStep g js).take gs.length := by
      rw [take_aStep_horizon gs.length g hs, take_aStep_horizon gs.length g js, h]
    have hb : (bStep g hs).take gs.length = (bStep g js).take gs.length := by
      rw [take_bStep_horizon gs.length g hs, take_bStep_horizon gs.length g js, h]
    simp only [trace, ht]
    split
    · rw [ih _ _ _ ha]
    · rw [ih _ _ _ hb]

-- Repeated right-end B moves expose any of the original high positions.
def endBRun (m : Nat) (hs : List Nat) : Nat → List Nat
  | 0 => hs
  | k+1 => endBRun (m+1) (bStep (2*m) hs) k

theorem endBRun_prefix (k r m : Nat) (hs : List Nat)
    (h : ∀ x ∈ hs, x ≤ 2*m) (hlen : k+r ≤ hs.length) :
    (endBRun m hs k).take r = (hs.drop k).take r := by
  induction k generalizing m hs with
  | zero => rfl
  | succ k ih =>
    cases hs with
    | nil => simp at hlen
    | cons a t =>
      have hb : bStep (2*m) (a::t) = t ++ [2*m+1,2*m+2] := end_b _ _ h
      rw [endBRun, hb]
      have ht : ∀ x ∈ t ++ [2*m+1,2*m+2], x ≤ 2*(m+1) := by
        intro x hx
        simp only [List.mem_append, List.mem_cons, List.not_mem_nil, or_false] at hx
        rcases hx with hx | hx | hx
        · have := h x (by simp [hx]); omega
        · omega
        · omega
      have hl : k+r ≤ (t ++ [2*m+1,2*m+2]).length := by
        simp only [List.length_cons] at hlen
        simp; omega
      rw [ih (m+1) _ ht hl]
      have hkt : k+r ≤ t.length := by simp only [List.length_cons] at hlen; omega
      rw [List.drop_append_of_le_length (show k ≤ t.length by omega)]
      rw [List.take_append_of_le_length (by simp; omega)]
      rfl

#print axioms equal_prefix_equal_trace
#print axioms endBRun_prefix
#print axioms horizon_compression
#print axioms equal_prefix_equal_eval
#print axioms take_aStep_horizon
#print axioms take_bStep_horizon
#print axioms tail_gap_collapse
#print axioms end_b
#print axioms take_end_b
end Horizon7
