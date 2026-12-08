import Std

/-! Independent literal operational model for the separation between local
and whole-word relocation optimality. One-based sites; chronological queue
newest first; arrival before departure. A choice policy changes only which
eligible car goes into the rightmost vacancy at a failed ordinary insertion.
No external axioms or finite-instance native_decide. -/
namespace GlobalRelocation67
abbrev Car := Nat × Nat
abbrev Queue := List Car
abbrev State := Queue × Nat

def vacancies (n : Nat) (q : Queue) : List Nat :=
  (List.range' 1 n).filter (fun x => !(q.any (fun c => c.2 == x)))

def firstFree (n p : Nat) (q : Queue) : Option Nat :=
  ((vacancies n q).filter (fun x => decide (p ≤ x))).min?

def eligible (f : Nat) (q : Queue) : List Nat :=
  (q.filter (fun c => decide (c.1 ≤ f ∧ f < c.2))).map Prod.snd

def move (f g : Nat) (q : Queue) : Queue :=
  q.map (fun c => if c.2 = g then (c.1,f) else c)

def select (far : Bool) (gs : List Nat) : Option Nat :=
  if far then gs.max? else gs.min?

/-- `far=true` is A2's farthest eligible car; `false` is a competing
    smallest eligible car. In both cases ordinary insertion is mandatory
    whenever it is possible. Only legal leftward moves are attempted. -/
def insert (far : Bool) (n p : Nat) (q : Queue) : Nat → Option State
  | 0 => none
  | k+1 =>
    match firstFree n p q with
    | some x => some ((p,x)::q, 0)
    | none => do
      let f ← (vacancies n q).max?
      let g ← select far (eligible f q)
      let (out,c) ← insert far n p (move f g q) k
      return (out,c+1)

def combine (c : Nat) (r : Option State) : Option State :=
  match r with
  | none => none
  | some (q,d) => some (q,c+d)

def run (far : Bool) (n t : Nat) : List Nat → Queue → Option State
  | [], q => some (q,0)
  | p::ps,q =>
    match insert far n p q (n+1) with
    | none => none
    | some (out,c) => combine c (run far n t ps (out.take t))

def pref : List Nat := [1,1,1,2,1,1,1,1]
def block : List Nat := [2,1,1,1,2,1,1,1,1]
def G : Queue := [(1,2),(1,3)]
def O : Queue := [(1,1),(1,2)]

def repeatWord (w : List Nat) : Nat → List Nat
  | 0 => []
  | k+1 => w ++ repeatWord w k

def word (k : Nat) := pref ++ repeatWord block k

theorem run_append (far : Bool) (n t : Nat) (u v : List Nat) (q : Queue) :
    run far n t (u ++ v) q =
    match run far n t u q with
    | none => none
    | some (q',c) => combine c (run far n t v q') := by
  induction u generalizing q with
  | nil =>
    simp only [List.nil_append, run]
    cases h : run far n t v q with
    | none => rfl
    | some a => obtain ⟨z,d⟩ := a; simp [combine]
  | cons p ps ih =>
    simp only [List.cons_append, run]
    cases hi : insert far n p q (n+1) with
    | none => rfl
    | some a =>
      obtain ⟨out,c⟩ := a
      change combine c (run far n t (ps ++ v) (out.take t)) =
        (match combine c (run far n t ps (out.take t)) with
        | none => none
        | some (q',d) => combine d (run far n t v q'))
      rw [ih]
      cases hu : run far n t ps (out.take t) with
      | none => rfl
      | some b =>
        obtain ⟨q',d⟩ := b
        cases hv : run far n t v q' with
        | none => simp [combine,hv]
        | some z =>
          obtain ⟨q'',e⟩ := z
          simp [combine, hv, Nat.add_assoc]

theorem greedy_prefix : run true 3 2 pref [] = some (G,1) := by decide

theorem competitor_prefix : run false 3 2 pref [] = some (O,1) := by decide

theorem greedy_block : run true 3 2 block G = some (G,2) := by decide

theorem competitor_block : run false 3 2 block O = some (O,0) := by decide

theorem greedy_repeat (k : Nat) :
    run true 3 2 (repeatWord block k) G = some (G,2*k) := by
  induction k with
  | zero => rfl
  | succ k ih =>
    rw [repeatWord,run_append,greedy_block]
    change combine 2 (run true 3 2 (repeatWord block k) G) = _
    rw [ih]
    simp [combine]
    omega

theorem competitor_repeat (k : Nat) :
    run false 3 2 (repeatWord block k) O = some (O,0) := by
  induction k with
  | zero => rfl
  | succ k ih =>
    rw [repeatWord, run_append, competitor_block]
    change combine 0 (run false 3 2 (repeatWord block k) O) = _
    rw [ih]
    rfl

/-- Exact unbounded separation at n=3,t=2; a fixed alternative policy,
    not a clairvoyant or proactive reassignment, uses exactly one move. -/
theorem greedy_global_gap (k : Nat) :
    run true 3 2 (word k) [] = some (G,1+2*k) ∧
    run false 3 2 (word k) [] = some (O,1) := by
  unfold word
  rw [run_append, run_append, greedy_prefix, competitor_prefix]
  change combine 1 (run true 3 2 (repeatWord block k) G) = _ ∧
    combine 1 (run false 3 2 (repeatWord block k) O) = _
  rw [greedy_repeat, competitor_repeat]
  exact ⟨rfl,rfl⟩

-- Neither rule moves a car while the first three ordinary arrivals succeed.
-- At the fourth arrival there is no ordinary insertion, so a zero-move
-- strategy preserving first-free cannot succeed.
def ordinaryStep (n t p : Nat) (q : Queue) : Option Queue := do
  let x ← firstFree n p q
  return ((p,x)::q).take t

def ordinary (n t : Nat) : List Nat → Queue → Option Queue
  | [],q => some q
  | p::ps,q => do
    let q' ← ordinaryStep n t p q
    ordinary n t ps q'

theorem ordinary_append (n t : Nat) (u v : List Nat) (q : Queue) :
    ordinary n t (u++v) q = (ordinary n t u q).bind (ordinary n t v) := by
  induction u generalizing q with
  | nil => rfl
  | cons p ps ih =>
    simp only [List.cons_append, ordinary]
    cases h : ordinaryStep n t p q <;> simp [ih]

theorem first_failure : ordinary 3 2 pref [] = none := by decide

theorem zero_move_impossible (k : Nat) : ordinary 3 2 (word k) [] = none := by
  rw [word, ordinary_append, first_failure]
  rfl

-- Local minimality of the alternative on this specific entire family:
-- the sole move is forced by the literal vacancy test, and it succeeds.
theorem first_three : ordinary 3 2 [1,1,1] [] = some [(1,3),(1,2)] := by decide

theorem fourth_blocked : firstFree 3 2 [(1,3),(1,2)] = none := by decide

theorem alternative_fourth : insert false 3 2 [(1,3),(1,2)] 4 =
    some ([(2,2),(1,3),(1,1)],1) := by decide

#print axioms run_append
#print axioms greedy_prefix
#print axioms competitor_prefix
#print axioms greedy_block
#print axioms competitor_block
#print axioms greedy_global_gap
#print axioms zero_move_impossible
#print axioms fourth_blocked
#print axioms alternative_fourth
end GlobalRelocation67
