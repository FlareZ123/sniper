import Std

namespace SliceOdometer

-- A comparator's two complemented outputs and its original inputs suffice
-- to recover both original complements with only positive Boolean gates.
theorem reverseComparator (a b : Bool) :
    ((! (a || b)) || (b && ! (a && b))) = !a ∧
    ((! (a || b)) || (a && ! (a && b))) = !b := by
  cases a <;> cases b <;> decide

theorem reverseComparatorRails (a b loNeg hiNeg : Bool)
    (hl : loNeg = !(a && b)) (hh : hiNeg = !(a || b)) :
    (hiNeg || (b && loNeg)) = !a ∧
    (hiNeg || (a && loNeg)) = !b := by
  subst loNeg
  subst hiNeg
  exact reverseComparator a b

-- The three mux gates and two carry gates are all positive.
def selectDigit (e x y : Bool) := (e && y) || (!e && x)

theorem selectDigit_correct (e x y : Bool) :
    selectDigit e x y = if e then y else x := by
  cases e <;> cases x <;> cases y <;> decide

theorem carryRail (e m : Bool) : (!e || !m) = !(e && m) := by
  cases e <;> cases m <;> decide

theorem resetRail (c z : Bool) : (!c && !z) = !(c || z) := by
  cases c <;> cases z <;> decide

def carryBit (c : Bool) : Nat := if c then 1 else 0

def nextDigit (q d : Nat) (c : Bool) := (d + carryBit c) % q

def nextCarry (q d : Nat) (c : Bool) := c && decide (d + 1 = q)

-- Local radix conservation, including the no-carry and overflow cases.
theorem digitConservation (q d : Nat) (c : Bool) (hd : d < q) :
    nextDigit q d c + q * carryBit (nextCarry q d c) = d + carryBit c := by
  cases c with
  | false => simp [nextDigit, nextCarry, carryBit, Nat.mod_eq_of_lt hd]
  | true =>
    by_cases h : d + 1 = q
    · simp [nextDigit, nextCarry, carryBit, h]
    · have hlt : d + 1 < q := by omega
      simp [nextDigit, nextCarry, carryBit, h, Nat.mod_eq_of_lt hlt]

def value (q : Nat) : List Nat → Nat
  | [] => 0
  | d :: ds => d + q * value q ds

def sweep (q : Nat) : List Nat → Bool → List Nat × Bool
  | [], c => ([], c)
  | d :: ds, c =>
    let r := sweep q ds (nextCarry q d c)
    (nextDigit q d c :: r.1, r.2)

theorem sweep_length (q : Nat) (ds : List Nat) (c : Bool) :
    (sweep q ds c).1.length = ds.length := by
  induction ds generalizing c with
  | nil => rfl
  | cons d ds ih => simp [sweep, ih]

theorem sweep_bounded (q : Nat) (ds : List Nat) (c : Bool) (hq : 0 < q) :
    ∀ d ∈ (sweep q ds c).1, d < q := by
  induction ds generalizing c with
  | nil => simp [sweep]
  | cons d ds ih =>
    intro u hu
    simp only [sweep, List.mem_cons] at hu
    rcases hu with h | h
    · subst u; exact Nat.mod_lt _ hq
    · exact ih (nextCarry q d c) u h

theorem sweep_conservation (q : Nat) (ds : List Nat) (c : Bool)
    (hb : ∀ d ∈ ds, d < q) :
    value q (sweep q ds c).1 + q ^ ds.length * carryBit (sweep q ds c).2 =
      value q ds + carryBit c := by
  induction ds generalizing c with
  | nil => simp [sweep, value]
  | cons d ds ih =>
    have hd := hb d (by simp)
    have ht : ∀ u ∈ ds, u < q := by
      intro u hu; exact hb u (by simp [hu])
    have H := ih (nextCarry q d c) ht
    have H2 := congrArg (fun z : Nat => q * z) H
    have D := digitConservation q d c hd
    simp only [sweep, value, List.length_cons, Nat.pow_succ, Nat.mul_add] at *
    rw [Nat.mul_comm (q ^ ds.length) q, Nat.mul_assoc]
    omega

theorem value_lt_pow (q : Nat) (ds : List Nat) (hq : 0 < q)
    (hb : ∀ d ∈ ds, d < q) : value q ds < q ^ ds.length := by
  induction ds with
  | nil => simp [value]
  | cons d ds ih =>
    have hd := hb d (by simp)
    have ht : ∀ u ∈ ds, u < q := by
      intro u hu; exact hb u (by simp [hu])
    have h := ih ht
    have h1 : value q ds + 1 ≤ q ^ ds.length := by omega
    have h2 := Nat.mul_le_mul_left q h1
    simp only [Nat.mul_add, Nat.mul_one] at h2
    simp only [value, List.length_cons, Nat.pow_succ]
    rw [Nat.mul_comm (q ^ ds.length) q]
    omega

-- Exact modular increment after a full pass, not just finite examples.
theorem sweep_increment (q : Nat) (ds : List Nat) (hq : 0 < q)
    (hb : ∀ d ∈ ds, d < q) :
    value q (sweep q ds true).1 = (value q ds + 1) % (q ^ ds.length) := by
  have H := sweep_conservation q ds true hb
  have hlen := sweep_length q ds true
  have hbound := value_lt_pow q (sweep q ds true).1 hq (sweep_bounded q ds true hq)
  rw [hlen] at hbound
  have hpow : 0 < q ^ ds.length := Nat.pow_pos hq
  cases hcarry : (sweep q ds true).2 with
  | false =>
    simp [carryBit, hcarry] at H
    rw [← H, Nat.mod_eq_of_lt hbound]
  | true =>
    simp [carryBit, hcarry] at H
    rw [← H, Nat.add_mod, Nat.mod_self, Nat.add_zero, Nat.mod_mod, Nat.mod_eq_of_lt hbound]

#print axioms reverseComparator
#print axioms reverseComparatorRails
#print axioms selectDigit_correct
#print axioms carryRail
#print axioms resetRail
#print axioms digitConservation
#print axioms sweep_length
#print axioms sweep_bounded
#print axioms sweep_conservation
#print axioms value_lt_pow
#print axioms sweep_increment

end SliceOdometer
