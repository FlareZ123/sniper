import Std

namespace FlipTrajectory72

-- A six-row trajectory (the final complementary row is omitted).
def trajectory (c t : Nat) : Bool :=
  if c < 6 then decide (c < t) else !(decide (c - 6 < t))

def ham (c d : Nat) : Nat :=
  ((List.range 6).filter fun t => trajectory c t != trajectory d t).length

def cycDist (c d : Nat) : Nat :=
  let a := (c-d)+(d-c)
  min a (12-a)

theorem trajectory_cycle : ∀ c d : Fin 12, ham c.val d.val = cycDist c.val d.val := by
  decide

def profile (c : Nat) : List Nat :=
  (List.range 7).map fun d => ((List.range 12).filter fun j => ham c j == d).length

theorem cycle_profile : ∀ c : Fin 12, profile c.val = [1,2,2,2,2,2,1] := by
  decide

-- Generic local cut accounting, not restricted to six-row words.
def edge (a b : Bool) : Nat := if a = b then 0 else 1

def changes (a : Bool) : List Bool → Nat
  | [] => 0
  | b::bs => edge a b + changes b bs

def finish (a : Bool) : List Bool → Bool
  | [] => a
  | b::bs => finish b bs

theorem changes_parity (a : Bool) (xs : List Bool) :
    changes a xs % 2 = edge a (finish a xs) := by
  induction xs generalizing a with
  | nil => simp [changes, finish, edge]
  | cons b bs ih =>
    simp only [changes, finish]
    have hb := ih b
    cases a <;> cases b <;> cases hf : finish _ bs <;>
      simp [edge, hf] at * <;> omega

theorem zero_changes_constant (a : Bool) (xs : List Bool)
    (h : changes a xs = 0) : ∀ b ∈ xs, b = a := by
  induction xs generalizing a with
  | nil => simp
  | cons b bs ih =>
    simp only [changes] at h
    have he : edge a b = 0 := by omega
    have eq : b = a := by
      cases a <;> cases b <;> simp [edge] at he ⊢
    have ht : changes b bs = 0 := by omega
    intro d hd
    simp only [List.mem_cons] at hd
    rcases hd with hd | hd
    · exact hd.trans eq
    · exact (ih b ht d hd).trans eq

-- A nonuniform block with equal endpoints costs at least two cuts.
theorem dirty_equal_cost (a : Bool) (xs : List Bool)
    (dirty : ∃ b ∈ xs, b ≠ a) (ends : finish a xs = a) :
    2 ≤ changes a xs := by
  have p := changes_parity a xs
  rw [ends] at p
  simp [edge] at p
  have ne : changes a xs ≠ 0 := by
    intro h
    obtain ⟨b,hb,hne⟩ := dirty
    exact hne (zero_changes_constant a xs h b hb)
  omega

theorem unequal_end_cost (a : Bool) (xs : List Bool)
    (ends : finish a xs ≠ a) : 1 ≤ changes a xs := by
  have p := changes_parity a xs
  have e : edge a (finish a xs) = 1 := by
    simp [edge, Ne.symm ends]
  rw [e] at p
  omega

theorem separator_charge : ∀ p a b q : Bool,
    a ≠ b → (if p = q then 1 else 0) ≤ edge p a + edge b q := by
  decide

-- Representative phase bounds: #A changes by at most h between rows.
theorem phase_counts (h a b x y : Nat)
    (aHi : 2*a ≤ 426*h+h) (aLo : 426*h ≤ 2*a+h)
    (bHi : 2*b ≤ 426*h+h) (bLo : 426*h ≤ 2*b+h)
    (balance : a+y=b+x) (progress : 71*h ≤ x+y+1) :
    35*h ≤ x ∧ 35*h ≤ y := by omega

theorem internal_kept (h C x kept : Nat)
    (hh : h=C+1) (hx : 35*h ≤ x) (discard : x ≤ kept+3*C) :
    32*h ≤ kept := by omega

theorem outer_kept (h C x kept : Nat)
    (hh : h=C+1) (hx : 35*h ≤ x) (discard : x ≤ kept+2*C) :
    33*h ≤ kept := by omega

-- Numerical inequalities used in the compressed-record union bound.
theorem pair_count : 32^2 + 2*32*33 = (3136 : Nat) := by decide
theorem hit_ten : 426^4 < (35*96*3136^2 : Nat) := by decide
theorem hit_six : 426^4 < (105*32*3136^2 : Nat) := by decide
-- 6*284/283 + 2556/80656 < 61/10, clearing denominators.
theorem exponent_bound : 10*(6*284*80656+2556*283) < (61*283*80656 : Nat) := by decide
-- exp(6.1) < (11/4)^6 * (10/9) < 512.
theorem exp_bound : 10*11^6 < (9*512*4^6 : Nat) := by decide
theorem record_bits : 284^6 < (2^49 : Nat) := by decide
theorem ten_markov : 2*1089^25 < (1120^25 : Nat) := by decide
theorem six_markov : 2*3329^75 < (3360^75 : Nat) := by decide
theorem coverage (h : Nat) : 426*h ≤ 4*(107*h) := by omega

#print axioms trajectory_cycle
#print axioms cycle_profile
#print axioms changes_parity
#print axioms zero_changes_constant
#print axioms dirty_equal_cost
#print axioms unequal_end_cost
#print axioms separator_charge
#print axioms phase_counts
#print axioms internal_kept
#print axioms outer_kept
#print axioms pair_count
#print axioms hit_ten
#print axioms hit_six
#print axioms exponent_bound
#print axioms exp_bound
#print axioms record_bits
#print axioms ten_markov
#print axioms six_markov
#print axioms coverage
end FlipTrajectory72
