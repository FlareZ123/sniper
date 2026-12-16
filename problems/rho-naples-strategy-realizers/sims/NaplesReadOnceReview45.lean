import Std

namespace NaplesReadOnceReview45

/-- A backward-only request chooses the greatest free slot at most a. -/
def Pred (H : Nat → Prop) (a p : Nat) : Prop :=
  H p ∧ p ≤ a ∧ ∀ z, H z → z ≤ a → z ≤ p

/-- The forward-only request chooses the least free slot. -/
def MinHole (H : Nat → Prop) (p : Nat) : Prop :=
  H p ∧ ∀ z, H z → p ≤ z

def eraseHole (H : Nat → Prop) (p : Nat) : Nat → Prop :=
  fun z => H z ∧ z ≠ p

/-- Adjacent exchange: if L first deletes the minimum p and B then
chooses q, B would choose the same q before L, and L still chooses p.
This is the local commutation that permits all B deletions to be moved first. -/
theorem bfirst_adjacent_swap {H : Nat → Prop} {p q a : Nat}
    (hp : MinHole H p)
    (hq : Pred (eraseHole H p) a q) :
    p < q ∧ Pred H a q ∧ MinHole (eraseHole H q) p ∧
      (∀ z, eraseHole (eraseHole H p) q z ↔
            eraseHole (eraseHole H q) p z) := by
  have hpqle : p ≤ q := hp.2 q hq.1.1
  have hqne : q ≠ p := hq.1.2
  have hpq : p < q := by omega
  have hpred : Pred H a q := by
    refine ⟨hq.1.1, hq.2.1, ?_⟩
    intro z hz hza
    by_cases hzp : z = p
    · subst z
      exact hpqle
    · exact hq.2.2 z ⟨hz, hzp⟩ hza
  have hmin : MinHole (eraseHole H q) p := by
    refine ⟨⟨hp.1, ?_⟩, ?_⟩
    · intro heq
      exact hqne heq.symm
    · intro z hz
      exact hp.2 z hz.1
  refine ⟨hpq, hpred, hmin, ?_⟩
  intro z
  simp [eraseHole, and_assoc, and_left_comm, and_comm]

/-- Count requests whose backward cutoff reaches a given slot. -/
def eligibleCount (slot : Nat) : List Nat → Nat
  | [] => 0
  | x :: xs => (if slot ≤ x then 1 else 0) + eligibleCount slot xs

inductive PointwiseLE : List Nat → List Nat → Prop
  | nil : PointwiseLE [] []
  | cons : x ≤ y → PointwiseLE xs ys → PointwiseLE (x :: xs) (y :: ys)

theorem eligibleCount_mono {slot : Nat} {xs ys : List Nat}
    (h : PointwiseLE xs ys) : eligibleCount slot xs ≤ eligibleCount slot ys := by
  cases h with
  | nil => simp [eligibleCount]
  | @cons x y xs ys hxy htail =>
      change (if slot ≤ x then 1 else 0) + eligibleCount slot xs ≤
        (if slot ≤ y then 1 else 0) + eligibleCount slot ys
      have ih := eligibleCount_mono (slot := slot) htail
      by_cases hx : slot ≤ x
      · have hy : slot ≤ y := Nat.le_trans hx hxy
        simp [hx, hy]
        exact ih
      · by_cases hy : slot ≤ y
        · simp [hx, hy]
          omega
        · simp [hx, hy]
          exact ih

def eligibleCounts (slots cutoffs : List Nat) : List Nat :=
  slots.map (fun s => eligibleCount s cutoffs)

theorem eligibleCounts_mono {slots : List Nat} {xs ys : List Nat}
    (h : PointwiseLE xs ys) :
    PointwiseLE (eligibleCounts slots xs) (eligibleCounts slots ys) := by
  induction slots with
  | nil => exact PointwiseLE.nil
  | cons s ss ih =>
      simp [eligibleCounts]
      exact PointwiseLE.cons (eligibleCount_mono h) ih

/-- The high-to-low scan recurrence is monotone in each eligible-request count. -/
def scanStep (matched eligible : Nat) : Nat := min (matched + 1) eligible

theorem scanStep_mono {m m' a a' : Nat}
    (hm : m ≤ m') (ha : a ≤ a') : scanStep m a ≤ scanStep m' a' := by
  unfold scanStep
  omega

def scanCounts (matched : Nat) : List Nat → List Nat
  | [] => []
  | a :: as => let m := scanStep matched a; m :: scanCounts m as

theorem scanCounts_mono {m m' : Nat} {xs ys : List Nat}
    (hm : m ≤ m') (h : PointwiseLE xs ys) :
    PointwiseLE (scanCounts m xs) (scanCounts m' ys) := by
  induction h generalizing m m' with
  | nil => exact PointwiseLE.nil
  | cons hxy htail ih =>
      simp only [scanCounts]
      exact PointwiseLE.cons (scanStep_mono hm hxy) (ih (scanStep_mono hm hxy))

theorem scanCounts_cutoff_mono {slots xs ys : List Nat}
    (h : PointwiseLE xs ys) :
    PointwiseLE (scanCounts 0 (eligibleCounts slots xs))
      (scanCounts 0 (eligibleCounts slots ys)) := by
  exact scanCounts_mono (Nat.le_refl _) (eligibleCounts_mono h)

/-- More matched slots means no more unmatched holes. -/
theorem unfilled_dom {slots matched matched' : Nat}
    (hm : matched ≤ matched') : slots - matched' ≤ slots - matched := by
  omega

theorem below_cutoff_cannot_reach_leftover {a R : Nat}
    (h : a < R) : ¬ R ≤ a := by omega

#print axioms NaplesReadOnceReview45.bfirst_adjacent_swap
#print axioms NaplesReadOnceReview45.eligibleCount_mono
#print axioms NaplesReadOnceReview45.eligibleCounts_mono
#print axioms NaplesReadOnceReview45.scanStep_mono
#print axioms NaplesReadOnceReview45.scanCounts_mono
#print axioms NaplesReadOnceReview45.scanCounts_cutoff_mono
#print axioms NaplesReadOnceReview45.unfilled_dom
