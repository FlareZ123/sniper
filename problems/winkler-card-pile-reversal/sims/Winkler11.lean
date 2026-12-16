import Std

namespace Winkler11

abbrev Pile := Nat × Nat
abbrev Board := List Pile

def pack (a b : Nat) : Pile := (min a b, max a b)

def sgn (x y : Nat) : Int := if y < x then 1 else if x < y then -1 else 0

theorem sgn_self (x : Nat) : sgn x x = 0 := by simp [sgn]

theorem sgn_bounds (x y : Nat) : -1 ≤ sgn x y ∧ sgn x y ≤ 1 := by
  unfold sgn
  split <;> (try split) <;> omega

theorem sgn_antisymm (x y : Nat) : sgn x y = -sgn y x := by
  unfold sgn
  split <;> split <;> (try split) <;> (try split) <;> omega

def cross (p q : Pile) : Int :=
  sgn p.1 q.1 + sgn p.1 q.2 + sgn p.2 q.1 + sgn p.2 q.2

theorem pack_order (a b : Nat) (h : a ≤ b) : pack a b = (a,b) := by
  simp [pack, Nat.min_eq_left h, Nat.max_eq_right h]

theorem pack_reverse (a b : Nat) (h : a ≤ b) : pack b a = (a,b) := by
  simp [pack, Nat.min_eq_right h, Nat.max_eq_left h]

theorem cross_pack_left (a b : Nat) (q : Pile) : cross (pack a b) q = cross (a,b) q := by
  by_cases h : a ≤ b
  · rw [pack_order _ _ h]
  · rw [pack_reverse _ _ (by omega)]
    simp [cross]; omega

theorem cross_pack_right (p : Pile) (a b : Nat) : cross p (pack a b) = cross p (a,b) := by
  by_cases h : a ≤ b
  · rw [pack_order _ _ h]
  · rw [pack_reverse _ _ (by omega)]
    simp [cross]; omega

def rowSum (p : Pile) : Board → Int
  | [] => 0
  | q::r => cross p q + rowSum p r

def inv : Board → Int
  | [] => 0
  | p::r => rowSum p r + inv r

-- A pile's score moves from zero (initial homogeneous) to two (target
-- homogeneous); every heterogeneous pile has score one. If its initial
-- and final labels coincide, the score is constantly one.
def score (a b : Nat) (p : Pile) : Int :=
  (if p.1 = a ∧ p.2 = a then 0 else 1) +
  (if p.1 = b ∧ p.2 = b then 1 else 0)

theorem score_bounds (a b : Nat) (p : Pile) : 0 ≤ score a b p ∧ score a b p ≤ 2 := by
  unfold score
  split <;> split <;> omega

theorem score_hetero (a b u z : Nat) (h : u ≠ z) : score a b (u,z) = 1 := by
  have ha : ¬ (u = a ∧ z = a) := by omega
  have hb : ¬ (u = b ∧ z = b) := by omega
  simp [score, ha, hb]

theorem score_pack (a b u z : Nat) : score a b (pack u z) = score a b (u,z) := by
  by_cases h : u ≤ z
  · rw [pack_order _ _ h]
  · rw [pack_reverse _ _ (by omega)]
    simp [score, and_comm]

-- Local bound in BOTH directions for arbitrary replacement u -> v.
-- The sign change has magnitude at most two, and if the unchanged card
-- equals one of u,v, it has magnitude at most one. That pays for the
-- possible one-unit increase of the score.
theorem local_bound (a b u v z : Nat) :
    sgn u z - sgn v z + score a b (v,z) - score a b (u,z) ≤ 2 ∧
    sgn v z - sgn u z + score a b (v,z) - score a b (u,z) ≤ 2 := by
  by_cases huv : u = v
  · subst v; omega
  have hu := sgn_bounds u z
  have hv := sgn_bounds v z
  by_cases huz : u = z
  · subst u
    have hs := score_bounds a b (z,z)
    rw [sgn_self, score_hetero _ _ _ _ (Ne.symm huv)]
    omega
  by_cases hvz : v = z
  · subst v
    have hs := score_bounds a b (z,z)
    rw [sgn_self, score_hetero _ _ _ _ huz]
    omega
  rw [score_hetero _ _ _ _ huz, score_hetero _ _ _ _ hvz]
  omega

-- The move relation covers every choice of one card from each of two
-- neighboring unordered piles, using pack as the canonical multiset of two.
inductive Move : Board → Board → Prop
  | head (x z y w : Nat) (r : Board) (hne : x ≠ y) :
      Move (pack x z :: pack y w :: r) (pack y z :: pack x w :: r)
  | tail (p : Pile) {s t : Board} : Move s t → Move (p::s) (p::t)

theorem rowSum_move (p : Pile) {s t : Board} (h : Move s t) : rowSum p s = rowSum p t := by
  induction h with
  | head x z y w r hne =>
    simp only [rowSum, cross_pack_right]
    simp only [cross]
    omega
  | tail q h ih => simp [rowSum, ih]

theorem rowSum_swap (x z y w : Nat) (r : Board) :
    rowSum (pack x z) r + rowSum (pack y w) r =
    rowSum (pack y z) r + rowSum (pack x w) r := by
  induction r with
  | nil => simp [rowSum]
  | cons p r ih =>
    simp only [rowSum, cross_pack_left]
    simp only [cross]
    omega

def progress (n i : Nat) : Board → Int
  | [] => 0
  | p::r => score (n-i) (i+1) p + progress n (i+1) r

def energy (n i : Nat) (s : Board) : Int := inv s - progress n i s

theorem head_drop (n i x z y w : Nat) (r : Board) :
    energy n i (pack x z :: pack y w :: r) -
      energy n i (pack y z :: pack x w :: r) ≤ 6 := by
  have hcross := rowSum_swap x z y w r
  have h1 := (local_bound (n-i) (i+1) x y z).1
  have h2 := (local_bound (n-(i+1)) (i+1+1) y x w).2
  have h3 := (sgn_bounds x y).2
  have h4 := sgn_antisymm y x
  have h5 := sgn_antisymm z y
  have h6 := sgn_antisymm z x
  simp only [energy, inv, rowSum, progress, score_pack, cross_pack_left, cross_pack_right]
  simp only [cross]
  omega

theorem move_drop (n i : Nat) {s t : Board} (h : Move s t) : energy n i s - energy n i t ≤ 6 := by
  induction h generalizing i with
  | head x z y w r hne => exact head_drop n i x z y w r
  | tail p h ih =>
    have he := rowSum_move p h
    have hh := ih (i+1)
    simp only [energy, inv, progress] at *
    omega

inductive Path : Nat → Board → Board → Prop
  | nil (s : Board) : Path 0 s s
  | cons {m : Nat} {s t u : Board} : Move s t → Path m t u → Path (m+1) s u

theorem path_bound (n i m : Nat) {s t : Board} (h : Path m s t) :
    energy n i s - energy n i t ≤ 6 * (m : Int) := by
  induction h with
  | nil => simp
  | cons h ht ih =>
    have hs := move_drop n i h
    omega

def start (n : Nat) : Board := (List.range n).map (fun i => (n-i,n-i))
def goal (n : Nat) : Board := (List.range n).map (fun i => (i+1,i+1))

-- Standard certificate: exchange the larger left card and smaller right
-- card. The relation above, and thus the lower bound, allows ALL swaps.
def moveAt : Nat → Board → Option Board
  | 0, (a,b)::(c,d)::r => if a ≤ b ∧ c ≤ d ∧ c < b then some (pack c a :: pack b d :: r) else none
  | j+1, p::r => (moveAt j r).map (fun t => p::t)
  | _, _ => none

theorem moveAt_sound (j : Nat) (s t : Board) (h : moveAt j s = some t) : Move s t := by
  induction j generalizing s t with
  | zero =>
    cases s with
    | nil => simp [moveAt] at h
    | cons p r =>
      cases r with
      | nil => simp [moveAt] at h
      | cons q r =>
        rcases p with ⟨a,b⟩
        rcases q with ⟨c,d⟩
        simp only [moveAt] at h
        split at h
        · rename_i hp
          injection h with ht
          subst t
          have hn : c < b := hp.2.2
          have hm := Move.head b a c d r (by omega : b ≠ c)
          rw [pack_reverse _ _ hp.1, pack_order _ _ hp.2.1] at hm
          exact hm
        · contradiction
  | succ j ih =>
    cases s with
    | nil => simp [moveAt] at h
    | cons p r =>
      cases hr : moveAt j r with
      | none => simp [moveAt, hr] at h
      | some u =>
        simp only [moveAt, hr, Option.map_some, Option.some.injEq] at h
        subst t
        exact Move.tail p (ih r u hr)

def replay : List Nat → Board → Option Board
  | [], s => some s
  | j::js, s => if j = 0 then none else (moveAt (j-1) s).bind (replay js)

theorem replay_sound (js : List Nat) (s t : Board) (h : replay js s = some t) :
    Path js.length s t := by
  induction js generalizing s t with
  | nil => simp [replay] at h; subst t; exact Path.nil s
  | cons j js ih =>
    simp only [replay] at h
    split at h
    · contradiction
    cases hs : moveAt (j-1) s with
    | none => simp [hs] at h
    | some u =>
      simp only [hs, Option.bind_some] at h
      exact Path.cons (moveAt_sound _ _ _ hs) (ih u t h)

-- Explicit finite optimum: existence of a path of length m and a universal
-- lower bound for all paths, including nonstandard moves.
def optimum (n m : Nat) : Prop :=
  Path m (start n) (goal n) ∧ ∀ t : Nat, Path t (start n) (goal n) → m ≤ t

set_option maxHeartbeats 0
set_option maxRecDepth 8192

-- Agent 13 literal move certificate, one-based boundaries.
def moves24 : List Nat :=
  [2, 1, 3, 2, 4, 3, 5, 4, 7, 6, 5, 7, 6, 8, 7, 9, 8, 10, 9, 11, 10, 12, 11, 13,
   12, 14, 13, 15, 14, 16, 15, 17, 16, 18, 17, 19, 18, 20, 19, 21, 20, 22, 21, 22, 23, 1, 2, 3,
   2, 1, 4, 3, 5, 4, 6, 5, 7, 6, 8, 7, 9, 8, 10, 9, 11, 10, 12, 11, 13, 12, 14, 13,
   15, 14, 16, 15, 17, 16, 18, 17, 19, 18, 20, 19, 21, 20, 22, 21, 23, 22, 18, 17, 19, 18, 16, 15,
   17, 16, 14, 13, 15, 14, 12, 11, 13, 12, 10, 9, 11, 10, 8, 7, 9, 8, 6, 5, 7, 6, 4, 3,
   5, 4, 2, 1, 3, 2, 20, 19, 21, 20, 18, 17, 19, 18, 16, 15, 17, 16, 14, 13, 15, 14, 12, 11,
   13, 12, 10, 9, 11, 10, 8, 7, 9, 8, 6, 5, 7, 6, 4, 3, 5, 4, 2, 1, 3, 2, 1, 8,
   7, 9, 8, 10, 9, 11, 10, 12, 11, 13, 12, 13, 14, 15, 14, 16, 15, 17, 16, 18, 17, 19, 18, 20,
   19, 21, 20, 13, 12, 11, 13, 12, 14, 13, 15, 14, 16, 15, 17, 16, 10, 9, 11, 10, 12, 11, 13, 12,
   15, 14, 13, 14, 6, 5, 7, 6, 8, 7, 9, 8, 10, 9, 11, 10, 9, 12, 11, 13, 12, 15, 14, 13,
   15, 14, 16, 15, 17, 16, 18, 17, 19, 18, 20, 19, 21, 20, 6, 5, 7, 6, 8, 7, 8, 9, 10, 9,
   11, 10, 4, 3, 5, 4, 6, 5, 7, 6, 8, 7, 9, 8, 10, 9, 11, 10, 16, 15, 17, 16, 14, 13,
   15, 14, 12, 11, 13, 12, 4, 3, 5, 4, 6, 5, 7, 6, 8, 7, 9, 8, 10, 9, 11, 10, 8, 7,
   9, 8, 7, 6, 5, 6, 7, 4, 3, 5, 4, 14, 13, 15, 14, 12, 11, 13, 12, 18, 17, 19, 18, 16,
   15, 17, 16, 14, 13, 15, 14, 12, 11, 13, 12, 11, 10, 9, 10, 8, 7, 9, 8, 18, 17, 19, 18, 17,
   16, 15, 16, 14, 13, 15, 14, 11, 12, 11, 13, 12, 10, 9, 11, 10]

theorem replay24 : replay moves24 (start 24) = some (goal 24) := by decide

theorem lower24 (t : Nat) (h : Path t (start 24) (goal 24)) : 376 ≤ t := by
  have hd : energy 24 0 (start 24) - energy 24 0 (goal 24) = 2256 := by decide
  have hb := path_bound 24 0 t h
  rw [hd] at hb
  omega

theorem optimum24 : optimum 24 376 := by
  constructor
  · have h := replay_sound moves24 (start 24) (goal 24) replay24
    rw [show moves24.length = 376 from by decide] at h
    exact h
  · exact lower24

-- Agent 13 literal move certificate, one-based boundaries.
def moves26 : List Nat :=
  [24, 23, 25, 24, 22, 21, 23, 22, 21, 20, 19, 20, 17, 18, 17, 19, 18, 16, 15, 17, 16, 14, 13, 15,
   14, 12, 11, 13, 12, 10, 9, 11, 10, 8, 7, 9, 8, 6, 5, 7, 6, 4, 3, 5, 4, 2, 1, 3,
   2, 24, 23, 25, 24, 21, 22, 21, 23, 22, 20, 19, 21, 20, 18, 17, 19, 18, 16, 15, 17, 16, 15, 14,
   13, 14, 12, 11, 13, 12, 10, 9, 11, 10, 8, 7, 9, 8, 6, 5, 7, 6, 4, 3, 5, 4, 2, 1,
   3, 2, 5, 4, 3, 4, 6, 7, 6, 8, 7, 9, 8, 10, 9, 11, 10, 12, 11, 13, 12, 15, 14, 13,
   15, 14, 16, 15, 17, 16, 18, 17, 19, 18, 20, 19, 21, 20, 22, 21, 23, 22, 24, 23, 25, 24, 5, 6,
   5, 7, 6, 8, 7, 9, 8, 10, 9, 11, 10, 12, 11, 13, 12, 14, 13, 15, 14, 16, 15, 17, 16, 18,
   17, 19, 18, 20, 19, 21, 20, 22, 21, 23, 22, 24, 23, 25, 24, 4, 3, 5, 4, 7, 6, 5, 6, 8,
   9, 8, 10, 9, 11, 10, 12, 11, 13, 12, 14, 13, 15, 14, 16, 15, 17, 16, 18, 17, 19, 18, 20, 19,
   21, 20, 22, 21, 23, 22, 16, 15, 17, 16, 13, 14, 15, 14, 13, 12, 11, 13, 12, 10, 9, 11, 10, 7,
   8, 7, 9, 8, 6, 5, 7, 6, 4, 3, 5, 4, 12, 11, 13, 12, 14, 13, 15, 14, 16, 15, 17, 16,
   18, 17, 19, 18, 19, 20, 21, 20, 10, 9, 11, 10, 12, 11, 13, 12, 14, 13, 15, 14, 16, 15, 17, 16,
   19, 18, 17, 19, 18, 20, 19, 21, 20, 22, 21, 23, 22, 10, 9, 11, 10, 8, 7, 9, 8, 6, 5, 7,
   6, 13, 14, 15, 14, 16, 15, 17, 16, 18, 17, 19, 18, 8, 7, 9, 8, 10, 9, 11, 10, 13, 12, 11,
   13, 12, 14, 13, 15, 14, 16, 15, 17, 16, 18, 17, 19, 18, 20, 19, 21, 20, 10, 9, 11, 10, 12, 11,
   13, 12, 14, 13, 15, 14, 16, 15, 17, 16, 18, 17, 19, 18, 8, 7, 9, 8, 6, 5, 7, 6, 4, 3,
   5, 4, 10, 9, 11, 10, 8, 7, 9, 8, 6, 5, 7, 6, 16, 15, 17, 16, 14, 13, 15, 14, 12, 11,
   13, 12, 10, 9, 11, 10, 8, 7, 9, 8, 12, 11, 13, 12, 9, 10, 11, 10, 14, 13, 15, 14, 12, 11,
   13, 12, 14, 13, 15, 14, 16, 15, 17, 16]

theorem replay26 : replay moves26 (start 26) = some (goal 26) := by decide

theorem lower26 (t : Nat) (h : Path t (start 26) (goal 26)) : 442 ≤ t := by
  have hd : energy 26 0 (start 26) - energy 26 0 (goal 26) = 2652 := by decide
  have hb := path_bound 26 0 t h
  rw [hd] at hb
  omega

theorem optimum26 : optimum 26 442 := by
  constructor
  · have h := replay_sound moves26 (start 26) (goal 26) replay26
    rw [show moves26.length = 442 from by decide] at h
    exact h
  · exact lower26

-- Agent 13 literal move certificate, one-based boundaries.
def moves28 : List Nat :=
  [27, 26, 25, 27, 26, 24, 23, 25, 24, 22, 21, 23, 22, 23, 20, 19, 21, 20, 18, 17, 19, 18, 16, 15,
   17, 16, 14, 13, 15, 14, 12, 13, 12, 11, 10, 9, 11, 10, 8, 7, 9, 8, 6, 5, 7, 6, 4, 3,
   5, 4, 2, 1, 3, 2, 26, 25, 27, 26, 24, 25, 24, 23, 22, 21, 23, 22, 20, 19, 21, 20, 18, 17,
   19, 18, 16, 15, 17, 16, 14, 13, 15, 14, 12, 11, 13, 12, 10, 9, 11, 10, 8, 7, 9, 8, 6, 5,
   7, 6, 4, 3, 5, 4, 1, 2, 3, 2, 5, 6, 7, 6, 8, 7, 9, 8, 10, 9, 11, 10, 12, 11,
   13, 12, 14, 13, 15, 14, 16, 15, 17, 16, 18, 17, 19, 18, 20, 19, 21, 20, 22, 21, 23, 22, 24, 23,
   25, 24, 26, 25, 27, 26, 5, 4, 3, 5, 4, 6, 5, 7, 6, 8, 7, 9, 8, 10, 9, 11, 10, 12,
   11, 13, 12, 14, 13, 15, 14, 16, 15, 17, 16, 18, 17, 19, 18, 20, 19, 21, 20, 22, 21, 23, 22, 24,
   23, 25, 24, 26, 25, 27, 26, 20, 19, 21, 20, 18, 17, 19, 18, 16, 15, 17, 16, 14, 13, 15, 14, 13,
   12, 11, 12, 13, 10, 9, 11, 10, 8, 7, 9, 8, 6, 5, 7, 6, 4, 3, 5, 4, 22, 21, 23, 22,
   21, 20, 19, 20, 18, 17, 19, 18, 16, 15, 17, 16, 14, 13, 15, 14, 12, 11, 13, 12, 10, 9, 11, 10,
   8, 7, 9, 8, 6, 5, 7, 6, 4, 3, 5, 4, 18, 17, 19, 18, 16, 15, 17, 16, 14, 13, 15, 14,
   12, 11, 13, 12, 10, 9, 11, 10, 8, 7, 9, 8, 6, 5, 7, 6, 14, 13, 15, 14, 15, 16, 17, 16,
   18, 17, 19, 18, 21, 20, 19, 21, 20, 22, 21, 23, 22, 24, 23, 25, 24, 22, 21, 23, 22, 21, 20, 19,
   20, 18, 17, 19, 18, 15, 16, 15, 17, 16, 12, 11, 13, 12, 11, 10, 9, 10, 11, 14, 13, 15, 14, 12,
   11, 13, 12, 10, 9, 11, 10, 8, 7, 9, 8, 6, 5, 7, 6, 14, 13, 15, 14, 12, 11, 13, 12, 10,
   9, 11, 10, 8, 7, 9, 8, 18, 17, 19, 18, 21, 20, 19, 21, 20, 16, 15, 17, 16, 18, 17, 19, 18,
   20, 19, 21, 20, 22, 21, 23, 22, 24, 23, 25, 24, 22, 21, 23, 22, 20, 19, 21, 20, 16, 15, 17, 16,
   18, 17, 19, 18, 20, 19, 21, 20, 22, 21, 23, 22, 12, 11, 13, 12, 14, 13, 15, 14, 16, 15, 17, 16,
   18, 17, 19, 18, 20, 19, 21, 20, 14, 13, 15, 14, 12, 11, 13, 12, 10, 9, 11, 10, 8, 7, 9, 8,
   12, 11, 13, 12, 14, 13, 15, 14, 15, 16, 17, 16, 18, 17, 19, 18, 10, 9, 11, 10, 12, 11, 13, 12,
   15, 14, 13, 15, 14, 16, 15, 17, 16, 17]

theorem replay28 : replay moves28 (start 28) = some (goal 28) := by decide

theorem lower28 (t : Nat) (h : Path t (start 28) (goal 28)) : 514 ≤ t := by
  have hd : energy 28 0 (start 28) - energy 28 0 (goal 28) = 3080 := by decide
  have hb := path_bound 28 0 t h
  rw [hd] at hb
  omega

theorem optimum28 : optimum 28 514 := by
  constructor
  · have h := replay_sound moves28 (start 28) (goal 28) replay28
    rw [show moves28.length = 514 from by decide] at h
    exact h
  · exact lower28

#print axioms path_bound
#print axioms optimum24
#print axioms optimum26
#print axioms optimum28

end Winkler11
