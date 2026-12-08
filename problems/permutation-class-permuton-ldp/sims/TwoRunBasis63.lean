import Std
namespace TwoRunBasis63

-- A 321/3142-avoiding permutation separates successive descents in value.
def No321 {n : Nat} (p : Fin n → Nat) : Prop :=
  ∀ i j k, i.val < j.val → j.val < k.val → ¬ (p k < p j ∧ p j < p i)
def No3142 {n : Nat} (p : Fin n → Nat) : Prop :=
  ∀ i j k l, i.val < j.val → j.val < k.val → k.val < l.val →
    ¬ (p j < p l ∧ p l < p i ∧ p i < p k)

theorem separated_descents {n : Nat} (p : Fin n → Nat)
    (h321 : No321 p) (h3142 : No3142 p)
    (hdist : ∀ i j : Fin n, i ≠ j → p i ≠ p j)
    (i j k l : Fin n) (hij : i.val < j.val) (hjk : j.val < k.val)
    (hkl : k.val < l.val) (h1 : p j < p i) (h2 : p l < p k) : p i < p l := by
  have htop : p i < p k := by
    have hne := hdist i k (by intro h; rw [h] at hij; omega)
    have h := h321 i k l (by omega) hkl
    omega
  have hbot : p j < p l := by
    have hne := hdist j l (by intro h; rw [h] at hjk; omega)
    have h := h321 i j l hij (by omega)
    omega
  have hne := hdist i l (by intro h; rw [h] at hij; omega)
  have h := h3142 i j k l hij hjk hkl
  omega

-- Enumerate distinct words in [0,n) by prefixing a value not in the tail.
def words (n : Nat) : Nat → List (List Nat)
  | 0 => [[]]
  | k+1 => (words n k).flatMap fun w =>
      ((List.range n).filter fun a => !(w.contains a)).map (fun a => a::w)

theorem words_complete (n : Nat) (w : List Nat) (h : w.Nodup)
    (hb : ∀ a ∈ w, a < n) : w ∈ words n w.length := by
  induction w with
  | nil => simp [words]
  | cons a w ih =>
    have hn := List.nodup_cons.mp h
    have hlt : a < n := hb a (by simp)
    have hw : w ∈ words n w.length := ih hn.2 (by
      intro b hm
      exact hb b (by simp [hm]))
    simp only [List.length_cons, words, List.mem_flatMap]
    refine ⟨w, hw, ?_⟩
    apply List.mem_map.mpr
    refine ⟨a, ?_, rfl⟩
    simp [hlt, hn.1]

-- All length-k order-preserving subsequences, including repeats if present.
def subs (k : Nat) (w : List Nat) : List (List Nat) :=
  match w with
  | [] => if k = 0 then [[]] else []
  | a::w => match k with
    | 0 => [[]]
    | k+1 => (subs k w).map (a::·) ++ subs (k+1) w

def dec3 : List Nat → Bool
  | [a,b,c] => decide (c < b ∧ b < a)
  | _ => false
def inc3 : List Nat → Bool
  | [a,b,c] => decide (a < b ∧ b < c)
  | _ => false
def pat3142 : List Nat → Bool
  | [a,b,c,d] => decide (b < d ∧ d < a ∧ a < c)
  | _ => false
def pat2413 : List Nat → Bool
  | [a,b,c,d] => decide (c < a ∧ a < d ∧ d < b)
  | _ => false
def pat3412 : List Nat → Bool
  | [a,b,c,d] => decide (c < d ∧ d < a ∧ a < b)
  | _ => false

def badL (w : List Nat) : Bool := (subs 3 w).any dec3 || (subs 4 w).any pat3142
def badR (tOne : Bool) (w : List Nat) : Bool :=
  (subs 3 w).any inc3 || (subs 4 w).any pat2413 || (tOne && (subs 4 w).any pat3412)
def bad (tOne : Bool) (w : List Nat) : Bool := badL w && badR tOne w
def nonminimal (tOne : Bool) (w : List Nat) : Bool :=
  !bad tOne w || (List.range w.length).any (fun i => bad tOne (w.eraseIdx i))

-- These finite certificates cover every length-six permutation, by words_complete.
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem six_no_new_false : (words 6 6).all (nonminimal false) = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem six_no_new_true : (words 6 6).all (nonminimal true) = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem five_count_false : ((words 5 5).filter (bad false)).length = 52 := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem five_count_true : ((words 5 5).filter (bad true)).length = 59 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem four_no_bad_false : (words 4 4).all (fun w => !bad false w) = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem four_no_bad_true : (words 4 4).all (fun w => !bad true w) = true := by decide

#print axioms separated_descents
#print axioms words_complete
#print axioms six_no_new_false
#print axioms six_no_new_true
#print axioms five_count_false
#print axioms five_count_true
#print axioms four_no_bad_false
#print axioms four_no_bad_true
end TwoRunBasis63
