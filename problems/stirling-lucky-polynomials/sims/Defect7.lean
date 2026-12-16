import Horizon7

/-! Agent 7, P47. Coefficient-specific horizon compression.
The state retains at most min(t,b+1) high positions when t transitions
remain, of which exactly b must be unlucky. List.take automatically caps
this by the actual number of highs. -/
namespace Horizon7

def need (t b : Nat) : Nat := min t (b+1)

def fullCoeff (t m b : Nat) (hs : List Nat) : Nat :=
  match t with
  | 0 => if b = 0 then 1 else 0
  | t+1 =>
    let h := threshold m hs
    (if b < t+1 then ((List.range h).map (fun g =>
        fullCoeff t (m+1) b (aStep g hs))).sum else 0) +
    (if b = 0 then 0 else ((List.range (2*m+1-h)).map (fun j =>
        fullCoeff t (m+1) (b-1) (bStep (h+j) hs))).sum)

def defectCoeff (t m b : Nat) (hs : List Nat) : Nat :=
  match t with
  | 0 => if b = 0 then 1 else 0
  | t+1 =>
    let h := threshold m hs
    (if b < t+1 then ((List.range h).map (fun g =>
        defectCoeff t (m+1) b ((aStep g hs).take (need t b)))).sum else 0) +
    (if b = 0 then 0 else ((List.range (2*m+1-h)).map (fun j =>
        defectCoeff t (m+1) (b-1) ((bStep (h+j) hs).take (need t (b-1))))).sum)

theorem take_aStep_le (r s g : Nat) (hs : List Nat) (hle : r ≤ s+1) :
    (aStep g hs).take r = (aStep g (hs.take s)).take r := by
  cases r with
  | zero => simp
  | succ r => simp [aStep, ← List.map_take, List.take_take, Nat.min_eq_left (show r ≤ s by omega)]

theorem need_pos (t b : Nat) : 0 < need (t+1) b := by
  simp [need]

theorem threshold_need (t m b : Nat) (hs : List Nat) :
    threshold m (hs.take (need (t+1) b)) = threshold m hs := by
  have hp := need_pos t b
  cases hn : need (t+1) b with
  | zero => omega
  | succ n => exact threshold_take m n hs

theorem need_a_le (t b : Nat) : need t b ≤ need (t+1) b := by
  unfold need
  omega

theorem need_b_succ (t b : Nat) (hb : b ≠ 0) :
    need (t+1) b = need t (b-1) + 1 := by
  unfold need
  omega

theorem defect_compression (t m b : Nat) (hs : List Nat) :
    fullCoeff t m b hs = defectCoeff t m b (hs.take (need t b)) := by
  induction t generalizing m b hs with
  | zero => rfl
  | succ t ih =>
    rw [fullCoeff.eq_def, defectCoeff.eq_def]
    simp only [threshold_need]
    have he : (List.range (threshold m hs)).map (fun g => fullCoeff t (m+1) b (aStep g hs)) =
        (List.range (threshold m hs)).map (fun g =>
          defectCoeff t (m+1) b ((aStep g (hs.take (need (t+1) b))).take (need t b))) := by
      apply List.map_congr_left
      intro g _
      rw [ih, take_aStep_le (need t b) (need (t+1) b) g hs (by have := need_a_le t b; omega)]
    rw [he]
    by_cases hz : b = 0
    · simp [hz]
    · have hb : (List.range (2*m+1-threshold m hs)).map (fun j =>
          fullCoeff t (m+1) (b-1) (bStep (threshold m hs+j) hs)) =
          (List.range (2*m+1-threshold m hs)).map (fun j =>
          defectCoeff t (m+1) (b-1) ((bStep (threshold m hs+j) (hs.take (need (t+1) b))).take (need t (b-1)))) := by
        apply List.map_congr_left
        intro j _
        rw [ih, need_b_succ t b hz, ← take_bStep_horizon]
      rw [hb]

theorem equal_prefix_equal_coeff (t m b : Nat) (hs js : List Nat)
    (h : hs.take (need t b) = js.take (need t b)) :
    fullCoeff t m b hs = fullCoeff t m b js := by
  rw [defect_compression, defect_compression, h]

#print axioms defect_compression
#print axioms equal_prefix_equal_coeff
#print axioms need_a_le
#print axioms need_b_succ
end Horizon7
