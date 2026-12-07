import Std

namespace NaplesMinimalDP9

abbrev State := Nat → Nat

structure Step where
  pivot : Nat
  pref : Nat
  succ : Option Nat
  deriving DecidableEq

def touches (e : Step) (i : Nat) : Prop := i = e.pivot ∨ e.succ = some i

def disjoint (e f : Step) : Prop := ∀ i, touches e i → ¬ touches f i

def leftValue (p a v : Nat) : Nat := min (min a p) v

def rightValue (p a v : Nat) : Nat := if v ≤ p then 0 else max v (a+1)

def allowed (p a v : Nat) : Bool := decide (a ≤ p ∨ p < v)

def pass (e : Step) (T : State) : Bool :=
  match e.succ with
  | none => true
  | some s => allowed e.pivot e.pref (T s)

def apply (e : Step) (T : State) : State := fun i =>
  if i = e.pivot then
    match e.succ with
    | none => min e.pref e.pivot
    | some s => leftValue e.pivot e.pref (T s)
  else
    match e.succ with
    | none => T i
    | some s => if i = s then rightValue e.pivot e.pref (T s) else T i

theorem apply_outside (e : Step) (T : State) (i : Nat)
    (h : ¬ touches e i) : apply e T i = T i := by
  have hp : i ≠ e.pivot := fun hi => h (Or.inl hi)
  cases hs : e.succ with
  | none => simp [apply, hp, hs]
  | some s =>
    have hne : i ≠ s := by intro hi; subst i; exact h (Or.inr hs)
    simp [apply, hp, hs, hne]

theorem apply_local (e : Step) (T U : State)
    (h : ∀ i, touches e i → T i = U i) (i : Nat) (hi : touches e i) :
    apply e T i = apply e U i := by
  cases hs : e.succ with
  | none => simp [apply, hs, h i hi]
  | some s => simp [apply, hs, h i hi, h s (Or.inr hs)]

theorem pass_local (e : Step) (T U : State)
    (h : ∀ i, touches e i → T i = U i) : pass e T = pass e U := by
  cases hs : e.succ with
  | none => simp [pass, hs]
  | some s => simp [pass, hs, h s (Or.inr hs)]

theorem disjoint_symm {e f : Step} (h : disjoint e f) : disjoint f e := by
  intro i hf he
  exact h i he hf

theorem pass_unchanged {e f : Step} (h : disjoint e f) (T : State) :
    pass e (apply f T) = pass e T := by
  apply pass_local
  intro i hi
  exact apply_outside f T i (h i hi)

theorem apply_commute {e f : Step} (h : disjoint e f) (T : State) :
    apply e (apply f T) = apply f (apply e T) := by
  funext i
  by_cases he : touches e i
  · rw [apply_outside f (apply e T) i (h i he)]
    apply apply_local e _ _ (fun j hj => apply_outside f T j (h j hj)) i he
  · by_cases hf : touches f i
    · rw [apply_outside e (apply f T) i he]
      symm
      apply apply_local f _ _ (fun j hj => apply_outside e T j (disjoint_symm h j hj)) i hf
    · rw [apply_outside e (apply f T) i he, apply_outside f (apply e T) i hf,
        apply_outside f T i hf, apply_outside e T i he]

def good : List Step → State → Bool
  | [], _ => true
  | e :: es, T => pass e T && good es (apply e T)

def allIn (P : Nat → Prop) (xs : List Step) : Prop :=
  ∀ e ∈ xs, ∀ i, touches e i → P i

theorem good_local (xs : List Step) (P : Nat → Prop) (hx : allIn P xs)
    (T U : State) (h : ∀ i, P i → T i = U i) : good xs T = good xs U := by
  induction xs generalizing T U with
  | nil => rfl
  | cons e es ih =>
    have he : ∀ i, touches e i → P i := hx e (by simp)
    have ht : allIn P es := by intro f hf; exact hx f (by simp [hf])
    have h1 := pass_local e T U (fun i hi => h i (he i hi))
    have h2 : ∀ i, P i → apply e T i = apply e U i := by
      intro i hi
      by_cases htouch : touches e i
      · exact apply_local e T U (fun j hj => h j (he j hj)) i htouch
      · rw [apply_outside e T i htouch, apply_outside e U i htouch, h i hi]
    simp only [good, h1, ih ht _ _ h2]

inductive Shuffle : List Step → List Step → List Step → Prop where
  | nil : Shuffle [] [] []
  | left {l r w : List Step} {e : Step} : Shuffle l r w → Shuffle (e::l) r (e::w)
  | right {l r w : List Step} {e : Step} : Shuffle l r w → Shuffle l (e::r) (e::w)

theorem good_shuffle {l r w : List Step} (hs : Shuffle l r w)
    (P Q : Nat → Prop) (hl : allIn P l) (hr : allIn Q r)
    (hd : ∀ i, P i → ¬ Q i) (T : State) :
    good w T = (good l T && good r T) := by
  induction hs generalizing T with
  | nil => rfl
  | @left l r w e hs ih =>
    have he : ∀ i, touches e i → P i := hl e (by simp)
    have hlt : allIn P l := by intro f hf; exact hl f (by simp [hf])
    have hsame : good r (apply e T) = good r T := by
      apply good_local r Q hr
      intro i hi
      exact apply_outside e T i (fun ht => hd i (he i ht) hi)
    simp only [good, ih hlt hr (apply e T), hsame]
    cases pass e T <;> cases good l (apply e T) <;> cases good r T <;> rfl
  | @right l r w e hs ih =>
    have he : ∀ i, touches e i → Q i := hr e (by simp)
    have hrt : allIn Q r := by intro f hf; exact hr f (by simp [hf])
    have hsame : good l (apply e T) = good l T := by
      apply good_local l P hl
      intro i hi
      exact apply_outside e T i (fun ht => hd i hi (he i ht))
    simp only [good, ih hl hrt (apply e T), hsame]
    cases pass e T <;> cases good l T <;> cases good r (apply e T) <;> rfl

-- The left and right threshold footprints of a root p are disjoint:
-- the left includes boundary p, the right starts strictly above p.
theorem split_footprints (p : Nat) : ∀ i, i ≤ p → ¬ p < i := by omega

theorem root_left (e : Step) (T : State) (s : Nat) (h : e.succ = some s) :
    apply e T e.pivot = leftValue e.pivot e.pref (T s) := by simp [apply, h]

theorem root_right (e : Step) (T : State) (s : Nat) (h : e.succ = some s)
    (hne : s ≠ e.pivot) : apply e T s = rightValue e.pivot e.pref (T s) := by
  simp [apply, h, hne]

theorem root_absent (e : Step) (T : State) (h : e.succ = none) :
    apply e T e.pivot = min e.pref e.pivot ∧ pass e T = true := by simp [apply, pass, h]

theorem left_bound (p a v : Nat) : leftValue p a v ≤ p := by
  simp [leftValue]; omega

theorem right_bound (p a v s : Nat) (ha : a < s) (hv : v ≤ s) : rightValue p a v ≤ s := by
  simp only [rightValue]; split <;> omega

#print axioms apply_outside
#print axioms apply_local
#print axioms pass_local
#print axioms pass_unchanged
#print axioms apply_commute
#print axioms good_local
#print axioms good_shuffle
#print axioms split_footprints
#print axioms root_left
#print axioms root_right
#print axioms root_absent
#print axioms left_bound
#print axioms right_bound

end NaplesMinimalDP9
