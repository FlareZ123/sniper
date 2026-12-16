import Std

namespace C6OddProfiles74

-- Exact finite compatibility search. The order of the profile list is arbitrary;
-- a set of distinct profiles can be listed in its inherited order.
def cliqueAux (rel : α → α → Bool) : Nat → List α → Nat → Bool
  | _, _, 0 => true
  | 0, _, _+1 => false
  | _+1, [], _+1 => false
  | fuel+1, x::xs, k+1 =>
    cliqueAux rel fuel xs (k+1) || cliqueAux rel fuel (xs.filter (rel x)) k

def clique (rel : α → α → Bool) (xs : List α) (k : Nat) : Bool :=
  cliqueAux rel xs.length xs k

theorem sublist_filter_of_all {p : α → Bool} {ys xs : List α}
    (h : List.Sublist ys xs) (hp : ∀ y ∈ ys, p y = true) : List.Sublist ys (xs.filter p) := by
  have hf : ys.filter p = ys := List.filter_eq_self.mpr hp
  rw [← hf]
  exact h.filter p

theorem cliqueAux_complete (rel : α → α → Bool) (fuel : Nat) (xs ys : List α)
    (hf : xs.length ≤ fuel) (h : List.Sublist ys xs)
    (hc : ys.Pairwise (fun a b => rel a b = true)) :
    cliqueAux rel fuel xs ys.length = true := by
  induction fuel generalizing xs ys with
  | zero =>
    have he : xs = [] := List.eq_nil_of_length_eq_zero (by omega)
    subst xs
    have hy : ys = [] := List.sublist_nil.mp h
    subst ys
    rfl
  | succ fuel ih =>
    cases ys with
    | nil => rfl
    | cons y ys =>
      cases xs with
      | nil => simp at h
      | cons x xs =>
        have hl : xs.length ≤ fuel := by simp at hf; omega
        rw [List.sublist_cons_iff] at h
        simp only [List.length_cons, cliqueAux, Bool.or_eq_true]
        rcases h with hh | ⟨r, hr, hsub⟩
        · exact Or.inl (ih xs (y::ys) hl hh hc)
        · cases hr
          have hp := List.pairwise_cons.mp hc
          have hlf : (xs.filter (rel y)).length ≤ fuel :=
            Nat.le_trans (List.length_filter_le (rel y) xs) hl
          exact Or.inr (ih (xs.filter (rel y)) ys hlf (sublist_filter_of_all hsub hp.1) hp.2)

theorem clique_complete (rel : α → α → Bool) (xs ys : List α)
    (h : List.Sublist ys xs) (hc : ys.Pairwise (fun a b => rel a b = true)) :
    clique rel xs ys.length = true := cliqueAux_complete rel xs.length xs ys (Nat.le_refl _) h hc

-- Profile = (cycle position, depth in the tree attached at that position).
abbrev Profile := Nat × Nat

def profiles (cycle depth : Nat) : List Profile :=
  (List.range cycle).flatMap fun i => (List.range (depth+1)).map fun d => (i,d)

def absDiff (a b : Nat) : Nat := max (a-b) (b-a)

def compat (L : Nat) (target : List Nat) (u v : Profile) : Bool :=
  let (i,d) := u
  let (j,e) := v
  if i == j then
    target.any fun z => decide (absDiff d e ≤ z ∧ z ≤ d+e ∧ (d+e-z)%2=0)
  else
    let s := absDiff i j
    target.contains (d+e+s) || target.contains (d+e+L-s)

set_option maxHeartbeats 0
set_option maxRecDepth 10000

-- No five pairwise-compatible far profiles; all feasible odd cycles <=15.
theorem far3 : clique (compat 3 [1,5]) (profiles 3 4) 5 = false := by decide
theorem far5 : clique (compat 5 [1,5]) (profiles 5 4) 5 = false := by decide
theorem far7 : clique (compat 7 [1,5]) (profiles 7 4) 5 = false := by decide
theorem far9 : clique (compat 9 [1,5]) (profiles 9 4) 5 = false := by decide
theorem far11 : clique (compat 11 [1,5]) (profiles 11 4) 4 = false := by decide
theorem far13 : clique (compat 13 [1,5]) (profiles 13 4) 4 = false := by decide
theorem far15 : clique (compat 15 [1,5]) (profiles 15 4) 4 = false := by decide

-- No four distinct profiles with pairwise length-three paths in an odd
-- unicyclic graph. Three such vertices force odd cycle length <=9.
theorem charged3 : clique (compat 3 [3]) (profiles 3 2) 4 = false := by decide
theorem charged5 : clique (compat 5 [3]) (profiles 5 2) 4 = false := by decide
theorem charged7 : clique (compat 7 [3]) (profiles 7 2) 4 = false := by decide
theorem charged9 : clique (compat 9 [3]) (profiles 9 2) 4 = false := by decide

#print axioms clique_complete
#print axioms far3
#print axioms far5
#print axioms far7
#print axioms far9
#print axioms far11
#print axioms far13
#print axioms far15
#print axioms charged3
#print axioms charged5
#print axioms charged7
#print axioms charged9

end C6OddProfiles74
