import Std

/-! Core of the threshold-state minimal rho-Naples DP.
    `0` is the absent upper boundary. All other coordinates are literal
    one-based free spots. The earlier literal gap theorem supplies the
    reverse update; this file proves state bounds, separation and shuffle
    invariance, and the exact recursive acceptance relation. -/
namespace NaplesMinimal82

abbrev State := Nat → Nat

structure Step where
  p : Nat
  a : Nat
  s : Nat
  deriving DecidableEq, Repr

def left (e : Step) (t : Nat) : Nat :=
  if e.s = 0 then min e.a e.p else min (min e.a e.p) t

def right (e : Step) (t : Nat) : Nat :=
  if e.s = 0 then 0 else if t ≤ e.p then e.p+1 else max t (e.a+1)

def good (e : Step) (t : Nat) : Bool :=
  decide (e.a ≤ e.p ∨ e.s = 0 ∨ e.p < t)

def touches (e : Step) (x : Nat) : Prop :=
  x = e.p ∨ (e.s ≠ 0 ∧ x = e.s)

def disjoint (e f : Step) : Prop :=
  ∀ x, touches e x → ¬ touches f x

def apply (e : Step) (T : State) : State := fun x =>
  if x = e.p then left e (T e.s)
  else if e.s ≠ 0 ∧ x = e.s then right e (T e.s)
  else T x

def accept (e : Step) (T : State) : Bool := good e (T e.s)

theorem left_bounds (e : Step) (l t : Nat)
    (ha : l ≤ e.a) (hp : l ≤ e.p)
    (ht : e.s ≠ 0 → l ≤ t) : l ≤ left e t ∧ left e t ≤ e.p := by
  unfold left
  split <;> rename_i h
  · omega
  · have := ht h; omega

theorem right_bounds (e : Step) (t : Nat) (hs : e.s ≠ 0)
    (hp : e.p < e.s) (ha : e.a < e.s) (ht : t ≤ e.s) :
    e.p+1 ≤ right e t ∧ right e t ≤ e.s := by
  unfold right
  simp only [hs, ite_false]
  split <;> omega

theorem accept_backward (e : Step) (t : Nat) (hb : e.p < e.a) :
    good e t = true ↔ e.s = 0 ∨ e.p < t := by
  simp [good, show ¬ e.a ≤ e.p by omega]

theorem untouched (e : Step) (T : State) (x : Nat)
    (h : ¬ touches e x) : apply e T x = T x := by
  have hp : x ≠ e.p := fun h' => h (Or.inl h')
  have hs : ¬ (e.s ≠ 0 ∧ x = e.s) := fun h' => h (Or.inr h')
  simp [apply,hp,hs]

theorem disjoint_symm {e f : Step} (h : disjoint e f) : disjoint f e := by
  intro x hf he
  exact h x he hf

theorem accept_stable {e f : Step} (h : disjoint e f) (T : State) :
    accept e (apply f T) = accept e T := by
  by_cases hs : e.s = 0
  · simp [accept,good,hs]
  · have hu : ¬ touches f e.s := h e.s (Or.inr ⟨hs,rfl⟩)
    simp [accept,untouched f T e.s hu]

theorem apply_stable_at {e f : Step} (h : disjoint e f) (T : State)
    (x : Nat) (hx : touches e x) :
    apply e (apply f T) x = apply e T x := by
  have hu : ¬ touches f x := h x hx
  change (if x = e.p then left e (apply f T e.s)
    else if e.s ≠ 0 ∧ x = e.s then right e (apply f T e.s)
    else apply f T x) = (if x = e.p then left e (T e.s)
    else if e.s ≠ 0 ∧ x = e.s then right e (T e.s) else T x)
  rw [untouched f T x hu]
  by_cases hs : e.s = 0
  · simp [left,hs]
  · have hu' : ¬ touches f e.s := h e.s (Or.inr ⟨hs,rfl⟩)
    rw [untouched f T e.s hu']

theorem apply_comm {e f : Step} (h : disjoint e f) (T : State) :
    apply e (apply f T) = apply f (apply e T) := by
  funext x
  by_cases he : touches e x
  · rw [apply_stable_at h T x he,untouched f (apply e T) x (h x he)]
  · rw [untouched e (apply f T) x he]
    by_cases hf : touches f x
    · rw [apply_stable_at (disjoint_symm h) T x hf]
    · rw [untouched f T x hf,untouched f (apply e T) x hf,untouched e T x he]

-- A run records all acceptance tests, even when one has already failed.
def run : List Step → State → Bool × State
  | [], T => (true,T)
  | e::es,T =>
      let out := run es (apply e T)
      (accept e T && out.1,out.2)

theorem run_append (xs ys : List Step) (T : State) :
    run (xs++ys) T = ((run xs T).1 && (run ys (run xs T).2).1,
                     (run ys (run xs T).2).2) := by
  induction xs generalizing T with
  | nil => simp [run]
  | cons e es ih =>
      simp only [List.cons_append,run]
      rw [ih]
      simp [Bool.and_assoc]

theorem run_swap {e f : Step} (h : disjoint e f) (xs : List Step) (T : State) :
    run (e::f::xs) T = run (f::e::xs) T := by
  simp only [run]
  rw [accept_stable h T,accept_stable (disjoint_symm h) T,apply_comm h T]
  simp [Bool.and_left_comm]

theorem run_move (e : Step) (xs ys : List Step)
    (h : ∀ f ∈ xs, disjoint e f) (T : State) :
    run (e::(xs++ys)) T = run (xs++(e::ys)) T := by
  induction xs generalizing T with
  | nil => rfl
  | cons f fs ih =>
      simp only [List.cons_append]
      rw [run_swap (h f (by simp))]
      have h' : ∀ g ∈ fs, disjoint e g := fun g hg => h g (by simp [hg])
      change (accept f T && (run (e::(fs++ys)) (apply f T)).1,
        (run (e::(fs++ys)) (apply f T)).2) =
        (accept f T && (run (fs++(e::ys)) (apply f T)).1,
        (run (fs++(e::ys)) (apply f T)).2)
      rw [ih h' (apply f T)]

inductive Shuffle : List Step → List Step → List Step → Prop where
  | nil : Shuffle [] [] []
  | left {xs ys zs : List Step} (e : Step) : Shuffle xs ys zs → Shuffle (e::xs) ys (e::zs)
  | right {xs ys zs : List Step} (e : Step) : Shuffle xs ys zs → Shuffle xs (e::ys) (e::zs)

theorem shuffle_run {xs ys zs : List Step} (sh : Shuffle xs ys zs)
    (h : ∀ e ∈ xs, ∀ f ∈ ys, disjoint e f) (T : State) :
    run zs T = run (xs++ys) T := by
  induction sh generalizing T with
  | nil => rfl
  | @left xs ys zs e sh ih =>
      simp only [List.cons_append,run]
      rw [ih (fun u hu v hv => h u (by simp [hu]) v hv) (apply e T)]
  | @right xs ys zs e sh ih =>
      have h' : ∀ u ∈ xs, ∀ v ∈ ys, disjoint u v :=
        fun u hu v hv => h u hu v (by simp [hv])
      have hm : ∀ u ∈ xs, disjoint e u := fun u hu => disjoint_symm (h u hu e (by simp))
      calc
        run (e::zs) T = run (e::(xs++ys)) T := by
          simp only [run]
          rw [ih h' (apply e T)]
        _ = run (xs++(e::ys)) T := run_move e xs ys hm T

-- A subtree touches only positions in its interval plus its right boundary.
def inRange (l h s x : Nat) : Prop := (l ≤ x ∧ x ≤ h) ∨ (s ≠ 0 ∧ x = s)

theorem separated_ranges (l p h s x : Nat) (hp : p ≤ h) (hs : s = 0 ∨ h < s) :
    inRange l (p-1) p x → ¬ inRange (p+1) h s x := by
  unfold inRange
  intro ha hb
  rcases ha with ha|ha <;> rcases hb with hb|hb <;> omega

theorem child_disjoint {l p h s : Nat} {e f : Step}
    (hp : p ≤ h) (hs : s = 0 ∨ h < s)
    (he : ∀ x, touches e x → inRange l (p-1) p x)
    (hf : ∀ x, touches f x → inRange (p+1) h s x) : disjoint e f := by
  intro x hex hfx
  have ha := he x hex; have hb := hf x hfx
  unfold inRange at ha hb
  rcases ha with ha|ha <;> rcases hb with hb|hb <;> omega

-- Agreement on one child's touched coordinates makes its acceptance tests
-- independent of any operations outside that coordinate set.
def agrees (P : Nat → Prop) (T U : State) : Prop := ∀ x, P x → T x = U x

theorem apply_agrees {P : Nat → Prop} (e : Step) {T U : State}
    (h : agrees P T U) (he : ∀ x, touches e x → P x) :
    agrees P (apply e T) (apply e U) := by
  intro x hx
  by_cases hs : e.s = 0
  · simp [apply,left,hs,h x hx]
  · have h' := h e.s (he e.s (Or.inr ⟨hs,rfl⟩))
    simp [apply,h x hx,h']

theorem accept_agrees {P : Nat → Prop} (e : Step) {T U : State}
    (h : agrees P T U) (he : ∀ x, touches e x → P x) :
    accept e T = accept e U := by
  by_cases hs : e.s = 0
  · simp [accept,good,hs]
  · simp [accept,h e.s (he e.s (Or.inr ⟨hs,rfl⟩))]

theorem run_agrees {P : Nat → Prop} (xs : List Step) {T U : State}
    (h : agrees P T U) (hx : ∀ e ∈ xs, ∀ x, touches e x → P x) :
    (run xs T).1 = (run xs U).1 ∧ agrees P (run xs T).2 (run xs U).2 := by
  induction xs generalizing T U with
  | nil => exact ⟨rfl,h⟩
  | cons e es ih =>
      have he : ∀ x, touches e x → P x := hx e (by simp)
      have h' := ih (apply_agrees e h he) (fun f hf => hx f (by simp [hf]))
      simp only [run]
      rw [accept_agrees e h he,h'.1]
      exact ⟨rfl,h'.2⟩

theorem run_untouched (xs : List Step) (T : State) (x : Nat)
    (h : ∀ e ∈ xs, ¬ touches e x) : (run xs T).2 x = T x := by
  induction xs generalizing T with
  | nil => rfl
  | cons e es ih =>
      simp only [run]
      rw [ih (apply e T) (fun f hf => h f (by simp [hf])),untouched e T x (h e (by simp))]

theorem disjoint_run_accept (xs ys : List Step) (T : State)
    (h : ∀ e ∈ xs, ∀ f ∈ ys, disjoint e f) :
    (run (xs++ys) T).1 = ((run xs T).1 && (run ys T).1) := by
  have ha : agrees (fun x => ∃ f ∈ ys, touches f x) (run xs T).2 T := by
    intro x hx
    obtain ⟨f,hf,ht⟩ := hx
    exact run_untouched xs T x (fun e he hex => h e he f hf x hex ht)
  have hb := run_agrees ys ha (fun f hf x ht => ⟨f,hf,ht⟩)
  rw [run_append,hb.1]

-- Therefore child interleaving does not alter the conjunction of tests.
theorem shuffle_accept {xs ys zs : List Step} (sh : Shuffle xs ys zs)
    (h : ∀ e ∈ xs, ∀ f ∈ ys, disjoint e f) (T : State) :
    (run zs T).1 = ((run xs T).1 && (run ys T).1) := by
  rw [shuffle_run sh h T,disjoint_run_accept xs ys T h]

-- Annotated interval trees and their arbitrary reverse-order schedules.
inductive Tree where
  | leaf
  | node (e : Step) (L R : Tree)
  deriving Repr

inductive Valid : Tree → Nat → Nat → Nat → Prop where
  | leaf (l h s : Nat) : Valid .leaf l h s
  | node {e : Step} {L R : Tree} {l h s : Nat}
      (hl : 0 < l) (hp : l ≤ e.p ∧ e.p ≤ h)
      (ha : l ≤ e.a ∧ e.a ≤ h) (hs : s = 0 ∨ h < s)
      (he : e.s = s) (hL : Valid L l (e.p-1) e.p)
      (hR : Valid R (e.p+1) h s) : Valid (.node e L R) l h s

inductive Schedule : Tree → List Step → Prop where
  | leaf : Schedule .leaf []
  | node {e : Step} {L R : Tree} {xs ys zs : List Step}
      (hL : Schedule L xs) (hR : Schedule R ys) (sh : Shuffle xs ys zs) :
      Schedule (.node e L R) (e::zs)

def check : Tree → Nat → Bool
  | .leaf, _ => true
  | .node e L R,t => good e t && (check L (left e t) && check R (right e t))

theorem shuffle_mem {xs ys zs : List Step} (sh : Shuffle xs ys zs) (f : Step) :
    f ∈ zs ↔ f ∈ xs ∨ f ∈ ys := by
  induction sh with
  | nil => simp
  | left e sh ih => simp [ih,or_assoc]
  | right e sh ih => simp [ih,or_left_comm]

theorem schedule_touches {tr : Tree} {xs : List Step} (sc : Schedule tr xs)
    {l h s : Nat} (va : Valid tr l h s) :
    ∀ e ∈ xs, ∀ x, touches e x → inRange l h s x := by
  induction sc generalizing l h s with
  | leaf => simp
  | @node e L R xs ys zs sl sr sh ihL ihR =>
      cases va with
      | node hl hp ha hs he vL vR =>
        intro f hf x hx
        rcases List.mem_cons.mp hf with hfe|hfz
        · subst f
          unfold touches at hx
          unfold inRange
          rcases hx with hx|hx <;> omega
        · rcases (shuffle_mem sh f).mp hfz with hfx|hfy
          · have h' := ihL vL f hfx x hx
            unfold inRange at h' ⊢
            rcases h' with h'|h' <;> omega
          · have h' := ihR vR f hfy x hx
            unfold inRange at h' ⊢
            rcases h' with h'|h' <;> omega

theorem check_absent {tr : Tree} {l h : Nat} (va : Valid tr l h 0) (t : Nat) :
    check tr t = check tr 0 := by
  cases va with
  | leaf => rfl
  | node hl hp ha hs he vL vR => simp [check,good,left,right,he]

theorem check_schedule {tr : Tree} {xs : List Step} (sc : Schedule tr xs)
    {l h s : Nat} (va : Valid tr l h s) (T : State) :
    (run xs T).1 = check tr (T s) := by
  induction sc generalizing l h s T with
  | leaf => rfl
  | @node e L R xs ys zs sl sr sh ihL ihR =>
      cases va with
      | node hl hp ha hs he vL vR =>
        have hd : ∀ f ∈ xs, ∀ g ∈ ys, disjoint f g := by
          intro f hf g hg
          exact child_disjoint hp.2 hs (schedule_touches sl vL f hf) (schedule_touches sr vR g hg)
        have hL := ihL vL (apply e T)
        have hR := ihR vR (apply e T)
        have hP : apply e T e.p = left e (T s) := by simp [apply,he]
        have hS : check R (apply e T s) = check R (right e (T s)) := by
          by_cases h0 : s = 0
          · have vR0 : Valid R (e.p+1) h 0 := h0 ▸ vR
            rw [check_absent vR0 (apply e T s),check_absent vR0 (right e (T s))]
          · have hne : s ≠ e.p := by omega
            simp [apply,he,hne,h0]
        simp only [run,check]
        rw [shuffle_accept sh hd (apply e T),hL,hR,hP,hS]
        simp [accept,he]

#print axioms left_bounds
#print axioms right_bounds
#print axioms accept_backward
#print axioms untouched
#print axioms apply_comm
#print axioms run_swap
#print axioms run_move
#print axioms shuffle_run
#print axioms child_disjoint
#print axioms run_agrees
#print axioms run_untouched
#print axioms shuffle_accept
#print axioms schedule_touches
#print axioms check_schedule

end NaplesMinimal82
