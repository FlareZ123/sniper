import Std

namespace BiasedParking3

structure Interval where
  lo : Int
  hi : Int
  deriving DecidableEq

abbrev Config := Nat -> Interval

def Contains (a : Interval) (p : Int) : Prop := a.lo <= p ∧ p <= a.hi

def DisjointAt (c : Nat) (s : Config) : Prop :=
  forall i k, i < c -> k < c -> i ≠ k -> forall p,
    Contains (s i) p -> Contains (s k) p -> False

def extend (a : Interval) (right : Bool) : Interval :=
  if right then { lo := a.lo, hi := a.hi + 1 }
  else { lo := a.lo - 1, hi := a.hi }

-- A valid event-free transition: the preference belongs to exactly one
-- labelled occupied component. The component extends by one; all others stay.
def Step (c : Nat) (s : Config) (p : Int) (j : Nat) (right : Bool)
    (s' : Config) : Prop :=
  j < c ∧ DisjointAt c s ∧ Contains (s j) p ∧
  s' j = extend (s j) right ∧ (forall i, i ≠ j -> s' i = s i)

-- Given the nonselected intervals, the component assignment is determined,
-- even when the remaining interval differs arbitrarily between two histories.
theorem assignment_unique {c j i k : Nat} {s t : Config} {p : Int}
    (hi : i < c) (hk : k < c) (hs : DisjointAt c s) (ht : DisjointAt c t)
    (hsi : Contains (s i) p) (htk : Contains (t k) p)
    (hEq : forall x, x < c -> x ≠ j -> s x = t x) : i = k := by
  by_cases hij : i = j
  case pos =>
    by_cases hkj : k = j
    case pos => omega
    case neg =>
      have hc : Contains (s k) p := by rw [hEq k hk hkj]; exact htk
      by_cases hn : i = k
      case pos => exact hn
      case neg => exact False.elim (hs i k hi hk hn p hsi hc)
  case neg =>
    have hc : Contains (t i) p := by rw [← hEq i hi hij]; exact hsi
    by_cases hn : i = k
    case pos => exact hn
    case neg => exact False.elim (ht i k hi hk hn p hc htk)

-- Table entries are indexed by absolute time, not by the number of times a
-- component is selected. This is the deterministic part of the private-table
-- argument with time-dependent Bernoulli probabilities.
theorem step_projection {c j i k : Nat} {s t s' t' : Config} {p : Int}
    {u v : Bool} (hs : Step c s p i u s') (ht : Step c t p k v t')
    (hEq : forall x, x < c -> x ≠ j -> s x = t x)
    (hBits : i ≠ j -> u = v) :
    i = k ∧ (forall x, x < c -> x ≠ j -> s' x = t' x) := by
  have hik := assignment_unique hs.1 ht.1 hs.2.1 ht.2.1 hs.2.2.1 ht.2.2.1 hEq
  subst k
  refine ⟨rfl, ?_⟩
  intro x hx hxj
  by_cases hxi : x = i
  case pos =>
    subst x
    rw [hs.2.2.2.1, ht.2.2.2.1, hEq i hx hxj, hBits hxj]
  case neg =>
    rw [hs.2.2.2.2 x hxi, ht.2.2.2.2 x hxi, hEq x hx hxj]

def History (c m : Nat) (word : Nat -> Int) (table : Nat -> Nat -> Bool)
    (choose : Nat -> Nat) (state : Nat -> Config) : Prop :=
  forall t, t < m -> Step c (state t) (word t) (choose t)
    (table (choose t) t) (state (t+1))

theorem projection_history {c m j : Nat} {word : Nat -> Int}
    {table table' : Nat -> Nat -> Bool} {choose choose' : Nat -> Nat}
    {state state' : Nat -> Config}
    (h : History c m word table choose state)
    (h' : History c m word table' choose' state')
    (hInit : forall i, i < c -> i ≠ j -> state 0 i = state' 0 i)
    (hTable : forall i t, i < c -> i ≠ j -> t < m -> table i t = table' i t) :
    forall t, t <= m -> forall i, i < c -> i ≠ j -> state t i = state' t i := by
  intro t
  induction t with
  | zero => intro _; exact hInit
  | succ t ih =>
    intro ht
    have hl : t < m := by omega
    have hs := h t hl
    have hs' := h' t hl
    have hProj := step_projection hs hs' (ih (by omega)) (fun hn => by
      have he := assignment_unique hs.1 hs'.1 hs.2.1 hs'.2.1 hs.2.2.1 hs'.2.2.1 (ih (by omega))
      rw [← he]
      exact hTable _ _ hs.1 hn hl)
    exact hProj.2

theorem schedule_history {c m j : Nat} {word : Nat -> Int}
    {table table' : Nat -> Nat -> Bool} {choose choose' : Nat -> Nat}
    {state state' : Nat -> Config}
    (h : History c m word table choose state)
    (h' : History c m word table' choose' state')
    (hInit : forall i, i < c -> i ≠ j -> state 0 i = state' 0 i)
    (hTable : forall i t, i < c -> i ≠ j -> t < m -> table i t = table' i t) :
    forall t, t < m -> choose t = choose' t := by
  intro t ht
  have hs := h t ht
  have hs' := h' t ht
  exact assignment_unique hs.1 hs'.1 hs.2.1 hs'.2.1 hs.2.2.1 hs'.2.2.1
    (projection_history h h' hInit hTable t (by omega))

def leftCount (choose : Nat -> Nat) (table : Nat -> Nat -> Bool) (j : Nat) : Nat -> Nat
  | 0 => 0
  | t+1 => leftCount choose table j t + (if choose t = j ∧ table j t = false then 1 else 0)

def rightCount (choose : Nat -> Nat) (table : Nat -> Nat -> Bool) (j : Nat) : Nat -> Nat
  | 0 => 0
  | t+1 => rightCount choose table j t + (if choose t = j ∧ table j t = true then 1 else 0)

theorem endpoint_left {c m j : Nat} {word : Nat -> Int} {table : Nat -> Nat -> Bool}
    {choose : Nat -> Nat} {state : Nat -> Config}
    (h : History c m word table choose state) :
    forall t, t <= m -> (state t j).lo = (state 0 j).lo - Int.ofNat (leftCount choose table j t) := by
  intro t
  induction t with
  | zero => simp [leftCount]
  | succ t ih =>
    intro ht
    have hs := h t (by omega)
    have hp := ih (by omega)
    by_cases hj : choose t = j
    case pos =>
      have he := hs.2.2.2.1
      rw [hj] at he
      cases hb : table j t <;> simp [leftCount, hj, hb, he, extend, hp] <;> omega
    case neg =>
      have he := hs.2.2.2.2 j (Ne.symm hj)
      simp [leftCount, hj, he, hp]

theorem endpoint_right {c m j : Nat} {word : Nat -> Int} {table : Nat -> Nat -> Bool}
    {choose : Nat -> Nat} {state : Nat -> Config}
    (h : History c m word table choose state) :
    forall t, t <= m -> (state t j).hi = (state 0 j).hi + Int.ofNat (rightCount choose table j t) := by
  intro t
  induction t with
  | zero => simp [rightCount]
  | succ t ih =>
    intro ht
    have hs := h t (by omega)
    have hp := ih (by omega)
    by_cases hj : choose t = j
    case pos =>
      have he := hs.2.2.2.1
      rw [hj] at he
      cases hb : table j t <;> simp [rightCount, hj, hb, he, extend, hp] <;> omega
    case neg =>
      have he := hs.2.2.2.2 j (Ne.symm hj)
      simp [rightCount, hj, he, hp]

def chosenCount (choose : Nat -> Nat) (j : Nat) : Nat -> Nat
  | 0 => 0
  | t+1 => chosenCount choose j t + (if choose t = j then 1 else 0)

theorem count_partition (choose : Nat -> Nat) (table : Nat -> Nat -> Bool) (j t : Nat) :
    leftCount choose table j t + rightCount choose table j t = chosenCount choose j t := by
  induction t with
  | zero => rfl
  | succ t ih =>
    by_cases he : choose t = j <;> cases hb : table j t <;>
      simp [leftCount, rightCount, chosenCount, he, hb] <;> omega

-- Finite side-gap model. Lists contain holes in their search order: left is
-- decreasing, the between-pivots gap and right tail are increasing.
structure Gaps where
  left : List Int
  middle : List Int
  tail : List Int
  deriving DecidableEq

def move (s : Gaps) (right : Bool) : Option Gaps :=
  if right then
    match s.middle with
    | [] => none
    | _::xs => some {s with middle := xs}
  else
    match s.left with
    | [] => none
    | _::xs => some {s with left := xs}

def run (s : Gaps) : List Bool -> Option Gaps
  | [] => some s
  | b::bs => (move s b).bind (fun s' => run s' bs)

def numLeft : List Bool -> Nat
  | [] => 0
  | b::bs => (if b then 0 else 1) + numLeft bs

def numRight : List Bool -> Nat
  | [] => 0
  | b::bs => (if b then 1 else 0) + numRight bs

theorem run_gap_exact (bs : List Bool) (s : Gaps)
    (hl : numLeft bs <= s.left.length) (hr : numRight bs <= s.middle.length) :
    run s bs = some (Gaps.mk (s.left.drop (numLeft bs))
      (s.middle.drop (numRight bs)) s.tail) := by
  induction bs generalizing s with
  | nil => simp [run, numLeft, numRight]
  | cons b bs ih =>
    cases b
    case false =>
      cases hs : s.left with
      | nil => simp [numLeft, hs] at hl
      | cons x xs =>
        simp [numLeft, numRight, hs] at hl hr
        have h1 : numLeft bs <= xs.length := by omega
        have h := ih {s with left := xs} h1 hr
        simpa [run, move, numLeft, numRight, hs, Nat.add_comm 1, List.drop_succ_cons] using h
    case true =>
      cases hs : s.middle with
      | nil => simp [numRight, hs] at hr
      | cons x xs =>
        simp [numLeft, numRight, hs] at hl hr
        have h1 : numRight bs <= xs.length := by omega
        have h := ih {s with middle := xs} hl h1
        simpa [run, move, numLeft, numRight, hs, Nat.add_comm 1, List.drop_succ_cons] using h

def NearestRight (p x : Int) (holes : List Int) : Prop :=
  x > p ∧ x ∈ holes ∧ forall y, y ∈ holes -> y > p -> x <= y

def NearestLeft (p x : Int) (holes : List Int) : Prop :=
  x < p ∧ x ∈ holes ∧ forall y, y ∈ holes -> y < p -> y <= x

-- A head of the middle gap is the actual nearest vacancy on the right;
-- no tail hole can intervene. Symmetric left-side result follows directly.
theorem middle_head_is_nearest {p q x : Int} {l g r : List Int}
    (hL : forall y, y ∈ l -> y < p)
    (hx : p < x ∧ x < q)
    (hG : forall y, y ∈ g -> x <= y)
    (hR : forall y, y ∈ r -> q < y) :
    NearestRight p x (l ++ (x::g) ++ r) := by
  refine ⟨hx.1, by simp, ?_⟩
  intro y hy hyP
  simp only [List.mem_append, List.mem_cons, or_assoc] at hy
  rcases hy with hl|he|hg|hr
  case inl => exact False.elim (by have h := hL y hl; omega)
  case inr.inl => omega
  case inr.inr.inl => exact hG y hg
  case inr.inr.inr => have h := hR y hr; omega

theorem left_head_is_nearest {p x : Int} {l g r : List Int}
    (hx : x < p) (hL : forall y, y ∈ l -> y <= x)
    (hG : forall y, y ∈ g -> p < y) (hR : forall y, y ∈ r -> p < y) :
    NearestLeft p x ((x::l) ++ g ++ r) := by
  refine ⟨hx, by simp, ?_⟩
  intro y hy hyP
  simp only [List.mem_append, List.mem_cons, or_assoc] at hy
  rcases hy with he|hl|hg|hr
  case inl => omega
  case inr.inl => exact hL y hl
  case inr.inr.inl => have h := hG y hg; omega
  case inr.inr.inr => have h := hR y hr; omega

#print axioms assignment_unique
#print axioms step_projection
#print axioms projection_history
#print axioms schedule_history
#print axioms endpoint_left
#print axioms endpoint_right
#print axioms count_partition
#print axioms run_gap_exact
#print axioms middle_head_is_nearest
#print axioms left_head_is_nearest

end BiasedParking3
