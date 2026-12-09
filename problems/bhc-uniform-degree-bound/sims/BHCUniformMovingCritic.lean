import Std

/- Scalar algebra of the uniform feasibility-error-bound penalty.
   The Bernstein/Hoeffding filter, Markov inequality, definability,
   effective Putinar and localized Gram analysis remain analytic. -/
namespace BHCUniformMovingCritic
open Lean.Grind Std
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false
variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R] [DecidableLE R]

def penalty (a : R) : List (R × R) → R
  | [] => 0
  | (t,w)::xs => t*a*w*w + penalty a xs

def loss (a : R) : List (R × R) → R
  | [] => 0
  | (t,w)::xs => (if 0 ≤ t then t*a*w*w else 0) + loss a xs

def gain (a : R) : List (R × R) → R
  | [] => 0
  | (t,w)::xs => (if 0 ≤ t then 0 else -t*a*w*w) + gain a xs

theorem penalty_split (a : R) (xs : List (R × R)) :
    penalty a xs = loss a xs - gain a xs := by
  induction xs with
  | nil => simp [penalty,loss,gain]; grind
  | cons p xs ih =>
    rcases p with ⟨t,w⟩
    by_cases ht : 0 ≤ t <;> simp only [penalty,loss,gain,ht,ite_true,ite_false,ih] <;> grind

theorem gain_nonneg (a : R) (ha : 0 ≤ a) (xs : List (R × R)) :
    0 ≤ gain a xs := by
  induction xs with
  | nil => simp [gain]
  | cons p xs ih =>
    rcases p with ⟨t,w⟩
    by_cases ht : 0 ≤ t
    · simp only [gain,ht,ite_true]; grind
    · have hsq : 0 ≤ w^2 := OrderedRing.sq_nonneg
      have hm := OrderedRing.mul_nonneg (show 0 ≤ -t by grind) ha
      have h := OrderedRing.mul_nonneg hm hsq
      simp only [gain,ht,ite_false]; grind

theorem positive_loss (a t w e : R) (ha : 0 ≤ a) (ht : 0 ≤ t) (ht1 : t ≤ 1)
    (hw : 0 ≤ w) (hwe : w ≤ e) : t*a*w*w ≤ a*e*e := by
  have h1 := OrderedRing.mul_nonneg (show 0 ≤ e-w by grind) (show 0 ≤ e+w by grind)
  have h2 := OrderedRing.mul_nonneg ha (show 0 ≤ e*e-w*w by grind)
  have hsq : 0 ≤ w^2 := OrderedRing.sq_nonneg
  have h3 := OrderedRing.mul_nonneg (show 0 ≤ 1-t by grind) (OrderedRing.mul_nonneg ha hsq)
  grind

theorem negative_gain (a t w d : R) (ha : 0 ≤ a) (hd : 0 < d)
    (ht : t ≤ -d) (hw : (1:R)/2 ≤ w) (had : 8 ≤ a*d) : 2 ≤ -t*a*w*w := by
  have hsq : 0 ≤ w^2 := OrderedRing.sq_nonneg
  have h1 := OrderedRing.mul_nonneg (show 0 ≤ w-(1:R)/2 by grind) (show 0 ≤ w+(1:R)/2 by grind)
  have h2 := OrderedRing.mul_nonneg (show 0 ≤ -t-d by grind) ha
  have h3 := OrderedRing.mul_nonneg (show 0 ≤ a*d by grind) (show 0 ≤ w*w-(1:R)/4 by grind)
  have h4 := OrderedRing.mul_nonneg (show 0 ≤ -t*a-d*a by grind) hsq
  grind

-- A list can contain any number of negative and positive generators;
-- negative terms cannot undo a gain from one distinguished violation.
theorem gain_witness (a : R) (ha : 0 ≤ a) (xs : List (R × R)) (t w : R)
    (hm : (t,w) ∈ xs) (ht : t < 0) : -t*a*w*w ≤ gain a xs := by
  induction xs with
  | nil => simp at hm
  | cons p xs ih =>
    rcases p with ⟨u,v⟩
    have htail := gain_nonneg a ha xs
    rcases List.mem_cons.mp hm with heq | hm'
    · have hu : t = u := congrArg Prod.fst heq
      have hv : w = v := congrArg Prod.snd heq
      subst u; subst v
      simp only [gain,show ¬ 0 ≤ t by grind,ite_false]; grind
    · have hi := ih hm'
      by_cases hu : 0 ≤ u
      · simp only [gain,hu,ite_true]; grind
      · have hv : 0 ≤ v^2 := OrderedRing.sq_nonneg
        have hp := OrderedRing.mul_nonneg (OrderedRing.mul_nonneg (show 0 ≤ -u by grind) ha) hv
        simp only [gain,hu,ite_false]; grind

-- The total positive leakage is bounded by the sum of an arbitrary list
-- of per-generator budgets; no fixed generator count is assumed.
def budgetSum : List (R × R × R) → R
  | [] => 0
  | (_,_,b)::xs => b + budgetSum xs

def evaluations : List (R × R × R) → List (R × R)
  | [] => []
  | (t,w,_)::xs => (t,w)::evaluations xs

theorem total_leakage (a : R) (xs : List (R × R × R))
    (h : ∀ p ∈ xs, (if 0 ≤ p.1 then p.1*a*p.2.1*p.2.1 else 0) ≤ p.2.2) :
    loss a (evaluations xs) ≤ budgetSum xs := by
  induction xs with
  | nil => simp [loss,evaluations,budgetSum]
  | cons p xs ih =>
    rcases p with ⟨t,w,b⟩
    have hh := h (t,w,b) (by simp)
    have ht : ∀ p ∈ xs, (if 0 ≤ p.1 then p.1*a*p.2.1*p.2.1 else 0) ≤ p.2.2 := by
      intro p hp; exact h p (by simp [hp])
    have hi := ih ht
    simp only [loss,evaluations,budgetSum]
    grind

theorem low_violation_positive (h l g mu : R) (hmu : 0 < mu)
    (hh : mu/2 ≤ h) (hl : l ≤ mu/4) (hg : 0 ≤ g) : mu/4 ≤ h-l+g := by grind

theorem high_violation_positive (h l g mu : R) (hmu : 0 < mu) (hmu1 : mu ≤ 1)
    (hh : -1 ≤ h) (hl : l ≤ mu/4) (hg : 2 ≤ g) : mu/4 ≤ h-l+g := by grind

theorem penalty_positive (a h mu : R) (xs : List (R × R)) (ha : 0 ≤ a)
    (hmu : 0 < mu) (hmu1 : mu ≤ 1) (hl : loss a xs ≤ mu/4)
    (hh : mu/2 ≤ h ∨ (-1 ≤ h ∧ 2 ≤ gain a xs)) : mu/4 ≤ h-penalty a xs := by
  rw [penalty_split]
  rcases hh with hh | ⟨hh,hg⟩
  · have hgn := gain_nonneg a ha xs
    have hp := low_violation_positive h (loss a xs) (gain a xs) mu hmu hh hl hgn
    grind
  · have hp := high_violation_positive h (loss a xs) (gain a xs) mu hmu hmu1 hh hl hg
    grind

#print axioms penalty_split
#print axioms gain_nonneg
#print axioms positive_loss
#print axioms negative_gain
#print axioms gain_witness
#print axioms total_leakage
#print axioms low_violation_positive
#print axioms high_violation_positive
#print axioms penalty_positive
end BHCUniformMovingCritic
