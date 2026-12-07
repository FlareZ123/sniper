import Std

namespace NaplesFixedSeeds63

/-- Reserved seed sites are treated as occupied in the virtual run. -/
def virtualFree (free seed : Nat → Prop) (x : Nat) : Prop := free x ∧ ¬ seed x

/-- A nearest free site in the actual run that is not a reserved seed
    is still nearest after all reserved seeds are removed from the free set. -/
theorem nearest_right_virtual (free seed : Nat → Prop) (p q : Nat)
    (hpq : p < q) (hq : free q) (hseed : ¬ seed q)
    (hnear : ∀ x, p < x → x < q → ¬ free x) :
    p < q ∧ virtualFree free seed q ∧
      (∀ x, p < x → x < q → ¬ virtualFree free seed x) := by
  refine ⟨hpq, ⟨hq,hseed⟩, ?_⟩
  intro x hpx hxq hv
  exact hnear x hpx hxq hv.1

theorem nearest_left_virtual (free seed : Nat → Prop) (p q : Nat)
    (hqp : q < p) (hq : free q) (hseed : ¬ seed q)
    (hnear : ∀ x, q < x → x < p → ¬ free x) :
    q < p ∧ virtualFree free seed q ∧
      (∀ x, q < x → x < p → ¬ virtualFree free seed x) := by
  refine ⟨hqp, ⟨hq,hseed⟩, ?_⟩
  intro x hqx hxp hv
  exact hnear x hqx hxp hv.1

def delete (free : Nat → Prop) (q : Nat) (x : Nat) : Prop := free x ∧ x ≠ q

/-- A lucky deletion changes nothing in the pre-seeded virtual state. -/
theorem lucky_skip (free seed : Nat → Prop) (q x : Nat) (hs : seed q) :
    virtualFree (delete free q) seed x ↔ virtualFree free seed x := by
  constructor
  · intro h; exact ⟨h.1.1,h.2⟩
  · intro h
    refine ⟨⟨h.1,?_⟩,h.2⟩
    intro he; subst x; exact h.2 hs

/-- Non-lucky deletion commutes with the virtual free-set operation. -/
theorem delete_commutes (free seed : Nat → Prop) (q x : Nat) :
    virtualFree (delete free q) seed x ↔ delete (virtualFree free seed) q x := by
  constructor
  · intro h; exact ⟨⟨h.1.1,h.2⟩,h.1.2⟩
  · intro h; exact ⟨⟨h.1.1,h.2⟩,h.1.2⟩

/-- A non-lucky actual preference is occupied in the virtual state. -/
theorem occupied_virtual (free seed : Nat → Prop) (p : Nat) (h : ¬ free p) :
    ¬ virtualFree free seed p := by
  intro h'; exact h h'.1

/-- Deleting from the larger exterior reduces the imbalance until balance;
    at equality it creates imbalance one. -/
def exteriorStep (l r : Nat) : Nat × Nat :=
  if l ≥ r then (l-1,r) else (l,r-1)

def balanced (l r : Nat) : Prop := l ≤ r+1 ∧ r ≤ l+1

theorem exteriorStep_total (l r : Nat) (h : 0 < l+r) :
    (exteriorStep l r).1 + (exteriorStep l r).2 + 1 = l+r := by
  unfold exteriorStep
  split <;> simp_all <;> omega

theorem exteriorStep_balanced (l r : Nat) (h : balanced l r) :
    balanced (exteriorStep l r).1 (exteriorStep l r).2 := by
  unfold exteriorStep balanced at *
  split <;> simp_all <;> omega

theorem exteriorStep_min_until_balanced (l r : Nat) (h : ¬ balanced l r) :
    min (exteriorStep l r).1 (exteriorStep l r).2 = min l r := by
  unfold exteriorStep balanced at *
  split <;> simp_all <;> omega

def exteriorRun (l r : Nat) : Nat → Nat × Nat
  | 0 => (l,r)
  | t+1 => exteriorStep (exteriorRun l r t).1 (exteriorRun l r t).2

theorem exteriorRun_total (l r t : Nat) (h : t ≤ l+r) :
    (exteriorRun l r t).1 + (exteriorRun l r t).2 + t = l+r := by
  induction t with
  | zero => simp [exteriorRun]
  | succ t ih =>
    have ht : t ≤ l+r := by omega
    have he := ih ht
    have hp : 0 < (exteriorRun l r t).1+(exteriorRun l r t).2 := by omega
    have hs := exteriorStep_total _ _ hp
    simp only [exteriorRun]
    omega

theorem exteriorRun_unbalanced_min (l r t : Nat)
    (h : ¬ balanced (exteriorRun l r t).1 (exteriorRun l r t).2) :
    min (exteriorRun l r t).1 (exteriorRun l r t).2 = min l r := by
  induction t with
  | zero => simp [exteriorRun]
  | succ t ih =>
    have hb : ¬ balanced (exteriorRun l r t).1 (exteriorRun l r t).2 := by
      intro hb
      exact h (exteriorStep_balanced _ _ hb)
    have hm := exteriorStep_min_until_balanced _ _ hb
    simp only [exteriorRun]
    exact hm.trans (ih hb)

/-- Once total exterior holes are at most twice the smaller initial gap
    plus one, greedy outward consumption has balanced the exteriors. -/
theorem exteriorRun_balanced (l r t : Nat) (ht : t ≤ l+r)
    (hsmall : l+r-t ≤ 2*min l r+1) :
    balanced (exteriorRun l r t).1 (exteriorRun l r t).2 := by
  apply Classical.byContradiction
  intro hb
  have hm := exteriorRun_unbalanced_min l r t hb
  have hs := exteriorRun_total l r t ht
  unfold balanced at hb
  omega

/-- Phase counts: the untouched right reserve fixes the total remaining
    on the left of the next pivot, independently of the direction count. -/
theorem phase_cancellation (l g r left right : Nat)
    (hl : left ≤ l) (hg : right ≤ g) :
    (l-left)+(g-right)+r+left+right = l+g+r := by omega

#print axioms nearest_right_virtual
#print axioms nearest_left_virtual
#print axioms lucky_skip
#print axioms delete_commutes
#print axioms occupied_virtual
#print axioms exteriorStep_total
#print axioms exteriorStep_balanced
#print axioms exteriorStep_min_until_balanced
#print axioms exteriorRun_total
#print axioms exteriorRun_unbalanced_min
#print axioms exteriorRun_balanced
#print axioms phase_cancellation
end NaplesFixedSeeds63
