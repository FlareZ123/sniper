import Std

namespace OddClearing

abbrev State := Nat × Nat × Nat

def good (a : Nat) : Bool := a == 0 || a == 2 || a >= 4

def terminal (A B : Nat) (v : State) : Bool :=
  let (a,b,s) := v
  good a && good b && s != 0 && (A < 9 || a > 0) && (B < 9 || b > 0)

-- All moves below are actual legal local pebbling prefixes.
inductive TipStep : State → State → Prop where
  | left (a b s : Nat) (h : 2 ≤ a) : TipStep (a,b,s) (a-2,b+1,(s+2)%3)
  | right (a b s : Nat) (h : 2 ≤ b) : TipStep (a,b,s) (a+1,b-2,(s+2)%3)
  | compressLeft (a b s : Nat) (h : 4 ≤ a) : TipStep (a,b,s) (a-3,b,s)
  | compressRight (a b s : Nat) (h : 4 ≤ b) : TipStep (a,b,s) (a,b-3,s)

inductive Reach : State → State → Prop where
  | refl (a : State) : Reach a a
  | step {a b c : State} (h : TipStep a b) (r : Reach b c) : Reach a c

def ok (A B : Nat) : Nat → State → Bool
  | 0, v => terminal A B v
  | fuel+1, (a,b,s) =>
    terminal A B (a,b,s) ||
    (a >= 2 && ok A B fuel (a-2,b+1,(s+2)%3)) ||
    (b >= 2 && ok A B fuel (a+1,b-2,(s+2)%3)) ||
    (a >= 4 && ok A B fuel (a-3,b,s)) ||
    (b >= 4 && ok A B fuel (a,b-3,s))

theorem ok_sound (A B fuel : Nat) (v : State) (h : ok A B fuel v = true) :
    ∃ w, Reach v w ∧ terminal A B w = true := by
  induction fuel generalizing v with
  | zero => exact ⟨v, Reach.refl v, h⟩
  | succ f ih =>
    rcases v with ⟨a,b,s⟩
    simp only [ok, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq] at h
    rcases h with (((ht | ⟨ha,hp⟩) | ⟨hb,hp⟩) | ⟨ha,hp⟩) | ⟨hb,hp⟩
    · exact ⟨(a,b,s), Reach.refl _, ht⟩
    · obtain ⟨w, hw, ht⟩ := ih _ hp
      exact ⟨w, Reach.step (TipStep.left a b s ha) hw, ht⟩
    · obtain ⟨w, hw, ht⟩ := ih _ hp
      exact ⟨w, Reach.step (TipStep.right a b s hb) hw, ht⟩
    · obtain ⟨w, hw, ht⟩ := ih _ hp
      exact ⟨w, Reach.step (TipStep.compressLeft a b s ha) hw, ht⟩
    · obtain ⟨w, hw, ht⟩ := ih _ hp
      exact ⟨w, Reach.step (TipStep.compressRight a b s hb) hw, ht⟩

def exceptions : List State :=
 [(0,0,0),(1,0,0),(1,0,1),(1,0,2),(1,1,0),(1,1,1),(1,1,2),
  (2,0,0),(2,1,1),(2,2,0),(3,0,0),(3,0,1),(3,0,2),
  (3,1,2),(3,3,2),(4,1,1),(5,0,0)]

-- Strengthened table: if an initial pile equals 9 it stays positive.
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem exact_table : ∀ (a b : Fin 10) (s : Fin 3), b.val ≤ a.val →
  ok a.val b.val (a.val+b.val) (a.val,b.val,s.val) =
  !(exceptions.contains (a.val,b.val,s.val)) := by decide

#print axioms ok_sound
#print axioms exact_table

end OddClearing
