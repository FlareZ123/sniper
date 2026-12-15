import Std

/-! Independent exact arithmetic for fixed-cardinality alteration in WOWII 389a.
The graph repair argument is analytic. The finite histogram theorem below
uses a generic multiplicity-capped weighted-sum bound, not a histogram scan. -/
namespace QuartileFixedSample8

def choose : Nat → Nat → Nat
  | 0, 0 => 1
  | 0, _ + 1 => 0
  | _ + 1, 0 => 1
  | n + 1, k + 1 => choose n k + choose n (k+1)

def sumOn (xs : List α) (f : α → Nat) : Nat := (xs.map f).sum

-- A threshold/dual bound valid for arbitrary length and capacity.
theorem cappedWeighted (xs : List α) (h w : α → Nat) (c cap : Nat)
    (hc : ∀ i ∈ xs, h i ≤ cap) :
    sumOn xs (fun i => h i * w i) ≤
      c * sumOn xs h + cap * sumOn xs (fun i => w i - c) := by
  induction xs with
  | nil => simp [sumOn]
  | cons a xs ih =>
    have ha := hc a (by simp)
    have hr := ih (fun i hi => hc i (by simp [hi]))
    have hw : w a ≤ c + (w a - c) := by omega
    have hl := Nat.mul_le_mul_left (h a) hw
    rw [Nat.mul_add, Nat.mul_comm (h a) c] at hl
    have hh := Nat.mul_le_mul_right (w a - c) ha
    simp only [sumOn, List.map_cons, List.sum_cons] at *
    rw [Nat.mul_add, Nat.mul_add]
    omega

-- i=0..22 stands for actual degrees d=1..23 of a connected 24-vertex graph.
-- The numerator counts all 8-sets which omit v and meet N(v) in 0 or 1 vertex.
def badWeight (i : Fin 23) : Nat :=
  choose (22-i.val) 8 + (i.val+1) * choose (22-i.val) 7

def threshold : Nat := badWeight ⟨11, by decide⟩

-- All numbers are computed by the literal Pascal recurrence above.
theorem binomial_total : choose 24 8 = 735471 := by decide

theorem threshold_value : threshold = 4125 := by decide

theorem positive_excess_total :
    sumOn (List.finRange 23) (fun i => badWeight i - threshold) = 2072939 := by decide

theorem fixed_sample_q3_histogram (h : Fin 23 → Nat)
    (hc : ∀ i, h i ≤ 2)
    (hn : sumOn (List.finRange 23) h = 24) :
    8 * choose 24 8 + sumOn (List.finRange 23) (fun i => h i * badWeight i)
      < 14 * choose 24 8 := by
  have hh := cappedWeighted (List.finRange 23) h badWeight threshold 2 (fun i _ => hc i)
  rw [hn, positive_excess_total, threshold_value] at hh
  rw [binomial_total]
  omega

-- If the sum of repaired-set sizes is at least g for each of the 735471
-- possible samples, the strict arithmetic upper bound excludes g >= 14.
theorem q3_exception_closed (h : Fin 23 → Nat) (g : Nat)
    (hc : ∀ i, h i ≤ 2) (hn : sumOn (List.finRange 23) h = 24)
    (havg : g * choose 24 8 ≤
      8 * choose 24 8 + sumOn (List.finRange 23) (fun i => h i * badWeight i)) :
    g + 1 ≤ 14 := by
  have hh := fixed_sample_q3_histogram h hc hn
  rw [binomial_total] at hh havg
  omega

#print axioms cappedWeighted
#print axioms binomial_total
#print axioms threshold_value
#print axioms positive_excess_total
#print axioms fixed_sample_q3_histogram
#print axioms q3_exception_closed
end QuartileFixedSample8
