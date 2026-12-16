import Std
namespace Necklace15

def delta (a b : Bool) : Nat := if a = b then 0 else 1

def walkCuts (a : Bool) : List Bool → Nat
  | [] => 0
  | b :: bs => delta a b + walkCuts b bs

def cuts : List Bool → Nat
  | [] => 0
  | a :: as => walkCuts a as

def gap (a b : Bool) (xs : List Bool) : Nat := walkCuts a (xs ++ [b])

theorem delta_self (a : Bool) : delta a a = 0 := by simp [delta]
theorem delta_flip (a : Bool) : delta a (!a) = 1 := by cases a <;> decide
theorem delta_flip_left (a : Bool) : delta (!a) a = 1 := by cases a <;> decide

theorem walk_replicate_same (a : Bool) (n : Nat) (xs : List Bool) :
    walkCuts a (List.replicate n a ++ xs) = walkCuts a xs := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp [List.replicate_succ, walkCuts, delta_self, ih]

theorem walk_replicate_succ (a b : Bool) (n : Nat) (xs : List Bool) :
    walkCuts a (List.replicate (n+1) b ++ xs) = delta a b + walkCuts b xs := by
  simp [List.replicate_succ, walkCuts, walk_replicate_same]

theorem glued_gap (a b : Bool) (n : Nat) :
    gap a b (List.replicate n a) = delta a b := by
  simp [gap, walk_replicate_same, walkCuts]

theorem two_runs (a : Bool) (n m : Nat) :
    gap a (!a) (List.replicate n a ++ List.replicate m (!a)) = 1 := by
  simp only [gap, List.append_assoc, walk_replicate_same]
  cases m with
  | zero => simp [walkCuts, delta_flip]
  | succ m => simp [walk_replicate_succ, walkCuts, delta_flip, delta_self]

theorem both_flipped_gap (a : Bool) (n : Nat) :
    gap (!a) a (List.replicate n (!a)) = 1 := by
  rw [glued_gap, delta_flip_left]

theorem suffix_transition (a : Bool) (n m : Nat) :
    walkCuts a (List.replicate n a ++ List.replicate m (!a)) ≤ 1 := by
  rw [walk_replicate_same]
  cases m with
  | zero => simp [walkCuts]
  | succ m => simpa [walk_replicate_succ, walkCuts, delta_flip] using
      (show walkCuts a (List.replicate (m+1) (!a) ++ []) ≤ 1 by
        rw [walk_replicate_succ, delta_flip]; simp [walkCuts])

theorem prefix_transition (a : Bool) (n m : Nat) :
    cuts (List.replicate n (!a) ++ List.replicate m a ++ [a]) ≤ 1 := by
  cases n with
  | zero =>
    cases m with
    | zero => simp [cuts, walkCuts]
    | succ m => simp [List.replicate_succ, cuts, walk_replicate_same, walkCuts, delta_self]
  | succ n =>
    simp only [List.replicate_succ, List.cons_append, cuts, List.append_assoc,
      walk_replicate_same]
    cases m with
    | zero => simp [walkCuts, delta_flip_left]
    | succ m => simp [walk_replicate_succ, walkCuts, delta_flip_left, delta_self]

theorem triple_middle (a m : Bool) :
    delta a m + delta m (!a) = 1 := by
  cases a <;> cases m <;> decide

def countA : List Bool → Nat := fun xs => (xs.filter id).length

theorem anchor6 (a b c d e f : Bool)
    (hbal : countA [a,b,c,d,e,f] = 3)
    (hcut : cuts [a,b,c,d,e,f] = 1) :
    [a,b,c,d,e,f] = [true,true,true,false,false,false] ∨
    [a,b,c,d,e,f] = [false,false,false,true,true,true] := by
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;>
    simp_all [countA,cuts,walkCuts,delta]

theorem anchor4 (a b c d : Bool)
    (hbal : countA [a,b,c,d] = 2)
    (hcut : cuts [a,b,c,d] = 1) :
    [a,b,c,d] = [true,true,false,false] ∨
    [a,b,c,d] = [false,false,true,true] := by
  cases a <;> cases b <;> cases c <;> cases d <;>
    simp_all [countA,cuts,walkCuts,delta]

theorem phase_count (h dF a b : Nat)
    (hd : dF ≥ 24*h-1) (hs : a+b=dF)
    (h1 : a ≤ b + (4*h-2)) (h2 : b ≤ a+(4*h-2))
    (hh : h ≥ 1) : a ≥ 10*h+1 ∧ b ≥ 10*h+1 := by omega

theorem expander_power : 28*19^65 < (20:Nat)^65 := by decide
theorem region_density (h R : Nat) (hh : 1 ≤ h) (hR : R ≤ 118*h) :
    28*(9*h) ≥ 2*R ∧ 28*(7*h) > R ∧ 28*(9*h-2*h) > R := by omega

theorem backward_pruning (h R T bad : Nat) (hh : 1 ≤ h) (hR : R ≤ 118*h)
    (hT : 9*h ≤ T) (hb : 28*bad < R) :
    28*(T-bad) ≥ R ∧ 2*(h-1) < T-bad := by omega

#print axioms glued_gap
#print axioms two_runs
#print axioms both_flipped_gap
#print axioms suffix_transition
#print axioms prefix_transition
#print axioms triple_middle
#print axioms anchor6
#print axioms anchor4
#print axioms phase_count
#print axioms expander_power
#print axioms backward_pruning
end Necklace15
