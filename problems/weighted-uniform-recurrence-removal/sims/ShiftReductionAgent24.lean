import Std

/-! Logical core of the fixed backward-shift reduction. The analytic
existence of continuous complex-homogeneous separating observations is
proved separately in the manuscript. No topology or integration is being
silently postulated as a theorem of this file. -/
namespace ShiftReductionAgent24

abbrev Times := Nat → Prop
abbrev Family := Times → Prop

def Upward (F : Family) : Prop :=
  ∀ A B : Times, (∀ n, A n → B n) → F A → F B

def iter {X : Type} (T : X → X) : Nat → X → X
  | 0, x => x
  | n+1, x => T (iter T n x)

theorem iter_add {X : Type} (T : X → X) (m n : Nat) (x : X) :
    iter T (m+n) x = iter T n (iter T m x) := by
  induction n with
  | zero => rfl
  | succ n ih => simp [iter, ih]

def Return {X : Type} (T : X → X) (x : X) (U : X → Prop) : Times :=
  fun n => U (iter T n x)

def WeightedReturn {X S : Type} (act : S → X → X) (wts : Nat → S)
    (T : X → X) (x : X) (U : X → Prop) : Times :=
  fun n => U (act (wts n) (iter T n x))

def WeightedBlock {S Y : Type} (act : S → Y → Y) (wts : Nat → S)
    (a : Nat → Y) (m : Nat) (P : Nat → Y → Prop) : Times :=
  fun n => ∀ j, j < m → P j (act (wts n) (a (n+j)))

def Block {Y : Type} (a : Nat → Y) (m : Nat) (P : Nat → Y → Prop) : Times :=
  fun n => ∀ j, j < m → P j (a (n+j))

def Observation {X Y : Type} (T : X → X) (f : X → Y) (x : X) : Nat → Y :=
  fun j => f (iter T j x)

theorem iter_act {X S : Type} (T : X → X) (act : S → X → X)
    (comm : ∀ c v, T (act c v) = act c (T v))
    (j : Nat) (c : S) (v : X) :
    iter T j (act c v) = act c (iter T j v) := by
  induction j with
  | zero => rfl
  | succ j ih => simp only [iter, ih, comm]

/-- The weighted return set to the intersection of pulled-back finite
coordinate neighborhoods is exactly the sequence block return set. -/
theorem weightedBlock_exact {X Y S : Type} (T : X → X)
    (actX : S → X → X) (actY : S → Y → Y)
    (comm : ∀ c v, T (actX c v) = actX c (T v))
    (f : X → Y) (hom : ∀ c v, f (actX c v) = actY c (f v))
    (wts : Nat → S) (x : X) (m : Nat) (P : Nat → Y → Prop) (n : Nat) :
    WeightedReturn actX wts T x
      (fun v => ∀ j, j < m → P j (f (iter T j v))) n ↔
    WeightedBlock actY wts (Observation T f x) m P n := by
  unfold WeightedReturn WeightedBlock Observation
  simp only [iter_act T actX comm, hom, iter_add T]

/-- Weighted recurrence transports to every finite observation block.
`pullback_near` is the analytic continuity / neighborhood assertion. -/
theorem weighted_transfer {X Y S : Type} (F : Family)
    (T : X → X) (actX : S → X → X) (actY : S → Y → Y)
    (comm : ∀ c v, T (actX c v) = actX c (T v))
    (f : X → Y) (hom : ∀ c v, f (actX c v) = actY c (f v))
    (wts : Nat → S) (x : X) (Near : (X → Prop) → Prop)
    (NearY : Y → (Y → Prop) → Prop)
    (weighted : ∀ U, Near U → F (WeightedReturn actX wts T x U))
    (pullback_near : ∀ (m : Nat) (P : Nat → Y → Prop), (∀ j, j < m → NearY (Observation T f x j) (P j)) →
       Near (fun v => ∀ j, j < m → P j (f (iter T j v)))) :
    ∀ m P, (∀ j, j < m → NearY (Observation T f x j) (P j)) →
       F (WeightedBlock actY wts (Observation T f x) m P) := by
  intro m P hP
  have hw := weighted _ (pullback_near m P hP)
  have heq : WeightedReturn actX wts T x
      (fun v => ∀ j, j < m → P j (f (iter T j v))) =
      WeightedBlock actY wts (Observation T f x) m P := by
    funext n
    exact propext (weightedBlock_exact T actX actY comm f hom wts x m P n)
  rwa [← heq]

/-- A finite block separator transports failure of unweighted recurrence. -/
theorem ordinary_failure_transfer {X Y : Type} (F : Family) (up : Upward F)
    (T : X → X) (f : X → Y) (x : X) (U : X → Prop)
    (bad : ¬ F (Return T x U)) (m : Nat) (P : Nat → Y → Prop)
    (separator : ∀ v, (∀ j, j < m → P j (f (iter T j v))) → U v) :
    ¬ F (Block (Observation T f x) m P) := by
  intro h
  apply bad
  apply up _ _ _ h
  intro n hn
  apply separator (iter T n x)
  intro j hj
  have hnj := hn j hj
  unfold Observation at hnj
  rwa [iter_add T] at hnj

/-- Two-coordinate version includes the pair of homogeneous functions.
The conclusion is exactly a one-step cylinder failure, not a claim that
syndetic sets are closed under intersections. -/
theorem pair_failure {X Y Z : Type} (F : Family) (up : Upward F)
    (T : X → X) (f : X → Y) (g : X → Z) (x : X) (U : X → Prop)
    (bad : ¬ F (Return T x U)) (P : Y × Z → Prop)
    (separator : ∀ v, P (f v, g v) → U v) :
    ¬ F (fun n => P (Observation T f x n, Observation T g x n)) := by
  intro h
  apply bad
  exact up _ _ (fun n hn => separator (iter T n x) hn) h

/-- The two-step scalar construction: if only the two charts A and B
can give a nonzero first observation, chart B has zero next observation,
and chart A plus a good next observation implies U, then the length-two
cylinder is contained in U. This is the exact logic of the analytic
three-distinct-projective-rays case. -/
theorem two_step_separator {X : Type} (T : X → X)
    (A B U : X → Prop) (Good : X → Prop)
    (covered : ∀ v, Good v → A v ∨ B v)
    (rejectB : ∀ v, B v → ¬ Good (T v))
    (acceptA : ∀ v, A v → Good (T v) → U v) :
    ∀ v, Good v → Good (T v) → U v := by
  intro v hv ht
  cases covered v hv with
  | inl h => exact acceptA v h ht
  | inr h => exact False.elim (rejectB v h ht)

/-- For a signed witness in a nonroot component, setting the pair to zero
preserves every homogeneous edge condition; a root-to-vertex path cannot
cross the component boundary. -/
inductive Reach (E : Nat → Nat → Prop) (root : Nat) : Nat → Prop where
  | base : Reach E root root
  | step {u v} : Reach E root u → E u v → Reach E root v
  | back {u v} : Reach E root u → E v u → Reach E root v

theorem reach_edge (E : Nat → Nat → Prop) (r u v : Nat) (h : E u v) :
    Reach E r u ↔ Reach E r v := by
  constructor
  · intro hu; exact Reach.step hu h
  · intro hv; exact Reach.back hv h

noncomputable def truncate {Y : Type} (E : Nat → Nat → Prop) (r : Nat)
    (zero : Y) (a : Nat → Y) : Nat → Y := by
  classical
  exact fun j => if Reach E r j then a j else zero

theorem truncate_root {Y : Type} (E : Nat → Nat → Prop) (r : Nat)
    (zero : Y) (a : Nat → Y) : truncate E r zero a r = a r := by
  classical
  simp [truncate, Reach.base]

theorem truncate_edge {Y : Type} (E : Nat → Nat → Prop) (r u v : Nat)
    (zero : Y) (a : Nat → Y) (h : E u v) (R : Y → Y → Prop)
    (good : R (a u) (a v)) (zeroGood : R zero zero) :
    R (truncate E r zero a u) (truncate E r zero a v) := by
  classical
  by_cases hu : Reach E r u
  · have hv := (reach_edge E r u v h).mp hu
    simpa [truncate, hu, hv] using good
  · have hv : ¬ Reach E r v := fun hv => hu ((reach_edge E r u v h).mpr hv)
    simpa [truncate, hu, hv] using zeroGood

/-- Path-bound propagation: any finite path carries a bound obtained by
composing forward / backward edge bounds. The analytic application uses
B -> (B+1)/|λ_n| or B -> |λ_n| B+1 on each edge. -/
theorem reach_bound (E : Nat → Nat → Prop) (r : Nat)
    (P : Nat → Prop) (base : P r)
    (forward : ∀ u v, E u v → P u → P v)
    (backward : ∀ u v, E u v → P v → P u)
    (v : Nat) (hv : Reach E r v) : P v := by
  induction hv with
  | base => exact base
  | step h e ih => exact forward _ _ e ih
  | back h e ih => exact backward _ _ e ih

#print axioms weighted_transfer
#print axioms ordinary_failure_transfer
#print axioms pair_failure
#print axioms two_step_separator
#print axioms truncate_edge
#print axioms reach_bound
end ShiftReductionAgent24
