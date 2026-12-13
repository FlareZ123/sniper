import Std

namespace LuckyQueue137

/-- The reflected queue update with nonnegative integer workload and input. -/
def step (q c : Int) : Int := max 0 (q + c - 1)

/-- Empty-service indicator in the Lindley recursion. -/
def idle (q c : Int) : Int := if q = 0 ∧ c = 0 then 1 else 0

theorem step_nonneg (q c : Int) : 0 ≤ step q c := by
  unfold step
  omega

theorem step_monotone {q r c d : Int} (hq : q ≤ r) (hc : c ≤ d) :
    step q c ≤ step r d := by
  unfold step
  omega

theorem reflection_identity {q c : Int} (hq : 0 ≤ q) (hc : 0 ≤ c) :
    step q c - q = c - 1 + idle q c := by
  unfold step idle
  split <;> omega

theorem bracket_discrepancy {l h a b : Int}
    (hl : 0 ≤ l) (hlh : l ≤ h) (ha : 0 ≤ a) (hab : a ≤ b) :
    step h b - step l a ≤ h - l + (b-a) := by
  unfold step
  omega

/-- A service when the lower queue is empty and the upper positive spends one unit
    of the bracket discrepancy even if the upper receives additional input. -/
theorem bracket_service {h b : Int} (hh : 0 < h) (hb : 0 ≤ b) :
    step h b - step 0 0 = h + b - 1 := by
  unfold step
  omega

/-- Pathwise difference conservation for common inputs. -/
theorem common_input {l h c : Int} (hl : 0 ≤ l) (hlh : l ≤ h) (hc : 0 ≤ c) :
    step h c - step l c = h-l - (if l = 0 ∧ 0 < h ∧ c = 0 then 1 else 0) := by
  unfold step
  split <;> omega

/-- Replacing a service by two arrivals adds one unit if initially empty,
    and two units otherwise. -/
theorem arrival_service_difference {q : Int} (hq : 0 ≤ q) :
    step q 2 - step q 0 = 2 - (if q = 0 then 1 else 0) := by
  unfold step
  split <;> omega

/-- Integrated arguments use this exact one-step inequality for the lower/upper
    bracket around the true and comparator inputs. -/
theorem minmax_bracket {l h c a : Int} (_hl : 0 ≤ l) (hlh : l ≤ h)
    (hc : 0 ≤ c) (_ha : 0 ≤ a) :
    step h (max c a) - step l (min c a) ≤
      h-l + (max c a-min c a) - (if l=0 ∧ 0<h ∧ a=0 then 1 else 0) := by
  unfold step
  split <;> omega

/-- Difference conservation along an arbitrary finite common input history. -/
def run : Int → List Int → Int
  | q, [] => q
  | q, c :: cs => run (step q c) cs

def discrepancySpent : Int → Int → List Int → Int
  | _, _, [] => 0
  | l, h, c :: cs => (if l=0 ∧ 0<h ∧ c=0 then 1 else 0) +
      discrepancySpent (step l c) (step h c) cs

theorem common_history (l h : Int) (cs : List Int) (hl : 0 ≤ l) (hlh : l ≤ h)
    (hc : ∀ c ∈ cs, 0 ≤ c) :
    run h cs - run l cs = h-l-discrepancySpent l h cs := by
  induction cs generalizing l h with
  | nil => simp [run, discrepancySpent]
  | cons c cs ih =>
    have hcn : 0 ≤ c := hc c (by simp)
    have htail : ∀ x ∈ cs, 0 ≤ x := fun x hx => hc x (by simp [hx])
    have hmon : step l c ≤ step h c := step_monotone hlh (by omega)
    have hrec := ih (step l c) (step h c) (step_nonneg l c) hmon htail
    have hstep := common_input hl hlh hcn
    simp only [run, discrepancySpent]
    omega

#print axioms reflection_identity
#print axioms minmax_bracket
#print axioms common_history
#print axioms arrival_service_difference

end LuckyQueue137
