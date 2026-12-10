import Std

namespace PellStack4

def c : Nat → Nat
  | 0 => 1
  | 1 => 2
  | n+2 => 2*c (n+1)+c n

def S : Nat → Nat
  | 0 => c 0
  | n+1 => S n + c (n+1)

theorem c_two (n : Nat) : c (n+2)=2*c (n+1)+c n := by rfl

theorem S_one (n : Nat) : S (n+1)=S n+c (n+1) := by rfl

theorem c_pair_pos (n : Nat) : 0<c n ∧ 0<c (n+1) := by
  induction n with
  | zero => decide
  | succ n ih =>
    change 0<c (n+1) ∧ 0<c (n+2)
    rw [c_two n]
    exact ⟨ih.2, by have := ih.1; omega⟩

theorem c_pos (n : Nat) : 0<c n := (c_pair_pos n).1

theorem c_strict (n : Nat) : c n<c (n+1) := by
  cases n with
  | zero => decide
  | succ n =>
    rw [show n+1+1=n+2 by omega,c_two]
    have h := c_pos n
    omega

theorem c_diff (n : Nat) : c (n+2)=c (n+1)+2*S n+1 := by
  induction n with
  | zero => decide
  | succ n ih =>
    change c (n+1+2)=c (n+1+1)+2*S (n+1)+1
    rw [c_two (n+1), S_one n]
    have h : c (n+1+1)=c (n+1)+2*S n+1 := by exact ih
    omega

-- The total excess of nested initial intervals, before the transition.
def nested : Nat → Nat
  | 0 => 0
  | n+1 => nested n+2*S n+1

theorem nested_eq (n : Nat) : nested n+2=c (n+1) := by
  induction n with
  | zero => decide
  | succ n ih =>
    change nested n+2*S n+1+2=c (n+2)
    have h := c_diff n
    omega

-- Both transition overlaps: min(p,k-c)+(k-(c+p))=k-c.
theorem transition (k d p : Nat) (hd : d≤k) :
    min p (k-d)+(k-(d+p))=k-d := by
  simp only [Nat.min_def]
  split <;> omega

-- Complete arithmetic core for a transition after r+1 nested intervals.
theorem excess_transition (n k : Nat) (h : c (n+1)≤k) :
    nested n + min (2*S n+1) (k-c (n+1)) +
      (k-c (n+2)) = k-2 := by
  have hd := c_diff n
  have hn := nested_eq n
  have ht := transition k (c (n+1)) (2*S n+1) h
  have hd' : c (n+2)=c (n+1)+(2*S n+1) := by omega
  rw [← hd'] at ht
  omega

-- First-level transition (k=2,3).
theorem excess_first (k : Nat) (_h1 : 2≤k) (_h2 : k≤3) :
    k-c 1=k-2 := by rfl

-- Once the threshold has been reached, intervals after the next one
-- are disjoint because the subsequent spacing is strictly larger than k.
theorem next_spacing (n k : Nat) (h : k≤2*S n+1) :
    k<c (n+2) := by
  have h1 := c_diff n
  have h2 := c_pos (n+1)
  omega

-- Exact interval recurrence for the first four levels; computed by kernel decide.
def nextF (m : Nat) (f : List Nat) : Nat :=
  ((List.range ((m+1)/2)).map (fun j =>
    m-j + f[m-2*j-1]! + 2*f[j]!)).foldl min (m*m+1)

def fTable : Nat → List Nat
  | 0 => [0]
  | n+1 => let f := fTable n; f ++ [nextF (n+1) f]

theorem table20 : fTable 20 =
    [0,1,3,4,6,9,11,12,14,17,19,22,24,27,31,32,34,37,39,42,44] := by decide

#print axioms c_diff
#print axioms nested_eq
#print axioms excess_transition
#print axioms next_spacing
#print axioms table20

end PellStack4
