import Std

namespace FibSupport29

open Classical
noncomputable section

/-- A literal nearest vacant site on one of the two sides. -/
def Near (free : Nat → Prop) (p t : Nat) : Prop :=
  free t ∧ ((t < p ∧ ∀ z, t < z → z < p → ¬ free z) ∨
    (p < t ∧ ∀ z, p < z → z < t → ¬ free z))

theorem near_left_unique {free : Nat → Prop} {p x y : Nat}
    (hx : Near free p x) (hy : Near free p y) (xl : x < p) (yl : y < p) : x = y := by
  rcases hx with ⟨hxf, hxl | hxr⟩
  · rcases hy with ⟨hyf, hyl | hyr⟩
    · rcases Nat.lt_trichotomy x y with h | h | h
      · exact False.elim (hxl.2 y h yl hyf)
      · exact h
      · exact False.elim (hyl.2 x h xl hxf)
    · omega
  · omega

theorem near_right_unique {free : Nat → Prop} {p x y : Nat}
    (hx : Near free p x) (hy : Near free p y) (xr : p < x) (yr : p < y) : x = y := by
  rcases hx with ⟨hxf, hxl | hxr⟩
  · omega
  · rcases hy with ⟨hyf, hyl | hyr⟩
    · omega
    · rcases Nat.lt_trichotomy x y with h | h | h
      · exact False.elim (hyr.2 x xr h hxf)
      · exact h
      · exact False.elim (hxr.2 y yr h hyf)

/-- Canonical optional nearest site on a specified side. -/
noncomputable def left (free : Nat → Prop) (p : Nat) : Option Nat := by
  classical
  exact if h : ∃ t, Near free p t ∧ t < p then some (Classical.choose h) else none

noncomputable def right (free : Nat → Prop) (p : Nat) : Option Nat := by
  classical
  exact if h : ∃ t, Near free p t ∧ p < t then some (Classical.choose h) else none

theorem left_spec {free : Nat → Prop} {p t : Nat} :
    left free p = some t ↔ Near free p t ∧ t < p := by
  classical
  unfold left
  split
  next h =>
    constructor
    · intro he
      have he' : Classical.choose h = t := Option.some.inj he
      rw [← he']
      exact Classical.choose_spec h
    · intro ht
      exact congrArg some (near_left_unique (Classical.choose_spec h).1 ht.1
        (Classical.choose_spec h).2 ht.2)
  next h =>
    constructor
    · simp
    · intro ht
      exact False.elim (h ⟨t, ht⟩)

theorem right_spec {free : Nat → Prop} {p t : Nat} :
    right free p = some t ↔ Near free p t ∧ p < t := by
  classical
  unfold right
  split
  next h =>
    constructor
    · intro he
      have he' : Classical.choose h = t := Option.some.inj he
      rw [← he']
      exact Classical.choose_spec h
    · intro ht
      exact congrArg some (near_right_unique (Classical.choose_spec h).1 ht.1
        (Classical.choose_spec h).2 ht.2)
  next h =>
    constructor
    · simp
    · intro ht
      exact False.elim (h ⟨t, ht⟩)

theorem near_slots {free : Nat → Prop} {p t : Nat} :
    Near free p t ↔ left free p = some t ∨ right free p = some t := by
  constructor
  · intro h
    rcases h.2 with hl | hr
    · exact Or.inl (left_spec.mpr ⟨h,hl.1⟩)
    · exact Or.inr (right_spec.mpr ⟨h,hr.1⟩)
  · intro h
    rcases h with hl | hr
    · exact (left_spec.mp hl).1
    · exact (right_spec.mp hr).1

theorem slots_distinct (free : Nat → Prop) (p x y : Nat)
    (hl : left free p = some x) (hr : right free p = some y) : x ≠ y := by
  have h1 := (left_spec.mp hl).2
  have h2 := (right_spec.mp hr).2
  omega

/-- Free sites before a nonlucky first occurrence: the requested site p
was an extra token, so removing its status as unrequested changes no hole.
The other extra token is q. -/
theorem first_occurrence_free (U : Nat → Prop) (p q z : Nat) (hp : ¬ U p) :
    ((U z ∨ z = p) ∧ z ≠ p ∧ z ≠ q) ↔ (U z ∧ z ≠ q) := by
  constructor
  · rintro ⟨h | h, hn, hq⟩
    · exact ⟨h,hq⟩
    · exact False.elim (hn h)
  · rintro ⟨hz,hq⟩
    refine ⟨Or.inl hz, ?_, hq⟩
    intro h
    subst z
    exact hp hz

/-- Old star states {q,t}; u indexes the surviving token of the reverse
transition.  The newly requested token p is restored only in the
first-occurrence case; the same surviving-token relation applies when
undoing the second repeat. -/
def PairPred (U : Nat → Prop) (p q t u : Nat) : Prop :=
  U q ∧ U t ∧ t ≠ q ∧
  ((u = q ∧ Near (fun z => U z ∧ z ≠ q) p t) ∨
   (u = t ∧ Near (fun z => U z ∧ z ≠ t) p q))

theorem pair_center {U : Nat → Prop} {p q t : Nat} :
    PairPred U p q t q ↔ U q ∧ Near (fun z => U z ∧ z ≠ q) p t := by
  unfold PairPred
  constructor
  · rintro ⟨hq,ht,hn,h | h⟩
    · exact ⟨hq,h.2⟩
    · exact False.elim (hn h.1.symm)
  · rintro ⟨hq,ht⟩
    exact ⟨hq,ht.1.1,ht.1.2,Or.inl ⟨rfl,ht⟩⟩

theorem pair_off_center {U : Nat → Prop} {p q t u : Nat} (hu : u ≠ q) :
    PairPred U p q t u ↔ u = t ∧ U q ∧ U u ∧
      Near (fun z => U z ∧ z ≠ u) p q := by
  unfold PairPred
  constructor
  · rintro ⟨hq,ht,hn,h | h⟩
    · exact False.elim (hu h.1)
    · obtain ⟨rfl,hnr⟩ := h
      exact ⟨rfl,hq,ht,hnr⟩
  · rintro ⟨rfl,hq,ht,hnr⟩
    exact ⟨hq,ht,hu,Or.inr ⟨rfl,hnr⟩⟩

abbrev Weight := Nat → Nat

def Bound (w : Weight) (a b : Nat) : Prop :=
  (∀ x, w x ≤ a) ∧ (∀ x y, x ≠ y → w x + w y ≤ a+b)

def mass (w : Weight) : Option Nat → Nat
  | none => 0
  | some x => w x

theorem slot_mass_le (w : Weight) (a b : Nat) (h : Bound w a b)
    (l r : Option Nat) (hd : ∀ x y, l = some x → r = some y → x ≠ y) :
    mass w l + mass w r ≤ a+b := by
  cases l with
  | none =>
    cases r with
    | none => simp [mass]
    | some y => have hy := h.1 y; simp [mass]; omega
  | some x =>
    cases r with
    | none => have hx := h.1 x; simp [mass]; omega
    | some y => exact h.2 x y (hd x y rfl rfl)

/-- Exact reverse update: only the old anchor can receive two inputs.
Every off-anchor coordinate is either retained once or killed. -/
noncomputable def pairUpdate (U : Nat → Prop) (p q : Nat) (w : Weight) : Weight := by
  classical
  exact fun u => if u = q then
    if U q then mass w (left (fun z => U z ∧ z ≠ q) p) +
      mass w (right (fun z => U z ∧ z ≠ q) p) else 0
    else if U q ∧ U u ∧ Near (fun z => U z ∧ z ≠ u) p q then w u else 0

theorem pair_update_center (U : Nat → Prop) (p q : Nat) (w : Weight) (hq : U q) :
    pairUpdate U p q w q = mass w (left (fun z => U z ∧ z ≠ q) p) +
      mass w (right (fun z => U z ∧ z ≠ q) p) := by
  classical
  simp [pairUpdate,hq]

theorem pair_update_off (U : Nat → Prop) (p q u : Nat) (w : Weight) (hu : u ≠ q) :
    pairUpdate U p q w u = if U q ∧ U u ∧ Near (fun z => U z ∧ z ≠ u) p q
      then w u else 0 := by
  classical
  simp [pairUpdate,hu]

theorem pair_update_bound (U : Nat → Prop) (p q : Nat) (w : Weight) (a b : Nat)
    (h : Bound w a b) : Bound (pairUpdate U p q w) (a+b) a := by
  classical
  have hc : pairUpdate U p q w q ≤ a+b := by
    by_cases hq : U q
    · rw [pair_update_center U p q w hq]
      apply slot_mass_le w a b h
      intro x y hl hr
      exact slots_distinct _ _ _ _ hl hr
    · simp [pairUpdate,hq]
  have ho : ∀ u, u ≠ q → pairUpdate U p q w u ≤ a := by
    intro u hu
    rw [pair_update_off U p q u w hu]
    split
    · exact h.1 u
    · omega
  constructor
  · intro u
    by_cases hq : u=q
    · simpa [hq] using hc
    · have h' := ho u hq
      omega
  · intro u v huv
    by_cases hu : u=q
    · subst u
      have hv := ho v (Ne.symm huv)
      omega
    · by_cases hv : v=q
      · subst v
        have hu' := ho u hu
        omega
      · have hu' := ho u hu
        have hv' := ho v hv
        omega

/-- With one token a nonlucky first occurrence restores p; a repeat
restores no token. In either case all reverse predecessors have the
same state. -/
noncomputable def oneMerge (U : Nat → Prop) (p : Nat) (w : Weight) : Nat :=
  mass w (left U p) + mass w (right U p)

theorem one_merge_bound (U : Nat → Prop) (p : Nat) (w : Weight) (a b : Nat)
    (h : Bound w a b) : oneMerge U p w ≤ a+b := by
  unfold oneMerge
  apply slot_mass_le w a b h
  intro x y hl hr
  exact slots_distinct _ _ _ _ hl hr

def singletonWeight (q v : Nat) : Weight := fun x => if x=q then v else 0

theorem singleton_bound (q v a b : Nat) (h : v ≤ a) :
    Bound (singletonWeight q v) a b := by
  constructor
  · intro x
    unfold singletonWeight
    split <;> omega
  · intro x y hxy
    unfold singletonWeight
    split <;> split <;> omega

theorem singleton_bound_zero_second (q v : Nat) : Bound (singletonWeight q v) v 0 :=
  singleton_bound q v v 0 (Nat.le_refl v)

theorem one_merge_singleton (U : Nat → Prop) (p q v : Nat) :
    oneMerge U p (singletonWeight q v) ≤ v := by
  have h := one_merge_bound U p (singletonWeight q v) v 0 (singleton_bound_zero_second q v)
  simpa using h

/-- Bounds after j nonlucky reversals. `fibPair j=(F_(j+1),F_j)`. -/
def fibPair : Nat → Nat × Nat
  | 0 => (1,0)
  | j+1 => let ab := fibPair j; (ab.1+ab.2,ab.1)

theorem fib_pair_step (j : Nat) : fibPair (j+1) = ((fibPair j).1+(fibPair j).2,(fibPair j).1) := rfl

/-- A sequence of the exact pair/singleton updates, plus identity steps.
The index counts only updates charged as nonlucky. The special one-token
merge is expressed as a new singleton, including the final scalar in a
dummy coordinate. -/
inductive Updates : Nat → Weight → Weight → Prop
  | nil (w) : Updates 0 w w
  | pair {j w v} (h : Updates j w v) (U : Nat → Prop) (p q : Nat) :
      Updates (j+1) w (pairUpdate U p q v)
  | one {j w v} (h : Updates j w v) (U : Nat → Prop) (p q : Nat) :
      Updates (j+1) w (singletonWeight q (oneMerge U p v))
  | idle {j w v} (h : Updates j w v) : Updates j w v

theorem updates_bound {j w v} (h : Updates j w v) (h0 : Bound w 1 0) :
    Bound v (fibPair j).1 (fibPair j).2 := by
  induction h with
  | nil => exact h0
  | pair h U p q ih =>
    exact pair_update_bound U p q _ _ _ (ih h0)
  | one h U p q ih =>
    exact singleton_bound q _ _ _ (one_merge_bound U p _ _ _ (ih h0))
  | idle h ih => exact ih h0

theorem exact_two_token_envelope {j w v} (h : Updates j w v) (q x : Nat)
    (hw : w = singletonWeight q 1) : v x ≤ (fibPair j).1 := by
  subst w
  exact (updates_bound h (singleton_bound_zero_second q 1)).1 x

/-- The survivor and the removed token are exactly the two old tokens. -/
theorem pair_set_split (q t u d : Nat) (h : q ≠ t)
    (he : ∀ z, (z=q ∨ z=t) ↔ (z=u ∨ z=d)) :
    (u=q ∧ d=t) ∨ (u=t ∧ d=q) := by
  have hu := (he u).mpr (Or.inl rfl)
  rcases hu with hu | hu
  · have ht := (he t).mp (Or.inr rfl)
    rcases ht with ht | ht
    · exact False.elim (h (hu.symm.trans ht.symm))
    · exact Or.inl ⟨hu, ht.symm⟩
  · have hq := (he q).mp (Or.inl rfl)
    rcases hq with hq | hq
    · exact False.elim (h (hq.trans hu))
    · exact Or.inr ⟨hu,hq.symm⟩

/-- The literal reverse relation when undoing the second repeat. -/
def RepeatPred (U : Nat → Prop) (p q t u : Nat) : Prop :=
  U q ∧ U t ∧ t ≠ q ∧ U u ∧
  ∃ d, Near (fun z => U z ∧ z ≠ u) p d ∧
    (∀ z, (z=q ∨ z=t) ↔ (z=u ∨ z=d))

theorem repeat_pred_exact (U : Nat → Prop) (p q t u : Nat) :
    RepeatPred U p q t u ↔ PairPred U p q t u := by
  constructor
  · rintro ⟨hq,ht,hn,hu,d,hd,he⟩
    rcases pair_set_split q t u d (Ne.symm hn) he with h | h
    · rcases h with ⟨rfl,rfl⟩
      exact ⟨hq,ht,hn,Or.inl ⟨rfl,hd⟩⟩
    · rcases h with ⟨rfl,rfl⟩
      exact ⟨hq,ht,hn,Or.inr ⟨rfl,hd⟩⟩
  · rintro ⟨hq,ht,hn,h | h⟩
    · rcases h with ⟨rfl,hd⟩
      exact ⟨hq,ht,hn,hq,t,hd,fun z => Iff.rfl⟩
    · rcases h with ⟨rfl,hd⟩
      exact ⟨hq,ht,hn,ht,q,hd,fun z => or_comm⟩

/-- The literal reverse relation when a first occurrence was nonlucky.
The restored p token is not in the post-arrival unrequested set U. -/
def FirstPred (U : Nat → Prop) (p q t u : Nat) : Prop :=
  U q ∧ U t ∧ t ≠ q ∧ U u ∧
  ∃ d, Near (fun z => (U z ∨ z=p) ∧ z≠p ∧ z≠u) p d ∧
    (∀ z, (z=q ∨ z=t) ↔ (z=u ∨ z=d))

theorem first_pred_exact (U : Nat → Prop) (p q t u : Nat) (hp : ¬ U p) :
    FirstPred U p q t u ↔ PairPred U p q t u := by
  have he : (fun z => (U z ∨ z=p) ∧ z≠p ∧ z≠u) = (fun z => U z ∧ z≠u) := by
    funext z
    exact propext (first_occurrence_free U p u z hp)
  unfold FirstPred
  rw [he]
  exact repeat_pred_exact U p q t u

/-- Exact, duplicate-free list of input coordinates for each output. -/
def inputs (U : Nat → Prop) (p q u : Nat) : List Nat :=
  if u=q then
    if U q then (left (fun z => U z ∧ z≠q) p).toList ++
      (right (fun z => U z ∧ z≠q) p).toList else []
  else if U q ∧ U u ∧ Near (fun z => U z ∧ z≠u) p q then [u] else []

theorem mem_inputs (U : Nat → Prop) (p q u t : Nat) :
    t ∈ inputs U p q u ↔ PairPred U p q t u := by
  by_cases hu : u=q
  · subst u
    rw [pair_center]
    by_cases hq : U q
    · simp [inputs,hq,near_slots,Option.mem_toList]
    · simp [inputs,hq]
  · rw [pair_off_center hu]
    by_cases h : U q ∧ U u ∧ Near (fun z => U z ∧ z≠u) p q
    · simp [inputs,hu,h,eq_comm,and_comm]
    · simp [inputs,hu,h]

theorem inputs_nodup (U : Nat → Prop) (p q u : Nat) : (inputs U p q u).Nodup := by
  by_cases hu : u=q
  · subst u
    by_cases hq : U q
    · simp only [inputs,if_pos rfl,if_pos hq]
      generalize hl : left (fun z => U z ∧ z≠q) p = l
      generalize hr : right (fun z => U z ∧ z≠q) p = r
      cases l <;> cases r <;> simp [Option.toList]
      exact slots_distinct _ _ _ _ hl hr
    · simp [inputs,hq]
  · simp only [inputs,if_neg hu]
    split <;> simp

theorem input_sum (U : Nat → Prop) (p q u : Nat) (w : Weight) :
    ((inputs U p q u).map w).sum = pairUpdate U p q w u := by
  by_cases hu : u=q
  · subst u
    by_cases hq : U q
    · rw [pair_update_center U p q w hq]
      simp only [inputs,if_pos rfl,if_pos hq,List.map_append,List.sum_append]
      generalize left (fun z => U z ∧ z≠q) p = l
      generalize right (fun z => U z ∧ z≠q) p = r
      cases l <;> cases r <;> simp [mass,Option.toList]
    · simp [inputs,pairUpdate,hq]
  · rw [pair_update_off U p q u w hu]
    simp only [inputs,if_neg hu]
    split <;> simp

/-- Literal interval expansion window for the sharpness construction.
The next preference, at time t+1, imposes alternating lower/upper
constraints on the count x of left expansions. -/
def permitted (t x : Nat) : Prop :=
  x ≤ t ∧ (t ≤ 1 ∨ (t%2=0 ∧ t/2 ≤ x) ∨ (t%2=1 ∧ x ≤ t/2+1))

def lowerStep (t : Nat) (w : Weight) : Weight := fun x =>
  if permitted t x then w x + w (x+1) else 0

def window (t a b : Nat) : Weight := fun x =>
  if x=t/2 then (if t%2=0 then a else b)
  else if x=t/2+1 then (if t%2=0 then b else a) else 0

theorem lower_step_window (t a b : Nat) (ht : 1 ≤ t) :
    lowerStep t (window (t+1) a b) = window t (a+b) a := by
  funext x
  by_cases he : t%2=0
  · have hn : (t+1)%2=1 := by omega
    have hd : (t+1)/2=t/2 := by omega
    unfold lowerStep window
    simp only [he,if_true,hn,show (1:Nat) ≠ 0 by decide,if_false,hd]
    by_cases h0 : x=t/2
    · have hp : permitted t x := by unfold permitted; omega
      have hx0 : x+1≠t/2 := by omega
      have hx1 : x+1=t/2+1 := by omega
      simp only [if_pos hp,if_pos h0,if_neg hx0,if_pos hx1]
      omega
    · by_cases h1 : x=t/2+1
      · have hp : permitted t x := by unfold permitted; omega
        have hx0 : x+1≠t/2 := by omega
        have hx1 : x+1≠t/2+1 := by omega
        simp only [if_pos hp,if_neg h0,if_pos h1,if_neg hx0,if_neg hx1]
        omega
      · by_cases hp : permitted t x
        · have hp' := hp; unfold permitted at hp'
          have hx0 : x+1≠t/2 := by omega
          have hx1 : x+1≠t/2+1 := by omega
          simp only [if_pos hp,if_neg h0,if_neg h1,if_neg hx0,if_neg hx1]
        · simp only [if_neg hp,if_neg h0,if_neg h1]
  · have ho : t%2=1 := by omega
    have hn : (t+1)%2=0 := by omega
    have hd : (t+1)/2=t/2+1 := by omega
    unfold lowerStep window
    simp only [ho,show (1:Nat) ≠ 0 by decide,if_false,hn,if_true,hd]
    by_cases h0 : x=t/2
    · have hp : permitted t x := by unfold permitted; omega
      have hx0 : x≠t/2+1 := by omega
      have hx1 : x≠t/2+1+1 := by omega
      have hxp : x+1=t/2+1 := by omega
      simp only [if_pos hp,if_pos h0,if_neg hx0,if_neg hx1,if_pos hxp]
      omega
    · by_cases h1 : x=t/2+1
      · have hp : permitted t x := by unfold permitted; omega
        have hx0 : x+1≠t/2+1 := by omega
        have hx1 : x+1=t/2+1+1 := by omega
        simp only [if_pos hp,if_neg h0,if_pos h1,if_neg hx0,if_pos hx1]
      · by_cases hp : permitted t x
        · have hp' := hp; unfold permitted at hp'
          have hx0 : x≠t/2+1+1 := by omega
          have hx1 : x+1≠t/2+1 := by omega
          have hx2 : x+1≠t/2+1+1 := by omega
          simp only [if_pos hp,if_neg h0,if_neg h1,if_neg hx0,if_neg hx1,if_neg hx2]
        · simp only [if_neg hp,if_neg h0,if_neg h1]

theorem lower_step_initial (m : Nat) (hm : 2≤m) :
    lowerStep (m-1) (singletonWeight ((m+1)/2) 1) = window (m-1) 1 1 := by
  funext x
  have hdiv : (m+1)/2=(m-1)/2+1 := by omega
  unfold lowerStep singletonWeight window
  rw [hdiv]
  by_cases h0 : x=(m-1)/2
  · have hp : permitted (m-1) x := by unfold permitted; omega
    have hx : x≠(m-1)/2+1 := by omega
    have hxp : x+1=(m-1)/2+1 := by omega
    simp only [if_pos hp,if_pos h0,if_neg hx,if_pos hxp]
    split <;> decide
  · by_cases h1 : x=(m-1)/2+1
    · have hp : permitted (m-1) x := by unfold permitted; omega
      have hxp : x+1≠(m-1)/2+1 := by omega
      simp only [if_pos hp,if_neg h0,if_pos h1,if_neg hxp]
      split <;> decide
    · have hxp : x+1≠(m-1)/2+1 := by omega
      simp only [if_neg h0,if_neg h1,if_neg hxp]
      split <;> decide

def lowerRun (m : Nat) : Nat → Weight
  | 0 => singletonWeight ((m+1)/2) 1
  | j+1 => lowerStep (m-(j+1)) (lowerRun m j)

theorem lower_run_window (m j : Nat) (hm : 2≤m) (hj : 1≤j) (hjm : j<m) :
    lowerRun m j = window (m-j) (fibPair j).1 (fibPair j).2 := by
  induction j with
  | zero => omega
  | succ j ih =>
    cases j with
    | zero => exact lower_step_initial m hm
    | succ k =>
      have hj' : 1≤k+1 := by omega
      have hlt : k+1<m := by omega
      have hprev := ih hj' hlt
      change lowerStep (m-(k+1+1)) (lowerRun m (k+1)) =
        window (m-(k+1+1)) ((fibPair (k+1)).1+(fibPair (k+1)).2) (fibPair (k+1)).1
      rw [hprev]
      have he : m-(k+1)=m-(k+1+1)+1 := by omega
      rw [he]
      exact lower_step_window _ _ _ (by omega)

theorem sharp_interval_count (m : Nat) (hm : 2≤m) :
    lowerRun m m 0 = (fibPair m).1 := by
  have he : m=(m-1)+1 := by omega
  have hl : lowerRun m m 0 = lowerRun m ((m-1)+1) 0 := by rw [← he]
  rw [hl]
  change lowerStep (m-(m-1+1)) (lowerRun m (m-1)) 0 = (fibPair m).1
  rw [lower_run_window m (m-1) hm (by omega) (by omega)]
  have h0 : m-(m-1+1)=0 := by omega
  have h1 : m-(m-1)=1 := by omega
  rw [h0,h1]
  have hf : (fibPair m).1 = (fibPair (m-1)).1+(fibPair (m-1)).2 := by
    have he' : fibPair m = fibPair (m-1+1) := by rw [← he]
    rw [he',fib_pair_step]
  rw [hf]
  unfold lowerStep window permitted
  simp [Nat.add_comm]

#print axioms pair_set_split
#print axioms repeat_pred_exact
#print axioms first_pred_exact
#print axioms mem_inputs
#print axioms inputs_nodup
#print axioms input_sum
#print axioms lower_step_window
#print axioms lower_step_initial
#print axioms lower_run_window
#print axioms sharp_interval_count
#print axioms near_left_unique
#print axioms near_right_unique
#print axioms near_slots
#print axioms slots_distinct
#print axioms first_occurrence_free
#print axioms pair_center
#print axioms pair_off_center
#print axioms pair_update_center
#print axioms pair_update_off
#print axioms pair_update_bound
#print axioms one_merge_bound
#print axioms one_merge_singleton
#print axioms updates_bound
#print axioms exact_two_token_envelope

end
end FibSupport29
