import Std

namespace CFReflection43

/-- Infinite positive continued-fraction digits, indexed from zero. -/
abbrev Digits := Nat → Nat

def Bounded (a : Digits) : Prop := ∃ k : Nat, ∀ i, 1 ≤ a i ∧ a i ≤ k

def tail (a : Digits) : Digits := fun i => a (i+1)

def cfPrefix (a : Digits) : Nat → Rat
  | 0 => 0
  | n+1 => 1 / ((a 0 : Rat) + cfPrefix (tail a) n)

def Near (u v : Nat → Rat) : Prop :=
  ∀ ε : Rat, 0 < ε → ∃ N : Nat, ∀ n m : Nat, N ≤ n → N ≤ m → -ε < u n - v m ∧ u n - v m < ε

def IsBoundedCF (u : Nat → Rat) : Prop :=
  ∃ a : Digits, Bounded a ∧ Near u (cfPrefix a)

def UnitName (u : Nat → Rat) : Prop := ∀ n, 0 ≤ u n ∧ u n ≤ 1

theorem prefix_unit (a : Digits) (ha : ∀ i, 1 ≤ a i) (n : Nat) :
    0 ≤ cfPrefix a n ∧ cfPrefix a n ≤ 1 := by
  induction n generalizing a with
  | zero => simp [cfPrefix]; decide
  | succ n ih =>
    have hp := ih (tail a) (fun i => ha (i+1))
    have h1 : (1 : Rat) ≤ (a 0 : Rat) := Rat.natCast_le_natCast.mpr (ha 0)
    have hd : 0 < (a 0 : Rat) + cfPrefix (tail a) n := by grind
    change 0 ≤ 1 / ((a 0 : Rat) + cfPrefix (tail a) n) ∧
      1 / ((a 0 : Rat) + cfPrefix (tail a) n) ≤ 1
    have hpos : 0 < 1 / ((a 0 : Rat) + cfPrefix (tail a) n) := by
      apply (Rat.lt_div_iff hd).2
      grind
    constructor
    · exact Rat.le_of_lt hpos
    · apply Rat.not_lt.mp
      intro h
      have := (Rat.lt_div_iff hd).mp h
      grind

theorem prefix_lower (a : Digits) (k : Nat) (ha : ∀ i, 1 ≤ a i ∧ a i ≤ k) (n : Nat) :
    1 / ((k : Rat) + 1) ≤ cfPrefix a (n+1) := by
  have hu := prefix_unit (tail a) (fun i => (ha (i+1)).1) n
  have h1 : (1 : Rat) ≤ (a 0 : Rat) := Rat.natCast_le_natCast.mpr (ha 0).1
  have hk : (a 0 : Rat) ≤ (k : Rat) := Rat.natCast_le_natCast.mpr (ha 0).2
  have hd : 0 < (a 0 : Rat) + cfPrefix (tail a) n := by grind
  have hkp : 0 < (k : Rat) + 1 := by grind
  rw [cfPrefix]
  apply Rat.not_lt.mp
  intro h
  have h' := (Rat.div_lt_iff hd).mp h
  have h'' : (1 : Rat) < ((a 0 : Rat) + cfPrefix (tail a) n) / ((k : Rat) + 1) := by
    rw [Rat.div_def] at h' ⊢
    grind
  have := (Rat.lt_div_iff hkp).mp h''
  grind

theorem prefix_upper (a : Digits) (k : Nat) (ha : ∀ i, 1 ≤ a i ∧ a i ≤ k) (n : Nat) :
    cfPrefix a (n+2) ≤ 1 / (1 + 1 / ((k : Rat) + 1)) := by
  have hl := prefix_lower (tail a) k (fun i => ha (i+1)) n
  have hu := prefix_unit (tail a) (fun i => (ha (i+1)).1) (n+1)
  have h1 : (1 : Rat) ≤ (a 0 : Rat) := Rat.natCast_le_natCast.mpr (ha 0).1
  have hk : (a 0 : Rat) ≤ (k : Rat) := Rat.natCast_le_natCast.mpr (ha 0).2
  have hd : 0 < (a 0 : Rat) + cfPrefix (tail a) (n+1) := by grind
  have hkp : 0 < (k : Rat) + 1 := by grind
  have hp : 0 < (1 : Rat) / ((k : Rat)+1) := by
    apply (Rat.lt_div_iff hkp).2; grind
  have hdp : 0 < 1 + 1 / ((k : Rat)+1) := by grind
  rw [cfPrefix]
  apply Rat.not_lt.mp
  intro h
  have h' := (Rat.div_lt_iff hdp).mp h
  have h'' : (1 : Rat) < (1 + 1 / ((k : Rat)+1)) / ((a 0 : Rat) + cfPrefix (tail a) (n+1)) := by
    rw [Rat.div_def] at h' ⊢
    grind
  have := (Rat.lt_div_iff hd).mp h''
  grind


def cons (d : Nat) (a : Digits) : Digits
  | 0 => d
  | i+1 => a i

@[simp] theorem tail_cons (d : Nat) (a : Digits) : tail (cons d a) = a := rfl
@[simp] theorem cons_zero (d : Nat) (a : Digits) : cons d a 0 = d := rfl
@[simp] theorem cons_succ (d : Nat) (a : Digits) (i : Nat) : cons d a (i+1) = a i := rfl

theorem cons_bound (d : Nat) (a : Digits) (k : Nat)
    (hd : 1 ≤ d ∧ d ≤ k) (ha : ∀ i, 1 ≤ a i ∧ a i ≤ k) :
    ∀ i, 1 ≤ cons d a i ∧ cons d a i ≤ k := by
  intro i; cases i with
  | zero => exact hd
  | succ i => exact ha i

def reflected (a : Digits) : Digits :=
  if a 0 = 1 then cons (a 1 + 1) (tail (tail a))
  else cons 1 (cons (a 0 - 1) (tail a))

theorem reflected_bounded (a : Digits) (ha : Bounded a) : Bounded (reflected a) := by
  obtain ⟨k,hk⟩ := ha
  refine ⟨k+1, ?_⟩
  unfold reflected
  split
  · apply cons_bound
    · have h := hk 1; omega
    · intro i; have h := hk (i+1+1); change 1 ≤ a (i+1+1) ∧ a (i+1+1) ≤ k+1; omega
  · next h0 =>
    apply cons_bound
    · omega
    · apply cons_bound
      · have h := hk 0; omega
      · intro i; have h := hk (i+1); change 1 ≤ a (i+1) ∧ a (i+1) ≤ k+1; omega

theorem complement_step (x : Rat) (hx : 0 < x) :
    1 - 1 / (1 + x) = 1 / (1 + 1 / x) := by
  have hx0 : x ≠ 0 := by grind
  have h1x : 0 < 1+x := by grind
  have h1x0 : 1+x ≠ 0 := by grind
  have hix : 0 < 1/x := by apply (Rat.lt_div_iff hx).2; grind
  have h1ix : 0 < 1+1/x := by grind
  have h1ix0 : 1+1/x ≠ 0 := by grind
  have h1 := Rat.div_mul_cancel (a := 1) hx0
  have h2 := Rat.div_mul_cancel (a := 1) h1x0
  have h3 := Rat.div_mul_cancel (a := 1) h1ix0
  -- Cancel the common positive denominator, using exact rational ring arithmetic.
  apply Rat.add_right_cancel (1/(1+x))
  have he : (1 / (1 + 1 / x) + 1 / (1 + x)) * ((1+x)*x) = 1*((1+x)*x) := by
    grind
  have hp : 0 < (1+x)*x := Rat.mul_pos h1x hx
  have hEq : 1 / (1 + 1 / x) + 1 / (1 + x) = 1 := by
    apply Rat.le_antisymm
    · exact Rat.le_of_mul_le_mul_right (by rw [he]; exact Rat.le_refl) hp
    · exact Rat.le_of_mul_le_mul_right (by rw [he]; exact Rat.le_refl) hp
  grind

theorem reflected_prefix_gt (a : Digits) (ha : ∀ i, 1 ≤ a i) (h0 : a 0 ≠ 1) (n : Nat) :
    cfPrefix (reflected a) (n+2) = 1 - cfPrefix a (n+1) := by
  have hu := prefix_unit (tail a) (fun i => ha (i+1)) n
  have h2 : 2 ≤ a 0 := by have := ha 0; omega
  have hnat : a 0 - 1 + 1 = a 0 := by omega
  have hcast : ((a 0 - 1 : Nat) : Rat) + 1 = (a 0 : Rat) := by
    have h := congrArg (fun m : Nat => (m : Rat)) hnat
    simpa only [Rat.natCast_add, Rat.natCast_ofNat] using h
  have hnatpos : 1 ≤ a 0 - 1 := by omega
  have hp : (1 : Rat) ≤ ((a 0 - 1 : Nat) : Rat) := Rat.natCast_le_natCast.mpr hnatpos
  have hx : 0 < ((a 0 - 1 : Nat) : Rat) + cfPrefix (tail a) n := by grind
  have h := complement_step _ hx
  simp [reflected, h0, cfPrefix] at *
  grind

theorem reflected_prefix_eq (a : Digits) (ha : ∀ i, 1 ≤ a i) (h0 : a 0 = 1) (n : Nat) :
    cfPrefix (reflected a) (n+1) = 1 - cfPrefix a (n+2) := by
  have hu := prefix_unit (tail (tail a)) (fun i => ha (i+1+1)) n
  have h1 : (1 : Rat) ≤ (a 1 : Rat) := Rat.natCast_le_natCast.mpr (ha 1)
  have hx : 0 < (a 1 : Rat) + cfPrefix (tail (tail a)) n := by grind
  have hi : 0 < 1 / ((a 1 : Rat) + cfPrefix (tail (tail a)) n) := by
    apply (Rat.lt_div_iff hx).2; grind
  have h := complement_step _ hi
  have hn : (1 : Rat) / (1 / ((a 1 : Rat) + cfPrefix (tail (tail a)) n)) =
      (a 1 : Rat) + cfPrefix (tail (tail a)) n := by
    simp [Rat.div_def, Rat.one_mul, Rat.inv_inv]
  simp [reflected, h0, cfPrefix, tail, Rat.natCast_add] at *
  grind

def SumToInteger (a : Digits) (y : Nat → Rat) (z : Int) : Prop :=
  ∀ ε : Rat, 0 < ε → ∃ N : Nat, ∀ n m : Nat, N ≤ n → N ≤ m →
    -ε < cfPrefix a n + y m - (z : Rat) ∧ cfPrefix a n + y m - (z : Rat) < ε

theorem integer_sum_one (a : Digits) (ha : Bounded a) (y : Nat → Rat)
    (hy : UnitName y) (z : Int) (hs : SumToInteger a y z) : z = 1 := by
  obtain ⟨k,hk⟩ := ha
  have hkp : 0 < (k : Rat) + 1 := by
    have h : (0 : Rat) ≤ (k : Rat) := Rat.natCast_le_natCast.mpr (Nat.zero_le k)
    grind
  have hl : 0 < (1 : Rat) / ((k : Rat)+1) := by
    apply (Rat.lt_div_iff hkp).2; grind
  have hden : 0 < 1 + (1 : Rat) / ((k : Rat)+1) := by grind
  have hu : (1 : Rat) / (1 + 1 / ((k : Rat)+1)) < 1 := by
    apply (Rat.div_lt_iff hden).2; grind
  by_cases hn : z = 1
  · exact hn
  exfalso
  have hz : z ≤ 0 ∨ 2 ≤ z := by omega
  rcases hz with hz | hz
  · obtain ⟨N,hN⟩ := hs _ hl
    have h := hN (N+2) N (by omega) (by omega)
    have hp := prefix_lower a k hk (N+1)
    have hy' := (hy N).1
    have hz' : (z : Rat) ≤ 0 := by
      exact Rat.intCast_le_intCast.mpr hz
    grind
  · have he : 0 < 1 - (1 : Rat) / (1 + 1 / ((k : Rat)+1)) := by grind
    obtain ⟨N,hN⟩ := hs _ he
    have h := hN (N+2) N (by omega) (by omega)
    have hp := prefix_upper a k hk N
    have hy' := (hy N).2
    have hz' : (2 : Rat) ≤ (z : Rat) := by
      exact Rat.intCast_le_intCast.mpr hz
    grind

theorem integer_sum_forces_bounded (a : Digits) (ha : Bounded a) (y : Nat → Rat)
    (hy : UnitName y) (z : Int) (hs : SumToInteger a y z) : IsBoundedCF y := by
  have hz := integer_sum_one a ha y hy z hs
  subst z
  have hpos : ∀ i, 1 ≤ a i := by
    obtain ⟨k,hk⟩ := ha; exact fun i => (hk i).1
  refine ⟨reflected a, reflected_bounded a ha, ?_⟩
  intro ε he
  obtain ⟨N,hN⟩ := hs ε he
  refine ⟨N+2, ?_⟩
  intro m n hm hn
  by_cases h0 : a 0 = 1
  · obtain ⟨t,ht⟩ : ∃ t : Nat, n = t+1 := ⟨n-1, by omega⟩
    subst n
    have h := hN (t+2) m (by omega) (by omega)
    have hr := reflected_prefix_eq a hpos h0 t
    grind
  · obtain ⟨t,ht⟩ : ∃ t : Nat, n = t+2 := ⟨n-2, by omega⟩
    subst n
    have h := hN (t+1) m (by omega) (by omega)
    have hr := reflected_prefix_gt a hpos h0 t
    grind

theorem counterexample_zero :
    ¬ ∃ (a : Digits) (y : Nat → Rat) (z : Int),
      Bounded a ∧ UnitName y ∧ ¬ IsBoundedCF y ∧ SumToInteger a y z := by
  rintro ⟨a,y,z,ha,hy,hn,hs⟩
  exact hn (integer_sum_forces_bounded a ha y hy z hs)

#print axioms reflected_bounded
#print axioms reflected_prefix_gt
#print axioms reflected_prefix_eq
#print axioms integer_sum_one
#print axioms integer_sum_forces_bounded
#print axioms counterexample_zero

end CFReflection43
