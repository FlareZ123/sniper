import Std
namespace KernelPalette43

-- The two phase-component fields are unique up to a common flip.
theorem normalize_fields (a0 a1 b r : Bool) :
    ((if r then a1 else a0) ^^ b) = ((r && (a0 ^^ a1)) ^^ (a0 ^^ b)) := by
  cases a0 <;> cases a1 <;> cases b <;> cases r <;> decide

theorem normalized_marks {C : Type} (b : C → Bool) (cp cq : C) (d : Bool)
    (hp : b cp = false) (hq : (d ^^ b cq) = false) :
    b cp = false ∧ b cq = d ∧ (cp = cq → d = false) := by
  have h : b cq = d := by
    cases d <;> cases e : b cq <;> simp_all
  exact ⟨hp, h, fun e => by rw [← h, ← e, hp]⟩

inductive Colour where
  | rare | first | second
  deriving DecidableEq

def colour (rare bit : Bool) : Colour :=
  if rare then .rare else if bit then .second else .first

def diff (a b : Colour) : Bool := decide (a ≠ b)

def parity {V : Type} (l : List V) (f : V → Bool) : Bool :=
  l.foldr (fun v acc => f v ^^ acc) false

theorem local_indicator (r s x y : Bool) :
    diff (colour r x) (colour s y) =
      (if r then !s else (s ^^ ((!s) && (x ^^ y)))) := by
  cases r <;> cases s <;> cases x <;> cases y <;> decide

theorem parity_sum {V : Type} (l : List V) (f g : V → Bool) :
    parity l (fun v => f v ^^ g v) = (parity l f ^^ parity l g) := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    simp only [parity, List.foldr_cons] at *
    rw [ih]
    cases f a <;> cases g a <;>
      cases l.foldr (fun v acc => f v ^^ acc) false <;>
      cases l.foldr (fun v acc => g v ^^ acc) false <;> decide

theorem rare_local {V : Type} (l : List V) (W x : V → Bool) (v : V)
    (h : W v = true) :
    parity l (fun u => diff (colour (W v) (x v)) (colour (W u) (x u))) =
    parity l (fun u => !(W u)) := by
  simp only [local_indicator, h, ite_true]

theorem other_local {V : Type} (l : List V) (W x : V → Bool) (v : V)
    (h : W v = false) (evenCut : parity l W = false) :
    parity l (fun u => diff (colour (W v) (x v)) (colour (W u) (x u))) =
    parity l (fun u => (!(W u)) && (x v ^^ x u)) := by
  simp only [local_indicator, h, Bool.false_eq_true, ite_false]
  rw [parity_sum, evenCut]
  cases parity l (fun u => (!(W u)) && (x v ^^ x u)) <;> decide

#print axioms normalize_fields
#print axioms normalized_marks
#print axioms local_indicator
#print axioms parity_sum
#print axioms rare_local
#print axioms other_local
end KernelPalette43
