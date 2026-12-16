import Std

namespace ChipState

structure Step where
  q : Int
  u : Int
  v : Int
  deriving Repr

def Step.loss (s : Step) : Int := 2*s.q - s.u - s.v
def Step.debit (s : Step) : Int := s.q - s.u
def Step.credit (s : Step) : Int := s.q - s.v
def Valid (s : Step) : Prop := 0 ≤ s.u ∧ 0 ≤ s.v ∧ s.u ≤ s.q ∧ s.v ≤ s.q

def Path : Int → List Step → Int → Prop
  | a, [], b => a = b
  | a, s :: ss, b => a = s.u ∧ Path s.v ss b

def debitSum : List Step → Int
  | [] => 0
  | s :: ss => s.debit + debitSum ss

def lossSum : List Step → Int
  | [] => 0
  | s :: ss => s.loss + lossSum ss

theorem telescope (ss : List Step) (a b : Int) (h : Path a ss b) :
    2 * (a + debitSum ss) = a + b + lossSum ss := by
  induction ss generalizing a with
  | nil => simp [Path] at h; simp [debitSum, lossSum]; omega
  | cons s ss ih =>
    rcases h with ⟨ha, hp⟩
    have he := ih s.v hp
    simp only [debitSum, lossSum, Step.debit, Step.loss] at *
    omega

theorem loss_bounds (s : Step) (h : Valid s) :
    0 ≤ s.loss ∧ s.v - s.u ≤ s.loss ∧ s.u - s.v ≤ s.loss := by
  rcases h with ⟨hu, hv, huq, hvq⟩
  simp only [Step.loss]
  omega

theorem zero_loss (s : Step) (h : Valid s) (hz : s.loss = 0) :
    s.u = s.q ∧ s.v = s.q := by
  rcases h with ⟨hu, hv, huq, hvq⟩
  simp only [Step.loss] at hz
  omega

def variation : List Step → Int
  | [] => 0
  | s :: ss => max (s.v-s.u) (s.u-s.v) + variation ss

def badCount : List Step → Int
  | [] => 0
  | s :: ss => (if s.loss > 0 then 1 else 0) + badCount ss

theorem variation_le_loss (ss : List Step) (h : ∀ s ∈ ss, Valid s) :
    variation ss ≤ lossSum ss := by
  induction ss with
  | nil => simp [variation, lossSum]
  | cons s ss ih =>
    have hs := loss_bounds s (h s (by simp))
    have ht := ih (fun x hx => h x (by simp [hx]))
    simp only [variation, lossSum]
    have hm : max (s.v-s.u) (s.u-s.v) ≤ s.loss := by omega
    omega

theorem bad_le_loss (ss : List Step) (h : ∀ s ∈ ss, Valid s) :
    badCount ss ≤ lossSum ss := by
  induction ss with
  | nil => simp [badCount, lossSum]
  | cons s ss ih =>
    have hs := (loss_bounds s (h s (by simp))).1
    have ht := ih (fun x hx => h x (by simp [hx]))
    simp only [badCount, lossSum]
    split <;> omega

theorem path_budget (ss : List Step) (a b d : Int)
    (hp : Path a ss b) (ha : 1 ≤ a) (hb : 1 ≤ b)
    (hd : d = a + debitSum ss) (h : ∀ s ∈ ss, Valid s) :
    variation ss ≤ 2*d-2 ∧ badCount ss ≤ 2*d-2 := by
  have ht := telescope ss a b hp
  have hv := variation_le_loss ss h
  have hc := bad_le_loss ss h
  omega

end ChipState
