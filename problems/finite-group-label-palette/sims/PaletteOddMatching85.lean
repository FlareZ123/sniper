import Std

namespace PaletteOddMatching85

def bx (a b : Bool) : Bool := a != b

def parity : List Bool → Bool
  | [] => false
  | a :: as => bx a (parity as)

def advance (a : Bool) : List Bool → Bool
  | [] => a
  | b :: bs => advance (bx a b) bs

def walkOK : Bool → List Bool → List Bool → Prop
  | _, [], [] => True
  | a, b :: bs, x :: xs => x = bx a b ∧ walkOK x bs xs
  | _, _, _ => False

def steps (a : Bool) : List Bool → List Bool
  | [] => []
  | b :: bs => bx a b :: steps (bx a b) bs

theorem bx_assoc (a b c : Bool) : bx (bx a b) c = bx a (bx b c) := by
  cases a <;> cases b <;> cases c <;> decide

theorem bx_self (a : Bool) : bx a a = false := by cases a <;> decide

theorem advance_eq (a : Bool) (bs : List Bool) : advance a bs = bx a (parity bs) := by
  induction bs generalizing a with
  | nil => cases a <;> decide
  | cons b bs ih =>
    simp only [advance, parity, ih, bx_assoc]

theorem steps_ok (a : Bool) (bs : List Bool) : walkOK a bs (steps a bs) := by
  induction bs generalizing a with
  | nil => trivial
  | cons b bs ih => exact ⟨rfl, ih (bx a b)⟩

-- A cycle of arbitrary length closes after choosing its one unconstrained relation.
theorem one_free_relation (a : Bool) (bs : List Bool) :
    ∃ b : Bool, advance a (bs ++ [b]) = a ∧
      walkOK a (bs ++ [b]) (steps a (bs ++ [b])) := by
  refine ⟨parity bs, ?_, steps_ok _ _⟩
  have hap (x : Bool) (ls rs : List Bool) :
      advance x (ls ++ rs) = advance (advance x ls) rs := by
    induction ls generalizing x with
    | nil => rfl
    | cons l ls ih => exact ih (bx x l)
  rw [hap, advance_eq a bs]
  change bx (bx a (parity bs)) (parity bs) = a
  cases a <;> cases h : parity bs <;> decide

def spin (b : Bool) : Int := if b then 1 else -1

def pairSum (l : List (Bool × Bool)) : Int :=
  (l.map (fun p => spin p.1 + spin p.2)).sum

def red (b : Bool) : Int := if b then 1 else 0

def pairRed (l : List (Bool × Bool)) : Int :=
  (l.map (fun p => red p.1 + red p.2)).sum

theorem opposite_pair (a b : Bool) (h : (a != b) = true) : spin a + spin b = 0 := by
  cases a <;> cases b <;> simp_all [spin]

theorem opposite_pairs_zero (l : List (Bool × Bool))
    (h : ∀ p ∈ l, (p.1 != p.2) = true) : pairSum l = 0 := by
  induction l with
  | nil => rfl
  | cons p ps ih =>
    have hp := opposite_pair p.1 p.2 (h p (by simp))
    have ht := ih (fun q hq => h q (by simp [hq]))
    simp only [pairSum, List.map_cons, List.sum_cons] at hp ht ⊢
    omega

theorem spin_red (a : Bool) : spin a = 2 * red a - 1 := by cases a <;> decide

theorem pair_spin_red (l : List (Bool × Bool)) :
    pairSum l = 2 * pairRed l - 2 * (l.length : Int) := by
  induction l with
  | nil => decide
  | cons p ps ih =>
    simp only [pairSum, pairRed, List.map_cons, List.sum_cons, List.length_cons,
      Int.natCast_succ] at ih ⊢
    rw [spin_red p.1, spin_red p.2]
    omega

-- A single same-spin visit changes the required half-degree parity.
theorem normal_parity (l : List (Bool × Bool)) (b : Bool)
    (h : ∀ p ∈ l, (p.1 != p.2) = true) :
    pairRed ((b,b) :: l) % 2 = ((l.length : Int) + 1 + 1) % 2 := by
  have hz := opposite_pairs_zero l h
  have hr := pair_spin_red l
  have hcount : pairRed l = (l.length : Int) := by omega
  change (red b + red b + pairRed l) % 2 = ((l.length : Int) + 1 + 1) % 2
  rw [hcount]
  cases b <;> simp [red] <;> omega

-- Actual weight at an odd vertex with one artificial incidence removed.
theorem mixed_distinct (d e s t : Int)
    (hm : (d-e) % 4 = 2) (hs : s = -1 ∨ s = 1) (ht : t = -1 ∨ t = 1) :
    (2*d+s) % 8 ≠ (2*e+t) % 8 := by
  rcases hs with hs | hs <;> rcases ht with ht | ht <;> omega

theorem equal_opposite_distinct (d e s : Int)
    (hm : (d-e) % 4 = 0) (hs : s = -1 ∨ s = 1) :
    (2*d+s) % 8 ≠ (2*e-s) % 8 := by
  rcases hs with hs | hs <;> omega

-- Original 1/3 labels, with the signed-incidence count as the exact bridge.
theorem literal_weight (d r s : Int) (h : s = 2*r-d) :
    (d+2*r) % 8 = (2*d+s) % 8 := by omega

#print axioms one_free_relation
#print axioms opposite_pairs_zero
#print axioms pair_spin_red
#print axioms normal_parity
#print axioms mixed_distinct
#print axioms equal_opposite_distinct
#print axioms literal_weight
end PaletteOddMatching85
