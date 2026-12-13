import Std

set_option warningAsError true
set_option maxHeartbeats 0

namespace PrimeLift46

def mass (n k : Int) : Int := k * (n-k)
def splitMass (a b k r : Int) : Int := (k-r)*(a-k+r) + r*(b-r)

-- Identities underlying two opposite parity selections.
theorem odd_identity (a b t : Int) :
    splitMass a b (2*t+1) t + splitMass a b (2*t+1) (t+1) + 2 =
      mass (a+b) (2*t+1) + 1 := by
  simp [splitMass, mass]
  grind

theorem even_identity (a b t : Int) :
    splitMass a b (2*t) (t-1) + splitMass a b (2*t) t + 2 =
      mass (a+b) (2*t) + a - b := by
  simp [splitMass, mass]
  grind

theorem short_colour_identity (n k b : Int) :
    splitMass (n-b) b k (b-1) + splitMass (n-b) b k b + 2 =
      mass n k + (k-2*b+1)*(n-k-1) + 1 := by
  simp [splitMass, mass]
  grind

-- There are adjacent feasible colour counts with at least the one-unit
-- bonus whenever the uncoloured restricted mass is odd.
theorem adjacent_payment (a b k : Int)
    (ha : b ≤ a) (hb : 1 ≤ b) (hk : 1 ≤ k)
    (hn : 2*k ≤ a+b) :
    ∃ r : Int, 0 ≤ r ∧ r+1 ≤ b ∧ r+1 ≤ k ∧ k-r ≤ a ∧
      mass (a+b) k ≤ splitMass a b k r + splitMass a b k (r+1) + 2 ∧
      (mass (a+b) k % 2 = 1 →
        mass (a+b) k + 1 ≤ splitMass a b k r + splitMass a b k (r+1) + 2) := by
  by_cases hshort : 2*b < k
  · refine ⟨b-1, by omega, by omega, by omega, by omega, ?_, ?_⟩
    all_goals
      have he := short_colour_identity (a+b) k b
      have he' : (a+b)-b=a := by omega
      rw [he'] at he
      have hstep : b-1+1=b := by omega
      rw [hstep]
      have hprod : 0 ≤ (k-2*b+1)*(a+b-k-1) := Int.mul_nonneg (by omega) (by omega)
    · omega
    · intro _
      omega
  · by_cases hodd : k%2=1
    · let t := (k-1)/2
      have hkt : k=2*t+1 := by dsimp [t]; omega
      have he := odd_identity a b t
      rw [← hkt] at he
      refine ⟨t, by omega, by omega, by omega, by omega, ?_, ?_⟩
      · omega
      · intro _
        omega
    · let t := k/2
      have hkt : k=2*t := by dsimp [t]; omega
      have he := even_identity a b t
      rw [← hkt] at he
      refine ⟨t-1, by omega, by omega, by omega, by omega, ?_, ?_⟩
      · have ht : t-1+1=t := by omega
        rw [ht]
        omega
      · intro hm
        have hm' : mass (a+b) k % 2 = 0 := by
          rw [mass, hkt]
          simp [Int.mul_assoc]
        omega

-- At the exact p-1 boundary, an unbalanced odd-k split pays more.
theorem odd_shift_identity (a b t : Int) :
    splitMass a b (2*t+1) (t-1) + splitMass a b (2*t+1) t + 2 =
      mass (a+b) (2*t+1) + 2*(a-b)-3 := by
  simp [splitMass, mass]
  grind

-- The unclipped Kneser sum for at least two active fibres is too large.
theorem kneser_two (p a b : Int) (hp : 2 ≤ p) (ha : 1 ≤ a) (hb : 1 ≤ b)
    (h : p ≤ a+b) : p < min p (a+1) + min p (b+1) - 1 := by
  omega

-- A second active fibre pays the possible one-unit parity loss.
theorem two_fibre_payment (p A B eps : Int)
    (hp : p % 2 = 1) (_hA : 1 ≤ A) (hB : 1 ≤ B)
    (he : 0 ≤ eps) (hodd : A % 2 = 1 → 1 ≤ eps)
    (h : p-1 ≤ A+B) : p < A+2*B+eps := by
  by_cases hb : B=1
  · by_cases hsum : A+B=p-1
    · have ha : A%2=1 := by omega
      have := hodd ha
      omega
    · omega
  · omega

theorem single_fibre_payment (p A eps : Int)
    (hp : p%2=1) (he : 0 ≤ eps) (hodd : A%2=1 → 1 ≤ eps)
    (h : p ≤ A) : p < A+eps := by
  by_cases hA : A=p
  · have := hodd (by omega)
    omega
  · omega

end PrimeLift46

#print axioms PrimeLift46.odd_identity
#print axioms PrimeLift46.even_identity
#print axioms PrimeLift46.short_colour_identity
#print axioms PrimeLift46.two_fibre_payment
#print axioms PrimeLift46.single_fibre_payment

#print axioms PrimeLift46.adjacent_payment

#print axioms PrimeLift46.odd_shift_identity
#print axioms PrimeLift46.kneser_two
