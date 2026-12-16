import Std
set_option warningAsError true
namespace Higher39

-- Positional weights: a bounded integer vector with negative first
-- nonzero entry has negative weighted sum, with one universal base.
def positional (b : Int) : List Int → Int
  | [] => 0
  | x :: xs => x * b^xs.length + positional b xs

def firstNeg : List Int → Prop
  | [] => False
  | x :: xs => x < 0 ∨ (x = 0 ∧ firstNeg xs)

def peelingCertificate : List Int → Prop
  | [] => False
  | x :: xs => x ≤ 0 ∧ (x = 0 → peelingCertificate xs)

theorem peeling_firstNeg (xs : List Int) (h : peelingCertificate xs) :
    firstNeg xs := by
  induction xs with
  | nil => exact h
  | cons x xs ih =>
    simp only [peelingCertificate] at h
    simp only [firstNeg]
    by_cases hz : x=0
    · exact Or.inr ⟨hz,ih (h.2 hz)⟩
    · exact Or.inl (by omega)

theorem positional_bounds (b : Int) (hb : 1 < b) (xs : List Int)
    (hc : ∀ x ∈ xs, -b < x ∧ x < b) :
    -b^xs.length < positional b xs ∧ positional b xs < b^xs.length := by
  induction xs with
  | nil => simp [positional]
  | cons x xs ih =>
    have hx := hc x (by simp)
    have ht := ih (fun y hy => hc y (by simp [hy]))
    have hp : 0 < b^xs.length := Int.pow_pos (by omega)
    have hlo : -b+1 ≤ x := by omega
    have hhi : x ≤ b-1 := by omega
    have hl := Int.mul_le_mul_of_nonneg_right hlo (Int.le_of_lt hp)
    have hh := Int.mul_le_mul_of_nonneg_right hhi (Int.le_of_lt hp)
    simp only [positional,List.length_cons,Int.pow_succ]
    grind

theorem positional_negative (b : Int) (hb : 1 < b) (xs : List Int)
    (hc : ∀ x ∈ xs, -b < x ∧ x < b) (hn : firstNeg xs) :
    positional b xs < 0 := by
  induction xs with
  | nil => exact hn.elim
  | cons x xs ih =>
    have ht := positional_bounds b hb xs (fun y hy => hc y (by simp [hy]))
    have hp : 0 < b^xs.length := Int.pow_pos (by omega)
    simp only [firstNeg] at hn
    simp only [positional]
    rcases hn with h | ⟨hz,hrest⟩
    · have h' : x ≤ -1 := by omega
      have hh := Int.mul_le_mul_of_nonneg_right h' (Int.le_of_lt hp)
      grind
    · simpa [hz] using ih (fun y hy => hc y (by simp [hy])) hrest

theorem compensation (b t c : Int) (hb : 1 < b) (ht : 0 ≤ t) (hct : c ≤ t)
    (xs : List Int) (hc : ∀ x ∈ xs, -b < x ∧ x < b)
    (hn : peelingCertificate xs) :
    c + t * positional b xs ≤ 0 := by
  have hn' := positional_negative b hb xs hc (peeling_firstNeg xs hn)
  have h1 : positional b xs ≤ -1 := by omega
  have hh := Int.mul_le_mul_of_nonneg_right h1 ht
  grind

-- The truncated module quotient defect is nonpositive when the
-- remaining free/permutation slots give an upper bound on the kernel.
theorem defect_identity (p j k other : Int) :
    (p-1)*j + k - p*(j+other) = k-j-p*other := by grind

theorem defect_nonpositive (p j k other : Int) (hk : k ≤ j+p*other) :
    (p-1)*j + k - p*(j+other) ≤ 0 := by
  rw [defect_identity]
  omega

theorem defect_negative (p j k other : Int) (hk : k < j+p*other) :
    (p-1)*j + k - p*(j+other) < 0 := by
  rw [defect_identity]
  omega

-- Tailored selectors incorporate the normalization shift in each gate
-- instead of requiring a globally balanced profile.
theorem tailored_coordinate (x c q : Rat) (h : c*x=1) :
    c*x*(1+c*q*x)=1+q := by grind

def shiftedChart (x c q : Rat) : Nat → Rat
  | 0 => 1
  | d+1 => shiftedChart x c q d * (c*x*(1+c*q^(2^d)*x))

theorem rat_pow_add (x : Rat) (a b : Nat) :
    x^(a+b)=x^a*x^b := by
  induction b with
  | zero => simp
  | succ b ih =>
    rw [show a+(b+1)=a+b+1 by omega,Rat.pow_succ,Rat.pow_succ,ih]
    grind

theorem tailored_carry (x c q : Rat) (d : Nat) (h : c*x=1) :
    1+(q-1)*shiftedChart x c q d=q^(2^d) := by
  induction d with
  | zero => simp [shiftedChart]; grind
  | succ d ih =>
    simp only [shiftedChart,Nat.pow_succ 2,Nat.mul_two,rat_pow_add]
    rw [tailored_coordinate x c _ h]
    grind

-- Exact final error identity for the same signed reciprocal circuit.
theorem final_error (G R X E F : Rat) (D : Nat) (m : Rat)
    (hG : G + X^D/m=E) (hR : X^D*R=1+F) :
    G*R+1/m=E*R-F/m := by
  grind

#print axioms peeling_firstNeg
#print axioms positional_bounds
#print axioms positional_negative
#print axioms compensation
#print axioms defect_identity
#print axioms defect_nonpositive
#print axioms defect_negative
#print axioms tailored_coordinate
#print axioms rat_pow_add
#print axioms tailored_carry
#print axioms final_error
end Higher39
