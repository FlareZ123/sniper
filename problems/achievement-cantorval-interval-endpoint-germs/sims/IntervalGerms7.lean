import Std

/-! Exact symbolic certificates for the counterexample to interval-endpoint
local translation. The real convergence / canonical-expansion and topology
bridges are supplied in the proof. No approximation or external axioms. -/
namespace IntervalGerms7

abbrev Bit := Fin 2
abbrev Digit := Fin 4

def subsetSums : List Nat → List Nat
| [] => [0]
| a :: as => subsetSums as ++ (subsetSums as).map (fun x => a + x)

def blockDigits : List Nat := subsetSums [3,2]

theorem block_exact : blockDigits = [0,2,3,5] := by decide

def flip (q : Bit) : Bit := if q = 0 then 1 else 0

def back (b : Digit) (p : Bit) : Bit :=
  if b = 1 then flip p else if b = 3 then 0 else p

theorem carry_exact : ∀ (b : Digit) (q p : Bit),
    ((∃ d : Fin 6, d.val ∈ blockDigits ∧ 4*q.val+b.val=d.val+p.val) ↔ q=back b p) := by decide

theorem flip_twice : ∀ q : Bit, flip (flip q) = q := by decide

theorem live_involution : ∀ (b : Digit) (q : Bit), b ≠ 3 → back b (back b q) = q := by decide

def push (b : Digit) (bs : Nat → Digit) : Nat → Digit
| 0 => b
| n+1 => bs n

def prepend : List Digit → (Nat → Digit) → Nat → Digit
| [], bs => bs
| b :: ds, bs => push b (prepend ds bs)

def word : List Digit → Bit → Bit
| [], q => q
| b :: bs, q => back b (word bs q)

def Path (q : Bit) (bs : Nat → Digit) : Prop :=
  ∃ st : Nat → Bit, st 0 = q ∧ ∀ n, st n = back (bs n) (st (n+1))

theorem path_exact (q : Bit) (bs : Nat → Digit) : Path q bs ↔
    ∃ st : Nat → Bit, st 0 = q ∧ ∀ n, ∃ d : Fin 6,
       d.val ∈ blockDigits ∧ 4*(st n).val+(bs n).val=d.val+(st (n+1)).val := by
  constructor
  · rintro ⟨st,hq,hs⟩
    exact ⟨st,hq,fun n => (carry_exact (bs n) (st n) (st (n+1))).2 (hs n)⟩
  · rintro ⟨st,hq,hs⟩
    exact ⟨st,hq,fun n => (carry_exact (bs n) (st n) (st (n+1))).1 (hs n)⟩

theorem path_push (q : Bit) (b : Digit) (bs : Nat → Digit) :
    Path q (push b bs) ↔ ∃ p : Bit, q = back b p ∧ Path p bs := by
  constructor
  · rintro ⟨st,hq,hs⟩
    refine ⟨st 1, ?_, ?_⟩
    · simpa [push,hq] using hs 0
    · refine ⟨fun n => st (n+1),rfl,?_⟩
      intro n
      exact hs (n+1)
  · rintro ⟨p,hq,st,hp,hs⟩
    let t : Nat → Bit := fun n => match n with | 0 => q | n+1 => st n
    refine ⟨t,rfl,?_⟩
    intro n
    cases n with
    | zero => simpa [t,push,hp] using hq
    | succ n => exact hs n

theorem path_prefix (q : Bit) (ds : List Digit) (bs : Nat → Digit) :
    Path q (prepend ds bs) ↔ ∃ p : Bit, q = word ds p ∧ Path p bs := by
  induction ds generalizing q with
  | nil => simp [prepend,word]
  | cons b ds ih =>
    simp only [prepend,path_push,word]
    constructor
    · rintro ⟨p,hp,h⟩
      obtain ⟨r,hr,hpath⟩ := (ih p).1 h
      exact ⟨r,by rw [hp,hr],hpath⟩
    · rintro ⟨r,hr,h⟩
      exact ⟨word ds r,hr,(ih (word ds r)).2 ⟨r,rfl,h⟩⟩

-- All-live streams have representations in both integer parts.
def states (bs : Nat → Digit) (q : Bit) : Nat → Bit
| 0 => q
| n+1 => back (bs n) (states bs q n)

theorem allLive (bs : Nat → Digit) (h : ∀ n, bs n ≠ 3) (q : Bit) : Path q bs := by
  refine ⟨states bs q,rfl,?_⟩
  intro n
  exact (live_involution (bs n) (states bs q n) (h n)).symm

theorem deadWord13 (q : Bit) : word [1,3] q = 1 := by decide +revert

theorem deadWord013 (q : Bit) : word [0,1,3] q = 1 := by decide +revert

theorem missing13 (bs : Nat → Digit) : ¬ Path 0 (prepend [1,3] bs) := by
  intro h
  obtain ⟨p,hp,_⟩ := (path_prefix 0 [1,3] bs).1 h
  rw [deadWord13] at hp
  exact (by decide : (0 : Bit) ≠ 1) hp

theorem missing013 (bs : Nat → Digit) : ¬ Path 0 (prepend [0,1,3] bs) := by
  intro h
  obtain ⟨p,hp,_⟩ := (path_prefix 0 [0,1,3] bs).1 h
  rw [deadWord013] at hp
  exact (by decide : (0 : Bit) ≠ 1) hp

theorem repeat_two (n : Nat) (q : Bit) : word (List.replicate n 2) q = q := by
  induction n with
  | zero => rfl
  | succ n ih => simp [List.replicate_succ,word,back,ih]

theorem repeat_zero (n : Nat) (q : Bit) : word (List.replicate n 0) q = q := by
  induction n with
  | zero => rfl
  | succ n ih => simp [List.replicate_succ,word,back,ih]

theorem prefix_a0 (n : Nat) (q : Bit) : word (0 :: List.replicate n 2) q = q := by
  simp [word,back,repeat_two]

theorem prefix_a (n : Nat) (q : Bit) : word (1 :: List.replicate n 2) q = flip q := by
  simp [word,back,repeat_two]

theorem repeat_one_even (m : Nat) (q : Bit) : word (List.replicate (2*m) 1) q = q := by
  induction m with
  | zero => rfl
  | succ m ih =>
    rw [show 2*(m+1)=2*m+1+1 by omega, List.replicate_succ,List.replicate_succ]
    simp [word,back,ih,flip_twice]

theorem prefix_a0_equiv (n : Nat) (bs : Nat → Digit) :
    Path 0 (prepend (0 :: List.replicate n 2) bs) ↔ Path 0 bs := by
  rw [path_prefix]
  simp [prefix_a0]

theorem prefix_a_equiv (n : Nat) (bs : Nat → Digit) :
    Path 1 (prepend (1 :: List.replicate n 2) bs) ↔ Path 0 bs := by
  rw [path_prefix]
  constructor
  · rintro ⟨p,hp,h⟩
    rw [prefix_a] at hp
    have he : p = 0 := by
      have h' := congrArg flip hp
      simpa [flip,flip_twice] using h'.symm
    simpa [he] using h
  · intro h
    exact ⟨0,by rw [prefix_a]; decide,h⟩

theorem prefix_b_equiv (m : Nat) (bs : Nat → Digit) :
    Path 0 (prepend (List.replicate (2*m) 1) bs) ↔ Path 0 bs := by
  rw [path_prefix]
  simp [repeat_one_even]

-- Exact canonical base-four digits of rational witnesses, on integer
-- numerator states. Denominator d is unchanged by each step.
def step (d p : Nat) : Nat × Nat := (4*p/d,4*p%d)

theorem rational_digits :
    step 15 7 = (1,13) ∧ step 15 13 = (3,7) ∧
    step 15 2 = (0,8) ∧ step 15 8 = (2,2) ∧
    step 9 4 = (1,7) ∧ step 9 7 = (3,1) ∧
    step 9 1 = (0,4) := by decide

def alternating02 (n : Nat) : Digit := if n%2=0 then 0 else 2

theorem alternating_present : Path 0 alternating02 := by
  apply allLive
  intro n
  simp [alternating02]
  split <;> decide

theorem witness_difference (n m : Nat) (s : Nat → Digit) :
    ¬ Path 0 (prepend (0 :: List.replicate n 2) (prepend [1,3] s)) ∧
    Path 0 (prepend (List.replicate (2*m) 1) alternating02) := by
  constructor
  · rw [prefix_a0_equiv]
    exact missing13 s
  · rw [prefix_b_equiv]
    exact alternating_present

theorem witness_common_gap (n m : Nat) (s t : Nat → Digit) :
    ¬ Path 1 (prepend (1 :: List.replicate n 2) (prepend [1,3] s)) ∧
    ¬ Path 0 (prepend (List.replicate (2*m) 1) (prepend [0,1,3] t)) := by
  constructor
  · rw [prefix_a_equiv]
    exact missing13 s
  · rw [prefix_b_equiv]
    exact missing013 t

#print axioms block_exact
#print axioms carry_exact
#print axioms path_exact
#print axioms path_push
#print axioms path_prefix
#print axioms allLive
#print axioms missing13
#print axioms missing013
#print axioms repeat_two
#print axioms repeat_zero
#print axioms repeat_one_even
#print axioms prefix_a0_equiv
#print axioms prefix_a_equiv
#print axioms prefix_b_equiv
#print axioms rational_digits
#print axioms alternating_present
#print axioms witness_difference
#print axioms witness_common_gap
end IntervalGerms7
