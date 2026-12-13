import Std

namespace ClawCritic
-- An edge word records whether each edge crosses the colour cut.
def good : List Bool -> Bool
  | a::b::cs => (a || b) && good (b::cs)
  | _ => true

def parity : List Bool -> Bool
  | [] => false
  | b::bs => b.xor (parity bs)

theorem parity_append (u v : List Bool) : parity (u++v) = (parity u).xor (parity v) := by
  induction u with
  | nil => simp [parity]
  | cons a u ih =>
    simp only [List.cons_append, parity, ih]
    cases a <;> cases parity u <;> cases parity v <;> decide

theorem all_true_tail (n : Nat) (g : Bool) : good (true :: List.replicate n true ++ [g]) = true := by
  induction n with
  | zero => cases g <;> decide
  | succ n ih =>
    simp only [List.replicate_succ, List.cons_append, good, Bool.true_or, Bool.true_and]
    exact ih

def longWord (n : Nat) (f g t : Bool) : List Bool :=
  let b := f.xor (g.xor (t.xor (parity (List.replicate n true))))
  [f,true,b,true] ++ List.replicate n true ++ [g]

theorem longWord_length (n : Nat) (f g t : Bool) : (longWord n f g t).length = n+5 := by
  simp [longWord]

theorem longWord_first (n : Nat) (f g t : Bool) : (longWord n f g t).head? = some f := by
  simp [longWord]

theorem longWord_last (n : Nat) (f g t : Bool) : (longWord n f g t).getLast? = some g := by
  unfold longWord
  exact List.getLast?_concat

theorem longWord_good (n : Nat) (f g t : Bool) : good (longWord n f g t) = true := by
  unfold longWord
  generalize f.xor (g.xor (t.xor (parity (List.replicate n true)))) = b
  cases f <;> cases b <;> simp only [List.cons_append, List.nil_append, good, Bool.true_or, Bool.true_and, Bool.or_true] <;> exact all_true_tail n g

theorem longWord_parity (n : Nat) (f g t : Bool) : parity (longWord n f g t) = t := by
  unfold longWord
  rw [parity_append, parity_append]
  simp only [parity]
  cases f <;> cases g <;> cases t <;> cases parity (List.replicate n true) <;> decide

theorem arbitrary_endpoints_long (n : Nat) (f g t : Bool) :
    ∃ w : List Bool, w.length = n+5 ∧ w.head? = some f ∧
    w.getLast? = some g ∧ good w = true ∧ parity w = t :=
  ⟨longWord n f g t, longWord_length n f g t, longWord_first n f g t,
    longWord_last n f g t, longWord_good n f g t, longWord_parity n f g t⟩

-- All possible endpoint parity values for a path of a given short length.
def words : Nat -> List (List Bool)
  | 0 => [[]]
  | n+1 => (words n).flatMap (fun w => [false::w,true::w])

theorem words_complete (w : List Bool) : w ∈ words w.length := by
  induction w with
  | nil => simp [words]
  | cons a w ih =>
    simp only [List.length_cons, words, List.mem_flatMap]
    refine ⟨w, ih, ?_⟩
    cases a <;> simp

theorem words_sound (n : Nat) (w : List Bool) (h : w ∈ words n) : w.length = n := by
  induction n generalizing w with
  | zero =>
    simp [words] at h
    subst w
    rfl
  | succ n ih =>
    simp only [words, List.mem_flatMap] at h
    obtain ⟨u, hu, hw⟩ := h
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hw
    rcases hw with hw | hw <;> subst w <;> simp [ih u hu]

def check (n : Nat) (first last : Option Bool) (t : Bool) : Bool :=
  (words n).any (fun w => good w && parity w == t &&
    (first.isNone || w.head? == first) && (last.isNone || w.getLast? == last))

theorem both_same_short :
  check 1 (some false) (some false) false = true ∧
  check 1 (some false) (some false) true = false ∧
  check 2 (some false) (some false) false = false ∧
  check 2 (some false) (some false) true = false ∧
  check 3 (some false) (some false) false = false ∧
  check 3 (some false) (some false) true = true ∧
  check 4 (some false) (some false) false = true ∧
  check 4 (some false) (some false) true = false := by decide +kernel

def mask (n : Nat) (f g : Option Bool) : Nat :=
  (if check n f g false then 1 else 0) + (if check n f g true then 2 else 0)
def table (n : Nat) : List (List Nat) :=
  let opts : List (Option Bool) := [none, some false, some true]
  opts.map (fun f => opts.map (mask n f))

theorem all_short_tables :
  table 1 = [[3,1,2],[1,1,0],[2,0,2]] ∧
  table 2 = [[3,2,3],[2,0,2],[3,2,1]] ∧
  table 3 = [[3,3,3],[3,2,1],[3,1,3]] ∧
  table 4 = [[3,3,3],[3,1,3],[3,3,3]] := by decide +kernel

#print axioms arbitrary_endpoints_long
#print axioms both_same_short
#print axioms words_complete
#print axioms words_sound
#print axioms all_short_tables
end ClawCritic
