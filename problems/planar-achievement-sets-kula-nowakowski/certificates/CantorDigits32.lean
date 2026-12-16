import Std

namespace CantorDigits32

/- Integer numerator of a length-n base-4 word with digit set {0,2,3,5}.
   This is exactly the finite-prefix numerator of the Guthrie--Nymann
   achievement set used in Kula--Nowakowski Q6.2. -/
def Digit (d : Int) : Prop := d = 0 ∨ d = 2 ∨ d = 3 ∨ d = 5

inductive Word : Nat → Int → Prop
  | nil : Word 0 0
  | push {n : Nat} {v d : Int} : Word n v → Digit d → Word (n+1) (4*v+d)

def rep (k : Int) : Int := if k % 4 = 1 then 5 else k % 4

theorem rep_digit (k : Int) : Digit (rep k) := by
  unfold rep Digit
  split <;> omega

theorem rep_quotient (k : Int) : 4*((k-rep k)/4)+rep k = k := by
  unfold rep
  split <;> omega

theorem word_bound {n : Nat} {v : Int} (h : Word n v) :
    0 ≤ v ∧ 3*v ≤ 5*((4:Int)^n-1) := by
  induction h with
  | nil => decide
  | @push n v d h hd ih =>
    unfold Digit at hd
    rw [Int.pow_succ]
    omega

theorem residue_coverage (n : Nat) (k : Int) :
    ∃ v z : Int, Word n v ∧ v = k+(4:Int)^n*z := by
  induction n generalizing k with
  | zero => exact ⟨0, -k, Word.nil, by simp only [Int.pow_zero, Int.one_mul]; omega⟩
  | succ n ih =>
    let d := rep k
    let q := (k-d)/4
    obtain ⟨v, z, hv, heq⟩ := ih q
    have hq : 4*q+d = k := rep_quotient k
    refine ⟨4*v+d, z, Word.push hv (rep_digit k), ?_⟩
    calc
      4*v+d = 4*(q+(4:Int)^n*z)+d := by rw [heq]
      _ = (4*q+d)+(4:Int)^(n+1)*z := by
        simp only [Int.pow_succ, Int.mul_add, Int.mul_assoc]
        have hcomm : 4*((4:Int)^n*z) = (4:Int)^n*(4*z) := by
          rw [← Int.mul_assoc, Int.mul_comm 4 ((4:Int)^n), Int.mul_assoc]
        rw [hcomm]
        omega
      _ = k+(4:Int)^(n+1)*z := by rw [hq]

/- All mesh points strictly between 2/3 and 1 belong to the finite-prefix
   set, not just its hull. Taking closure proves [2/3,1] ⊆ M. -/
theorem central_mesh (n : Nat) (k : Int)
    (hl : 2*(4:Int)^n < 3*k) (hu : k < (4:Int)^n) : Word n k := by
  obtain ⟨v,z,hv,heq⟩ := residue_coverage n k
  obtain ⟨hv0,hv1⟩ := word_bound hv
  have hp : 0 < (4:Int)^n := Int.pow_pos (by decide)
  have hz : z = 0 := by
    by_cases hn : z ≤ -1
    · have hmul := Int.mul_le_mul_of_nonneg_left hn (Int.le_of_lt hp)
      rw [Int.mul_neg, Int.mul_one] at hmul
      omega
    · by_cases hpos : 1 ≤ z
      · have hmul := Int.mul_le_mul_of_nonneg_left hpos (Int.le_of_lt hp)
        rw [Int.mul_one] at hmul
        omega
      · omega
  rw [hz, Int.mul_zero, Int.add_zero] at heq
  rwa [heq] at hv

/- The exact real gap is a statement at arbitrary common denominator,
   not a discrete denominator-12 claim. -/
theorem scaled_first_digit_gap (d y scale : Int) (hd : Digit d)
    (hs : 0 < scale) (hl : 3*d*scale ≤ y)
    (hu : y ≤ (3*d+5)*scale) : ¬ (5*scale < y ∧ y < 6*scale) := by
  rcases hd with h|h|h|h <;> subst d <;> simp at hl hu <;> omega

#print axioms CantorDigits32.rep_quotient
#print axioms CantorDigits32.word_bound
#print axioms CantorDigits32.residue_coverage
#print axioms CantorDigits32.central_mesh
#print axioms CantorDigits32.scaled_first_digit_gap
end CantorDigits32
